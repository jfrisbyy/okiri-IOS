import numpy as np

from okiri_pron import text
from okiri_pron.api import PronunciationScorer
from okiri_pron.feedback import Confidence
from helpers import peaky_log_probs

VOCAB = {c: i for i, c in enumerate(["<pad>", "|", "a", "á", "à", "o", "ọ", "k", "l", "́", "̀"])}


class FakeBackend:
    """Pretends the audio array *is* the text it encodes (a string in a numpy object array)."""
    blank = 0
    vocab = VOCAB

    def log_probs(self, audio, iso3):
        said = str(audio[0])
        return peaky_log_probs(text.prepare(said, VOCAB).ids, len(VOCAB), frames_per_token=8, lead=5, tail=5)

    def greedy(self, lp):
        inv = {v: k for k, v in VOCAB.items()}
        out, prev = [], None
        for i in lp.argmax(1):
            if i != prev and i != 0:
                out.append(inv[int(i)])
            prev = i
        return "".join(out).replace("|", " ")


def fake_f0(audio):
    said = str(audio[0])
    n = 2 * 8 * (len(said) + 2)
    return np.linspace(-2, 2, n), np.ones(n)


def test_api_end_to_end_with_fake_backend():
    sc = PronunciationScorer(FakeBackend(), f0_fn=fake_f0, calibrated={"yo": Confidence.INDICATIVE})
    good = sc.score(np.array(["kálà"], dtype=object), "kálà", "yo")
    assert good.notice is None and good.words[0].band == "clear"
    assert good.counts_toward_level is False
    bad = sc.score(np.array(["kálà"], dtype=object), "kálo", "yo")
    assert bad.words[0].band == "unclear" and bad.words[0].heard_as == "à"
    assert "may have sounded" in bad.words[0].message
    d = good.to_dict()
    assert d["syllables"] and d["tone"]["pairs"] >= 1


def test_api_too_short():
    sc = PronunciationScorer(FakeBackend(), f0_fn=fake_f0)
    r = sc.score(np.array(["k"], dtype=object), "kálàkálàkálà", "yo")
    assert r.confidence in ("no_judgement",)
