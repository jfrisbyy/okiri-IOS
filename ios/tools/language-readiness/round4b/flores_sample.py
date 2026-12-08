"""Deterministic FLORES-200 devtest sample: line indices sorted by sha1("devtest:<0-based line>").
Sample A = positions 0-39 (the same 40 sentences as round 4); sample B = positions 40-79, used for
the variety-matched second pass (Kituba, Nigerian Fulfulde) so that no reference the translator
had already seen is scored.

Usage: python3 -I flores_sample.py <flores_devtest_dir> <out_dir> <start> <n>
Writes <out_dir>/sample_ids.json and <out_dir>/src.eng.txt (English only). References stay in
the FLORES directory (scratch, CC-BY-SA-4.0); nothing from FLORES is written to the repo."""
import hashlib, json, os, sys
d, out, start, n = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
eng = open(os.path.join(d, "eng_Latn.devtest"), encoding="utf-8").read().split("\n")[:1012]
order = sorted(range(len(eng)), key=lambda i: hashlib.sha1(f"devtest:{i}".encode()).hexdigest())
ids = order[start:start + n]
os.makedirs(out, exist_ok=True)
json.dump(ids, open(os.path.join(out, "sample_ids.json"), "w"))
with open(os.path.join(out, "src.eng.txt"), "w", encoding="utf-8") as f:
    for i in ids:
        f.write(eng[i] + "\n")
print("sample", start, len(ids), "first ids", ids[:5])
