"""Paired bootstrap of the WER and CER difference between models on identical utterances.
Two models scored on the same audio share most of their sampling noise, so the interval of the
difference is much narrower than the two separate intervals suggest.

Usage: python3 -I paired_diff.py <out.json> <raw_dir> [--base mms] [--others omni300m,omni1b]
Pairs <raw_dir>/<base>_<dataset>.json with <raw_dir>/<other>_<dataset>.json, restricted to the
utterances (sentence ids) present in both; 2000 draws, fixed seed.
diff = other - base (negative = the other model makes fewer errors)."""
import glob, json, os, random, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from score import counts  # noqa: E402

a = sys.argv[1:]
def opt(k, d):
    if k in a:
        i = a.index(k); v = a[i + 1]; del a[i:i + 2]; return v
    return d
base, others = opt("--base", "mms"), opt("--others", "omni300m,omni1b").split(",")
out, raw = a[0], a[1]
res = []
for bf in sorted(glob.glob(os.path.join(raw, f"{base}_*.json"))):
    ds = os.path.basename(bf)[len(base) + 1:-5]
    B = json.load(open(bf))
    for o in others:
        of = os.path.join(raw, f"{o}_{ds}.json")
        if not os.path.exists(of):
            continue
        O = json.load(open(of))
        ob = {str(r["sid"]): r for r in O["rows"]}
        common = [r for r in B["rows"] if str(r["sid"]) in ob]
        cb, co = counts(common), counts([ob[str(r["sid"])] for r in common])
        def agg(idx, c, k):
            return sum(c[i][k] for i in idx) / max(1, sum(c[i][k + 1] for i in idx))
        idx = list(range(len(common)))
        dw = agg(idx, co, 0) - agg(idx, cb, 0); dc = agg(idx, co, 2) - agg(idx, cb, 2)
        rng = random.Random(13); bw, bc = [], []
        for _ in range(2000):
            s = [rng.randrange(len(idx)) for _ in idx]
            bw.append(agg(s, co, 0) - agg(s, cb, 0)); bc.append(agg(s, co, 2) - agg(s, cb, 2))
        bw.sort(); bc.sort()
        r = dict(dataset=ds, base=base, other=o, n=len(common), d_wer=dw, d_wer_ci=[bw[50], bw[1949]],
                 d_cer=dc, d_cer_ci=[bc[50], bc[1949]], p_other_better_wer=sum(x < 0 for x in bw) / 2000)
        res.append(r)
        print("%-15s %-9s n=%2d dWER %+5.1f [%+5.1f,%+5.1f] dCER %+5.1f [%+5.1f,%+5.1f]" % (
            ds, o, r["n"], 100 * dw, 100 * bw[50], 100 * bw[1949], 100 * dc, 100 * bc[50], 100 * bc[1949]))
json.dump(res, open(out, "w"), indent=1)
