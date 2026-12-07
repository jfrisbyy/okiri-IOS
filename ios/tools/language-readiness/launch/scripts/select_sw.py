"""Pick the FLEURS sample for Swahili with the same rule as the Lingala study:
sentence ids present in ln, fr, en (and sw), ordered by SHA-1 of the id; first N; first
recording by file name. Usage: python -I select_sw.py lang_dir sw_dir N out.json"""
import json, sys, os, hashlib
lang_dir, sw_dir, n, out = sys.argv[1], sys.argv[2], int(sys.argv[3]), sys.argv[4]
def load(tsv):
    rows = {}
    for line in open(tsv, encoding="utf-8"):
        p = line.rstrip("\n").split("\t")
        if len(p) < 7: continue
        rows.setdefault(p[0], []).append(dict(sid=p[0], file=p[1], raw=p[2], samples=int(p[5]) if p[5].isdigit() else 0))
    return rows
ln = load(os.path.join(lang_dir, "fleurs_ln/test.tsv")); fr = load(os.path.join(lang_dir, "fleurs_fr/test.tsv"))
en = load(os.path.join(lang_dir, "fleurs_en/test.tsv")); sw = load(os.path.join(sw_dir, "test.tsv"))
common = sorted(set(ln) & set(fr) & set(en), key=lambda s: hashlib.sha1(s.encode()).hexdigest())
old40 = common[:40]
common_sw = [s for s in common if s in sw]
pick = common_sw[:n]
print("sw test ids", len(sw), "common4", len(common_sw), "overlap with Lingala 40:", len(set(pick) & set(old40)))
res = [dict(sid=s, sw=sorted(sw[s], key=lambda r: r["file"])[0], en_raw=en[s][0]["raw"]) for s in pick]
print("sw audio sec", sum(r["sw"]["samples"] for r in res) / 16000)
json.dump(res, open(out, "w"), ensure_ascii=False, indent=1)
