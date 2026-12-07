"""Build a per-language word-frequency list for code-switch text evidence.

Input: FLEURS-style TSV files (column 3 = raw transcript) or plain text files
(one sentence per line). Output: <out_dir>/<lang>.txt, "word<TAB>count",
most frequent first.

  python -I scripts/build_lexicon.py --lang ln --out data/lexicons DL/ln_cd.train.tsv
  python -I scripts/build_lexicon.py --lang fr --out data/lexicons DL/fr_fr.train.tsv

Use training-split text only, never the test split you evaluate on. Okiri's
own corrected captions (store export) are the better long-term source.
"""
from __future__ import annotations

import argparse
import csv
import sys
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from okiri_speech.text import normalize  # noqa: E402


def sentences(path: Path):
    with open(path, encoding="utf-8") as fh:
        if path.suffix == ".tsv":
            for row in csv.reader(fh, delimiter="\t", quoting=csv.QUOTE_NONE):
                if len(row) >= 3:
                    yield row[2]
        else:
            yield from fh


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--lang", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--min-count", type=int, default=1)
    ap.add_argument("inputs", nargs="+")
    a = ap.parse_args()
    counts: Counter = Counter()
    for p in a.inputs:
        for s in sentences(Path(p)):
            counts.update(t for t in normalize(s).split() if not t.isdigit())
    out = Path(a.out) / f"{a.lang}.txt"
    out.parent.mkdir(parents=True, exist_ok=True)
    with open(out, "w", encoding="utf-8") as fh:
        for w, c in counts.most_common():
            if c >= a.min_count:
                fh.write(f"{w}\t{c}\n")
    print(f"{out}: {sum(1 for c in counts.values() if c >= a.min_count)} words")


if __name__ == "__main__":
    main()
