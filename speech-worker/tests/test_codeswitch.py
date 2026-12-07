from okiri_speech.codeswitch import detect, score_units, smooth
from okiri_speech.config import CodeSwitchConfig
from okiri_speech.types import Word

CFG = CodeSwitchConfig(native_margin=0.12, island_min_neighbours=2, min_native_span_s=0.25,
                       lexicon_weight=0.15)


def W(t, s, e, c, lang):
    return Word(t, s, e, c, lang)


def test_native_span_found_between_target_runs():
    # "nalingi ... I want to ... kokende" : target pass is unsure in the middle
    tgt = [W("nalingi", 0.0, 0.5, 0.92, "ln"), W("na", 0.55, 0.7, 0.9, "ln"),
           W("ayi", 0.8, 1.0, 0.35, "ln"), W("wonto", 1.05, 1.4, 0.30, "ln"),
           W("kokende", 1.6, 2.1, 0.93, "ln"), W("zando", 2.15, 2.6, 0.9, "ln")]
    nat = [W("I", 0.8, 0.95, 0.9, "en"), W("want", 1.0, 1.2, 0.88, "en"),
           W("to", 1.2, 1.4, 0.85, "en"), W("go", 1.6, 2.0, 0.2, "en")]
    runs = detect(tgt, nat, CFG, "ln", "en")
    assert [r.kind for r in runs] == ["target", "native", "target"]
    assert runs[1].text == "I want to"
    assert abs(runs[1].start - 0.8) < 1e-9 and abs(runs[1].end - 1.4) < 1e-9
    assert runs[0].text == "nalingi na" and runs[2].text == "kokende zando"


def test_one_word_island_is_unsure():
    tgt = [W(t, i, i + 0.4, 0.9, "ln") for i, t in enumerate(["a", "b", "c", "d", "e"])]
    tgt[2].confidence = 0.3
    nat = [W("weekend", 2.0, 2.4, 0.9, "en")]
    runs = detect(tgt, nat, CFG)
    assert [r.kind for r in runs] == ["target", "unsure", "target"]


def test_native_only_speech_without_target_words():
    tgt = [W("mbote", 0.0, 0.5, 0.9, "ln")]
    nat = [W("hello", 0.0, 0.5, 0.3, "en"), W("how", 1.0, 1.3, 0.9, "en"),
           W("are", 1.3, 1.5, 0.9, "en"), W("you", 1.5, 1.8, 0.9, "en")]
    runs = detect(tgt, nat, CFG)
    assert [r.kind for r in runs] == ["target", "native"]
    assert runs[1].text == "how are you"


def test_lexicon_tips_the_balance():
    tgt = [W("zando", 0.0, 0.5, 0.6, "ln")]
    nat = [W("sandow", 0.0, 0.5, 0.7, "en")]
    assert score_units(tgt, nat, CFG)[0].kind == "target"  # 0.1 < margin
    u = score_units(tgt, nat, CFG, native_lex={"sandow"})[0]
    assert u.kind == "native"
    u = score_units(tgt, nat, CFG, target_lex={"zando"}, native_lex={"sandow"})[0]
    assert u.kind == "target"


def test_short_native_runs_become_unsure():
    tgt = [W("a", 0.0, 0.4, 0.9, "ln"), W("b", 0.5, 0.6, 0.2, "ln"), W("c", 0.7, 1.1, 0.9, "ln")]
    nat = [W("x", 0.5, 0.6, 0.9, "en")]
    cfg = CodeSwitchConfig(island_min_neighbours=5, min_native_span_s=0.25)
    runs = detect(tgt, nat, cfg)
    assert [r.kind for r in runs] == ["target", "unsure", "target"]


def test_lid_can_veto_and_confirm():
    tgt = [W("a", 0.0, 0.4, 0.9, "ln"), W("b", 0.5, 1.0, 0.2, "ln"), W("c", 1.1, 1.6, 0.2, "ln")]
    nat = [W("x", 0.5, 1.0, 0.9, "en"), W("y", 1.1, 1.6, 0.9, "en")]
    runs = detect(tgt, nat, CFG, "ln", "en", lid=lambda s, e: {"ln": 0.9, "en": 0.1})
    assert runs[-1].kind == "unsure" and runs[-1].lid["ln"] == 0.9
    runs = detect(tgt, nat, CFG, "ln", "en", lid=lambda s, e: {"ln": 0.1, "en": 0.9})
    assert runs[-1].kind == "native"


def test_smooth_leaves_real_runs_alone():
    tgt = [W(t, i, i + 0.4, 0.2, "ln") for i, t in enumerate("abc")]
    nat = [W(t, i, i + 0.4, 0.9, "en") for i, t in enumerate("xyz")]
    units = smooth(score_units(tgt, nat, CFG), 2)
    assert all(u.kind == "native" for u in units)


def test_unsure_next_to_native_joins_when_it_leans_native():
    from okiri_speech.codeswitch import Run, _join_unsure
    runs = [Run("target", 0, 1, "a", [], 0.9, 0.1), Run("unsure", 1.1, 1.4, "je ne sai", [], 0.5, 0.7),
            Run("native", 1.5, 2.0, "pas comment dire", [], 0.2, 0.9),
            Run("unsure", 2.1, 2.3, "alo", [], 0.8, 0.3)]
    out = _join_unsure(runs, 0.5)
    assert [r.kind for r in out] == ["target", "native", "native", "unsure"]
