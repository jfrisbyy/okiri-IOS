import copy
import datetime as dt
import json
import os
import unittest

from checks import audit, retire
from checks.common import MARKETING, load_config
from checks.item import load_item, claims
from checks.run import compact, run_checks
from checks.store import MemoryStore
from checks.tests.helpers import ES, fr_script, load
from checks.tests.schema_check import errors
from checks.tests.test_gates import CFG, NOW, VCFG, live_judges
from checks.tests.test_store_item import as_es

ESC = load(os.path.join(ES, "es.json"))
SCHEMA = load(os.path.join(MARKETING, "contracts", "check-report.schema.json"))
FR_DIRS = sorted(d for d in os.listdir(os.path.join(MARKETING, "content", "fr")) if d[:2].isdigit())


class RunTest(unittest.TestCase):
    def test_every_fr_item_gets_a_valid_report(self):
        st = MemoryStore()
        for name in FR_DIRS:
            rep = run_checks(load_item(fr_script(name)), cfg=CFG, cfg_variants=VCFG, now=NOW, pre_render=True,
                             judges=live_judges(), store=st)
            self.assertEqual(errors(rep, SCHEMA), [], name)
            self.assertEqual([g["gate"] for g in rep["gates"]][-1], "rubric")
            expected = set(CFG["content_types"][rep["type"]]["gates"])
            if claims(load_item(fr_script(name))):  # listed claims are always fact-checked
                expected.add("facts")
            self.assertEqual({g["gate"] for g in rep["gates"]}, expected)
            if rep["status"] == "fail":
                self.assertTrue(rep["reasons"])
                self.assertFalse(rep["publishable"])
        self.assertEqual(len(st.read("checks/reports")), len(FR_DIRS))
        by = {r["id"]: r for r in st.read("checks/reports")}
        self.assertEqual(by["fr-02-news"]["status"], "fail")  # single-sourced facts
        self.assertTrue(by["fr-02-news"]["owner_review_required"])
        self.assertTrue(by["fr-04-phrase"]["promotable"])
        self.assertFalse(by["fr-05-song"]["promotable"])

    def test_spanish_config_runs_the_same_gates(self):
        rep = run_checks(load_item(as_es(load(fr_script("04-phrase")))), cfg=CFG, cfg_variants=VCFG, now=NOW,
                         pre_render=True, judges=live_judges(), store=MemoryStore(), lang_cfg=ESC)
        self.assertEqual(rep["account"], "@okiries")
        self.assertEqual(rep["status"], "pass", rep["reasons"])
        self.assertTrue(any("structure reference" in w or "golden" in w for w in rep["warnings"]) or rep["scores"])

    def test_short_inherits_the_parent(self):
        st = MemoryStore()
        run_checks(load_item(fr_script("04-phrase")), cfg=CFG, cfg_variants=VCFG, now=NOW, pre_render=True,
                   judges=live_judges(), store=st)
        short = {"id": "fr-04-phrase~short", "lang": "fr", "type": "short", "format": "video",
                 "parent": "fr-04-phrase", "group": "fr-04-phrase"}
        rep = run_checks(load_item(short), cfg=CFG, cfg_variants=VCFG, now=NOW, pre_render=True,
                         judges=live_judges(), store=st)
        self.assertEqual(rep["status"], "pass", rep["reasons"])
        self.assertTrue(rep["promotable"])
        self.assertEqual(rep["rights_tier"], "original")
        self.assertTrue(rep["publishable"])
        orphan = dict(short, id="x", parent="nope")
        self.assertEqual(run_checks(load_item(orphan), cfg=CFG, cfg_variants=VCFG, now=NOW, pre_render=True,
                                    judges=live_judges(), store=st)["status"], "fail")

    def test_a_crashing_gate_fails_the_item(self):
        j = live_judges()

        class Boom:
            name, live = "a", True

            def review(self, b):
                raise RuntimeError("judge down")
        j["reviewers"][0] = Boom()
        rep = run_checks(load_item(fr_script("04-phrase")), cfg=CFG, cfg_variants=VCFG, now=NOW, pre_render=True,
                         judges=j, store=MemoryStore())
        self.assertEqual(rep["status"], "fail")
        self.assertIn("gate error", rep["reasons"][0])

    def test_compact_row_is_small(self):
        rep = run_checks(load_item(fr_script("01-viral")), cfg=CFG, cfg_variants=VCFG, now=NOW, pre_render=True,
                         judges=live_judges(), store=MemoryStore(), record=False)
        self.assertLess(len(json.dumps(compact(rep))), 1500)


