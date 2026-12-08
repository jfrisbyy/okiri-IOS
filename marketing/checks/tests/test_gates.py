"""Language, facts, sensitivity, rights, duplicates, type and rubric gates, with injected
judges (no network) and an in-memory store."""
import copy
import datetime as dt
import os
import unittest

from checks.common import load_config, load_language
from checks.gates import facts, rights, sensitivity, typespec
from checks.gates.base import Ctx
from checks.judges import (ClaudeClient, KeywordTopicClassifier, LiveReviewer, ReviewFileAuditor, ScriptedJudge,
                           ScriptedReviewer, StructureLinter, make_judges)
from checks.item import load_item
from checks.run import run_checks
from checks.store import MemoryStore
from checks.tests.helpers import ES, fr_script, load
from checks.tests.test_store_item import as_es

NOW = dt.datetime(2026, 12, 8, 9, 0, tzinfo=dt.timezone.utc)
CFG = load_config("checks")
VCFG = load_config("variants")
FR = load_language("fr")
ESC = load(os.path.join(ES, "es.json"))


def live_judges(a="pass", b="pass", scores=None):
    return {"mode": "live", "reviewers": [ScriptedReviewer("a", a), ScriptedReviewer("b", b)],
            "rubric": ScriptedJudge(scores or {"hook": 4, "clarity": 4, "accuracy": 4, "pacing": 4}),
            "topics": [KeywordTopicClassifier(CFG["sensitivity"]["keywords"])]}


def ctx_for(item, judges=None, lang=FR, store=None):
    return Ctx(item, CFG, lang, judges or live_judges(), store or MemoryStore(), NOW, cfg_variants=VCFG)


def check(item, **kw):
    kw.setdefault("judges", live_judges())
    kw.setdefault("store", MemoryStore())
    return run_checks(item, cfg=CFG, cfg_variants=VCFG, now=NOW, pre_render=True, record=kw.pop("record", True), **kw)


def gate(rep, name):
    return next(g for g in rep["gates"] if g["gate"] == name)


class LanguageGateTest(unittest.TestCase):
    def test_both_reviews_pass(self):
        rep = check(load_item(fr_script("04-phrase")))
        self.assertEqual(gate(rep, "language")["status"], "pass")
        self.assertTrue(rep["publishable"])

    def test_disagreement_fails(self):
        j = live_judges(a="pass", b="fail")
        j["reviewers"][1].issues = [{"where": "voice:2", "text": "x", "problem": "calque", "fix": "y"}]
        rep = check(load_item(fr_script("04-phrase")), judges=j)
        g = gate(rep, "language")
        self.assertEqual(g["status"], "fail")
        self.assertTrue(any("disagree" in r for r in g["reasons"]))
        self.assertTrue(any("calque" in r for r in g["reasons"]))
        self.assertFalse(rep["publishable"])

    def test_reviewer_b_never_sees_the_author_review(self):
        class FakeClient:
            def __init__(self):
                self.calls = []

            def ask(self, system, payload, schema, deep=False):
                self.calls.append((system, payload))
                return {"verdict": "pass", "issues": [], "notes": []}

        fc = FakeClient()
        j = live_judges()
        j["reviewers"] = [LiveReviewer(fc, "a"), LiveReviewer(fc, "b")]
        check(load_item(fr_script("04-phrase")), judges=j)
        (sys_a, pay_a), (sys_b, pay_b) = fc.calls
        self.assertIn("author_review", pay_a)
        self.assertTrue(pay_a["author_review"])
        self.assertNotIn("author_review", pay_b)
        self.assertNotEqual(sys_a, sys_b)
        self.assertIn("French", sys_a)  # filled from languages/fr.json, not hard-coded
        self.assertNotIn("{lang_name}", sys_b)

    def test_mock_reviews_are_never_publishable(self):
        rep = check(load_item(fr_script("04-phrase")), judges=make_judges(CFG, FR, mode="mock"))
        self.assertEqual(rep["mode"], "mock")
        self.assertFalse(rep["publishable"])
        self.assertTrue(any("offline stand-ins" in w for w in rep["warnings"]))

    def test_offline_auditor_flags_open_review_issues(self):
        it = load_item(fr_script("05-song"))
        from checks.gates.language import bundle_for
        b = bundle_for(ctx_for(it))
        r = ReviewFileAuditor().review(b)
        self.assertEqual(r["verdict"], "fail")
        self.assertTrue(any("open issue" in i["problem"] for i in r["issues"]))
        self.assertEqual(StructureLinter().review({"texts": [{"text": "« un", "lang": "target", "where": "x"}]})["verdict"], "fail")

    def test_live_mode_requires_the_key(self):
        cfg = copy.deepcopy(CFG)
        cfg["judges"]["key_env"] = "OKIRI_TEST_KEY_THAT_IS_NOT_SET"
        os.environ.pop("OKIRI_TEST_KEY_THAT_IS_NOT_SET", None)
        with self.assertRaises(RuntimeError):
            ClaudeClient(cfg)


