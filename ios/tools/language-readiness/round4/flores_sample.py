"""Deterministic 40-sentence FLORES-200 devtest sample (sha1 of "devtest:<0-based line>").

Usage: python3 -I flores_sample.py <flores_devtest_dir> <out_dir> [N=40]
Writes <out_dir>/sample_ids.json (line indices) and <out_dir>/src.eng.txt (English only).
References are left in the FLORES directory (scratch, CC-BY-SA-4.0) and are read only by the
scorer, so the translator never sees them. Nothing from FLORES is written to the repo."""
import hashlib, json, os, sys
d, out = sys.argv[1], sys.argv[2]
n = int(sys.argv[3]) if len(sys.argv) > 3 else 40
eng = open(os.path.join(d, "eng_Latn.devtest"), encoding="utf-8").read().split("\n")[:1012]
ids = sorted(range(len(eng)), key=lambda i: hashlib.sha1(f"devtest:{i}".encode()).hexdigest())[:n]
os.makedirs(out, exist_ok=True)
json.dump(ids, open(os.path.join(out, "sample_ids.json"), "w"))
with open(os.path.join(out, "src.eng.txt"), "w", encoding="utf-8") as f:
    for i in ids:
        f.write(eng[i] + "\n")
print("sample", len(ids), "first ids", ids[:5])
