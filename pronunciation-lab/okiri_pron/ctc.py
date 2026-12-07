"""Pure-numpy CTC utilities: forced alignment (Viterbi) and the forward log-likelihood.

Everything here works on a (T, V) matrix of log posteriors from any CTC model (MMS-1b-all,
wav2vec2-xlsr-53-espeak-cv-ft, ZIPA ...). No model, no torch: it is unit-tested with
synthetic matrices and can be ported to Swift as is.
"""
from __future__ import annotations

from dataclasses import dataclass

import numpy as np

NEG_INF = -1e30


def log_softmax(logits: np.ndarray) -> np.ndarray:
    m = logits.max(axis=-1, keepdims=True)
    z = logits - m
    return z - np.log(np.exp(z).sum(axis=-1, keepdims=True))


def _logsumexp2(a: np.ndarray, b: np.ndarray) -> np.ndarray:
    m = np.maximum(a, b)
    m_safe = np.where(m <= NEG_INF / 2, 0.0, m)
    with np.errstate(over="ignore", invalid="ignore", divide="ignore"):
        out = m_safe + np.log(np.exp(a - m_safe) + np.exp(b - m_safe))
    return np.where(m <= NEG_INF / 2, NEG_INF, out)


def _extended(targets: list[int], blank: int) -> np.ndarray:
    ext = np.full(2 * len(targets) + 1, blank, dtype=np.int64)
    ext[1::2] = targets
    return ext


def _skip_allowed(ext: np.ndarray, blank: int) -> np.ndarray:
    """skip[s] is True when state s may be entered from s-2 (non-blank, differs from s-2)."""
    skip = np.zeros(len(ext), dtype=bool)
    if len(ext) > 2:
        skip[2:] = (ext[2:] != blank) & (ext[2:] != ext[:-2])
    return skip


def ctc_log_likelihood(log_probs: np.ndarray, targets: list[int], blank: int = 0) -> float:
    """log P(targets | X) summed over all CTC alignments (the forward algorithm)."""
    T = log_probs.shape[0]
    if len(targets) == 0:
        return float(log_probs[:, blank].sum())
    ext = _extended(targets, blank)
    S = len(ext)
    skip = _skip_allowed(ext, blank)
    alpha = np.full(S, NEG_INF)
    alpha[0] = log_probs[0, ext[0]]
    if S > 1:
        alpha[1] = log_probs[0, ext[1]]
    for t in range(1, T):
        prev1 = np.concatenate(([NEG_INF], alpha[:-1]))
        prev2 = np.concatenate(([NEG_INF, NEG_INF], alpha[:-2]))
        prev2 = np.where(skip, prev2, NEG_INF)
        a = _logsumexp2(_logsumexp2(alpha, prev1), prev2)
        alpha = a + log_probs[t, ext]
    if S == 1:
        return float(alpha[-1])
    return float(_logsumexp2(alpha[-1:], alpha[-2:-1])[0])


@dataclass
class Segment:
    """A target token's aligned span: frames [start, end) where the path sits on it."""
    index: int        # position in the target sequence
    token: int
    start: int
    end: int
    score: float      # mean log posterior of the token over its frames

    @property
    def length(self) -> int:
        return self.end - self.start


def forced_align(log_probs: np.ndarray, targets: list[int], blank: int = 0) -> tuple[list[Segment], float]:
    """Viterbi forced alignment. Returns one segment per target token and the path log-prob.

    Raises ValueError if the audio is too short for the targets (T < L + repeats).
    """
    T, _ = log_probs.shape
    L = len(targets)
    if L == 0:
        return [], float(log_probs[:, blank].sum())
    repeats = sum(1 for a, b in zip(targets, targets[1:]) if a == b)
    if T < L + repeats:
        raise ValueError(f"audio too short: {T} frames for {L} tokens")
    ext = _extended(targets, blank)
    S = len(ext)
    skip = _skip_allowed(ext, blank)
    delta = np.full(S, NEG_INF)
    delta[0] = log_probs[0, ext[0]]
    delta[1] = log_probs[0, ext[1]]
    back = np.zeros((T, S), dtype=np.int8)  # 0 stay, 1 from s-1, 2 from s-2
    for t in range(1, T):
        c0 = delta
        c1 = np.concatenate(([NEG_INF], delta[:-1]))
        c2 = np.where(skip, np.concatenate(([NEG_INF, NEG_INF], delta[:-2])), NEG_INF)
        stacked = np.stack([c0, c1, c2])
        arg = stacked.argmax(axis=0)
        back[t] = arg
        delta = stacked[arg, np.arange(S)] + log_probs[t, ext]
    end_state = S - 1 if delta[S - 1] >= delta[S - 2] else S - 2
    best = float(delta[end_state])
    states = np.empty(T, dtype=np.int64)
    s = end_state
    for t in range(T - 1, -1, -1):
        states[t] = s
        s -= int(back[t, s])
    segs: list[Segment] = []
    for i, tok in enumerate(targets):
        frames = np.nonzero(states == 2 * i + 1)[0]
        start, end = int(frames[0]), int(frames[-1]) + 1
        segs.append(Segment(i, tok, start, end, float(log_probs[start:end, tok].mean())))
    return segs, best


def ctc_window_log_likelihood(log_probs: np.ndarray, targets: list[int], blank: int = 0) -> float:
    """Forward log-likelihood on a frame window cut from a longer utterance.

    Same as ctc_log_likelihood; kept as a named entry point so the windowing policy lives in gop.py.
    """
    return ctc_log_likelihood(log_probs, targets, blank)


def ctc_log_likelihood_batch(log_probs: np.ndarray, targets: np.ndarray, blank: int = 0) -> np.ndarray:
    """Forward log-likelihoods for H target sequences of equal length L. targets: (H, L)."""
    targets = np.asarray(targets, dtype=np.int64)
    H, L = targets.shape
    T = log_probs.shape[0]
    if L == 0:
        return np.full(H, float(log_probs[:, blank].sum()))
    S = 2 * L + 1
    ext = np.full((H, S), blank, dtype=np.int64)
    ext[:, 1::2] = targets
    skip = np.zeros((H, S), dtype=bool)
    skip[:, 2:] = (ext[:, 2:] != blank) & (ext[:, 2:] != ext[:, :-2])
    em = log_probs[:, ext]  # (T, H, S)
    alpha = np.full((H, S), NEG_INF)
    alpha[:, 0] = em[0, :, 0]
    alpha[:, 1] = em[0, :, 1]
    pad1 = np.full((H, 1), NEG_INF)
    pad2 = np.full((H, 2), NEG_INF)
    for t in range(1, T):
        prev1 = np.concatenate((pad1, alpha[:, :-1]), axis=1)
        prev2 = np.where(skip, np.concatenate((pad2, alpha[:, :-2]), axis=1), NEG_INF)
        alpha = _logsumexp2(_logsumexp2(alpha, prev1), prev2) + em[t]
    return _logsumexp2(alpha[:, -1], alpha[:, -2])
