"""Simulated pronunciation errors, for measurement only (never shown to learners).

Text-side errors change the *expected* text while the audio stays native. To the scorer this is
identical to a learner who said the original word when asked for the changed one, so a scorer
that works must mark the changed position as bad.

Audio-side errors resynthesise native audio with the WORLD vocoder (pyworld, MIT; WORLD BSD-3):
flattened or compressed pitch (tone/intonation errors) and uneven syllable timing (rhythm
errors). Unmodified WORLD resynthesis is the matching "good" condition, so vocoder artefacts
do not count as errors.
"""
from __future__ import annotations

import random
import unicodedata

import numpy as np

from .languages import Language
from .text import base_and_marks, normalize, strip_tone, syllabify, units


# ---------------------------------------------------------------- text-side

def _retone(unit: str, mark: str | None, lang: Language) -> str:
    base, marks = base_and_marks(unit)
    keep = "".join(m for m in marks if m not in lang.tone_marks)
    return unicodedata.normalize("NFC", base + keep + (mark or ""))


def char_substitution(text: str, lang: Language, rng: random.Random,
                      vowels_only: bool = False) -> tuple[str, int, str, str] | None:
    """Swap one letter for a member of its confusion class (keeping its tone mark).

    Returns (new_text, word_index, old_unit, new_unit) or None if nothing is swappable.
    """
    words = normalize(text).split(" ")
    cands = []
    for wi, w in enumerate(words):
        us = units(w)
        if len(us) < 2:
            continue
        for ui, u in enumerate(us):
            plain = strip_tone(u, lang)
            for cls in lang.confusions:
                if plain in cls and (not vowels_only or plain in lang.vowels):
                    cands.append((wi, ui, cls))
    if not cands:
        return None
    wi, ui, cls = rng.choice(cands)
    us = units(words[wi])
    old = us[ui]
    plain = strip_tone(old, lang)
    new_plain = rng.choice([c for c in cls if c != plain])
    _, marks = base_and_marks(old)
    tone = "".join(m for m in marks if m in lang.tone_marks)
    new = unicodedata.normalize("NFC", unicodedata.normalize("NFD", new_plain) + tone)
    us[ui] = new
    words[wi] = "".join(us)
    return " ".join(words), wi, old, new


def tone_substitution(text: str, lang: Language, rng: random.Random) -> tuple[str, int, str, str] | None:
    """Change the written tone of one syllable nucleus (Yoruba: H/M/L via acute/none/grave)."""
    if not lang.tonal or not lang.tone_levels:
        return None
    words = normalize(text).split(" ")
    inv = {v: k for k, v in lang.tone_marks.items()}
    cands = []
    for wi, w in enumerate(words):
        us = units(w)
        for s in syllabify(us, lang, wi):
            if s.tone in lang.tone_levels:
                cands.append((wi, s.nucleus, s.tone))
    if not cands:
        return None
    wi, ui, tone = rng.choice(cands)
    us = units(words[wi])
    old = us[ui]
    new_tone = rng.choice([t for t in lang.tone_levels if t != tone])
    mark = None if new_tone == lang.unmarked_tone else inv.get(new_tone)
    us[ui] = _retone(old, mark, lang)
    words[wi] = "".join(us)
    return " ".join(words), wi, old, us[ui]


def word_substitution(text: str, vocabulary: list[str], rng: random.Random) -> tuple[str, int, str, str] | None:
    """Replace one word (≥3 letters) by a different corpus word of similar length."""
    words = normalize(text).split(" ")
    idx = [i for i, w in enumerate(words) if len(w) >= 3]
    if not idx:
        return None
    wi = rng.choice(idx)
    old = words[wi]
    pool = [v for v in vocabulary if abs(len(v) - len(old)) <= 1 and v[0] != old[0] and v != old]
    if not pool:
        return None
    new = rng.choice(pool)
    words[wi] = new
    return " ".join(words), wi, old, new


# ---------------------------------------------------------------- audio-side (WORLD)

def world_analyse(audio: np.ndarray, sr: int, frame_ms: float = 5.0):
    import pyworld as pw
    x = audio.astype(np.float64)
    f0, t = pw.harvest(x, sr, frame_period=frame_ms)
    sp = pw.cheaptrick(x, f0, t, sr)
    ap = pw.d4c(x, f0, t, sr)
    return f0, sp, ap


def world_synth(f0, sp, ap, sr: int, frame_ms: float = 5.0) -> np.ndarray:
    import pyworld as pw
    y = pw.synthesize(np.ascontiguousarray(f0), np.ascontiguousarray(sp), np.ascontiguousarray(ap),
                      sr, frame_ms)
    return y.astype(np.float32)


def scale_pitch_range(f0: np.ndarray, factor: float) -> np.ndarray:
    """factor 0 = monotone at the speaker's median, 0.5 = half the range (in log space), 1 = unchanged."""
    out = f0.copy()
    v = out > 0
    if v.sum() == 0:
        return out
    lf = np.log(out[v])
    med = np.median(lf)
    out[v] = np.exp(med + factor * (lf - med))
    return out


def stretch_segments(f0, sp, ap, bounds_sec: list[tuple[float, float]], factors: list[float],
                     frame_ms: float = 5.0):
    """Time-warp WORLD parameters: segment k (seconds) is stretched by factors[k]; gaps unchanged."""
    n = len(f0)
    fs = frame_ms / 1000.0
    pieces = []
    cursor = 0
    for (a, b), fac in zip(bounds_sec, factors):
        ia, ib = int(round(a / fs)), int(round(b / fs))
        ia, ib = max(ia, cursor), min(max(ib, ia + 1), n)
        if ia > cursor:
            pieces.append(np.arange(cursor, ia, dtype=float))
        L = ib - ia
        newL = max(1, int(round(L * fac)))
        pieces.append(np.linspace(ia, ib - 1, newL))
        cursor = ib
    if cursor < n:
        pieces.append(np.arange(cursor, n, dtype=float))
    idx = np.clip(np.round(np.concatenate(pieces)).astype(int), 0, n - 1)
    return f0[idx], sp[idx], ap[idx]


def random_rhythm_factors(n: int, rng: np.random.Generator, sigma: float = 0.45) -> list[float]:
    """Per-syllable stretch factors, log-normal, renormalised so total duration is unchanged-ish."""
    f = np.exp(rng.normal(0, sigma, n))
    return list(f / np.exp(np.log(f).mean()))
