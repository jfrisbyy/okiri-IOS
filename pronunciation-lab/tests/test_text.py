from okiri_pron import languages, text

YO = languages.get("yo")
SW = languages.get("sw")
FR = languages.get("fr")


def test_normalize_keeps_tone_marks_and_drops_punctuation():
    assert text.normalize("Ọkọ́, ìgbà!  “Ng’ombe”") == "ọkọ́ ìgbà ng'ombe"


def test_units_group_combining_marks():
    assert text.units("ọkọ́") == ["ọ", "k", "ọ́"]
    assert text.units("ìgbà") == ["ì", "g", "b", "à"]


def test_yoruba_tones():
    assert text.tone_of("á", YO) == "H"
    assert text.tone_of("à", YO) == "L"
    assert text.tone_of("a", YO) == "M"
    assert text.tone_of("ọ́", YO) == "H"   # dot below is vowel quality, acute is tone
    assert text.strip_tone("ọ́", YO) == "ọ"


def syl(word, lang):
    us = text.units(word)
    return [(s.text(us), s.tone) for s in text.syllabify(us, lang)]


def test_yoruba_syllables():
    assert syl("ọkọ́", YO) == [("ọ", "M"), ("kọ́", "H")]
    assert syl("ìgbà", YO) == [("ì", "L"), ("gbà", "L")]
    assert syl("ńlá", YO) == [("ń", "H"), ("lá", "H")]   # tone-marked syllabic nasal


def test_swahili_syllables_and_prenasalisation():
    assert [s for s, _ in syl("mtoto", SW)] == ["m", "to", "to"]
    assert [s for s, _ in syl("mbwa", SW)] == ["mbwa"]
    assert [s for s, _ in syl("ng'ombe", SW)] == ["ng'o", "mbe"]
    assert [s for s, _ in syl("kuua", SW)] == ["ku", "u", "a"]
    assert all(t is None for _, t in syl("mtoto", SW))  # Swahili is not tonal


def test_french_merges_vowel_letters():
    assert [s for s, _ in syl("beaucoup", FR)] == ["beau", "coup"]


def test_prepare_maps_words_and_delimiters():
    vocab = {"<pad>": 0, "|": 1, "a": 2, "b": 3, "ọ": 4, "́": 5, "k": 6}
    p = text.prepare("Ab ọkọ́", vocab)
    assert [t.char for t in p.tokens] == ["a", "b", "|", "ọ", "k", "ọ", "́"]
    assert [t.word for t in p.tokens] == [0, 0, -1, 1, 1, 1, 1]
    assert p.tokens[-1].unit == 2 and p.tokens[-2].unit == 2
    assert p.dropped == []


def test_prepare_reports_unknown_characters():
    p = text.prepare("ax", {"<pad>": 0, "a": 1})
    assert p.dropped == ["x"]
