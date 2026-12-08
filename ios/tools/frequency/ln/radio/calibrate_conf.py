#!/usr/bin/env python3 -I
"""Calibrate the confidence gate: run the same MMS pipeline on WAXAL clips with reference
transcripts and print WER by confidence band.

  python3 -I calibrate_conf.py --rows RAW/waxal_test_0.json --model MMS_DIR --n 120 --out cal.json

WAXAL rows (HF datasets-server pages) carry a signed audio URL; clips are streamed into memory,
never written to disk. WAXAL is CC-BY-SA 4.0. Picture-description speech, so read the WER as
spontaneous-speech WER, not broadcast WER; the point is the confidence -> WER relation.
"""
import argparse, io, json, sys, os, urllib.request, unicodedata, re
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
import numpy as np, soundfile as sf, torch, jiwer
from transformers import Wav2Vec2ForCTC, AutoProcessor
ap = argparse.ArgumentParser()
ap.add_argument("--rows", required=True); ap.add_argument("--model", required=True)
ap.add_argument("--n", type=int, default=120); ap.add_argument("--out", required=True)
ap.add_argument("--threads", type=int, default=4)
a = ap.parse_args(); torch.set_num_threads(a.threads)
proc = AutoProcessor.from_pretrained(a.model, target_lang="lin")
model = Wav2Vec2ForCTC.from_pretrained(a.model, target_lang="lin", ignore_mismatched_sizes=True).eval()
blank = proc.tokenizer.pad_token_id
def norm(t):
    t = unicodedata.normalize("NFC", t).lower().replace("’", "'")
    t = re.sub(r"[^\w\s']", " ", t).replace("'", " ")
    return re.sub(r"\s+", " ", t).strip()
rows = [r["row"] for r in json.load(open(a.rows))["rows"]]
out = []
for x in rows[:a.n]:
    try:
        src = x["audio"][0]["src"]
        audio, sr = sf.read(io.BytesIO(urllib.request.urlopen(src, timeout=60).read()), dtype="float32")
    except Exception as e:
        print("skip", e); continue
    if audio.ndim > 1: audio = audio.mean(1)
    if sr != 16000:
        from scipy.signal import resample_poly
        from math import gcd
        g = gcd(sr, 16000); audio = resample_poly(audio, 16000 // g, sr // g).astype('float32')
    inp = proc(audio, sampling_rate=16000, return_tensors="pt")
    with torch.inference_mode(): lg = model(**inp).logits[0]
    mx, ids = torch.softmax(lg, -1).max(-1); nb = ids != blank; m = mx[nb].numpy()
    out.append(dict(ref=norm(x["transcription"]), hyp=norm(proc.decode(ids)), dur=len(audio) / 16000,
                    conf_mean=float(m.mean()) if len(m) else 0.0,
                    conf_min10=float(np.sort(m)[:max(1, len(m) // 10)].mean()) if len(m) else 0.0))
json.dump(out, open(a.out, "w"), ensure_ascii=False)
refs = [o["ref"] for o in out]; hyps = [o["hyp"] or "<e>" for o in out]
print("n", len(out), "WER %.3f" % jiwer.wer(refs, hyps), "CER %.3f" % jiwer.cer(refs, hyps))