class FactsGateTest(unittest.TestCase):
    def facts_item(self, claims_):
        s = load(fr_script("03-story"))
        s.pop("facts")
        s["claims"] = claims_
        return load_item(s)

    def test_two_domains_pass_one_domain_fails(self):
        ok = facts.run(ctx_for(self.facts_item([{"text": "c", "sources": ["https://a.org/x", "https://news.b.com/y"]}])))
        self.assertEqual(ok["status"], "pass")
        same = facts.run(ctx_for(self.facts_item([{"text": "c", "sources": ["https://www.a.org/x", "https://a.org/y"]}])))
        self.assertEqual(same["status"], "fail")
        self.assertIn("1 independent source", same["reasons"][0])

    def test_news_needs_corroboration(self):
        s = load(fr_script("02-news"))
        self.assertEqual(facts.run(ctx_for(load_item(s)))["status"], "fail")
        s["article"]["corroboration"] = {f: ["https://www.lemonde.fr/x"] for f in s["article"]["facts_used"]}
        self.assertEqual(facts.run(ctx_for(load_item(s)))["status"], "pass")

    def test_no_claims_fails_and_fetcher_used_in_deep(self):
        s = load(fr_script("03-story"))
        s.pop("facts")
        self.assertEqual(facts.run(ctx_for(load_item(s)))["status"], "fail")
        c = ctx_for(self.facts_item([{"text": "c", "sources": ["https://a.org/x", "https://b.org/y"]}]))
        c.deep, c.fetcher = True, lambda u: (u.endswith("x"), "404")
        r = facts.run(c)
        self.assertEqual(r["status"], "fail")
        self.assertIn("no longer resolves", r["reasons"][0])


class SensitivityGateTest(unittest.TestCase):
    def test_news_politics_is_never_auto(self):
        r = sensitivity.run(ctx_for(load_item(fr_script("02-news"))))
        self.assertEqual(r["status"], "pass")
        self.assertIn("politics", r["data"]["never_auto"])
        self.assertTrue(r["data"]["owner_review_required"])

    def test_light_phrase_is_auto(self):
        r = sensitivity.run(ctx_for(load_item(fr_script("04-phrase"))))
        self.assertEqual(r["data"]["topics"], [])
        self.assertFalse(r["data"]["owner_review_required"])

    def test_block_topic_fails(self):
        s = load(fr_script("04-phrase"))
        s["teaching_moment"] += " (a clip about suicide)"
        self.assertEqual(sensitivity.run(ctx_for(load_item(s)))["status"], "fail")

    def test_language_terms_come_from_the_language_file(self):
        s = as_es(load(fr_script("04-phrase")))
        s["voice"]["lines"][2]["text"] += " « test-term-politica »"
        c = ctx_for(load_item(s), lang=ESC)
        c.judges = make_judges(CFG, ESC, mode="mock")
        r = sensitivity.run(c)
        self.assertIn("politics", r["data"]["topics"])


