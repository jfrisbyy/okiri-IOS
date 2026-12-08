"""Fula orthography check for the FLORES-200 fuv_Latn scores. FLORES Nigerian Fulfulde
references use the hooked letters much less often than standard orthography (they write e.g.
plain b/d/y where the standard has b-hook/d-hook/y-hook), so a system that writes standard
orthography loses chrF++ on spelling convention alone. This rescoring folds both sides:
b-hook->b, d-hook->d, y-hook->y, eng->ng, n-tilde->ny, curly/straight apostrophes removed,
lowercased. Same corpus chrF++ and 1000-draw bootstrap (seed 0) as score_mt.py.

Usage: python3 -I fula_folded_mt.py <flores_devtest_dir> <sample_ids.json> SYSTEM:HYPFILE ..."""
import json, os, random, sys
from sacrebleu.metrics import CHRF
d, ids_f = sys.argv[1], sys.argv[2]
ids = json.load(open(ids_f))
allref = open(os.path.join(d, "fuv_Latn.devtest"), encoding="utf-8").read().split("\n")
M = {"ɓ": "b", "ɗ": "d", "ƴ": "y", "ŋ": "ng", "ñ": "ny", "’": "", "'": "", "‘": ""}
def fold(t):
    t = t.lower()
    return "".join(M.get(c, c) for c in t)
refs = [fold(allref[i]) for i in ids]
c = CHRF(word_order=2)
for spec in sys.argv[3:]:
    name, f = spec.split(":", 1)
    h = [fold(l.rstrip("\n")) for l in open(f, encoding="utf-8")]
    s = c.corpus_score(h, [refs]).score
    rng = random.Random(0); xs = []
    for _ in range(1000):
        k = [rng.randrange(len(h)) for _ in h]
        xs.append(c.corpus_score([h[i] for i in k], [[refs[i] for i in k]]).score)
    xs.sort()
    print(json.dumps(dict(system=name, folded_chrfpp=round(s, 2), ci95=[round(xs[24], 2), round(xs[974], 2)])))
