import json
import os
import subprocess
import sys
import tempfile
import unittest

from checks import golden
from checks.common import MARKETING
from checks.item import load_item
from checks.tests.helpers import fr_script, load

CLI = os.path.join(MARKETING, "checks", "cli.py")
VCLI = os.path.join(MARKETING, "variants", "cli.py")


def run(cli, *args, state):
    env = dict(os.environ, OKIRI_STATE_DIR=state, OKIRI_JUDGE_MODE="mock")
    return subprocess.run([sys.executable, "-I", cli, *args], capture_output=True, text=True, env=env)


class GoldenTest(unittest.TestCase):
    def test_seed_and_add(self):
        with tempfile.TemporaryDirectory() as d:
            out = os.path.join(d, "fr.json")
            doc = golden.seed("fr", out=out)
            self.assertEqual(len(doc["examples"]), len([x for x in os.listdir(os.path.join(MARKETING, "content", "fr")) if x[:2].isdigit()]))
            ex = doc["examples"][0]
            self.assertTrue({"id", "type", "hook", "teaching_moment", "lines", "scores", "why"} <= set(ex))
            golden.add(load_item(fr_script("04-phrase")), {"hook": 5, "clarity": 5, "accuracy": 5, "pacing": 4},
                       "trial winner", duration=27.9, path=out)
            again = load(out)
            self.assertEqual(sum(1 for e in again["examples"] if e["id"] == "fr-04-phrase"), 1)
            self.assertEqual(next(e for e in again["examples"] if e["id"] == "fr-04-phrase")["duration_s"], 27.9)

    def test_committed_golden_set_matches_content(self):
        doc = load(golden.path_for("fr"))
        self.assertEqual({e["type"] for e in doc["examples"]}, {"viral", "news", "story", "phrase", "song", "understand"})


class CliTest(unittest.TestCase):
    def test_check_audit_retire_and_variants(self):
        with tempfile.TemporaryDirectory() as d:
            st = os.path.join(d, "state")
            rep_path = os.path.join(d, "r.json")
            r = run(CLI, "check", fr_script("04-phrase"), "--pre-render", "--json", rep_path, state=st)
            self.assertEqual(r.returncode, 0, r.stdout + r.stderr)  # passes; mock judges are never publishable
            self.assertIn("publishable: False", r.stdout)
            self.assertFalse(load(rep_path)["publishable"])
            self.assertTrue(os.path.exists(os.path.join(st, "checks", "reports.log.jsonl")))
            self.assertTrue(os.path.exists(os.path.join(st, "checks", "fingerprints.log.jsonl")))
            r = run(CLI, "check", fr_script("02-news"), "--pre-render", "--no-record", state=st)
            self.assertEqual(r.returncode, 1)
            self.assertIn("independent source", r.stdout)
            r = run(CLI, "audit", "2026-12", "--md", os.path.join(d, "a.md"), state=st)
            self.assertEqual(r.returncode, 0, r.stderr)
            with open(os.path.join(d, "a.md")) as f:
                self.assertIn("Quality audit", f.read())
            rows = os.path.join(d, "rows.jsonl")
            with open(rows, "w") as f:
                for fmt in ("viral", "phrase", "song"):
                    f.write(json.dumps({"week": "2026-W49", "lang": "fr", "platform": "tiktok", "format": fmt,
                                        "posts": 4, "views": 4000, "avg_completion": 0.5}) + "\n")
            r = run(CLI, "retire", "--rows", rows, state=st)
            self.assertEqual(r.returncode, 0, r.stderr)
            self.assertTrue(os.path.exists(os.path.join(st, "checks", "formats.json")))
            out = os.path.join(d, "variants")
            r = run(VCLI, "derive", fr_script("01-viral"), "--out", out, state=st)
            self.assertEqual(r.returncode, 0, r.stderr)
            manifest = load(os.path.join(out, "variants.json"))
            self.assertEqual(len(manifest["variants"]), 3)
            deck_dir = next(v["id"] for v in manifest["variants"] if v["kind"] == "carousel")
            deck = os.path.join(out, deck_dir, "deck.json")
            self.assertTrue(load(deck)["review"].endswith("REVIEW.md"))
            r = run(CLI, "check", deck, "--pre-render", "--no-record", state=st)
            self.assertEqual(r.returncode, 0, r.stdout)


if __name__ == "__main__":
    unittest.main()