class RightsGateTest(unittest.TestCase):
    def test_tiers_per_type(self):
        cases = {"04-phrase": ("original", True), "01-viral": ("clip_commentary", False),
                 "05-song": ("copyrighted_music", False), "02-news": ("clip_commentary", False)}
        for name, (tier, promo) in cases.items():
            r = rights.run(ctx_for(load_item(fr_script(name))))
            self.assertEqual((r["data"]["rights_tier"], r["data"]["promotable"]), (tier, promo), name)

    def test_licensed_and_problems(self):
        s = load(fr_script("04-phrase"))
        s["sources"]["cafe"] = {"kind": "image", "url": "https://commons.wikimedia.org/x", "license": "CC BY-SA 4.0", "credit": "Photo: A, CC BY-SA"}
        r = rights.run(ctx_for(load_item(s)))
        self.assertEqual((r["data"]["rights_tier"], r["data"]["promotable"]), ("licensed", True))
        s["sources"]["cafe"]["license"] = "CC BY-NC 4.0"
        self.assertEqual(rights.run(ctx_for(load_item(s)))["data"]["rights_tier"], "clip_commentary")
        s["sources"]["cafe"] = {"kind": "image", "url": "https://x.org/a.jpg"}
        r = rights.run(ctx_for(load_item(s)))
        self.assertEqual(r["status"], "fail")
        self.assertIn("without credit", r["reasons"][0])
        s["sources"]["cafe"] = {"kind": "image", "file": "x.jpg"}
        self.assertIn("no URL", rights.run(ctx_for(load_item(s)))["reasons"][0])
        s["sources"]["cafe"] = {"kind": "audio", "music": True, "license": "Commercial Music Library", "url": "https://x"}
        self.assertEqual(rights.run(ctx_for(load_item(s)))["data"]["rights_tier"], "licensed")


class TypeGateTest(unittest.TestCase):
    def run_type(self, s, **kw):
        return typespec.run(ctx_for(load_item(s), **kw))

    def test_fr_scripts_follow_their_type_rules(self):
        for name in ("01-viral", "03-story", "04-phrase", "05-song", "06-understand", "07-viral-en"):
            r = self.run_type(load(fr_script(name)))
            self.assertEqual(r["status"], "pass", (name, r["reasons"]))

    def test_song_lyric_limit(self):
        s = load(fr_script("05-song"))
        s["beats"][0].setdefault("captions", []).append({"t": [0, 1], "text": "Alors on danse"})
        s["beats"][0]["captions"].append({"t": [1, 2], "text": "Alors on chante"})
        r = self.run_type(s)
        self.assertEqual(r["status"], "fail")
        self.assertIn("lyric lines", r["reasons"][0])

    def test_news_freshness_and_source(self):
        s = load(fr_script("02-news"))
        self.assertEqual(self.run_type(s)["status"], "pass")  # published the day before NOW
        s["article"]["published"] = "2026-12-01T10:00:00+01:00"
        self.assertTrue(any("h old" in r for r in self.run_type(s)["reasons"]))
        s["events"] = [e for e in s["events"] if e["type"] != "source"]
        self.assertTrue(any("outlet and publish date" in r for r in self.run_type(s)["reasons"]))

    def test_understand_key_line_without_subtitle(self):
        s = load(fr_script("06-understand"))
        for b in s["beats"]:
            for c in b.get("captions", []):
                if c.get("key"):
                    c["sub"] = "to stand someone up"
        self.assertIn("subtitle before the reveal", " ".join(self.run_type(s)["reasons"]))

    def test_credits_required(self):
        s = load(fr_script("01-viral"))
        for e in s["events"]:
            if e["type"] == "endcard":
                e["credits"] = []
        self.assertIn("no credits", " ".join(self.run_type(s)["reasons"]))

    def test_pronunciation_trap(self):
        s = load(fr_script("04-phrase"))
        s["type"] = "pronunciation"
        self.assertIn("trap.word", " ".join(self.run_type(s)["reasons"]))
        s["trap"] = {"word": "ciné"}
        self.assertEqual(self.run_type(s)["status"], "pass")

    def test_pin_rules(self):
        item = {"id": "p", "lang": "fr", "type": "pin", "format": "pin",
                "pin": {"title": "x" * 120, "description": "d", "alt": "a", "link": "http://evil.example/x"}}
        r = typespec.run(Ctx(item, CFG, FR, live_judges(), MemoryStore(), NOW, cfg_variants=VCFG))
        self.assertIn("title is 120", " ".join(r["reasons"]))
        self.assertIn("https on okiri.app", " ".join(r["reasons"]))


