"""Pick a deterministic sample of FLEURS test utterances whose FLORES sentence id
exists in both Lingala and French, one recording per sentence id per language.
Usage: python -I select_sample.py <lang_dir> N out.json"""
import csv, json, sys, os, hashlib

base = sys.argv[1]
n = int(sys.argv[2])
out = sys.argv[3]

def load(tsv):
    rows = {}
    with open(tsv, encoding="utf-8") as f:
        for line in f:
            p = line.rstrip("\n").split("\t")
            if len(p) < 7:
                continue
            sid, fn, raw, norm = p[0], p[1], p[2], p[3]
            nsamp = int(p[5]) if p[5].isdigit() else 0
            rows.setdefault(sid, []).append(dict(sid=sid, file=fn, raw=raw, norm=norm, samples=nsamp))
    return rows

ln = load(os.path.join(base, "fleurs_ln/test.tsv"))
fr = load(os.path.join(base, "fleurs_fr/test.tsv"))
en = load(os.path.join(base, "fleurs_en/test.tsv"))
common = sorted(set(ln) & set(fr) & set(en), key=lambda s: hashlib.sha1(s.encode()).hexdigest())
pick = common[:n]
res = []
for sid in pick:
    # first recording by file name (deterministic)
    l = sorted(ln[sid], key=lambda r: r["file"])[0]
    f_ = sorted(fr[sid], key=lambda r: r["file"])[0]
    res.append(dict(sid=sid, ln=l, fr=f_, en_raw=en[sid][0]["raw"]))
print("common ids:", len(common), "picked:", len(res))
print("ln audio sec:", sum(r["ln"]["samples"] for r in res) / 16000, "fr audio sec:", sum(r["fr"]["samples"] for r in res) / 16000)
json.dump(res, open(out, "w"), ensure_ascii=False, indent=1)
