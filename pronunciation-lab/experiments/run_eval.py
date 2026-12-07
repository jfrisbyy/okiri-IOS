"""Measure how well GOP and prosody scores separate native ("good") from simulated errors.

Usage (run with python3 -I, data and models in a scratch folder, never committed):
  python3 -I experiments/run_eval.py LANG FLEURS_DIR MODELS_DIR N_SENTENCES OUT.json

LANG is the app code (sw, yo, ln, fr). FLEURS_DIR holds <split>.tsv and <split>/*.wav for one
FLEURS language. MODELS_DIR holds mms-1b-all and mms-tts-<iso3>.
"""
import csv
import json
import os
import random
import re
import sys
import time

import numpy as np
import soundfile as sf

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE))
from okiri_pron import acoustic, gop, languages, prosody, simulate, text  # noqa: E402

lang_code, fleurs_dir, models_dir, n_sent, out_path = sys.argv[1:6]
n_sent = int(n_sent)
split = os.environ.get("SPLIT", "dev")
lang = languages.get(lang_code)
rng = random.Random(7)
nrng = np.random.default_rng(7)
SR = 16000

be = acoustic.MMSBackend(os.path.join(models_dir, "mms-1b-all"), threads=4)
be.set_language(lang.mms)
vocab = be.vocab


# ---------------------------------------------------------------- TTS
class TTS:
    def __init__(self, path):
        import torch
        from transformers import AutoTokenizer, VitsModel
        self.torch = torch
        self.tok = AutoTokenizer.from_pretrained(path)
        self.model = VitsModel.from_pretrained(path).eval()
        self.sr = self.model.config.sampling_rate

    def __call__(self, s, seed=0):
        self.torch.manual_seed(seed)
        inp = self.tok(s, return_tensors="pt")
        if inp["input_ids"].shape[1] == 0:
            return None
        with self.torch.no_grad():
            y = self.model(**inp).waveform[0].numpy()
        if self.sr != SR:
            import librosa
            y = librosa.resample(y, orig_sr=self.sr, target_sr=SR)
        return y.astype(np.float32)


tts_path = os.path.join(models_dir, f"mms-tts-{lang.mms}")
tts = TTS(tts_path) if os.path.isdir(tts_path) else None

# ---------------------------------------------------------------- data
rows = list(csv.reader(open(os.path.join(fleurs_dir, f"{split}.tsv")), delimiter="\t",
                       quoting=csv.QUOTE_NONE))
by_sent = {}
for r in rows:
    by_sent.setdefault(r[0], []).append(r)
sents = [v for v in by_sent.values() if len(v) >= 2 and not re.search(r"\d", v[0][2])
         and int(v[0][5]) / SR <= 14.0]
rng.shuffle(sents)
sents = sents[:n_sent]
corpus_words = sorted({w for r in rows for w in text.normalize(r[2]).split() if len(w) >= 3
                       and not re.search(r"\d", w)})


def cer(ref, hyp):
    a, b = text.normalize(ref), text.normalize(hyp)
    prev = list(range(len(b) + 1))
    for i, ca in enumerate(a, 1):
        cur = [i]
        for j, cb in enumerate(b, 1):
            cur.append(min(prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + (ca != cb)))
        prev = cur
    return prev[-1] / max(len(a), 1)


def load(r):
    a, sr = sf.read(os.path.join(fleurs_dir, split, r[1]), dtype="float32")
    assert sr == SR
    return a


def analyse(audio, txt):
    """Posteriors, GOP, syllable timings and pitch for one audio against one text."""
    lp = be.log_probs(audio, lang.mms)
    prep = text.prepare(txt, vocab)
    g = gop.score(lp, prep, vocab, lang, blank=be.blank)
    spans = [(s.start, s.end) for s in g.segments]
    sy = prosody.syllable_timings(prep, spans, lang)
    st, _ = acoustic.f0_semitones(audio)
    sp = prosody.syllable_pitch(st, sy)
    return dict(lp=lp, gop=g, syl=sy, st=st, sp=sp, prep=prep)


def feat20(lp):
    # phonetic features for DTW: posteriors (probabilities) at 20 ms
    return np.exp(lp)


def st20(st):
    n = len(st) // 2
    return np.nanmean(st[: 2 * n].reshape(n, 2), axis=1) if n else st


