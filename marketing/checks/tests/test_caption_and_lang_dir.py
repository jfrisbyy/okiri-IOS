"""Integration fixes: the post caption is reviewed with the item, the doubled-word allowance
comes from the language file, and OKIRI_LANGUAGES_DIR can add a fixture language."""
import json
import os
import tempfile
import unittest

from checks.common import MARKETING, load_language
from checks.item import collect_texts, load_item
from checks.judges import StructureLinter, make_judges

FR_SCRIPT = os.path.join(MARKETING, "content", "fr", "04-phrase", "script.json")


class CaptionTexts(unittest.TestCase):
    def test_caption_fields_are_texts_for_both_reviewers(self):
        item = load_item(FR_SCRIPT, caption={"title": "T", "text": "Body line", "alt": "Alt", "hashtags": ["#a", "#b"]})
        where = {t["where"]: t["text"] for t in collect_texts(item, load_language("fr"))}
        self.assertEqual(where["post:title"], "T")
        self.assertEqual(where["post:text"], "Body line")
        self.assertEqual(where["post:alt"], "Alt")
        self.assertEqual(where["post:hashtags"], "#a #b")

    def test_no_caption_no_post_texts(self):
        item = load_item(FR_SCRIPT)
        self.assertFalse([t for t in collect_texts(item, load_language("fr")) if t["where"].startswith("post:")])


class LanguageNeutralLinter(unittest.TestCase):
    def test_doubled_words_flagged_unless_the_language_allows_them(self):
        bundle = {"texts": [{"text": "x nous nous y", "lang": "target", "where": "v"}]}
        self.assertEqual(StructureLinter().review(bundle)["verdict"], "fail")
        self.assertEqual(StructureLinter(["nous nous"]).review(bundle)["verdict"], "pass")

    def test_make_judges_reads_the_allowance_from_the_language_file(self):
        cfg = {"judges": {"mode": "mock"}, "sensitivity": {"keywords": {}}}
        fr = make_judges(cfg, load_language("fr"), mode="mock")["reviewers"][1]
        self.assertIn("nous nous", fr.allowed_doubles)
        other = make_judges(cfg, {"lang": "xx"}, mode="mock")["reviewers"][1]
        self.assertEqual(other.allowed_doubles, set())


class LanguagesDirOverride(unittest.TestCase):
    def test_env_adds_a_fixture_language(self):
        with tempfile.TemporaryDirectory() as d:
            with open(os.path.join(d, "zz.json"), "w") as f:
                json.dump({"lang": "zz", "name": "Fixture"}, f)
            old = os.environ.get("OKIRI_LANGUAGES_DIR")
            os.environ["OKIRI_LANGUAGES_DIR"] = d
            try:
                self.assertEqual(load_language("zz")["name"], "Fixture")
            finally:
                if old is None:
                    del os.environ["OKIRI_LANGUAGES_DIR"]
                else:
                    os.environ["OKIRI_LANGUAGES_DIR"] = old
        with self.assertRaises(FileNotFoundError):
            load_language("zz")


if __name__ == "__main__":
    unittest.main()


class MockRunsStayOutOfGit(unittest.TestCase):
    def test_dry_run_store_reads_both_and_writes_only_the_top(self):
        from checks.store import DryRunStore, FileStore
        with tempfile.TemporaryDirectory() as a, tempfile.TemporaryDirectory() as b:
            base, top = FileStore(a), FileStore(b)
            base.append("checks/reports", {"id": "live"})
            base.put_doc("checks/overrides", {"values": {"x": 1}})
            s = DryRunStore(base, top)
            s.append("checks/reports", {"id": "mock"})
            s.put_doc("checks/formats", {"f": 1})
            self.assertEqual([r["id"] for r in s.read("checks/reports")], ["live", "mock"])
            self.assertEqual([r["id"] for r in base.read("checks/reports")], ["live"])
            self.assertEqual(s.get_doc("checks/overrides")["values"], {"x": 1})
            self.assertIsNone(base.get_doc("checks/formats"))

    def test_mock_run_without_a_store_does_not_touch_committed_state(self):
        from checks.run import run_checks
        state = os.path.join(MARKETING, "state")
        before = sorted(os.path.join(dp, f) for dp, _, fs in os.walk(state) for f in fs)
        old = os.environ.pop("OKIRI_STATE_DIR", None)
        try:
            rep = run_checks(load_item(FR_SCRIPT), mode="mock", pre_render=True)
        finally:
            if old is not None:
                os.environ["OKIRI_STATE_DIR"] = old
        self.assertEqual(rep["mode"], "mock")
        after = sorted(os.path.join(dp, f) for dp, _, fs in os.walk(state) for f in fs)
        self.assertEqual(before, after)


class ClaimsAlwaysChecked(unittest.TestCase):
    def test_facts_gate_runs_for_a_viral_item_that_lists_claims(self):
        from checks.run import run_checks
        from checks.store import MemoryStore
        en = run_checks(load_item(os.path.join(MARKETING, "content", "fr", "07-viral-en", "script.json")), mode="mock", pre_render=True, store=MemoryStore(), record=False)
        self.assertIn("facts", [g["gate"] for g in en["gates"]])
        plain = run_checks(load_item(os.path.join(MARKETING, "content", "fr", "01-viral", "script.json")), mode="mock", pre_render=True, store=MemoryStore(), record=False)
        self.assertNotIn("facts", [g["gate"] for g in plain["gates"]])


class ShortWithCaption(unittest.TestCase):
    def test_a_short_with_its_own_caption_gets_the_language_gate(self):
        from checks.run import run_checks
        from checks.store import MemoryStore
        st = MemoryStore()
        run_checks(load_item(FR_SCRIPT), mode="mock", pre_render=True, store=st)
        short = {"id": "fr-04-phrase~short", "lang": "fr", "type": "short", "format": "video", "parent": "fr-04-phrase", "group": "fr-04-phrase"}
        plain = run_checks(load_item(short), mode="mock", pre_render=True, store=st, record=False)
        self.assertNotIn("language", [g["gate"] for g in plain["gates"]])
        captioned = run_checks(load_item(dict(short, caption={"title": "A new title"})), mode="mock", pre_render=True, store=st, record=False)
        self.assertEqual(captioned["gates"][0]["gate"], "language")
        self.assertFalse(captioned["publishable"])  # mock reviews never publish


class LoopVariantCredits(unittest.TestCase):
    def test_credits_moved_to_the_caption_satisfy_the_type_gate(self):
        import copy
        from checks.run import run_checks
        from checks.store import MemoryStore
        from checks.common import load_json
        s = load_json(os.path.join(MARKETING, "content", "fr", "01-viral", "script.json"))
        bare = copy.deepcopy(s)
        bare["events"] = [e for e in bare["events"] if e["type"] != "endcard"]
        rep = run_checks(load_item(dict(bare, id="t-no-credits")), mode="mock", pre_render=True, store=MemoryStore(), record=False)
        self.assertTrue(any("no credits" in r for r in rep["reasons"]))
        moved = dict(bare, id="t-caption-credits", caption_credits=["Clip: test credit"])
        rep = run_checks(load_item(moved), mode="mock", pre_render=True, store=MemoryStore(), record=False)
        self.assertFalse(any("no credits" in r for r in rep["reasons"]), rep["reasons"])
