import random

import numpy as np
import pytest

from okiri_pron import feedback, languages, simulate, text
from okiri_pron.feedback import Confidence

YO = languages.get("yo")
SW = languages.get("sw")


def test_char_substitution_changes_exactly_one_unit():
    rng = random.Random(3)
    for _ in range(20):
        new, wi, old, rep = simulate.char_substitution("mtoto anasoma kitabu", SW, rng)
        a, b = "mtoto anasoma kitabu".split(), new.split()
        diff = [i for i, (x, y) in enumerate(zip(a, b)) if x != y]
        assert diff == [wi] and old != rep
        ua, ub = text.units(a[wi]), text.units(b[wi])
        assert len(ua) == len(ub) and sum(x != y for x, y in zip(ua, ub)) == 1


def test_char_substitution_keeps_tone_mark():
    rng = random.Random(0)
    for _ in range(20):
        _, _, old, new = simulate.char_substitution("ọkọ́ ìgbà", YO, rng, vowels_only=True)
        assert text.tone_of(old, YO) == text.tone_of(new, YO)


def test_tone_substitution_changes_only_tone():
    rng = random.Random(1)
    for _ in range(20):
        _, _, old, new = simulate.tone_substitution("ọkọ́ ìgbà owó", YO, rng)
        assert text.strip_tone(old, YO) == text.strip_tone(new, YO)
        assert text.tone_of(old, YO) != text.tone_of(new, YO)


def test_tone_substitution_none_for_non_tonal():
    assert simulate.tone_substitution("habari yako", SW, random.Random(0)) is None


def test_word_substitution():
    new, wi, old, rep = simulate.word_substitution("habari yako leo", ["mzuri", "sana", "habari"], random.Random(0))
    assert new.split()[wi] == rep and rep != old


def test_scale_pitch_range():
    f0 = np.array([0, 100, 200, 0, 150], float)
    flat = simulate.scale_pitch_range(f0, 0.0)
    assert np.all(flat[[0, 3]] == 0)
    assert np.allclose(flat[[1, 2, 4]], 150)
    assert np.allclose(simulate.scale_pitch_range(f0, 1.0), f0)


def test_stretch_segments_lengths():
    n = 200
    f0, sp, ap = np.ones(n), np.ones((n, 3)), np.ones((n, 3))
    out = simulate.stretch_segments(f0, sp, ap, [(0.1, 0.3), (0.3, 0.5)], [2.0, 0.5], frame_ms=5)
    # segment 1: 40 frames -> 80; segment 2: 40 -> 20; rest unchanged (120)
    assert len(out[0]) == 20 + 80 + 20 + 100


def test_feedback_never_judges_without_confidence():
    fb = feedback.sound_message("ọ", -5.0, "o", Confidence.NO_JUDGEMENT)
    assert fb.message == "" and fb.band == "none"
    fb = feedback.sound_message("ọ", -5.0, "o", Confidence.PRACTICE)
    assert "sounded" not in fb.message and fb.heard_as is None   # no "sounded like" claim while uncalibrated
    fb = feedback.sound_message("ọ", -5.0, "o", Confidence.INDICATIVE)
    assert "may have sounded" in fb.message and "“o”" in fb.message
    fb = feedback.sound_message("ọ", -5.0, "o", Confidence.CALIBRATED)
    assert fb.message.startswith("It sounded closer")
    assert "dropped" in feedback.sound_message("t", -5.0, "", Confidence.CALIBRATED).message


def test_audio_gate():
    assert feedback.audio_gate(5.0, 2.0, 0.1) is not None
    assert feedback.audio_gate(30.0, 0.1, 0.1) is not None
    assert feedback.audio_gate(30.0, 2.0, 0.9) is not None
    assert feedback.audio_gate(30.0, 2.0, 0.1) is None


@pytest.mark.parametrize("conf", list(Confidence))
def test_tone_and_contour_messages_exist(conf):
    assert feedback.tone_message(0.9, 5, conf)
    assert feedback.contour_message(0.7, 1.0, conf)


def test_tone_message_only_says_level_when_flat():
    assert "level" in feedback.tone_message(0.3, 6, Confidence.INDICATIVE, pitch_sd=0.2)
    assert "level" not in feedback.tone_message(0.3, 6, Confidence.INDICATIVE, pitch_sd=2.0)