def compare(learner, ref):
    """Prosody comparison of a learner analysis against a reference analysis of the same text."""
    out = {}
    lp_, rp_ = learner["sp"], ref["sp"]
    if len(lp_) == len(rp_):
        out["syl"] = prosody.syllable_contour_similarity(lp_, rp_)
        ld = np.array([s.end - s.start for s in learner["syl"]])
        rd = np.array([s.end - s.start for s in ref["syl"]])
        out["rhythm"] = prosody.rhythm_similarity(ld, rd)
    with np.errstate(all="ignore"):
        out["dtw"] = prosody.contour_similarity_dtw(st20(learner["st"]), st20(ref["st"]),
                                                    feat20(learner["lp"])[: len(st20(learner["st"]))],
                                                    feat20(ref["lp"])[: len(st20(ref["st"]))])
    return out


def summary_word_scores(g):
    return [dict(w=w.word, sf_min=w.sf_min, sf_mean=w.sf_mean, lpr=w.lpr_mean) for w in g.words]


def prosody_self(a):
    """Reference-free prosody numbers for one analysis."""
    sp = a["sp"]
    d = np.array([s.end - s.start for s in a["syl"]])
    res = {"pitch_sd": float(np.nanstd(sp)) if np.isfinite(sp).sum() > 2 else float("nan"),
           "npvi": prosody.npvi(d)}
    if lang.tonal and lang.tone_levels and lang.tone_marked_in_everyday_text:
        tc = prosody.tone_target_check(sp, [s.tone for s in a["syl"]], lang.tone_levels)
        res.update(tone_pairs=tc.pairs, tone_agree=tc.agree, tone_score=tc.score)
    return res


results = {"lang": lang_code, "mms": lang.mms, "n_sentences": len(sents), "sentences": [],
           "tts_pairs": [], "corpus": "FLEURS " + split}
if os.path.exists(out_path) and os.environ.get("RESUME"):
    results = json.load(open(out_path))
    results["n_sentences"] = len(sents)
