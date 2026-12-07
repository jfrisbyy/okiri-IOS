"""Pitch, tone and rhythm measures. Pure numpy; F0 extraction itself lives in acoustic.py.

Conventions: pitch is in semitones (NaN when unvoiced) on a fixed hop (default 10 ms). Times
from CTC alignment are in model frames (20 ms for MMS) and converted with `frame_sec`.
"""
from __future__ import annotations

from dataclasses import dataclass

import numpy as np

from .languages import Language
from .text import Prepared, Syllable, syllabify


# ---------------------------------------------------------------- contour helpers

def speaker_normalize(st: np.ndarray) -> np.ndarray:
    """Subtract the speaker's median voiced pitch: contours become comparable across voices."""
    v = st[~np.isnan(st)]
    return st - (np.median(v) if len(v) else 0.0)


def remove_octave_jumps(st: np.ndarray, max_dev: float = 9.0) -> np.ndarray:
    """Drop pitch points more than max_dev semitones from the speaker median (octave errors
    of the tracker are ±12 st; real speech rarely strays 9 st from its median)."""
    out = st.copy()
    v = ~np.isnan(out)
    if v.sum():
        med = np.median(out[v])
        out[v & (np.abs(out - med) > max_dev)] = np.nan
    return out


def interpolate_unvoiced(st: np.ndarray) -> np.ndarray:
    out = st.copy()
    idx = np.arange(len(st))
    ok = ~np.isnan(st)
    if ok.sum() == 0:
        return np.zeros_like(st)
    out[~ok] = np.interp(idx[~ok], idx[ok], st[ok])
    return out


def dtw_path(a: np.ndarray, b: np.ndarray) -> tuple[list[tuple[int, int]], float]:
    """Plain DTW with Euclidean frame distance. a: (N, D), b: (M, D). Returns path and mean cost.

    Vectorised over anti-diagonals (every cell on diagonal i+j depends only on earlier diagonals).
    """
    a = a.reshape(len(a), -1)
    b = b.reshape(len(b), -1)
    d = np.sqrt(((a[:, None, :] - b[None, :, :]) ** 2).sum(-1))
    N, M = d.shape
    acc = np.full((N + 1, M + 1), np.inf)
    acc[0, 0] = 0.0
    for s in range(2, N + M + 1):
        i = np.arange(max(1, s - M), min(N, s - 1) + 1)
        j = s - i
        best = np.minimum(np.minimum(acc[i - 1, j], acc[i, j - 1]), acc[i - 1, j - 1])
        acc[i, j] = d[i - 1, j - 1] + best
    i, j = N, M
    path = [(N - 1, M - 1)]
    while i > 1 or j > 1:
        steps = [(acc[i - 1, j - 1], i - 1, j - 1), (acc[i - 1, j], i - 1, j), (acc[i, j - 1], i, j - 1)]
        _, i, j = min(steps, key=lambda s: s[0])
        path.append((max(i - 1, 0), max(j - 1, 0)))
    path.reverse()
    return path, float(acc[N, M] / len(path))


def contour_similarity_dtw(learner_st: np.ndarray, ref_st: np.ndarray,
                           learner_feat: np.ndarray, ref_feat: np.ndarray) -> dict:
    """Compare pitch along a DTW path computed on *phonetic* features (e.g. CTC posteriors),
    not on pitch itself, so a flat contour cannot be warped into a good match.

    learner_feat/ref_feat must be on the same hop as the pitch tracks (resample beforehand).
    """
    path, cost = dtw_path(learner_feat, ref_feat)
    l = speaker_normalize(learner_st)
    r = speaker_normalize(ref_st)
    pairs = np.array([(l[i], r[j]) for i, j in path if not (np.isnan(l[i]) or np.isnan(r[j]))])
    if len(pairs) < 5:
        return {"corr": float("nan"), "rmse": float("nan"), "range_ratio": float("nan"),
                "n": len(pairs), "dtw_cost": cost}
    corr = float(np.corrcoef(pairs[:, 0], pairs[:, 1])[0, 1]) if pairs[:, 0].std() > 1e-6 else 0.0
    rmse = float(np.sqrt(((pairs[:, 0] - pairs[:, 1]) ** 2).mean()))
    rr = float(pairs[:, 0].std() / max(pairs[:, 1].std(), 1e-6))
    return {"corr": corr, "rmse": rmse, "range_ratio": rr, "n": len(pairs), "dtw_cost": cost}


# ---------------------------------------------------------------- syllables from alignment

@dataclass
class SyllableTiming:
    word: int
    text: str
    tone: str | None
    start: float      # seconds, onset of the syllable's first letter
    end: float        # seconds, onset of the next syllable (or end of last letter)
    nucleus_start: float
    nucleus_end: float


def syllable_timings(prep: Prepared, token_spans: list[tuple[int, int]], lang: Language,
                     frame_sec: float = 0.02) -> list[SyllableTiming]:
    """token_spans: (start_frame, end_frame) per prepared token, from forced alignment."""
    by_unit: dict[tuple[int, int], list[int]] = {}
    for k, t in enumerate(prep.tokens):
        if t.word >= 0:
            by_unit.setdefault((t.word, t.unit), []).append(k)
    out: list[SyllableTiming] = []
    for wi, us in enumerate(prep.word_units):
        for s in syllabify(us, lang, wi):
            toks = [k for u in s.units for k in by_unit.get((wi, u), [])]
            nuc = by_unit.get((wi, s.nucleus), [])
            if not toks or not nuc:
                continue
            st = min(token_spans[k][0] for k in toks)
            en = max(token_spans[k][1] for k in toks)
            ns = min(token_spans[k][0] for k in nuc)
            ne = max(token_spans[k][1] for k in nuc)
            out.append(SyllableTiming(wi, s.text(us), s.tone, st * frame_sec, en * frame_sec,
                                      ns * frame_sec, ne * frame_sec))
    # onset-to-onset durations are more robust than CTC token widths (CTC posteriors are peaky)
    for a, b in zip(out, out[1:]):
        if b.word == a.word or b.start - a.end < 0.25:   # no long pause in between
            a.end = max(a.end, b.start)
    return out


