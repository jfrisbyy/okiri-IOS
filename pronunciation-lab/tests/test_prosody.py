import math

import numpy as np
import pytest

from okiri_pron import languages, prosody, text


def test_npvi_even_and_alternating():
    assert prosody.npvi(np.array([0.2, 0.2, 0.2])) == 0.0
    # 0.1/0.3 alternation: |diff|/mean = 0.2/0.2 = 1 -> 100
    assert prosody.npvi(np.array([0.1, 0.3, 0.1, 0.3])) == pytest.approx(100.0)


def test_tone_check_agrees_with_written_tones():
    lv = {"H": 1, "M": 0, "L": -1}
    tones = ["L", "H", "M", "L", "H"]
    good = np.array([-2.0, 2.0, 0.0, -2.0, 1.5])
    flat = np.zeros(5)
    wrong = -good
    g = prosody.tone_target_check(good, tones, lv)
    assert g.pairs == 4 and g.agree == 4 and g.score > 0.8
    assert prosody.tone_target_check(flat, tones, lv).score == pytest.approx(0.5)
    assert prosody.tone_target_check(wrong, tones, lv).agree == 0


def test_tone_check_skips_same_tone_and_unvoiced():
    lv = {"H": 1, "L": -1}
    r = prosody.tone_target_check(np.array([1.0, np.nan, 0.0, 0.0]), ["H", "L", "L", "L"], lv)
    assert r.pairs == 0 and math.isnan(r.score)


def test_dtw_identity_is_diagonal():
    a = np.arange(10, dtype=float)[:, None]
    path, cost = prosody.dtw_path(a, a)
    assert path == [(i, i) for i in range(10)] and cost == 0


def test_dtw_handles_stretch():
    a = np.array([0, 1, 2, 3], float)[:, None]
    b = np.array([0, 0, 1, 1, 2, 2, 3, 3], float)[:, None]
    path, cost = prosody.dtw_path(a, b)
    assert cost == 0 and path[0] == (0, 0) and path[-1] == (3, 7)


def test_contour_similarity_flat_vs_shaped():
    ref = np.sin(np.linspace(0, 6, 20)) * 3
    feat = np.eye(20)
    same = prosody.contour_similarity_dtw(ref + 5, ref, feat, feat)
    flat = prosody.contour_similarity_dtw(np.zeros(20), ref, feat, feat)
    assert same["corr"] == pytest.approx(1.0) and same["rmse"] == pytest.approx(0, abs=1e-9)
    assert flat["range_ratio"] < 0.01


def test_syllable_contour_and_rhythm_similarity():
    ref = np.array([0.0, 2.0, -1.0, 1.0])
    s = prosody.syllable_contour_similarity(ref * 0.5, ref)
    assert s["corr"] == pytest.approx(1.0) and s["range_ratio"] == pytest.approx(0.5)
    r = prosody.rhythm_similarity(np.array([0.1, 0.2, 0.1, 0.3]) * 1.5, np.array([0.1, 0.2, 0.1, 0.3]))
    assert r["corr"] == pytest.approx(1.0)   # same pattern at a different speaking rate


def test_syllable_timings_and_pitch():
    yo = languages.get("yo")
    vocab = {c: i for i, c in enumerate(["<pad>", "|", "ọ", "k", "́"])}
    p = text.prepare("ọkọ́", vocab)  # tokens: ọ k ọ ́
    spans = [(0, 5), (10, 12), (12, 20), (20, 25)]
    sy = prosody.syllable_timings(p, spans, yo, frame_sec=0.02)
    assert [s.text for s in sy] == ["ọ", "kọ́"] and [s.tone for s in sy] == ["M", "H"]
    assert sy[0].start == 0 and sy[0].end == pytest.approx(0.2)   # onset to next onset
    st = np.concatenate([np.full(20, 0.0), np.full(30, 3.0)])     # 10 ms hop
    pitch = prosody.syllable_pitch(st, sy)
    assert pitch[1] > pitch[0]


def test_octave_jumps_removed():
    st = np.array([0.0, 1.0, -1.0, 12.5, 0.5, np.nan])
    out = prosody.remove_octave_jumps(st)
    assert np.isnan(out[3]) and out[1] == 1.0
