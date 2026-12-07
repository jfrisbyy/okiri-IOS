import numpy as np

from okiri_pron import gop, languages, text
from helpers import peaky_log_probs

LANG = languages.get("sw")
VOCAB = {"<pad>": 0, "|": 1, "a": 2, "e": 3, "i": 4, "o": 5, "u": 6, "k": 7, "t": 8, "m": 9, "b": 10, "p": 11}


def audio_for(txt, noise=None):
    p = text.prepare(txt, VOCAB)
    return peaky_log_probs(p.ids, len(VOCAB), frames_per_token=3, noise=noise)


def test_matching_text_scores_near_zero():
    lp = audio_for("kata mtu")
    r = gop.score(lp, text.prepare("kata mtu", VOCAB), VOCAB, LANG)
    assert all(t.sf > -0.1 for t in r.tokens)
    assert all(t.heard_as is None for t in r.tokens)
    assert [w.word for w in r.words] == ["kata", "mtu"]


def test_substituted_vowel_is_flagged_and_named():
    lp = audio_for("kata mtu")           # the learner said "kata"
    r = gop.score(lp, text.prepare("kate mtu", VOCAB), VOCAB, LANG)  # the line asked for "kate"
    e = next(t for t in r.tokens if t.word == 0 and t.unit == 3)
    assert e.sf < -3
    assert e.heard_as == "a"
    assert r.words[0].sf_min < -3 and r.words[1].sf_min > -0.1


def test_deleted_sound_is_named_as_dropped():
    lp = audio_for("kat")
    r = gop.score(lp, text.prepare("katu", VOCAB), VOCAB, LANG)
    last = r.tokens[-1]
    assert last.sf < -3 and last.heard_as == ""


def test_lpr_and_post_agree_in_direction():
    lp = audio_for("tama", noise=np.random.default_rng(0))
    good = gop.score(lp, text.prepare("tama", VOCAB), VOCAB, LANG)
    bad = gop.score(lp, text.prepare("tima", VOCAB), VOCAB, LANG)
    assert bad.words[0].lpr_mean < good.words[0].lpr_mean
    assert bad.utterance_sf < good.utterance_sf


def test_competitors_include_tone_variants_and_class():
    yo = languages.get("yo")
    vocab = {c: i for i, c in enumerate(["<pad>", "|", "a", "á", "à", "e", "ẹ", "o", "́", "̀"])}
    comp = {k for k, v in vocab.items() if v in gop.competitor_ids("á", vocab, yo, {0, 1})}
    assert {"a", "à"} <= comp and "á" not in comp
    marks = {k for k, v in vocab.items() if v in gop.competitor_ids("́", vocab, yo, {0, 1})}
    assert marks == {"̀"}