class DuplicatesGateTest(unittest.TestCase):
    def test_same_clip_and_phrase_within_window(self):
        st = MemoryStore()
        first = check(load_item(fr_script("01-viral")), store=st)
        self.assertEqual(first["status"], "pass")
        s = load(fr_script("01-viral"))
        s["id"], s["group"] = "fr-99-viral", "other-idea"
        rep = check(load_item(s), store=st)
        d = gate(rep, "duplicates")
        self.assertEqual(d["status"], "fail")
        self.assertTrue(any("same clip" in r for r in d["reasons"]))
        self.assertTrue(any("same phrase" in r for r in d["reasons"]))

    def test_window_group_and_scope(self):
        st = MemoryStore()
        check(load_item(fr_script("04-phrase")), store=st)
        s = load(fr_script("04-phrase"))
        s["id"], s["parent"] = "fr-04-phrase~ending-loop", "fr-04-phrase"  # a variant: same group
        self.assertEqual(gate(check(load_item(s), store=st), "duplicates")["status"], "pass")
        s["id"], s["group"] = "fr-50-phrase", "g2"
        later = NOW + dt.timedelta(days=CFG["duplicates"]["phrase_days"] + 1)
        rep = run_checks(load_item(s), cfg=CFG, cfg_variants=VCFG, now=later, pre_render=True, judges=live_judges(), store=st)
        self.assertEqual(gate(rep, "duplicates")["status"], "pass")
        es = as_es(load(fr_script("04-phrase")))
        es["id"], es["group"] = "es-04-phrase", "g3"
        rep = run_checks(load_item(es), cfg=CFG, cfg_variants=VCFG, now=NOW, pre_render=True, judges=live_judges(),
                         store=st, lang_cfg=ESC)
        self.assertEqual(gate(rep, "duplicates")["status"], "pass")  # another language's account


class RubricGateTest(unittest.TestCase):
    def test_scripted_judge_threshold(self):
        rep = check(load_item(fr_script("04-phrase")), judges=live_judges(scores={"hook": 2, "clarity": 4, "accuracy": 4, "pacing": 4}))
        g = gate(rep, "rubric")
        self.assertEqual(g["status"], "fail")
        self.assertIn("rubric hook 2 < 3", g["reasons"])

    def test_heuristic_uses_golden_and_gates(self):
        j = live_judges()
        j["rubric"] = None
        rep = check(load_item(fr_script("04-phrase")), judges=j)
        g = gate(rep, "rubric")
        self.assertEqual(g["status"], "pass")
        self.assertIn("fr-04-phrase", g["data"]["golden"])
        self.assertEqual(g["data"]["scores"]["accuracy"], 5)  # live reviews passed
        bad = live_judges(a="fail", b="fail")
        bad["rubric"] = None
        self.assertEqual(gate(check(load_item(fr_script("04-phrase")), judges=bad), "rubric")["data"]["scores"]["accuracy"], 1)

    def test_other_language_falls_back_to_structure_examples(self):
        from checks.gates.rubric import golden_for
        self.assertTrue(golden_for(CFG, "es", "phrase", 3))


if __name__ == "__main__":
    unittest.main()
