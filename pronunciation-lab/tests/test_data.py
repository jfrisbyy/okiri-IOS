import json
import os
import unicodedata

from okiri_pron import languages, text

D = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "data")


def test_drills_are_well_formed_and_tone_pairs_differ_only_in_tone():
    d = json.load(open(os.path.join(D, "sound_drills.json")))
    for code, body in d.items():
        if code.startswith("_"):
            continue
        lang = languages.get(code)
        for drill in body["drills"]:
            assert drill["sound"] and "pairs" in drill
            words = [w for w, _ in drill["pairs"]]
            assert len(set(words)) == len(words)
            if "tone" in drill["sound"] and lang.tonal:
                stripped = {"".join(text.strip_tone(u, lang) for u in text.units(w)) for w in words}
                assert len(stripped) == 1, (code, words)


def test_phoible_extract_has_sources():
    d = json.load(open(os.path.join(D, "phoible_inventories.json")))
    assert "CC BY 4.0" in d["_source"]
    for code in ("sw", "yo", "ln", "fr"):
        assert d["languages"][code]["phonemes"]
