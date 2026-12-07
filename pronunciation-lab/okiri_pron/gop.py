"""Goodness of pronunciation (GOP) from CTC posteriors.

Three measures per expected token, all computed from one (T, V) log-posterior matrix:

* ``post``  GOP-AvgPost: mean log posterior of the expected token over its forced-aligned frames.
* ``lpr``   log posterior ratio: the same, minus the best competing non-blank token per frame
            (Witt & Young's GOP adapted to frame posteriors).
* ``sf``    alignment-light, CTC-native GOP in the spirit of Cao et al. (2025, segmentation-free
            GOP) and Parikh et al. (2025, restricted substitution sets): the posterior of the
            expected token sequence against the same sequence with this one token *substituted*
            by each competitor, or *deleted*, using the full CTC forward sum over a local window,
            not a single Viterbi path. This is the primary score; it is a log probability in
            (-inf, 0], 0 meaning "nothing else explains the audio better".

The window is the target token plus ``context`` tokens either side, cut at the aligned
boundaries of the tokens just outside it, so every hypothesis is scored on the same frames.
"""
from __future__ import annotations

import unicodedata
from dataclasses import dataclass, field

import numpy as np

from .ctc import Segment, ctc_log_likelihood, ctc_log_likelihood_batch, forced_align
from .languages import Language
from .text import Prepared, base_and_marks


@dataclass
class TokenScore:
    index: int
    char: str
    word: int
    unit: int
    start: int
    end: int
    post: float
    lpr: float
    sf: float                 # log P(expected | competitors), primary score
    margin: float             # LL(expected) - LL(best competitor)
    heard_as: str | None      # best competitor ("" = deletion) when it beats the expected token


@dataclass
class WordScore:
    index: int
    word: str
    start: int
    end: int
    sf_min: float
    sf_mean: float
    lpr_mean: float
    weakest: int | None       # token index of the weakest sound


@dataclass
class GopResult:
    tokens: list[TokenScore]
    words: list[WordScore]
    path_logprob: float
    frames: int
    segments: list[Segment] = field(repr=False, default_factory=list)

    @property
    def utterance_sf(self) -> float:
        vals = [w.sf_mean for w in self.words]
        return float(np.mean(vals)) if vals else float("nan")


def competitor_ids(tok_char: str, vocab: dict[str, int], lang: Language,
                   exclude: set[int]) -> list[int]:
    """Restricted competitor set for one expected character.

    * tone variants: every vocab letter with the same base letter and vowel quality (á → a, à, â);
    * a bare combining tone mark competes with the other tone marks (and with deletion, done by
      the caller);
    * letters from the same confusion class in the language config (vowels with vowels, p/b ...).
    """
    out: set[str] = set()
    base, marks = base_and_marks(tok_char)
    if base in lang.tone_marks or (not base.isalpha() and unicodedata.combining(base)):
        out.update(m for m in lang.tone_marks if m in vocab)
    else:
        quality = "".join(m for m in marks if m not in lang.tone_marks)
        for v in vocab:
            if len(v) != 1:
                continue
            vb, vm = base_and_marks(v)
            vq = "".join(m for m in vm if m not in lang.tone_marks)
            if vb == base and vq == quality:
                out.add(v)
        plain = unicodedata.normalize("NFC", base + quality)
        for cls in lang.confusions:
            if plain in cls:
                out.update(c for c in cls if c in vocab)
    ids = {vocab[c] for c in out if c != tok_char}
    return sorted(ids - exclude)


def _window(segs: list[Segment], i: int, context: int, T: int) -> tuple[int, int, int, int]:
    lo, hi = max(0, i - context), min(len(segs) - 1, i + context)
    f0 = segs[lo - 1].end if lo > 0 else 0
    f1 = segs[hi + 1].start if hi + 1 < len(segs) else T
    return lo, hi, f0, f1


def score(log_probs: np.ndarray, prep: Prepared, vocab: dict[str, int], lang: Language,
          blank: int = 0, delimiter: str = "|", context: int = 2, top_k: int = 3) -> GopResult:
    ids = prep.ids
    segs, path_lp = forced_align(log_probs, ids, blank)
    T = log_probs.shape[0]
    delim_id = vocab.get(delimiter, -1)
    exclude = {blank, delim_id}
    # everything that is not a letter or a tone mark (digits, punctuation) never competes
    for ch, i in vocab.items():
        if len(ch) != 1 or not (ch.isalpha() or unicodedata.combining(ch)):
            exclude.add(i)
    mask = np.ones(log_probs.shape[1], dtype=bool)
    mask[blank] = False
    if delim_id >= 0:
        mask[delim_id] = False
    toks: list[TokenScore] = []
    for i, (tk, sg) in enumerate(zip(prep.tokens, segs)):
        if tk.word < 0:
            continue
        frames = log_probs[sg.start:sg.end]
        post = float(frames[:, tk.id].mean())
        others = np.where(mask, frames, -np.inf)
        others[:, tk.id] = -np.inf
        lpr = float((frames[:, tk.id] - others.max(axis=1)).mean())
        lo, hi, f0, f1 = _window(segs, i, context, T)
        win = log_probs[f0:f1]
        ctx = ids[lo:hi + 1]
        pos = i - lo
        comps = competitor_ids(tk.char, vocab, lang, exclude)
        # add top-k tokens by mean posterior inside the window (data-driven competitors)
        mean_post = np.where(mask, win, -np.inf).mean(axis=0) if len(win) else np.zeros(log_probs.shape[1])
        for c in np.argsort(-mean_post):
            if len(comps) >= len(set(comps)) + top_k:
                break
            c = int(c)
            if c not in exclude and c != tk.id and c not in comps:
                comps.append(c)
        hyps = np.array([ctx] + [ctx[:pos] + [c] + ctx[pos + 1:] for c in comps], dtype=np.int64)
        lls = list(ctc_log_likelihood_batch(win, hyps, blank))
        names = [None] + [_inv(vocab, c) for c in comps]
        deleted = ctx[:pos] + ctx[pos + 1:]
        lls.append(ctc_log_likelihood(win, deleted, blank) if len(deleted) else float(win[:, blank].sum()))
        names.append("")
        lls = np.array(lls)
        lse = np.logaddexp.reduce(lls)
        sf = float(lls[0] - lse)
        best = int(np.argmax(lls[1:])) + 1
        margin = float(lls[0] - lls[best])
        toks.append(TokenScore(i, tk.char, tk.word, tk.unit, sg.start, sg.end, post, lpr, sf, margin,
                               names[best] if margin < 0 else None))
    words: list[WordScore] = []
    for wi, w in enumerate(prep.words):
        ts = [t for t in toks if t.word == wi]
        if not ts:
            continue
        weakest = min(ts, key=lambda t: t.sf)
        words.append(WordScore(wi, w, min(t.start for t in ts), max(t.end for t in ts),
                               weakest.sf, float(np.mean([t.sf for t in ts])),
                               float(np.mean([t.lpr for t in ts])), weakest.index))
    return GopResult(toks, words, path_lp, T, segs)


_INV_CACHE: dict[int, dict[int, str]] = {}


def _inv(vocab: dict[str, int], i: int) -> str:
    key = id(vocab)
    if key not in _INV_CACHE:
        _INV_CACHE[key] = {v: k for k, v in vocab.items()}
    return _INV_CACHE[key][i]
