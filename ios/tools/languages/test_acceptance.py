#!/usr/bin/env python3
"""Tests for the language acceptance suite: python3 -m unittest ios/tools/languages/test_acceptance.py"""
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import acceptance as A  # noqa: E402


FREQ_OK = """# x
```gate
language: xx
primary_source: FrequencyWords 2018, xx_full.txt
primary_url: https://example.org/list
primary_licence: CC-BY-SA-4.0
licence_url: https://example.org/licence
licence_checked: 2026-12-09 [V]
commercial_use: yes
share_alike: yes
lemmatised: no
lemmatiser: Stanza (Apache-2.0)
version_pin: 2018 release
```
## Sources
## Licence obligations
## Build
## Targets and bands
## Lessons and feed
## Checks
"""

MAP = """# map
## Level by level
### A1
- Grammar (2): `noun-gender`, `personal-a`
- Vocabulary (1): `everyday-vocab`
## Completeness checklist
```coverage
g-nominal-classification | noun-gender | two genders
g-case-system | n/a | No case on nouns
specific | personal-a | marks animate objects
```
## Implementation list
```concepts
noun-gender | Noun gender | grammar | A1 | - | cando.a1.grammar | Gender
personal-a | Personal a | grammar | A1 | noun-gender | cando.a1.grammar | Animate objects
everyday-vocab | Everyday words | vocabulary | A1 | - | cando.a1.grammar | Words
```
"""


class Parsers(unittest.TestCase):
    def test_domains_parse_from_standard(self):
        doms = A.load_domains()
        ids = {d["id"] for d in doms}
        self.assertIn("g-word-order-clauses", ids)
        self.assertIn("p-connected-speech", ids)
        self.assertGreaterEqual(len(doms), 60)
        for d in doms:
            self.assertIn(d["level"], A.LEVELS)
            self.assertIn(d["cat"], A.CATS)

    def test_shared_ids_count(self):
        self.assertEqual(len(A.load_shared_ids()), 103)

    def test_gate_block(self):
        g = A.gate_block(FREQ_OK)
        self.assertEqual(g["language"], "xx")
        self.assertEqual(g["licence_checked"], "2026-12-09 [V]")

    def test_entries_and_fields(self):
        text = ("## A1\n### `noun-gender`\n- **Form:** m and f\n- **Use:** always\n- **Pitfalls:** none\n"
                "- **Teach and prove:** choose the article\n- **Sources:** grammar §2 [I]\n### `x-y`\n- **Form:** a\n")
        e = A.entries(text)
        self.assertEqual(set(e), {"noun-gender", "x-y"})
        v = A.field_values(e["noun-gender"], A.NOTE_FIELDS)
        self.assertEqual(v["Teach and prove"], "choose the article")
        self.assertTrue(A.EVIDENCE.search(v["Sources"]))

    def test_coverage_parse(self):
        rows = A.parse_coverage(MAP)
        self.assertEqual(rows[1][0], "g-case-system")
        self.assertEqual(rows[1][1], [])
        self.assertTrue(rows[1][2].startswith("n/a"))

    def test_licence_normalisation(self):
        self.assertIn(A.normalise_licence("CC BY-SA 4.0"), {"cc-by-sa-4.0"})
        self.assertNotIn(A.normalise_licence("CC BY-NC-SA 4.0"), A.ALLOWED_LICENCES)


class Checks(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.old = A.CURR
        self.addCleanup(setattr, A, "CURR", self.old)
        A.CURR = Path(self.tmp.name)
        for sub in ("notes", "phonology", "frequency", "reviews"):
            (A.CURR / sub).mkdir()
        self.ctx = A.build_context()
        # validate.py is loaded from the real folder; the map lives in the temp one.
        (A.CURR / "xx.md").write_text(MAP, encoding="utf-8")

    def tearDown(self):
        A.CURR = self.old
        self.tmp.cleanup()

    def test_c5_pass_and_nc_fail(self):
        (A.CURR / "frequency" / "xx.md").write_text(FREQ_OK, encoding="utf-8")
        self.assertTrue(A.check_c5(self.ctx, "xx").ok)
        (A.CURR / "frequency" / "xx.md").write_text(FREQ_OK.replace("CC-BY-SA-4.0", "CC BY-NC-SA 4.0"), encoding="utf-8")
        r = A.check_c5(self.ctx, "xx")
        self.assertFalse(r.ok)
        self.assertTrue(any("allowed set" in m for m in r.messages))

    def test_c2_reports_missing_domains_but_accounts_concepts(self):
        r = A.check_c2(self.ctx, "xx")
        self.assertFalse(r.ok)  # most domains have no row in the tiny map
        self.assertFalse(any("not accounted" in m for m in r.messages))
        self.assertTrue(any("g-word-order-clauses has no row" in m for m in r.messages))

    def test_c3_requires_every_entry(self):
        notes = "```gate\nlanguage: xx\nconcepts: 3\n```\n## A1\n### `noun-gender`\n- **Form:** a\n- **Use:** b\n" \
                "- **Pitfalls:** c\n- **Teach and prove:** d\n- **Sources:** e [V-doc]\n"
        (A.CURR / "notes" / "xx.md").write_text(notes, encoding="utf-8")
        r = A.check_c3(self.ctx, "xx")
        self.assertFalse(r.ok)
        self.assertIn("no entry for personal-a", r.messages)

    def test_c6_open_row_fails(self):
        rev = ("```gate\nlanguage: xx\nreviewer_a: a1\nreviewer_b: b1\nindependent: yes\nopen: 0\n```\n"
               "## Reviewer A (linguistic accuracy)\n## Reviewer B (pedagogy and completeness)\n## Disagreement log\n"
               "| # | topic | reviewer A | reviewer B | resolution | reason | status |\n|---|---|---|---|---|---|---|\n"
               "| 1 | t | x | y | z | w | resolved |\n")
        (A.CURR / "reviews" / "xx.md").write_text(rev, encoding="utf-8")
        self.assertTrue(A.check_c6(self.ctx, "xx").ok)
        (A.CURR / "reviews" / "xx.md").write_text(rev.replace("| resolved |", "| open |"), encoding="utf-8")
        self.assertFalse(A.check_c6(self.ctx, "xx").ok)


class RealRepo(unittest.TestCase):
    def test_french_is_shipped_and_configs_parse(self):
        ctx = A.build_context()
        self.assertIn("fr", ctx.swift)
        self.assertTrue(ctx.swift["fr"]["shipped"])
        self.assertIn("fr", ctx.ts_live)
        self.assertEqual(len(ctx.taxonomy), 234)

    def test_all_44_run(self):
        ctx = A.build_context()
        self.assertEqual(len(A.LAUNCH_LANGUAGES), 44)
        self.assertEqual(len(set(A.LAUNCH_LANGUAGES)), 44)
        for code in A.LAUNCH_LANGUAGES:
            row = A.run(ctx, code)
            self.assertIn("C1", row["results"])


if __name__ == "__main__":
    unittest.main()