def syllable_pitch(st: np.ndarray, sylls: list[SyllableTiming], hop_sec: float = 0.01,
                   pad_sec: float = 0.03) -> np.ndarray:
    """Median speaker-normalised pitch around each syllable's nucleus (NaN if unvoiced).

    The nucleus window is widened by pad_sec and extended to the syllable's onset-to-onset
    span's second half, because CTC places a vowel's spike early and briefly.
    """
    norm = speaker_normalize(remove_octave_jumps(st))
    out = np.full(len(sylls), np.nan)
    for k, s in enumerate(sylls):
        a = min(s.nucleus_start, (s.start + s.end) / 2) - pad_sec
        b = max(s.nucleus_end, s.end) + pad_sec * 0
        i0, i1 = max(0, int(a / hop_sec)), min(len(norm), int(np.ceil(b / hop_sec)))
        seg = norm[i0:i1]
        seg = seg[~np.isnan(seg)]
        if len(seg) >= 2:
            out[k] = float(np.median(seg))
    return out


# ---------------------------------------------------------------- tone targets

@dataclass
class ToneCheck:
    pairs: int            # adjacent syllable pairs with a level difference and pitch on both
    agree: int            # pairs whose pitch moved in the expected direction
    score: float          # soft agreement in [0, 1]
    per_syllable: list[float | None]   # per-syllable soft agreement (mean of its pairs)


def tone_target_check(pitch: np.ndarray, tones: list[str | None], levels: dict[str, float],
                      scale_st: float = 1.0) -> ToneCheck:
    """Reference-free tone check for level-tone languages (Yoruba H/M/L, Lingala H/L ...).

    For each adjacent pair of syllables whose written tones differ in level, the pitch should
    move in that direction. Absolute heights are not compared: downdrift and downstep lower
    later high tones, so only local direction is a fair test.
    The soft score uses a logistic on the signed pitch step (in units of scale_st semitones).
    """
    n = len(tones)
    agree = 0
    used = 0
    soft_total = 0.0
    per: list[list[float]] = [[] for _ in range(n)]
    for k in range(n - 1):
        t1, t2 = tones[k], tones[k + 1]
        if t1 not in levels or t2 not in levels:
            continue
        d_lvl = levels[t2] - levels[t1]
        if d_lvl == 0 or np.isnan(pitch[k]) or np.isnan(pitch[k + 1]):
            continue
        step = (pitch[k + 1] - pitch[k]) * np.sign(d_lvl)
        soft = float(1 / (1 + np.exp(-step / scale_st)))
        used += 1
        agree += int(step > 0)
        soft_total += soft
        per[k].append(soft)
        per[k + 1].append(soft)
    return ToneCheck(used, agree, soft_total / used if used else float("nan"),
                     [float(np.mean(p)) if p else None for p in per])


def syllable_contour_similarity(learner: np.ndarray, ref: np.ndarray) -> dict:
    """Text-anchored comparison: per-syllable pitch of learner vs reference (same text)."""
    ok = ~(np.isnan(learner) | np.isnan(ref))
    if ok.sum() < 3:
        return {"corr": float("nan"), "rmse": float("nan"), "range_ratio": float("nan"), "n": int(ok.sum())}
    l, r = learner[ok] - learner[ok].mean(), ref[ok] - ref[ok].mean()
    corr = float(np.corrcoef(l, r)[0, 1]) if l.std() > 1e-6 and r.std() > 1e-6 else 0.0
    return {"corr": corr, "rmse": float(np.sqrt(((l - r) ** 2).mean())),
            "range_ratio": float(l.std() / max(r.std(), 1e-6)), "n": int(ok.sum())}


# ---------------------------------------------------------------- rhythm

def npvi(durations: np.ndarray) -> float:
    """Normalised pairwise variability index (Grabe & Low 2002), 0 = perfectly even."""
    d = np.asarray(durations, dtype=float)
    d = d[d > 0]
    if len(d) < 2:
        return float("nan")
    return float(100 * np.mean(np.abs(np.diff(d)) / ((d[1:] + d[:-1]) / 2)))


def rhythm_similarity(learner_dur: np.ndarray, ref_dur: np.ndarray) -> dict:
    """Compare syllable duration patterns, after removing overall speaking rate."""
    l = np.log(np.maximum(np.asarray(learner_dur, float), 1e-3))
    r = np.log(np.maximum(np.asarray(ref_dur, float), 1e-3))
    l, r = l - l.mean(), r - r.mean()
    corr = float(np.corrcoef(l, r)[0, 1]) if len(l) > 2 and l.std() > 1e-6 and r.std() > 1e-6 else float("nan")
    return {"corr": corr, "rmse_log": float(np.sqrt(((l - r) ** 2).mean())) if len(l) else float("nan"),
            "npvi_learner": npvi(np.exp(l)), "npvi_ref": npvi(np.exp(r)),
            "rate_ratio": float("nan")}
