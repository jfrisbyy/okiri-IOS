"""French: character GOP (MMS-1b-all, French adapter) vs phone GOP (wav2vec2-xlsr-53-espeak-cv-ft
with eSpeak NG G2P) on the same native FLEURS audio and the same simulated errors.

Usage: python3 -I experiments/run_phone_fr.py FLEURS_FR_DIR MODELS_DIR N OUT.json
eSpeak NG must be on PATH (GPL tool, called as a subprocess at measurement time only).
"""
import csv
import json
import os
import random
import re
import sys
import time
from functools import lru_cache

import numpy as np
import soundfile as sf

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE))
from okiri_pron import acoustic, gop, languages, phones, simulate, text  # noqa: E402

fleurs_dir, models_dir, n_sent, out_path = sys.argv[1:5]
n_sent = int(n_sent)
SR = 16000
lang = languages.get("fr")
rng = random.Random(11)

mms = acoustic.MMSBackend(os.path.join(models_dir, "mms-1b-all"), threads=4)
mms.set_language("fra")
cv = mms.vocab

import torch  # noqa: E402
from transformers import Wav2Vec2FeatureExtractor, Wav2Vec2ForCTC  # noqa: E402
fe = Wav2Vec2FeatureExtractor.from_pretrained(os.path.join(models_dir, "xlsr-espeak"))
pm = Wav2Vec2ForCTC.from_pretrained(os.path.join(models_dir, "xlsr-espeak")).eval()
pv = json.load(open(os.path.join(models_dir, "xlsr-espeak", "vocab.json")))
pblank = pv["<pad>"]


def phone_lp(a):
    with torch.no_grad():
        lg = pm(**fe(a, sampling_rate=SR, return_tensors="pt")).logits[0]
    return torch.log_softmax(lg, -1).numpy()


@lru_cache(maxsize=None)
def g2p(w):
    return phones.espeak_ipa(w, "fr")


rows = list(csv.reader(open(os.path.join(fleurs_dir, "dev.tsv")), delimiter="\t", quoting=csv.QUOTE_NONE))
by = {}
for r in rows:
    by.setdefault(r[0], []).append(r)
sents = [v[0] for v in by.values() if not re.search(r"\d", v[0][2]) and int(v[0][5]) / SR <= 14.0]
rng.shuffle(sents)
sents = sents[:n_sent]
corpus = sorted({w for r in rows for w in text.normalize(r[2]).split() if len(w) >= 3 and not re.search(r"\d", w)})

SWAPS = {"y": "u", "u": "y", "ɔ̃": "o", "ɑ̃": "ɛ̃", "ɛ̃": "ɑ̃", "ʁ": "ɹ", "e": "ɛ", "ɛ": "e", "ø": "o", "œ": "ɔ"}
res = {"items": [], "native_char": [], "native_phone": []}
t0 = time.time()
for k, r in enumerate(sents):
    txt = r[2]
    a, _ = sf.read(os.path.join(fleurs_dir, "dev", r[1]), dtype="float32")
    lc, lph = mms.log_probs(a, "fra"), phone_lp(a)
    try:
        gc = gop.score(lc, text.prepare(txt, cv), cv, lang, blank=mms.blank)
        pp = phones.prepare_phones(txt, pv, g2p)
        gp = gop.score(lph, pp, pv, phones.FR_PHONE, blank=pblank)
    except ValueError:
        continue
    res["native_char"] += [w.sf_min for w in gc.words]
    res["native_phone"] += [w.sf_min for w in gp.words]
    for kind in ["char", "char", "vowel", "vowel", "word"]:
        m = (simulate.word_substitution(txt, corpus, rng) if kind == "word"
             else simulate.char_substitution(txt, lang, rng, vowels_only=(kind == "vowel")))
        if not m:
            continue
        new, wi, old, rep = m
        ow, nw = text.normalize(txt).split()[wi], new.split()[wi]
        audible = phones.tokenize_ipa(g2p(ow), pv)[0] != phones.tokenize_ipa(g2p(nw), pv)[0]
        try:
            bc = gop.score(lc, text.prepare(new, cv), cv, lang, blank=mms.blank)
            bp = gop.score(lph, phones.prepare_phones(new, pv, g2p), pv, phones.FR_PHONE, blank=pblank)
        except ValueError:
            continue
        f = lambda g: next((w.sf_min for w in g.words if w.index == wi), None)  # noqa: E731
        res["items"].append(dict(kind=kind, audible=audible, old=ow, new=nw, char_good=f(gc), char_bad=f(bc),
                                 phone_good=f(gp), phone_bad=f(bp)))
    # phone-level learner contrasts (phone model only)
    cands = [(i, t) for i, t in enumerate(pp.tokens) if t.char in SWAPS and SWAPS[t.char] in pv]
    for i, t in rng.sample(cands, min(3, len(cands))):
        bad = text.Prepared(pp.text, pp.words, pp.word_units, list(pp.tokens))
        bad.tokens[i] = text.Token(pv[SWAPS[t.char]], SWAPS[t.char], t.word, t.unit)
        try:
            gb = gop.score(lph, bad, pv, phones.FR_PHONE, blank=pblank)
        except ValueError:
            continue
        f = lambda g: next((w.sf_min for w in g.words if w.index == t.word), None)  # noqa: E731
        res["items"].append(dict(kind="phone:" + t.char + ">" + SWAPS[t.char], audible=True, old=t.char,
                                 new=SWAPS[t.char], phone_good=f(gp), phone_bad=f(gb)))
    print(f"[fr-phone] {k + 1}/{len(sents)} {time.time() - t0:.0f}s", flush=True)
    json.dump(res, open(out_path, "w"), ensure_ascii=False)
json.dump(res, open(out_path, "w"), ensure_ascii=False)
print("done")