class AuditTest(unittest.TestCase):
    def published(self, st, n=25, month="2026-11"):
        for i in range(n):
            name = FR_DIRS[i % len(FR_DIRS)]
            st.append("publisher/published", {"item_id": f"fr-{i}", "lang": "fr", "type": "x", "format": "video",
                                               "platform": "tiktok", "published_at": f"{month}-{(i % 27) + 1:02d}T10:00:00Z",
                                               "item": os.path.relpath(fr_script(name), MARKETING)})

    def loader(self, rec):
        it = load_item(os.path.join(MARKETING, rec["item"]))
        it["id"] = rec["item_id"]
        it["group"] = rec["item_id"]
        return it

    def test_sample_is_seeded_and_capped(self):
        rows = [{"item_id": f"i{i}", "lang": "fr"} for i in range(40)]
        a = audit.sample(rows, "2026-11", "fr", 20)
        self.assertEqual(len(a), 20)
        self.assertEqual(a, audit.sample(rows, "2026-11", "fr", 20))
        self.assertNotEqual(a, audit.sample(rows, "2026-10", "fr", 20))

    def test_misses_tighten_numeric_gates(self):
        st = MemoryStore()
        self.published(st)
        j = live_judges(scores={"hook": 3, "clarity": 3, "accuracy": 4, "pacing": 4})  # mean 3.5 passes today
        rep = audit.monthly_audit("2026-11", store=st, apply=True, loader=self.loader, now=NOW, judges=j,
                                  pre_render=True)
        self.assertEqual(rep["languages"]["fr"]["sampled"], 20)
        self.assertIn("facts", rep["gate_misses"])  # the single-sourced news and story facts
        keys = {p["key"] for p in rep["proposals"] if p.get("auto")}
        self.assertNotIn("rubric.pass_mean", keys)
        self.assertTrue(any(p["gate"] == "facts" and not p["auto"] for p in rep["proposals"]))
        self.assertIsNotNone(st.get_doc("checks/audits/2026-11"))
        md = audit.render_markdown(rep)
        self.assertIn("# Quality audit, 2026-11", md)

    def test_tightening_is_bounded_and_read_back(self):
        st = MemoryStore()
        props = audit.proposals(CFG, {"rubric": 2, "duplicates": 1})
        applied = audit.apply_tightening(st, CFG, props, "2026-11")
        self.assertIn("rubric.pass_mean", applied)
        cfg2 = load_config("checks", store=st)
        self.assertEqual(cfg2["rubric"]["pass_mean"], CFG["rubric"]["pass_mean"] + 0.25)
        self.assertEqual(cfg2["duplicates"]["clip_days"], CFG["duplicates"]["clip_days"] + 7)
        cfg_top = copy.deepcopy(CFG)
        cfg_top["rubric"]["pass_mean"] = CFG["audit"]["tightening"]["rubric.pass_mean"][1]
        p = audit.proposals(cfg_top, {"rubric": 1})
        self.assertFalse(p[0]["auto"])


class RetireTest(unittest.TestCase):
    def rows(self, weeks, weak_views=100, fmts=("viral", "news", "phrase", "song", "story")):
        out = []
        for w in weeks:
            for f in fmts:
                v = weak_views if f == "song" else 1000
                out.append({"week": w, "lang": "fr", "platform": "tiktok", "format": f, "posts": 5, "views": v * 5,
                            "avg_completion": 0.2 if f == "song" and weak_views < 1000 else 0.5, "shares": v * 0.05, "saves": v * 0.05,
                            "follows": v * 0.01})
        return out

    def test_probation_then_retirement_then_retest(self):
        st = MemoryStore()
        weeks = [f"2026-W{w}" for w in range(40, 46)]
        r = retire.evaluate(rows=self.rows(weeks[:2]), store=st, now=NOW, cfg=CFG)
        self.assertEqual(r["formats"]["fr/tiktok/song"]["status"], "probation")
        self.assertEqual(r["formats"]["fr/tiktok/viral"]["status"], "active")
        r = retire.evaluate(rows=self.rows(weeks[:4]), store=st, now=NOW, cfg=CFG)
        self.assertEqual(r["formats"]["fr/tiktok/song"]["status"], "retired")
        self.assertEqual(retire.status_of(st, "fr", "tiktok", "song"), "retired")
        later = NOW + dt.timedelta(days=CFG["retirement"]["retest_after_days"])
        r = retire.evaluate(rows=self.rows(weeks[:4]), store=st, now=later, cfg=CFG)
        self.assertEqual(r["formats"]["fr/tiktok/song"]["status"], "retest")

    def test_recovery_protection_and_minimum(self):
        st = MemoryStore()
        weeks = [f"2026-W{w}" for w in range(40, 46)]
        retire.evaluate(rows=self.rows(weeks[:2]), store=st, now=NOW, cfg=CFG)
        r = retire.evaluate(rows=self.rows(weeks[:2]) + self.rows(weeks[2:4], weak_views=1000), store=st, now=NOW, cfg=CFG)
        self.assertEqual(r["formats"]["fr/tiktok/song"]["status"], "active")
        cfg = copy.deepcopy(CFG)
        cfg["retirement"]["protected"] = ["song"]
        st2 = MemoryStore()
        r = retire.evaluate(rows=self.rows(weeks[:4]), store=st2, now=NOW, cfg=cfg)
        self.assertEqual(r["formats"]["fr/tiktok/song"]["status"], "probation")
        st3 = MemoryStore()
        r = retire.evaluate(rows=self.rows(weeks[:4], fmts=("viral", "news", "song")), store=st3, now=NOW, cfg=CFG)
        self.assertEqual(r["formats"]["fr/tiktok/song"]["status"], "probation")  # keep min_active_formats

    def test_thin_weeks_are_ignored(self):
        rows = [dict(r, posts=1) for r in self.rows(["2026-W40", "2026-W41"])]
        r = retire.evaluate(rows=rows, store=MemoryStore(), now=NOW, cfg=CFG)
        self.assertEqual(r["formats"], {})
        self.assertEqual(retire.iso_week("2026-12-08T00:00:00Z"), "2026-W50")


if __name__ == "__main__":
    unittest.main()
