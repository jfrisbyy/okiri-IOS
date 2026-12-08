"""Copy sidecars (content/<lang>/<nn-type>/variants.json): every committed one passes the offline
copy check, which refuses new target-language text, long hooks and copy missing from REVIEW.md;
with a sidecar, each idea gets its 2-3 trial variants (alternative hooks and endings) and the
reviewed post caption travels into the variant's check item."""
import copy
import glob
import os
import tempfile
import unittest

from checks.common import MARKETING, load_config, load_language
from checks.item import collect_texts, load_item
from checks.tests.helpers import load
from variants.build import item_descriptor
from variants.derive import check_copy, derive_variants, load_copy, plan_from_order

VC = load_config("variants")
FR = load_language("fr")
SIDE = sorted(glob.glob(os.path.join(MARKETING, "content", "fr", "*", "variants.json")))


def review(script_path):
    return open(os.path.join(os.path.dirname(script_path), "REVIEW.md"), encoding="utf-8").read()


class SidecarTest(unittest.TestCase):
    def test_every_committed_sidecar_passes(self):
        self.assertGreaterEqual(len(SIDE), 7)
        for side in SIDE:
            sp = os.path.join(os.path.dirname(side), "script.json")
            c = load(side)
            self.assertEqual(check_copy(load(sp), c, review(sp)), [], side)
            for k in ("question", "bold_claim"):
                self.assertTrue(c["hooks"][k]["text"], side)
                self.assertIsNone(c["hooks"][k]["voice"], "no new voice take")
            self.assertTrue(c["ending_question"]["text"])
            self.assertTrue(c["caption"]["title"] and c["caption"]["hashtags"])

    def test_check_refuses_new_french_long_hooks_and_unreviewed_copy(self):
        sp = os.path.join(MARKETING, "content", "fr", "01-viral", "script.json")
        s, rv = load(sp), review(sp)
        c = load(os.path.join(os.path.dirname(sp), "variants.json"))
        bad = copy.deepcopy(c)
        bad["hooks"]["question"]["text"] = "Pourquoi « on se casse » ?"
        self.assertTrue(any("not in the script's reviewed lines" in p for p in check_copy(s, bad, rv)))
        bad = copy.deepcopy(c)
        bad["hooks"]["bold_claim"]["text"] = "x" * 80
        self.assertTrue(any("longer than" in p for p in check_copy(s, bad, rv)))
        self.assertTrue(any("no 'Variant copy' section" in p for p in check_copy(s, c, "# no section")))
        bad = copy.deepcopy(c)
        bad["ending_question"]["text"] = "A brand new **question** nobody reviewed"
        self.assertTrue(any("not listed in REVIEW.md" in p for p in check_copy(s, bad, rv)))

    def test_refused_sidecar_is_not_used(self):
        with tempfile.TemporaryDirectory() as d:
            sp = os.path.join(d, "script.json")
            import json
            json.dump(load(os.path.join(MARKETING, "content", "fr", "01-viral", "script.json")), open(sp, "w"), ensure_ascii=False)
            json.dump({"hooks": {"question": {"text": "Ça va « bien » ?"}}}, open(os.path.join(d, "variants.json"), "w"), ensure_ascii=False)
            self.assertEqual(load_copy(sp, VC, load(sp)), {})

    def test_trial_plan_gets_2_to_3_variants_with_the_reviewed_caption(self):
        sp = os.path.join(MARKETING, "content", "fr", "01-viral", "script.json")
        s = load(sp)
        c = load_copy(sp, VC, s)
        trial = {"variants": [
            {"variant_id": "fr-x-v1", "label": "A", "changes": [], "dims": {"hook": "cold_open", "cut": "standard", "format": "clip_first", "ending": "loop"}},
            {"variant_id": "fr-x-v2", "label": "B", "changes": ["hook"], "dims": {"hook": "bold_claim", "cut": "standard", "format": "clip_first", "ending": "loop"}},
            {"variant_id": "fr-x-v3", "label": "C", "changes": ["ending", "cut"], "dims": {"hook": "cold_open", "cut": "fast", "format": "clip_first", "ending": "question"}},
        ]}
        r = derive_variants(s, VC, FR, plan=plan_from_order(trial), copy_=c)
        self.assertEqual([v["id"] for v in r["variants"]], ["fr-x-v1", "fr-x-v2", "fr-x-v3"])
        v2 = r["variants"][1]
        self.assertEqual(next(e for e in v2["script"]["events"] if e["type"] == "hook")["text"], c["hooks"]["bold_claim"]["text"])
        v3 = r["variants"][2]
        self.assertEqual(next(e for e in v3["script"]["events"] if e["type"] == "endcard")["text"], c["ending_question"]["text"])
        for v in r["variants"]:
            self.assertEqual(v["caption"], c["caption"])
            self.assertEqual(v["voice_chars"], 0)
        with tempfile.TemporaryDirectory() as d:
            meta = {k: x for k, x in v2.items() if k != "deck"}
            item = item_descriptor(meta, d)
            self.assertEqual(item["caption"], c["caption"])
            import json
            json.dump(v2["script"], open(os.path.join(d, "script.json"), "w"), ensure_ascii=False)
            texts = {t["where"]: t["text"] for t in collect_texts(load_item(item), FR)}
            self.assertEqual(texts["post:title"], c["caption"]["title"])


if __name__ == "__main__":
    unittest.main()