done_ids = {s["sid"] for s in results["sentences"]}
t0 = time.time()
for si, recs in enumerate(sents):
    if recs[0][0] in done_ids:
        continue
    rng = random.Random(int(recs[0][0]))          # per-sentence seeds: resumable and reproducible
    nrng = np.random.default_rng(int(recs[0][0]))
    txt = recs[0][2]
    A, B = load(recs[0]), load(recs[1])
    item = {"sid": recs[0][0], "text": txt, "a": recs[0][1], "b": recs[1][1]}
    try:
        aA = analyse(A, txt)
    except ValueError as e:
        print("skip", e)
        continue
    item["gop_native"] = summary_word_scores(aA["gop"])
    item["greedy"] = be.greedy(aA["lp"])
    # ---- text-side errors on native audio
    item["text_errors"] = []
    gens = [("char", lambda: simulate.char_substitution(txt, lang, rng)),
            ("char", lambda: simulate.char_substitution(txt, lang, rng)),
            ("vowel", lambda: simulate.char_substitution(txt, lang, rng, vowels_only=True)),
            ("word", lambda: simulate.word_substitution(txt, corpus_words, rng))]
    if lang.tonal and lang.tone_marked_in_everyday_text:
        gens += [("tone", lambda: simulate.tone_substitution(txt, lang, rng))] * 2
    for kind, gen in gens:
        m = gen()
        if not m:
            continue
        new_txt, wi, old, new = m
        try:
            g2 = gop.score(aA["lp"], text.prepare(new_txt, vocab), vocab, lang, blank=be.blank)
        except ValueError:
            continue
        w2 = next((w for w in g2.words if w.index == wi), None)
        w1 = next((w for w in aA["gop"].words if w.index == wi), None)
        if w2 is None or w1 is None:
            continue
        item["text_errors"].append(dict(kind=kind, word=wi, old=old, new=new, bad_sf_min=w2.sf_min,
                                        bad_sf_mean=w2.sf_mean, bad_lpr=w2.lpr_mean,
                                        good_sf_min=w1.sf_min, good_sf_mean=w1.sf_mean,
                                        good_lpr=w1.lpr_mean))
    # ---- audio-side errors (WORLD resynthesis)
    f0, spc, ap = simulate.world_analyse(A, SR)
    good = simulate.world_synth(f0, spc, ap, SR)
    flat = simulate.world_synth(simulate.scale_pitch_range(f0, 0.0), spc, ap, SR)
    comp = simulate.world_synth(simulate.scale_pitch_range(f0, 0.5), spc, ap, SR)
    bounds = [(s.start, s.end) for s in aA["syl"]]
    facs = simulate.random_rhythm_factors(len(bounds), nrng)
    sf0, ssp, sap = simulate.stretch_segments(f0, spc, ap, bounds, facs)
    stretch = simulate.world_synth(sf0, ssp, sap, SR)
    try:
        conds = {"good": analyse(good, txt), "flat": analyse(flat, txt), "compress": analyse(comp, txt),
                 "rhythm": analyse(stretch, txt)}
        refB = analyse(B, txt)
        refT = None
        if tts is not None:
            y = tts(txt)
            if y is not None:
                refT = analyse(y, txt)
    except ValueError as e:
        print("skip audio", e)
        results["sentences"].append(item)
        continue
    item["audio"] = {}
    for name, an in conds.items():
        item["audio"][name] = {
            "gop_utt": an["gop"].utterance_sf,
            "gop_words": [w.sf_min for w in an["gop"].words],
            "self": prosody_self(an),
            "vs_native": compare(an, refB),
            "vs_tts": compare(an, refT) if refT is not None else None,
        }
    item["cer_native"] = cer(txt, be.greedy(aA["lp"]))
    item["cer_native_b"] = cer(txt, be.greedy(refB["lp"]))
    if refT is not None:
        item["cer_tts"] = cer(txt, be.greedy(refT["lp"]))
        # TTS near-miss in sentence context: synthesise the changed sentence, score against the original
        item["tts_sentence_pairs"] = []
        kinds = ["char", "vowel"] + (["tone"] if lang.tonal and lang.tone_marked_in_everyday_text else [])
        for kind in kinds:
            if kind == "tone":
                m = simulate.tone_substitution(txt, lang, rng)
            else:
                m = simulate.char_substitution(txt, lang, rng, vowels_only=(kind == "vowel"))
            if not m:
                continue
            ym = tts(m[0])
            if ym is None:
                continue
            try:
                gm = gop.score(be.log_probs(ym, lang.mms), text.prepare(txt, vocab), vocab, lang, blank=be.blank)
            except ValueError:
                continue
            wg = next((w for w in refT["gop"].words if w.index == m[1]), None)
            wb = next((w for w in gm.words if w.index == m[1]), None)
            if wg and wb:
                item["tts_sentence_pairs"].append(dict(kind=kind, old=m[2], new=m[3], word=m[1],
                                                       good_sf_min=wg.sf_min, bad_sf_min=wb.sf_min))
    item["ref_native_self"] = prosody_self(refB)
    item["ref_tts_self"] = prosody_self(refT) if refT is not None else None
    item["native_vs_tts"] = compare(refB, refT) if refT is not None else None
    results["sentences"].append(item)
    print(f"[{lang_code}] {si + 1}/{len(sents)} {time.time() - t0:.0f}s", flush=True)
    json.dump(results, open(out_path, "w"), ensure_ascii=False, default=float)

# ---------------------------------------------------------------- TTS minimal pairs (isolated words)
if tts is not None and not results.get("tts_pairs"):
    rng = random.Random(7)
    words = [w for w in corpus_words if 4 <= len(w) <= 9]
    rng.shuffle(words)
    kinds = ["char", "vowel"] + (["tone"] if lang.tonal and lang.tone_marked_in_everyday_text else [])
    for w in words[:30]:
        for kind in kinds:
            if kind == "tone":
                m = simulate.tone_substitution(w, lang, rng)
            else:
                m = simulate.char_substitution(w, lang, rng, vowels_only=(kind == "vowel"))
            if not m:
                continue
            miss = m[0]
            ya, yb = tts(w, seed=1), tts(miss, seed=1)
            if ya is None or yb is None:
                continue
            try:
                ga = gop.score(be.log_probs(ya, lang.mms), text.prepare(w, vocab), vocab, lang, blank=be.blank)
                gb = gop.score(be.log_probs(yb, lang.mms), text.prepare(w, vocab), vocab, lang, blank=be.blank)
            except ValueError:
                continue
            results["tts_pairs"].append(dict(kind=kind, target=w, near_miss=miss,
                                             good_sf_min=ga.words[0].sf_min, bad_sf_min=gb.words[0].sf_min,
                                             good_lpr=ga.words[0].lpr_mean, bad_lpr=gb.words[0].lpr_mean,
                                             heard_bad=[(t.char, t.heard_as) for t in gb.tokens if t.heard_as is not None]))
results["seconds"] = time.time() - t0
json.dump(results, open(out_path, "w"), ensure_ascii=False, default=float)
print("done", lang_code, results["seconds"])
