from okiri_pron import gop, phones
from helpers import peaky_log_probs

VOCAB = {k: i for i, k in enumerate(["<pad>", "t", "y", "u", "b", "ɔ̃", "o", "ʁ", "a"])}
G2P = {"tu": "tˈy", "tout": "tˈu", "bon": "bˈɔ̃", "beau": "bˈo"}.get


def test_tokenize_ipa_longest_match_and_stress():
    ph, dropped = phones.tokenize_ipa("bˈɔ̃", VOCAB)
    assert ph == ["b", "ɔ̃"] and dropped == []
    assert phones.tokenize_ipa("tˈx", VOCAB)[1] == ["x"]


def test_phone_gop_flags_u_for_y():
    said = phones.prepare_phones("tout", VOCAB, G2P)
    lp = peaky_log_probs(said.ids, len(VOCAB), frames_per_token=3)
    r = gop.score(lp, phones.prepare_phones("tu", VOCAB, G2P), VOCAB, phones.FR_PHONE, delimiter="|")
    y = r.tokens[-1]
    assert y.char == "y" and y.sf < -3 and y.heard_as == "u"


def test_phone_gop_flags_oral_for_nasal():
    lp = peaky_log_probs(phones.prepare_phones("beau", VOCAB, G2P).ids, len(VOCAB), frames_per_token=3)
    r = gop.score(lp, phones.prepare_phones("bon", VOCAB, G2P), VOCAB, phones.FR_PHONE, delimiter="|")
    assert r.tokens[-1].heard_as == "o"
