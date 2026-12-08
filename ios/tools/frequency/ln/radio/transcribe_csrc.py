#!/usr/bin/env python3 -I
"""Transcribe Lingala radio segments from the CSRC corpus with MMS-1b-all (+ Lingala adapter).

CSRC = Congolese Speech Radio Corpus (Kimanuka et al. 2023, CC BY 4.0), as repackaged on Hugging Face
by Bantu Languages Initiative (BantuLanguagesInitiative/CSRC). Segments are already VAD-chunked; this
script keeps only chunks <= 30 s, decodes each with greedy CTC and records a confidence.

Usage: python3 -I transcribe_csrc.py --shard PARQUET --model MMS_DIR --out OUT.jsonl
         [--stride N] [--offset K] [--max-seconds S] [--threads T]
Audio is read from the (untrusted) parquet, decoded in memory, and never written to disk.
Resumable: segment ids already in --out are skipped.

Confidence per chunk (all from the CTC softmax, greedy path):
  conf_mean  mean max-probability over the non-blank frames
  conf_min10 mean of the lowest 10% of non-blank frame max-probabilities
  blank_frac fraction of frames that are blank
"""
import argparse, io, json, os, sys, time
import numpy as np
import pyarrow.parquet as pq
import soundfile as sf
import torch
from transformers import Wav2Vec2ForCTC, AutoProcessor

ap = argparse.ArgumentParser()
ap.add_argument("--shard", required=True); ap.add_argument("--model", required=True)
ap.add_argument("--out", required=True); ap.add_argument("--stride", type=int, default=1)
ap.add_argument("--offset", type=int, default=0); ap.add_argument("--max-seconds", type=float, default=1e9)
ap.add_argument("--threads", type=int, default=4); ap.add_argument("--lang", default="ln")
a = ap.parse_args()
torch.set_num_threads(a.threads)
proc = AutoProcessor.from_pretrained(a.model, target_lang="lin")
model = Wav2Vec2ForCTC.from_pretrained(a.model, target_lang="lin", ignore_mismatched_sizes=True).eval()
blank = proc.tokenizer.pad_token_id

done = set()
if os.path.exists(a.out):
    for l in open(a.out, encoding="utf-8"):
        try: done.add(json.loads(l)["segment_id"])
        except Exception: pass
cols = ["segment_id", "audio", "language", "source_id", "source_filename", "broadcast_date", "time_slot",
        "program_type", "segment_start_s", "duration_s", "quality_score"]
pf = pq.ParquetFile(a.shard)
tot = 0.0; n = 0; t0 = time.time(); idx = -1
with open(a.out, "a", encoding="utf-8") as out:
    for rg in range(pf.num_row_groups):
        tb = pf.read_row_group(rg, columns=cols).to_pylist()
        for r in tb:
            if r["language"] != a.lang or r["duration_s"] > 30.0: continue
            idx += 1
            if idx % a.stride != a.offset or r["segment_id"] in done: continue
            if tot >= a.max_seconds: break
            audio, sr = sf.read(io.BytesIO(r["audio"]["bytes"]), dtype="float32")
            if audio.ndim > 1: audio = audio.mean(1)
            if sr != 16000: continue
            inp = proc(audio, sampling_rate=16000, return_tensors="pt")
            with torch.inference_mode():
                lg = model(**inp).logits[0]
            p = torch.softmax(lg, -1); mx, ids = p.max(-1)
            nb = ids != blank
            m = mx[nb].numpy()
            text = proc.decode(ids).strip()
            rec = dict(segment_id=r["segment_id"], text=text, dur=round(len(audio) / 16000, 2),
                       conf_mean=round(float(m.mean()), 4) if len(m) else 0.0,
                       conf_min10=round(float(np.sort(m)[:max(1, len(m) // 10)].mean()), 4) if len(m) else 0.0,
                       blank_frac=round(float(1 - nb.float().mean()), 4),
                       source_id=r["source_id"], source_file=r["source_filename"], date=r["broadcast_date"],
                       slot=r["time_slot"], program=r["program_type"], start_s=round(r["segment_start_s"], 1),
                       quality=r["quality_score"])
            out.write(json.dumps(rec, ensure_ascii=False) + "\n"); out.flush()
            tot += rec["dur"]; n += 1
            if n % 10 == 0:
                print("%d chunks %.2f h audio, %.0f s wall (RTF %.2f)" % (n, tot / 3600, time.time() - t0, (time.time() - t0) / tot), flush=True)
        else:
            continue
        break
print("done", n, "chunks", tot / 3600, "h", time.time() - t0, "s")
