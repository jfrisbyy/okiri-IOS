"""CTC post-processing: word timestamps, confidences and forced alignment.

Everything here is numpy on a [frames, vocab] log-probability matrix, so it is
model-independent and unit-testable without torch.

- `greedy_words`: best-path decode that keeps each token's frame run, giving
  word start/end times and a confidence per word.
- `forced_align`: Viterbi alignment of a *known* token sequence to the frames
  (standard CTC trellis). Used to time corrected text and to align captions
  people supply, and by the fine-tuning data checks.
- `align_words`: forced alignment of a whitespace-separated text, returned as
  `Word`s with timing "aligned" (or "interpolated" for words with no alignable
  characters).
"""
from __future__ import annotations

from dataclasses import dataclass
from typing import Callable, Mapping, Sequence

import numpy as np

from .types import Word

NEG_INF = -1e30


def log_softmax(logits: np.ndarray) -> np.ndarray:
    x = logits.astype(np.float64)
    x = x - x.max(axis=-1, keepdims=True)
    return (x - np.log(np.exp(x).sum(axis=-1, keepdims=True))).astype(np.float32)


@dataclass
class TokenSpan:
    token: int
    start_frame: int      # inclusive
    end_frame: int        # exclusive
    prob: float           # mean frame probability of this token over its run


def greedy_token_spans(log_probs: np.ndarray, blank: int) -> list[TokenSpan]:
    """Collapse the best path into tokens, keeping each token's frame run."""
    if log_probs.ndim != 2:
        raise ValueError("log_probs must be [frames, vocab]")
    best = log_probs.argmax(axis=-1)
    spans: list[TokenSpan] = []
    t, T = 0, len(best)
    while t < T:
        tok = int(best[t])
        u = t
        while u < T and best[u] == tok:
            u += 1
        if tok != blank:
            p = float(np.exp(log_probs[t:u, tok]).mean())
            spans.append(TokenSpan(tok, t, u, p))
        t = u
    return spans


def spans_to_words(spans: Sequence[TokenSpan], id_to_token: Mapping[int, str],
                   delimiter: str, frame_s: float, offset_s: float = 0.0,
                   lang: str = "", low_confidence: float = 0.0,
                   skip_tokens: Sequence[str] = ()) -> list[Word]:
    """Group token spans into words at the word-delimiter token."""
    words: list[Word] = []
    cur: list[TokenSpan] = []
    skip = set(skip_tokens)

    def flush():
        if not cur:
            return
        text = "".join(id_to_token[s.token] for s in cur)
        conf = float(np.mean([s.prob for s in cur]))
        words.append(Word(
            text=text,
            start=offset_s + cur[0].start_frame * frame_s,
            end=offset_s + cur[-1].end_frame * frame_s,
            confidence=conf, lang=lang, timing="acoustic",
            low_confidence=conf < low_confidence,
        ))
        cur.clear()

    for s in spans:
        tok = id_to_token.get(s.token, "")
        if tok == delimiter or tok == " ":
            flush()
        elif tok in skip or tok == "":
            continue
        else:
            cur.append(s)
    flush()
    return words


def greedy_words(log_probs: np.ndarray, id_to_token: Mapping[int, str], blank: int,
                 delimiter: str = "|", frame_s: float = 0.02, offset_s: float = 0.0,
                 lang: str = "", low_confidence: float = 0.0,
                 skip_tokens: Sequence[str] = ()) -> list[Word]:
    spans = greedy_token_spans(log_probs, blank)
    return spans_to_words(spans, id_to_token, delimiter, frame_s, offset_s, lang,
                          low_confidence, skip_tokens)


