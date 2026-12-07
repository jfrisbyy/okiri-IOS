"""AUC table for experiments/results/phone_fr.json (French: characters vs phones)."""
import json
import sys
from collections import defaultdict

import numpy as np

# reuse the AUC helpers without running analyse.py's main body
_src = open(__file__.rsplit("/", 1)[0] + "/analyse.py").read().split("rows = []")[0]
exec(_src)

r = json.load(open(sys.argv[1]))
it = r["items"]
print("| French error | n | char GOP (MMS) AUC | phone GOP (xlsr-espeak) AUC |")
print("|---|---|---|---|")
groups = defaultdict(list)
for x in it:
    k = x["kind"] if x["kind"].startswith("phone:") else f"{x['kind']} ({'audible' if x['audible'] else 'silent spelling change'})"
    if x["kind"].startswith("phone:"):
        groups["phone contrasts (all)"].append(x)
    groups[k].append(x)
for k in sorted(groups):
    xs = groups[k]
    c = auc([x.get("char_good") for x in xs], [x.get("char_bad") for x in xs])[0] if "char_good" in xs[0] else float("nan")
    p, lo_hi = auc([x["phone_good"] for x in xs], [x["phone_bad"] for x in xs])[0], ci([x["phone_good"] for x in xs], [x["phone_bad"] for x in xs])
    print(f"| {k} | {len(xs)} | {c:.2f} | {p:.2f} ({lo_hi[0]:.2f}–{lo_hi[1]:.2f}) |")
for name in ("native_char", "native_phone"):
    v = np.array(r[name])
    print(f"\n{name}: median {np.median(v):.3f}, below -3: {(v < -3).mean():.3f}, below -0.7: {(v < -0.7).mean():.3f}")
