"""Text normalisation and error rates (WER/CER), dependency-free.

The normalisation matches ios/tools/language-readiness/run_mms.py so numbers are
comparable with docs/language-expansion.md: NFC, lowercase, punctuation removed,
apostrophes split.
"""
from __future__ import annotations

import re
import unicodedata
from typing import Sequence


def normalize(text: str) -> str:
    t = unicodedata.normalize("NFC", text).lower().replace("’", "'")
    t = re.sub(r"[^\w\s']", " ", t).replace("'", " ")
    return re.sub(r"\s+", " ", t).strip()


def edit_distance(a: Sequence, b: Sequence) -> int:
    if len(a) < len(b):
        a, b = b, a
    prev = list(range(len(b) + 1))
    for i, x in enumerate(a, 1):
        cur = [i]
        for j, y in enumerate(b, 1):
            cur.append(min(prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + (x != y)))
        prev = cur
    return prev[-1]


def wer(refs: Sequence[str], hyps: Sequence[str], norm: bool = True) -> float:
    """Corpus WER: total word edits / total reference words."""
    errs = words = 0
    for r, h in zip(refs, hyps, strict=True):
        if norm:
            r, h = normalize(r), normalize(h)
        rw, hw = r.split(), h.split()
        errs += edit_distance(rw, hw)
        words += len(rw)
    return errs / max(words, 1)


def cer(refs: Sequence[str], hyps: Sequence[str], norm: bool = True) -> float:
    """Corpus CER over characters, spaces included (as jiwer does)."""
    errs = chars = 0
    for r, h in zip(refs, hyps, strict=True):
        if norm:
            r, h = normalize(r), normalize(h)
        errs += edit_distance(r, h)
        chars += len(r)
    return errs / max(chars, 1)