def forced_align(log_probs: np.ndarray, targets: Sequence[int], blank: int) -> list[TokenSpan]:
    """Viterbi CTC alignment. Returns one TokenSpan per target token, in order.

    Raises ValueError when the targets cannot fit in the frames (each token
    needs a frame, plus a blank between repeated tokens).
    """
    T, _ = log_probs.shape
    L = len(targets)
    if L == 0:
        return []
    repeats = sum(1 for a, b in zip(targets, targets[1:]) if a == b)
    if L + repeats > T:
        raise ValueError(f"cannot align {L} tokens to {T} frames")
    # Extended label sequence: blank, t1, blank, t2, ..., tL, blank
    ext = np.full(2 * L + 1, blank, dtype=np.int64)
    ext[1::2] = np.asarray(targets, dtype=np.int64)
    S = len(ext)
    # allowed skip from s-2 to s: s is a label and differs from ext[s-2]
    skip = np.zeros(S, dtype=bool)
    skip[3::2] = ext[3::2] != ext[1:-2:2]

    lp = log_probs[:, ext].astype(np.float64)  # [T, S]
    score = np.full(S, NEG_INF)
    score[0] = lp[0, 0]
    score[1] = lp[0, 1]
    back = np.zeros((T, S), dtype=np.int8)  # 0 stay, 1 from s-1, 2 from s-2
    for t in range(1, T):
        stay = score
        prev1 = np.concatenate(([NEG_INF], score[:-1]))
        prev2 = np.concatenate(([NEG_INF, NEG_INF], score[:-2]))
        prev2 = np.where(skip, prev2, NEG_INF)
        stacked = np.stack([stay, prev1, prev2])
        choice = stacked.argmax(axis=0)
        score = stacked[choice, np.arange(S)] + lp[t]
        back[t] = choice
    # end in last label or final blank
    s = S - 1 if score[S - 1] >= score[S - 2] else S - 2
    if score[s] <= NEG_INF / 2:
        raise ValueError("no valid alignment")
    path = np.empty(T, dtype=np.int64)
    for t in range(T - 1, -1, -1):
        path[t] = s
        s -= int(back[t, s])
    # collect frames per target token (odd states)
    out: list[TokenSpan] = []
    for k in range(L):
        state = 2 * k + 1
        frames = np.nonzero(path == state)[0]
        if len(frames) == 0:  # cannot happen for a valid path, guard anyway
            raise ValueError("token without frames")
        p = float(np.exp(log_probs[frames, targets[k]]).mean())
        out.append(TokenSpan(int(targets[k]), int(frames[0]), int(frames[-1]) + 1, p))
    return out


def align_words(log_probs: np.ndarray, text: str, encode_char: Callable[[str], int | None],
                blank: int, delimiter_id: int | None, frame_s: float = 0.02,
                offset_s: float = 0.0, lang: str = "", source: str = "heard",
                low_confidence: float = 0.0) -> list[Word]:
    """Force-align `text` (split on whitespace) and return timed words.

    `encode_char` maps one character to a vocabulary id, or None when the
    character is not in the vocabulary (it is then skipped for alignment).
    Words whose characters are all unknown get interpolated times and no
    confidence.
    """
    words_txt = text.split()
    targets: list[int] = []
    owner: list[int] = []  # which word each target belongs to (-1 for delimiter)
    for wi, w in enumerate(words_txt):
        ids = [encode_char(ch) for ch in w]
        ids = [i for i in ids if i is not None]
        if ids and targets and delimiter_id is not None:
            targets.append(delimiter_id)
            owner.append(-1)
        for i in ids:
            targets.append(i)
            owner.append(wi)
    spans = forced_align(log_probs, targets, blank) if targets else []
    per_word: dict[int, list[TokenSpan]] = {}
    for sp, o in zip(spans, owner):
        if o >= 0:
            per_word.setdefault(o, []).append(sp)
    out: list[Word] = []
    for wi, w in enumerate(words_txt):
        sps = per_word.get(wi)
        if sps:
            conf = float(np.mean([s.prob for s in sps]))
            out.append(Word(w, offset_s + sps[0].start_frame * frame_s,
                            offset_s + sps[-1].end_frame * frame_s, conf, lang,
                            source=source, timing="aligned",  # type: ignore[arg-type]
                            low_confidence=conf < low_confidence))
        else:
            out.append(Word(w, 0.0, 0.0, None, lang, source=source,  # type: ignore[arg-type]
                            timing="interpolated"))
    total_end = offset_s + log_probs.shape[0] * frame_s
    interpolate_missing(out, offset_s, total_end)
    return out


def interpolate_missing(words: list[Word], lo: float, hi: float) -> None:
    """Give words with timing 'interpolated' a time between their neighbours."""
    n = len(words)
    i = 0
    while i < n:
        if words[i].timing != "interpolated":
            i += 1
            continue
        j = i
        while j < n and words[j].timing == "interpolated":
            j += 1
        left = words[i - 1].end if i > 0 else lo
        right = words[j].start if j < n else hi
        right = max(right, left)
        step = (right - left) / (j - i)
        for k in range(i, j):
            words[k].start = left + (k - i) * step
            words[k].end = left + (k - i + 1) * step
        i = j
