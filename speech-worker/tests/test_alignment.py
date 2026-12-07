import numpy as np
import pytest

from okiri_speech.alignment import (align_words, forced_align, greedy_token_spans,
                                    greedy_words, interpolate_missing, log_softmax)
from okiri_speech.types import Word

# vocab: 0 blank, 1 '|', 2 'a', 3 'b', 4 'c'
ID2TOK = {0: "<pad>", 1: "|", 2: "a", 3: "b", 4: "c"}


def frames(seq, p=0.9, V=5):
    """Log-probs where each frame's best token is seq[t] with prob p."""
    lp = np.full((len(seq), V), np.log((1 - p) / (V - 1)), dtype=np.float32)
    for t, tok in enumerate(seq):
        lp[t, tok] = np.log(p)
    return lp


def test_log_softmax_rows_sum_to_one():
    x = log_softmax(np.random.randn(7, 5).astype(np.float32))
    assert np.allclose(np.exp(x).sum(-1), 1, atol=1e-5)


def test_greedy_collapses_repeats_and_blanks():
    lp = frames([0, 2, 2, 0, 2, 3, 3, 0])
    spans = greedy_token_spans(lp, blank=0)
    assert [s.token for s in spans] == [2, 2, 3]
    assert (spans[0].start_frame, spans[0].end_frame) == (1, 3)


def test_greedy_words_timestamps_and_confidence():
    # "ab|c" with blanks; frame 20 ms, offset 1 s
    seq = [0, 2, 2, 3, 0, 1, 0, 0, 4, 4, 0]
    words = greedy_words(frames(seq), ID2TOK, blank=0, frame_s=0.02, offset_s=1.0, lang="ln")
    assert [w.text for w in words] == ["ab", "c"]
    assert words[0].start == pytest.approx(1.02)
    assert words[0].end == pytest.approx(1.08)
    assert words[1].start == pytest.approx(1.16)
    assert words[1].end == pytest.approx(1.20)
    assert words[0].confidence == pytest.approx(0.9, abs=1e-5)
    assert all(w.source == "heard" and w.lang == "ln" for w in words)


def test_low_confidence_flag():
    words = greedy_words(frames([2, 1, 3], p=0.4), ID2TOK, blank=0, low_confidence=0.55)
    assert all(w.low_confidence for w in words)


def test_forced_align_finds_true_path():
    seq = [0, 0, 2, 2, 0, 3, 0, 0, 0, 4, 0]
    spans = forced_align(frames(seq), [2, 3, 4], blank=0)
    assert [(s.start_frame, s.end_frame) for s in spans] == [(2, 4), (5, 6), (9, 10)]


def test_forced_align_repeated_tokens_need_blank():
    lp = frames([2, 0, 2])
    spans = forced_align(lp, [2, 2], blank=0)
    assert [s.start_frame for s in spans] == [0, 2]
    with pytest.raises(ValueError):
        forced_align(frames([2, 2]), [2, 2], blank=0)


def test_forced_align_aligns_text_the_model_did_not_prefer():
    # best path says "ab", we force "cb": c must still get a frame
    lp = frames([0, 2, 2, 0, 3, 0])
    spans = forced_align(lp, [4, 3], blank=0)
    assert spans[1].start_frame == 4
    assert spans[0].prob < 0.1


def test_align_words_with_unknown_characters():
    lp = frames([0, 2, 0, 1, 0, 3, 0])
    enc = {"a": 2, "b": 3, "c": 4, "|": 1}.get
    words = align_words(lp, "a ?? b", enc, blank=0, delimiter_id=1, frame_s=0.02)
    assert [w.text for w in words] == ["a", "??", "b"]
    assert words[1].timing == "interpolated" and words[1].confidence is None
    assert words[0].end <= words[1].start <= words[1].end <= words[2].start


def test_interpolate_missing_at_edges():
    ws = [Word("x", 0, 0, None, timing="interpolated"), Word("y", 1.0, 1.5, 0.9),
          Word("z", 0, 0, None, timing="interpolated")]
    interpolate_missing(ws, 0.0, 2.0)
    assert (ws[0].start, ws[0].end) == (0.0, 1.0)
    assert (ws[2].start, ws[2].end) == (1.5, 2.0)
