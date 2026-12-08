"""Write copies of ASR result files with the Fula hooked letters folded in both reference and
hypothesis (b-hook->b, d-hook->d, y-hook->y, eng->ng, n-tilde->ny, upper and lower case), so
that ../omnilingual/score.py and paired_diff.py give a "content" WER/CER that ignores whether
the hooks were written. FLEURS/FLORES Nigerian Fulfulde references themselves write the hooks
inconsistently (e.g. "Himbe" and "himɓe"), and MMS's `ful` adapter almost never outputs them.

Usage: python3 -I fold_raw.py <out_dir> <result.json> [...]"""
import json, os, sys
M = str.maketrans({"ɓ": "b", "ɗ": "d", "ƴ": "y", "Ɓ": "B", "Ɗ": "D", "Ƴ": "Y", "ñ": "ny", "Ñ": "Ny"})
def fold(t):
    return t.translate(M).replace("ŋ", "ng").replace("Ŋ", "Ng")
out = sys.argv[1]; os.makedirs(out, exist_ok=True)
for f in sys.argv[2:]:
    d = json.load(open(f))
    for r in d["rows"]:
        r["ref"], r["hyp"] = fold(r["ref"]), fold(r["hyp"])
    d["folded"] = "fula hooks"
    json.dump(d, open(os.path.join(out, os.path.basename(f)), "w"), ensure_ascii=False, indent=1)
    print("folded", os.path.basename(f), len(d["rows"]))
