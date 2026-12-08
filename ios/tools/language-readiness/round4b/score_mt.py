"""chrF++ (and chrF, BLEU) of English->X hypotheses on the FLORES-200 devtest sample.

Usage: python3 -I score_mt.py <flores_devtest_dir> <sample_ids.json> <out.json> LANG:SYSTEM:HYPFILE ...
Corpus-level scores with sacrebleu (chrF++ = CHRF(word_order=2)); 95% interval from 1000
bootstrap resamples of the sentences (seed 0). References are read from the FLORES directory
(scratch only, CC-BY-SA-4.0) and never written out. Short per-sentence chrF++ is kept for
paired comparisons."""
import json, os, random, sys
from sacrebleu.metrics import BLEU, CHRF

flores, ids_path, out = sys.argv[1], sys.argv[2], sys.argv[3]
ids = json.load(open(ids_path))
chrfpp, chrf, bleu = CHRF(word_order=2), CHRF(), BLEU()
res = {}
for spec in sys.argv[4:]:
    lang, system, hyp_path = spec.split(":", 2)
    refs_all = open(os.path.join(flores, f"{lang}.devtest"), encoding="utf-8").read().split("\n")
    refs = [refs_all[i] for i in ids]
    hyps = [l.rstrip("\n") for l in open(hyp_path, encoding="utf-8")]
    assert len(hyps) == len(refs), (spec, len(hyps), len(refs))
    rng = random.Random(0)
    boots = []
    for _ in range(1000):
        s = [rng.randrange(len(refs)) for _ in refs]
        boots.append(chrfpp.corpus_score([hyps[i] for i in s], [[refs[i] for i in s]]).score)
    boots.sort()
    sent = [round(chrfpp.sentence_score(h, [r]).score, 2) for h, r in zip(hyps, refs)]
    res[f"{lang}:{system}"] = {
        "lang": lang, "system": system, "n": len(refs),
        "chrf++": round(chrfpp.corpus_score(hyps, [refs]).score, 2),
        "chrf++_ci95": [round(boots[24], 2), round(boots[974], 2)],
        "chrf": round(chrf.corpus_score(hyps, [refs]).score, 2),
        "bleu": round(bleu.corpus_score(hyps, [refs]).score, 2),
        "sentence_chrf++": sent,
    }
    r = res[f"{lang}:{system}"]
    print(f"{lang:10s} {system:12s} chrF++ {r['chrf++']:5.1f} ({r['chrf++_ci95'][0]:.1f}-{r['chrf++_ci95'][1]:.1f})  chrF {r['chrf']:5.1f}  BLEU {r['bleu']:5.1f}")
json.dump(res, open(out, "w"), indent=1)
