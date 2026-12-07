"""Text-side language evidence for code-switch detection.

Measured on the smoke run: MMS's CTC confidences do not separate languages.
Lingala's spelling is close to phonemic, so the Lingala adapter transcribes
French speech phonetically ("je ne sai pas komen dire") at 0.9+ confidence,
and the French adapter does the same on Lingala. What does separate them is
whether each pass's *text* looks like its language: the native pass gives real
French words on French speech and nonsense spellings on Lingala speech, and
vice versa.

`CharNgramLm` is a small character n-gram model per language (add-k
smoothing, word-boundary markers) built from a word-frequency list, plus the
list itself as a lexicon. `TextLid.score(words, lang)` returns the mean
log-probability per character, with a bonus for in-lexicon words. Files:
`<lexicon_dir>/<lang>.txt`, lines "word<TAB>count" (or just "word"), as written
by scripts/build_lexicon.py.
"""
from __future__ import annotations

import math
from collections import Counter, defaultdict
from pathlib import Path
from typing import Iterable, Mapping, Sequence

from .text import normalize


class CharNgramLm:
    def __init__(self, counts: Mapping[str, int], n: int = 3, k: float = 0.1):
        self.n = n
        self.k = k
        self.lexicon = {w for w in counts}
        self.ctx: dict[str, Counter] = defaultdict(Counter)
        chars = set()
        for w, c in counts.items():
            s = "^" * (n - 1) + w + "$"
            chars.update(s)
            for i in range(n - 1, len(s)):
                self.ctx[s[i - n + 1:i]][s[i]] += c
        self.V = max(len(chars), 1) + 1  # +1 for unseen characters
        self.totals = {h: sum(c.values()) for h, c in self.ctx.items()}

    def word_logprob(self, word: str) -> tuple[float, int]:
        """Total natural-log probability of the word and its character count."""
        s = "^" * (self.n - 1) + word + "$"
        lp = 0.0
        for i in range(self.n - 1, len(s)):
            h, ch = s[i - self.n + 1:i], s[i]
            num = self.ctx.get(h, {}).get(ch, 0) + self.k
            den = self.totals.get(h, 0) + self.k * self.V
            lp += math.log(num / den)
        return lp, len(s) - self.n + 1

    @classmethod
    def from_file(cls, path: str | Path, n: int = 3) -> "CharNgramLm":
        counts: Counter = Counter()
        for line in Path(path).read_text(encoding="utf-8").splitlines():
            parts = line.strip().split("\t")
            if not parts or not parts[0]:
                continue
            w = normalize(parts[0])
            c = int(parts[1]) if len(parts) > 1 and parts[1].isdigit() else 1
            for tok in w.split():
                counts[tok] += c
        return cls(counts, n=n)


class TextLid:
    def __init__(self, models: Mapping[str, CharNgramLm], lexicon_bonus: float = 0.5):
        self.models = dict(models)
        self.lexicon_bonus = lexicon_bonus

    @classmethod
    def from_dir(cls, lexicon_dir: str, langs: Iterable[str], lexicon_bonus: float = 0.5) -> "TextLid | None":
        if not lexicon_dir:
            return None
        models = {}
        for lang in langs:
            p = Path(lexicon_dir) / f"{lang}.txt"
            if p.exists():
                models[lang] = CharNgramLm.from_file(p)
        return cls(models, lexicon_bonus) if models else None

    def has(self, lang: str) -> bool:
        return lang in self.models

    def score(self, words: Sequence[str], lang: str) -> float:
        """Mean log-probability per character (higher = more like `lang`)."""
        m = self.models[lang]
        lp, n = 0.0, 0
        for w in words:
            for tok in normalize(w).split():
                wl, wn = m.word_logprob(tok)
                if tok in m.lexicon:
                    wl += self.lexicon_bonus * wn
                lp += wl
                n += wn
        return lp / n if n else 0.0
