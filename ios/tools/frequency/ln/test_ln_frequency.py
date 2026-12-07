#!/usr/bin/env python3 -I
"""Small checks for the Lingala frequency scripts (synthetic data only).
Run: python3 -I ios/tools/frequency/ln/test_ln_frequency.py"""
import collections
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lntext  # noqa: E402
import build_ln_frequency as B  # noqa: E402

# tokenising: case, tones, open vowels, apostrophes, hyphens, digits
toks, st = lntext.tokenise("Nazóndima Té. L'école, bana-basi 500 Mɔ́kɔlɔ!")
norm = [n for _, n in toks]
assert norm == ["nazondima", "te", "ecole", "bana", "basi", "mokolo"], norm
assert st["digits"] == 1 and st["elided"] == 1 and st["hyphen_split"] == 1, st
assert lntext.strip_tones("mɛlɔ́") == "melo"

# phonotactics
assert lntext.lingala_like("nzete") and lntext.lingala_like("mbwa") and lntext.lingala_like("soda")
assert not lntext.lingala_like("couleur") and not lntext.lingala_like("camion") and not lntext.lingala_like("place")

# stemming: verb accepted only with infinitive evidence; noun pair only when both attested
utts = [["ko", "mona"]] * 5 + [["namoni"], ["tomoni"], ["komona"], ["bato"], ["moto"], ["moto"]]
counts = collections.Counter(w for u in utts for w in u)
counts.update({"bato": 5, "moto": 6, "namoni": 5, "tomoni": 5})
s = B.Stemmer(utts, counts)
assert s.stem("namoni")[0] == "mona" and s.stem("tomoni")[0] == "mona" and s.stem("komona")[0] == "mona"
assert s.stem("eza")[0] == "zala" and s.stem("tozali")[0] == "zala"      # seed verb zala, contraction
assert s.stem("bato")[0] == "moto"
assert s.stem("kati")[0] == "kati"                                       # blocked from verb analysis
assert s.stem("xyzabc")[0] == "xyzabc"
print("ok")
