"""Paired bootstrap of the corpus chrF++ difference between two systems on the same FLORES-200
devtest sample (1000 draws, seed 0), plus a Fula hooked-letter / Zulu-click-letter count.

Usage: python3 -I paired_mt.py <flores_devtest_dir> <sample_ids.json> <lang> <hypA> <hypB>
Prints chrF++(A) - chrF++(B), its 95% interval, the share of draws where A > B, and per-system
counts of the letters b-hook, d-hook, y-hook, eng, n-tilde (all languages) against the reference."""
import json, os, random, sys
from sacrebleu.metrics import CHRF
d, ids_f, lang, ha, hb = sys.argv[1:6]
ids = json.load(open(ids_f))
allref = open(os.path.join(d, f"{lang}.devtest"), encoding="utf-8").read().split("\n")
refs = [allref[i] for i in ids]
A = [l.rstrip("\n") for l in open(ha, encoding="utf-8")]
B = [l.rstrip("\n") for l in open(hb, encoding="utf-8")]
c = CHRF(word_order=2)
f = lambda h, r: c.corpus_score(h, [r]).score
delta = f(A, refs) - f(B, refs)
rng = random.Random(0); xs = []
for _ in range(1000):
    s = [rng.randrange(len(refs)) for _ in refs]
    xs.append(f([A[k] for k in s], [refs[k] for k in s]) - f([B[k] for k in s], [refs[k] for k in s]))
xs.sort()
hooks = "ɓɗƴŋñƁƊƳŊÑ"
cnt = lambda L: sum(sum(ch in hooks for ch in l) for l in L)
print(json.dumps(dict(lang=lang, A=os.path.basename(ha), B=os.path.basename(hb), delta=round(delta, 2),
                      ci95=[round(xs[24], 2), round(xs[974], 2)], p_A_gt_B=sum(x > 0 for x in xs) / 1000,
                      hooked_letters=dict(A=cnt(A), B=cnt(B), ref=cnt(refs)))))
