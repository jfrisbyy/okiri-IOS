import io
from pathlib import Path
import runpy
import unittest

audit = runpy.run_path(str(Path(__file__).resolve().parents[1] / "tools/audit_frequency.py"))


class FrequencyAuditTest(unittest.TestCase):
    def test_turkish_casing_scope_and_ambiguous_forms(self):
        lemmas = io.StringIO("lemma\tpos\trank\nışık\tNOUN\t1400\niz\tNOUN\t850\niz\tVERB\t1200\n")
        forms = io.StringIO("form\tlemma\tpos\nizli\tiz\tVERB\nizler\tiz\tOTHER\n")
        ranks = audit["read_ranks"](lemmas, forms, "tr")
        skill = {
            "id": "example", "teaching": {"examples": [{"fr": "Işık!"}], "contrast": []},
            "items": [{"id": "example.1", "fr": "IZ", "ex": "İZ ve izli."}],
            "probes": [{"id": "example.p1", "ex": "İzler.", "ask": "Do you remember?"}]
        }
        result = {word: status for word, _, status in audit["screen_skill"](skill, "tr", "A1", ranks)}
        self.assertEqual(result, {"ışık": "all_available_above", "ız": "unmatched", "iz": "mixed_readings",
                                  "ve": "unmatched", "izli": "all_available_above", "izler": "mixed_readings"})
        a2 = dict((word, status) for word, _, status in audit["screen_skill"](skill, "tr", "A2", ranks))
        self.assertEqual(a2["ışık"], "all_available_in_band")
