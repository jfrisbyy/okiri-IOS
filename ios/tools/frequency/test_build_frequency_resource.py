"""Tests of ios/tools/build_frequency_resource.py (FE-5) on a tiny synthetic source.

    python3 -I ios/tools/frequency/test_build_frequency_resource.py

The fixture (fixtures/synthetic_lexique.tsv) is Lexique-shaped but holds placeholder
words only ("aa", "bb", …) for the synthetic language "xx": no real frequency data is
committed. French runs only to prove its sanity checks are armed.
"""
import csv
import importlib.util
import io
import json
import os
import sys
import tempfile
import unittest
from contextlib import redirect_stderr, redirect_stdout

HERE = os.path.dirname(os.path.abspath(__file__))
TOOL = os.path.join(HERE, "..", "build_frequency_resource.py")
FIX = os.path.join(HERE, "fixtures")
LEXIQUE = os.path.join(FIX, "synthetic_lexique.tsv")
LICENCE = os.path.join(FIX, "synthetic_licence.txt")

sys.dont_write_bytecode = True  # never leave a __pycache__ in ios/tools
spec = importlib.util.spec_from_file_location("build_frequency_resource", TOOL)
tool = importlib.util.module_from_spec(spec)
spec.loader.exec_module(tool)


def read_text(path):
    with open(path, encoding="utf-8") as f:
        return f.read()


def read_tsv(path):
    with open(path, encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE))


