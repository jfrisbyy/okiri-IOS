"""Cutting long audio into recognition windows, and words into caption segments.

Both are pure functions over numpy arrays and Word lists.
"""
from __future__ import annotations

from typing import Sequence

import numpy as np

from .config import SegmentingConfig
from .types import Segment, Word


def frame_rms(audio: np.ndarray, sr: int, frame_ms: int) -> np.ndarray:
    hop = max(1, int(sr * frame_ms / 1000))
    n = len(audio) // hop
    if n == 0:
        return np.zeros(0, dtype=np.float32)
    frames = audio[: n * hop].reshape(n, hop).astype(np.float64)
    return np.sqrt((frames ** 2).mean(axis=1)).astype(np.float32)


def silent_runs(audio: np.ndarray, sr: int, cfg: SegmentingConfig) -> list[tuple[float, float]]:
    """Return (start_s, end_s) for every silence at least `min_silence_ms` long."""
    rms = frame_rms(audio, sr, cfg.silence_frame_ms)
    if len(rms) == 0:
        return []
    ref = float(np.percentile(rms, 95))
    if ref <= 0:
        return [(0.0, len(audio) / sr)]
    silent = rms < cfg.silence_rel_threshold * ref
    fs = cfg.silence_frame_ms / 1000
    min_frames = max(1, int(round(cfg.min_silence_ms / cfg.silence_frame_ms)))
    runs = []
    i, n = 0, len(silent)
    while i < n:
        if not silent[i]:
            i += 1
            continue
        j = i
        while j < n and silent[j]:
            j += 1
        if j - i >= min_frames:
            runs.append((i * fs, j * fs))
        i = j
    return runs


def plan_windows(duration_s: float, silences: Sequence[tuple[float, float]],
                 cfg: SegmentingConfig) -> list[tuple[float, float]]:
    """Choose window boundaries at silence midpoints.

    Each window is at most `max_window_s`. Inside the allowed range we cut at
    the longest silence (ties go to the later one, which makes fewer windows).
    With no silence in range we cut hard at `max_window_s`.
    """
    windows: list[tuple[float, float]] = []
    start = 0.0
    while duration_s - start > cfg.max_window_s:
        lo, hi = start + cfg.min_window_s, start + cfg.max_window_s
        best = None
        for s, e in silences:
            mid = (s + e) / 2
            if lo <= mid <= hi:
                key = (e - s, mid)
                if best is None or key > best[0]:
                    best = (key, mid)
        cut = best[1] if best else hi
        windows.append((start, cut))
        start = cut
    if duration_s - start > 1e-6 or not windows:
        windows.append((start, duration_s))
    return windows


def trim_silence_edges(window: tuple[float, float], silences: Sequence[tuple[float, float]]) -> tuple[float, float]:
    """Drop leading/trailing silence from a window (keeps at least the window)."""
    s, e = window
    for a, b in silences:
        if a <= s + 1e-6 < b:
            s = min(b, e)
        if a < e - 1e-6 <= b:
            e = max(a, s)
    return (s, e) if e > s else window


def words_to_segments(words: Sequence[Word], cfg: SegmentingConfig, lang: str = "") -> list[Segment]:
    """Group timed words into caption segments.

    A new segment starts after a pause of `caption_pause_split_s`, or when
    adding the word would pass `caption_max_s` or `caption_max_chars`.
    """
    segs: list[Segment] = []
    cur: list[Word] = []
    chars = 0
    for w in words:
        if cur:
            pause = w.start - cur[-1].end
            too_long = w.end - cur[0].start > cfg.caption_max_s
            too_wide = chars + 1 + len(w.text) > cfg.caption_max_chars
            if pause >= cfg.caption_pause_split_s or too_long or too_wide:
                segs.append(Segment(cur[0].start, cur[-1].end, cur, lang))
                cur, chars = [], 0
        cur.append(w)
        chars += len(w.text) + (1 if chars else 0)
    if cur:
        segs.append(Segment(cur[0].start, cur[-1].end, cur, lang))
    return segs
