#!/usr/bin/env python3 -I
"""Merge per-shard transcript files into one compressed corpus, dropping low-confidence chunks.

  python3 -I make_corpus.py --in DIR_WITH_shard*.jsonl --out ../data/radio --min-conf 0.93 [--min-words 3]

Writes OUT/radio_transcripts.jsonl.gz (kept chunks only, transcripts + provenance ids, no audio) and
OUT/radio_stats.json (counts, confidence quantiles, what was dropped and why).
"""
import argparse, collections, glob, gzip, json, os

ap = argparse.ArgumentParser()
ap.add_argument("--in", dest="inp", required=True); ap.add_argument("--out", required=True)
ap.add_argument("--min-conf", type=float, required=True)
ap.add_argument("--min-conf10", type=float, default=0.0)
ap.add_argument("--min-words", type=int, default=3)
a = ap.parse_args()
rows, seen = [], set()
for f in sorted(glob.glob(os.path.join(a.inp, "shard*.jsonl"))):
    for l in open(f, encoding="utf-8"):
        try: r = json.loads(l)
        except Exception: continue
        if r["segment_id"] in seen: continue
        seen.add(r["segment_id"]); rows.append(r)
def q(v, p):
    v = sorted(v); return round(v[min(len(v) - 1, int(p * len(v)))], 4) if v else None
keep, drop = [], collections.Counter()
for r in rows:
    n = len(r["text"].split())
    if n < a.min_words: drop["too_short"] += 1
    elif r["conf_mean"] < a.min_conf: drop["low_conf_mean"] += 1
    elif r["conf_min10"] < a.min_conf10: drop["low_conf_min10"] += 1
    else: keep.append(r)
os.makedirs(a.out, exist_ok=True)
keep.sort(key=lambda r: (r["date"] or "", r["source_id"], r["start_s"]))
with gzip.open(os.path.join(a.out, "radio_transcripts.jsonl.gz"), "wt", encoding="utf-8", compresslevel=9) as fh:
    for r in keep:
        fh.write(json.dumps({k: r[k] for k in ("segment_id", "text", "dur", "conf_mean", "conf_min10", "blank_frac",
                  "source_id", "source_file", "date", "slot", "program", "start_s")}, ensure_ascii=False) + "\n")
st = dict(chunks_transcribed=len(rows), hours_transcribed=round(sum(r["dur"] for r in rows) / 3600, 2),
          chunks_kept=len(keep), hours_kept=round(sum(r["dur"] for r in keep) / 3600, 2), dropped=dict(drop),
          min_conf=a.min_conf, min_conf10=a.min_conf10, min_words=a.min_words,
          conf_mean_quantiles={str(p): q([r["conf_mean"] for r in rows], p) for p in (0.01, 0.05, 0.1, 0.25, 0.5, 0.75, 0.9)},
          source_recordings=len({r["source_id"] for r in keep}),
          by_slot=dict(collections.Counter(r["slot"] for r in keep)),
          by_year=dict(sorted(collections.Counter((r["date"] or "unknown")[:4] for r in keep).items())))
json.dump(st, open(os.path.join(a.out, "radio_stats.json"), "w"), indent=1)
print(json.dumps(st, indent=1))
