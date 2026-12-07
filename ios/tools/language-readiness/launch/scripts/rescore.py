"""Rescore a result file: plain, diacritic-folded, and split by Bible-like sentences.
Usage: python -I rescore.py scripts_dir result.json"""
import sys; sys.path.insert(0, sys.argv[1])
import json, unicodedata, jiwer
from items import norm
d = json.load(open(sys.argv[2]))
fold = lambda t: "".join(c for c in unicodedata.normalize("NFD", t) if unicodedata.category(c) != "Mn")
bib = ("Bondye", "Seyè", "Izrayèl", "Jezi", "Jakòb", "pwofèt")
R = [norm(r["ref"]) for r in d["rows"]]; H = [norm(r["hyp"]) or "<empty>" for r in d["rows"]]
print("plain WER %.3f CER %.3f" % (jiwer.wer(R, H), jiwer.cer(R, H)))
print("folded WER %.3f CER %.3f" % (jiwer.wer([fold(x) for x in R], [fold(x) for x in H]), jiwer.cer([fold(x) for x in R], [fold(x) for x in H])))
b = [i for i, r in enumerate(d["rows"]) if any(w in r["ref"] for w in bib)]
nb = [i for i in range(len(R)) if i not in b]
if b and d["lang"] == "ht":
    print("bible n=%d WER %.3f; non-bible n=%d WER %.3f" % (len(b), jiwer.wer([R[i] for i in b], [H[i] for i in b]), len(nb), jiwer.wer([R[i] for i in nb], [H[i] for i in nb])))
