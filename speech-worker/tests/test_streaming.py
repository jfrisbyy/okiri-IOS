import numpy as np

from okiri_speech.config import StreamingConfig
from okiri_speech.streaming import SessionManager, StreamSession
from okiri_speech.types import Word

SR = 16000


class FakeAudioWords:
    """A 'recogniser' over a known timeline: words exist at fixed session times.
    It returns the words that lie completely inside the buffer it is given."""

    def __init__(self, timeline):
        self.timeline = timeline
        self.calls = []

    def __call__(self, audio, offset):
        end = offset + len(audio) / SR
        self.calls.append((offset, end))
        return [Word(t, s, e, 0.9) for t, s, e in self.timeline if s >= offset - 1e-9 and e <= end + 1e-9]


def chunk(sec):
    return np.zeros(int(sec * SR), dtype=np.float32)


TIMELINE = [("mbote", 0.1, 0.5), ("na", 0.6, 0.8), ("yo", 0.9, 1.2), ("lelo", 1.5, 1.9),
            ("tokokende", 2.0, 2.6)]


def test_commit_lag_and_trim_without_agreement():
    rec = FakeAudioWords(TIMELINE)
    cfg = StreamingConfig(commit_lag_s=0.8, max_buffer_s=12, require_agreement=False)
    s = StreamSession("ln", rec, cfg, SR)
    r1 = s.add(chunk(1.0))
    assert [w.text for w in r1.final] == []            # horizon 0.2: nothing ends before
    assert [w.text for w in r1.interim] == ["mbote", "na"]
    r2 = s.add(chunk(1.0))                              # buffer 0..2, horizon 1.2
    assert [w.text for w in r2.final] == ["mbote", "na", "yo"]
    assert [w.text for w in r2.interim] == ["lelo"]
    assert 1.2 <= r2.committed_until <= 1.5            # trimmed in the gap after "yo"
    r3 = s.add(chunk(1.0), final=True)
    assert [w.text for w in r3.final] == ["lelo", "tokokende"]
    assert [w.text for w in s.finals] == [t for t, _, _ in TIMELINE]


def test_agreement_delays_commit_by_one_decode():
    rec = FakeAudioWords(TIMELINE)
    s = StreamSession("ln", rec, StreamingConfig(commit_lag_s=0.8, max_buffer_s=12), SR)
    s.add(chunk(1.0))
    r2 = s.add(chunk(1.0))
    assert [w.text for w in r2.final] == ["mbote", "na"]  # "yo" was not in the last decode
    r3 = s.add(chunk(1.0), final=True)
    assert [w.text for w in s.finals] == [t for t, _, _ in TIMELINE]
    assert len(s.finals) == len({w.text for w in s.finals})  # each word committed once
    # decodes after the first trim see left context before buffer_start
    assert any(off < 0.85 - 1e-6 for off, _ in rec.calls[2:])


def test_disagreeing_decodes_are_not_committed():
    flip = {"n": 0}

    def noisy(audio, offset):
        flip["n"] += 1
        t = "mbote" if flip["n"] % 2 else "mbete"
        return [Word(t, offset + 0.1, offset + 0.4, 0.5)]
    s = StreamSession("ln", noisy, StreamingConfig(commit_lag_s=0.5, max_buffer_s=12,
                                                    left_context_s=0), SR)
    for _ in range(4):
        r = s.add(chunk(1.0))
        assert r.final == []


def test_force_commit_on_long_buffer():
    words = [(f"w{i}", i * 0.5, i * 0.5 + 0.45) for i in range(10)]
    rec = FakeAudioWords(words)
    s = StreamSession("ln", rec, StreamingConfig(commit_lag_s=4.0, max_buffer_s=3.0), SR)
    r = s.add(chunk(4.0))
    assert len(r.interim) == 1 and len(r.final) == 7
    assert r.buffer_s < 1.0


def test_silence_only_buffer_is_bounded():
    s = StreamSession("ln", FakeAudioWords([]), StreamingConfig(commit_lag_s=0.5, max_buffer_s=2.0), SR)
    for _ in range(5):
        r = s.add(chunk(1.0))
    assert r.buffer_s <= 1.5


def test_session_manager_limits_and_ttl():
    cfg = StreamingConfig(max_sessions=1, session_ttl_s=-1)
    m = SessionManager(cfg)
    f = lambda: StreamSession("ln", FakeAudioWords([]), cfg, SR)  # noqa: E731
    m.get_or_create("aaaaaaaa", f)
    m.get_or_create("bbbbbbbb", f)  # the first expired (ttl < 0), so this fits
    assert len(m) == 1
    cfg2 = StreamingConfig(max_sessions=1, session_ttl_s=100)
    m2 = SessionManager(cfg2)
    m2.get_or_create("a" * 8, f)
    try:
        m2.get_or_create("b" * 8, f)
        raise AssertionError("expected limit")
    except RuntimeError:
        pass
