import copy
from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from validate_primer import InvalidPrimer, validate


def sample():
    symbols = []
    drills = []
    for key in "abcd":
        ex = [{"word": c, "reading": c, "meaning": "test word", "evidence": {
            "source": "c1-lemma", "entry": c, "rank": i + 1}} for i, c in enumerate([key, key + key])]
        symbols.append(dict(id=key, forms=[key], name=key, romanisation=key, system="test", ipa=key,
                            hint="test hint", examples=ex))
        for k in ("symbol-to-sound", "sound-to-symbol"):
            drills.append(dict(kind=k, symbol=key, answer=key, prompt="test prompt"))
    return dict(language="fixture", direction="ltr", system="test", version=1,
                source_refs=[dict(id="fixture", url="https://example.org", checked="2026-12-09", tag="[I]")],
                units=[dict(id="one", title="test", symbols=symbols, drills=drills,
                            reading=dict(text="ab", reading="ab", meaning="example",
                                         tokens=[dict(id=c, form=c) for c in "ab"]))])


class PrimerTests(unittest.TestCase):
    def setUp(self):
        self.data = sample()
        self.unit = self.data["units"][0]

    def test_valid_and_exact_rank(self):
        ranks = {("c1-lemma", e["word"]): {e["evidence"]["rank"]} for s in self.unit["symbols"]
                 for e in s["examples"]}
        self.assertEqual(validate(self.data, ranks=ranks, strict=True)["drills"], 9)
        with self.assertRaisesRegex(InvalidPrimer, "unattested"):
            validate(self.data, ranks={})

    def test_duplicate_id_and_glyph(self):
        for field in ("id", "forms"):
            d = copy.deepcopy(self.data)
            sym = d["units"][0]["symbols"]
            sym[1][field] = sym[0][field]
            with self.assertRaisesRegex(InvalidPrimer, "duplicate"):
                validate(d)

    def test_decoding_checks_identity_actual_form_and_order(self):
        for t in (dict(id="future", form="x"), dict(id="a", form="x"), dict(id="a", form="a")):
            self.unit["reading"]["tokens"][1] = t
            with self.assertRaises(InvalidPrimer):
                validate(self.data)

    def test_rejects_decomposed_and_missing_coverage(self):
        self.unit["title"] = "e\u0301"
        with self.assertRaisesRegex(InvalidPrimer, "non-NFC"):
            validate(self.data)
        self.unit["title"] = "normal"
        self.unit["drills"].pop()
        with self.assertRaisesRegex(InvalidPrimer, "bidirectional"):
            validate(self.data)

    def test_explicit_partial_examples_cannot_qualify(self):
        s = self.unit["symbols"][0]
        s["examples"] = s["examples"][:1]
        with self.assertRaisesRegex(InvalidPrimer, "explain"):
            validate(self.data)
        s["example_hold"] = "Only one word in the approved source."
        self.assertEqual(len(validate(self.data)["holds"]), 1)
        with self.assertRaisesRegex(InvalidPrimer, "holds"):
            validate(self.data, strict=True)

    def test_edited_word_cannot_borrow_another_words_rank(self):
        self.unit["symbols"][0]["examples"][0]["word"] = "other"
        with self.assertRaisesRegex(InvalidPrimer, "different spelling"):
            validate(self.data)

    def test_map_must_contain_the_word_in_the_declared_context(self):
        e = self.unit["symbols"][0]["examples"][0]
        e["evidence"] = dict(source="a1-map", entry="a", section="A1 explicit")
        validate(self.data, plan="A1 explicit: a")
        with self.assertRaisesRegex(InvalidPrimer, "missing explicit"):
            validate(self.data, plan="A1 explicit: x")

    def test_canonical_composition_for_hangul(self):
        s = self.unit["symbols"]
        s[0]["forms"].append("ᄀ")
        s[1]["forms"].append("ᅡ")
        self.unit["reading"].update(text="가", tokens=[dict(id="a", form="ᄀ"), dict(id="b", form="ᅡ")])
        validate(self.data)

    def test_arabic_direction_and_joining_capabilities(self):
        self.data.update(language="ar", direction="rtl")
        for s in self.unit["symbols"]:
            s["joining"] = dict(type="right", isolated="ا", initial=None, medial=None, final="ـا")
        validate(self.data)
        self.unit["symbols"][0]["joining"]["medial"] = "ـاـ"
        with self.assertRaisesRegex(InvalidPrimer, "left joins"):
            validate(self.data)


if __name__ == "__main__":
    unittest.main()
