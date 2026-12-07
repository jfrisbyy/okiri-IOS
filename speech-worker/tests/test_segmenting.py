import numpy as np

from okiri_speech.config import SegmentingConfig
from okiri_speech.segmenting import (plan_windows, silent_runs, trim_silence_edges,
                                     words_to_segments)
from okiri_speech.types import Word

SR = 16000


def tone(sec, amp=0.5):
    t = np.arange(int(sec * SR)) / SR
    return (amp * np.sin(2 * np.pi * 220 * t)).astype(np.float32)


def silence(sec):
    return np.zeros(int(sec * SR), dtype=np.float32)


def test_silent_runs_found():
    audio = np.concatenate([tone(1), silence(0.5), tone(1), silence(0.1), tone(1)])
    runs = silent_runs(audio, SR, SegmentingConfig(min_silence_ms=300))
    assert len(runs) == 1  # the 0.1 s gap is too short
    s, e = runs[0]
    assert abs(s - 1.0) < 0.03 and abs(e - 1.5) < 0.03


def test_windows_cut_at_silences_and_respect_max():
    cfg = SegmentingConfig(max_window_s=10, min_window_s=2)
    sil = [(4.0, 4.5), (8.0, 9.0), (15.0, 15.4)]
    wins = plan_windows(25.0, sil, cfg)
    assert wins[0] == (0.0, 8.5)  # longest silence in range
    assert all(e - s <= 10 + 1e-9 for s, e in wins)
    assert wins[-1][1] == 25.0
    assert all(a[1] == b[0] for a, b in zip(wins, wins[1:]))


def test_windows_hard_cut_without_silence():
    wins = plan_windows(25.0, [], SegmentingConfig(max_window_s=10))
    assert wins == [(0.0, 10.0), (10.0, 20.0), (20.0, 25.0)]


def test_short_audio_is_one_window():
    assert plan_windows(3.0, [], SegmentingConfig()) == [(0.0, 3.0)]


def test_trim_silence_edges():
    assert trim_silence_edges((0.0, 10.0), [(0.0, 1.0), (9.5, 10.0)]) == (1.0, 9.5)


def W(t, s, e):
    return Word(t, s, e, 0.9)


def test_words_to_segments_pause_and_length():
    cfg = SegmentingConfig(caption_max_s=3.0, caption_max_chars=20, caption_pause_split_s=0.6)
    words = [W("mbote", 0.0, 0.4), W("na", 0.5, 0.6), W("yo", 0.7, 0.9),
             W("lelo", 2.0, 2.3),                       # pause 1.1 s -> new segment
             W("tokokende", 2.4, 2.9), W("na", 3.0, 3.1), W("zando", 3.2, 3.6)]
    segs = words_to_segments(words, cfg, "ln")
    assert [s.text for s in segs] == ["mbote na yo", "lelo tokokende na", "zando"]
    assert segs[0].start == 0.0 and segs[0].end == 0.9
    assert all(s.lang == "ln" for s in segs)


def test_segments_never_exceed_char_limit():
    cfg = SegmentingConfig(caption_max_chars=12, caption_max_s=100)
    words = [W("abcde", i, i + 0.5) for i in range(6)]
    segs = words_to_segments(words, cfg)
    assert all(len(s.text) <= 12 for s in segs)