class BuildTests(unittest.TestCase):
    def run_tool(self, *extra, language="xx", sanity=("--sanity-forms", "aa,bb", "--sanity-top", "3",
                                                     "--sanity-coverage-at", "2", "--sanity-coverage-range", "0.5,1.0")):
        out = tempfile.mkdtemp()
        argv = ["--language", language, "--source", "Synthetic 1.0", "--lexique", LEXIQUE, "--licence", LICENCE,
                "--built-at", "2026-12-07T00:00:00+00:00", "--out", out, *sanity, *extra]
        err, std = io.StringIO(), io.StringIO()
        with redirect_stderr(err), redirect_stdout(std):
            code = tool.main(argv)
        return code, out, err.getvalue()

    def test_writes_lemmas_forms_provenance_and_licence(self):
        code, out, err = self.run_tool()
        self.assertEqual(code, 0, err)
        self.assertEqual(sorted(os.listdir(out)), ["LICENSE.txt", "PROVENANCE.json", "forms.tsv", "lemmas.tsv"])
        lemmas = {r["lemma"]: r for r in read_tsv(os.path.join(out, "lemmas.tsv"))}
        # Coverage ranks by repaired frequency: aa and aax (500 each, ties by name), then bb (300 + 100).
        self.assertEqual([lemmas[l]["rank"] for l in ("aa", "aax", "bb", "cc", "hh")], ["1", "2", "3", "4", "5"])
        self.assertEqual(lemmas["aa"]["pos"], "DET")       # ART:def
        self.assertEqual(lemmas["hh"]["pos"], "DET")       # ADJ:pos (possessive determiner)
        self.assertEqual(lemmas["cc"]["pos"], "PRON")      # PRO:per
        self.assertEqual(lemmas["bb"]["pos"], "VERB")
        self.assertEqual(lemmas["g"]["flags"], "", "no single-letter rule for a language without one")
        provenance = json.loads(read_text(os.path.join(out, "PROVENANCE.json")))
        self.assertTrue(provenance["repair"])
        self.assertEqual(provenance["language"], "xx")
        self.assertIn("synthetic_lexique.tsv", provenance["inputs"])
        licence = read_text(os.path.join(out, "LICENSE.txt"))
        self.assertIn("CC BY-SA 4.0", licence.splitlines()[0])
        self.assertIn("Attribution-ShareAlike 4.0", licence)

    def test_repair_resplits_freqortho_and_shares_sum_to_one(self):
        code, out, err = self.run_tool()
        self.assertEqual(code, 0, err)
        forms = read_tsv(os.path.join(out, "forms.tsv"))
        aa = {r["lemma"]: float(r["share"]) for r in forms if r["form"] == "aa"}
        self.assertEqual(aa, {"aa": 0.5, "aax": 0.5})
        dd = {r["lemma"]: float(r["share"]) for r in forms if r["form"] == "dd"}
        self.assertEqual(dd, {"dd": 0.5, "ddx": 0.5}, "all-zero rows split equally")
        by_form = {}
        for r in forms:
            by_form[r["form"]] = by_form.get(r["form"], 0) + float(r["share"])
        for form, total in by_form.items():
            self.assertAlmostEqual(total, 1.0, places=4, msg=form)

    def test_without_repair_freqmot_decides(self):
        code, out, err = self.run_tool("--no-repair", sanity=("--sanity-forms", "bb", "--sanity-top", "1",
                                                              "--sanity-coverage-at", "1", "--sanity-coverage-range", "0,1"))
        self.assertEqual(code, 0, err)
        lemmas = {r["lemma"]: r for r in read_tsv(os.path.join(out, "lemmas.tsv"))}
        self.assertEqual(lemmas["bb"]["rank"], "1", "FreqMot alone: bb (400) outranks aa (10)")

    def test_forms_never_carry_ranks_and_skip_multiword_entries(self):
        code, out, err = self.run_tool()
        self.assertEqual(code, 0, err)
        header = read_text(os.path.join(out, "forms.tsv")).splitlines()[0].split("\t")
        self.assertEqual(header, ["form", "lemma", "share", "pos", "syllables"])
        forms = {r["form"] for r in read_tsv(os.path.join(out, "forms.tsv"))}
        self.assertNotIn("ee ff", forms)
        self.assertIn("kk-ll", forms, "a hyphen compound stays one form")
        self.assertIn("bbs", forms)

    def test_reviewed_flags_apply(self):
        flags = tempfile.mkdtemp()
        os.makedirs(os.path.join(flags, "xx"))
        with open(os.path.join(flags, "xx", "teaching_hold.txt"), "w", encoding="utf-8") as f:
            f.write("# reviewed: placeholder\njj\n")
        with open(os.path.join(flags, "xx", "vulgar.txt"), "w", encoding="utf-8") as f:
            f.write("hh  # placeholder\n")
        code, out, err = self.run_tool("--flags-dir", flags)
        self.assertEqual(code, 0, err)
        lemmas = {r["lemma"]: r for r in read_tsv(os.path.join(out, "lemmas.tsv"))}
        self.assertEqual(lemmas["jj"]["flags"], "teaching_hold")
        self.assertEqual(lemmas["hh"]["flags"], "vulgar")
        with open(os.path.join(flags, "xx", "made_up.txt"), "w", encoding="utf-8") as f:
            f.write("aa\n")
        code, _, err = self.run_tool("--flags-dir", flags)
        self.assertEqual(code, 1)
        self.assertIn("unknown flag list", err)

    def test_refuses_a_licence_that_is_not_cc_by_sa(self):
        bad = os.path.join(tempfile.mkdtemp(), "LICENSE.txt")
        with open(bad, "w", encoding="utf-8") as f:
            f.write("All rights reserved.\n")
        out = tempfile.mkdtemp()
        with redirect_stderr(io.StringIO()) as err:
            code = tool.main(["--language", "xx", "--source", "S", "--lexique", LEXIQUE, "--licence", bad, "--out", out])
        self.assertEqual(code, 1)
        self.assertIn("CC BY-SA", err.getvalue())
        self.assertEqual(os.listdir(out), [], "nothing written on refusal")

    def test_sanity_checks_fail_loudly(self):
        code, _, err = self.run_tool(sanity=("--sanity-forms", "jj", "--sanity-top", "3",
                                             "--sanity-coverage-at", "2", "--sanity-coverage-range", "0.5,1.0"))
        self.assertEqual(code, 1)
        self.assertIn("ranked 9", err)
        code, _, err = self.run_tool(sanity=("--sanity-forms", "aa", "--sanity-top", "3",
                                             "--sanity-coverage-at", "2", "--sanity-coverage-range", "0.9,0.95"))
        self.assertEqual(code, 1)
        self.assertIn("coverage at 2 lemmas", err)

    def test_french_sanity_is_armed(self):
        # The synthetic source has none of the French sanity forms: the French build must refuse it.
        code, _, err = self.run_tool(language="fr", sanity=())
        self.assertEqual(code, 1)
        self.assertIn("sanity", err)

    def test_french_single_letters_are_artefacts(self):
        code, out, err = self.run_tool(language="fr")
        self.assertEqual(code, 0, err)
        lemmas = {r["lemma"]: r for r in read_tsv(os.path.join(out, "lemmas.tsv"))}
        self.assertEqual(lemmas["g"]["flags"], "artefact")
        self.assertEqual(lemmas["g"]["rank"], "", "artefacts are unranked")

    def test_norm_matches_the_server_lexicon_key(self):
        # The same cases as backend tests/lexicon_test.ts (normaliseForm): both sides must agree.
        self.assertEqual(tool.norm("Cœur"), "coeur")
        self.assertEqual(tool.norm("ŒUF"), "oeuf")
        self.assertEqual(tool.norm("Æther"), "aether")
        self.assertEqual(tool.norm("l’Aa"), "l'aa")
        self.assertEqual(tool.norm("aa‑bb"), "aa-bb")

    def test_rejects_a_bad_language_code(self):
        with redirect_stderr(io.StringIO()):
            self.assertEqual(tool.main(["--language", "French", "--source", "S", "--lexique", LEXIQUE,
                                        "--licence", LICENCE, "--out", tempfile.mkdtemp()]), 1)


if __name__ == "__main__":
    result = unittest.main(exit=False, verbosity=1).result
    sys.exit(0 if result.wasSuccessful() else 1)
