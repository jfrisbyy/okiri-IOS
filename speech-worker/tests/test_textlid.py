from collections import Counter

from okiri_speech.codeswitch import detect
from okiri_speech.config import CodeSwitchConfig
from okiri_speech.textlid import CharNgramLm, TextLid
from okiri_speech.types import Word

LN = Counter({"bato": 5, "bayebi": 2, "biloko": 4, "na": 20, "ya": 20, "mingi": 6, "oyo": 8,
              "kokende": 3, "zando": 2, "nalingi": 2, "mosala": 3, "basalelaka": 1})
FR = Counter({"je": 20, "ne": 15, "sais": 4, "pas": 12, "comment": 5, "dire": 4, "le": 30,
              "marché": 3, "du": 10, "samedi": 2, "veux": 3, "aller": 4})


def lid():
    return TextLid({"ln": CharNgramLm(LN), "fr": CharNgramLm(FR)})


def test_ngram_prefers_own_language():
    t = lid()
    assert t.score(["bato", "biloko"], "ln") > t.score(["bato", "biloko"], "fr")
    assert t.score(["comment", "dire"], "fr") > t.score(["komen", "dire"], "ln")
    assert t.score([], "ln") == 0.0


def test_from_file(tmp_path):
    (tmp_path / "ln.txt").write_text("bato\t5\nbiloko\t4\n", encoding="utf-8")
    t = TextLid.from_dir(str(tmp_path), ["ln", "fr"])
    assert t.has("ln") and not t.has("fr")
    assert TextLid.from_dir("", ["ln"]) is None


def W(t, s, e, c, lang):
    return Word(t, s, e, c, lang)


def test_text_evidence_finds_french_when_confidences_tie():
    # the measured failure mode: both adapters ~equally confident everywhere
    tgt = [W("bato", 0.0, 0.4, 0.98, "ln"), W("bayebi", 0.5, 0.9, 0.98, "ln"),
           W("biloko", 1.0, 1.4, 0.98, "ln"),
           W("je", 1.6, 1.7, 0.98, "ln"), W("ne", 1.8, 1.9, 0.98, "ln"),
           W("sai", 2.0, 2.2, 0.98, "ln"), W("pa", 2.3, 2.4, 0.98, "ln"),
           W("komen", 2.5, 2.8, 0.9, "ln"), W("dire", 2.9, 3.2, 0.98, "ln"),
           W("mingi", 3.5, 3.9, 0.98, "ln"), W("na", 4.0, 4.1, 0.98, "ln"),
           W("zando", 4.2, 4.6, 0.98, "ln")]
    nat = [W("bato", 0.0, 0.4, 0.98, "fr"), W("baïébi", 0.5, 0.9, 0.97, "fr"),
           W("biloco", 1.0, 1.4, 0.98, "fr"),
           W("je", 1.6, 1.7, 0.99, "fr"), W("ne", 1.8, 1.9, 0.99, "fr"),
           W("sais", 2.0, 2.2, 0.98, "fr"), W("pas", 2.3, 2.4, 0.99, "fr"),
           W("comment", 2.5, 2.8, 0.9, "fr"), W("dire", 2.9, 3.2, 0.99, "fr"),
           W("mingui", 3.5, 3.9, 0.98, "fr"), W("na", 4.0, 4.1, 0.98, "fr"),
           W("zando", 4.2, 4.6, 0.98, "fr")]
    cfg = CodeSwitchConfig()
    no_text = detect(tgt, nat, cfg, "ln", "fr")
    assert all(r.kind != "native" for r in no_text)  # confidence alone misses it
    runs = detect(tgt, nat, cfg, "ln", "fr", textlid=lid())
    native = [r for r in runs if r.kind == "native"]
    assert len(native) == 1
    assert native[0].start <= 1.8 and native[0].end >= 3.2
    assert "comment dire" in native[0].text
