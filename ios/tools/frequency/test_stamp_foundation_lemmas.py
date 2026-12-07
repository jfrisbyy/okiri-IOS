"""Tests of ios/tools/stamp_foundation_lemmas.py (FE-5) on synthetic content and a saved answer.

    python3 -I ios/tools/frequency/test_stamp_foundation_lemmas.py

Placeholder words only, for the synthetic language "xx"; no network.
"""
import importlib.util
import io
import json
import os
import sys
import tempfile
import unittest
from contextlib import redirect_stderr, redirect_stdout

HERE = os.path.dirname(os.path.abspath(__file__))
sys.dont_write_bytecode = True  # never leave a __pycache__ in ios/tools
spec = importlib.util.spec_from_file_location("stamp", os.path.join(HERE, "..", "stamp_foundation_lemmas.py"))
stamp = importlib.util.module_from_spec(spec)
spec.loader.exec_module(stamp)

CONTENT = {"version": 1, "skills": [{"id": "s1", "items": [
    {"id": "s1.1", "xx": "aa"}, {"id": "s1.2", "xx": "two words"}, {"id": "s1.3", "xx": "nope"}, {"id": "s1.4", "xx": "zz"}]}]}
ANSWER = {"language": "xx", "lexiconVersion": 2, "items": [
    {"form": "aa", "lemmaId": 3, "band": 2}, {"form": "nope", "lemmaId": None, "band": None}, {"form": "zz", "lemmaId": 4, "band": 9}]}


def write(obj):
    fd, path = tempfile.mkstemp(suffix=".json")
    with os.fdopen(fd, "w", encoding="utf-8") as f:
        json.dump(obj, f)
    return path


def run(*argv):
    err = io.StringIO()
    with redirect_stderr(err), redirect_stdout(io.StringIO()):
        code = stamp.main(list(argv))
    return code, err.getvalue()


class StampTests(unittest.TestCase):
    def test_stamps_single_word_items_with_ids_and_bands_only(self):
        out = os.path.join(tempfile.mkdtemp(), "FoundationLemmaBands.json")
        code, err = run("--language", "xx", "--content", write(CONTENT), "--answers", write(ANSWER), "--out", out)
        self.assertEqual(code, 0, err)
        with open(out, encoding="utf-8") as f:
            data = json.load(f)
        self.assertEqual(data, {"version": 1, "language": "xx", "lexiconVersion": 2, "items": {"s1.1": {"lemmaId": 3, "band": 2}}})
        self.assertNotIn("rank", json.dumps(data))

    def test_refuses_without_a_loaded_lexicon_or_anything_to_stamp(self):
        out = os.path.join(tempfile.mkdtemp(), "out.json")
        code, err = run("--language", "xx", "--content", write(CONTENT), "--answers", write({"lexiconVersion": None, "items": []}), "--out", out)
        self.assertEqual(code, 1)
        self.assertIn("no version", err)
        code, err = run("--language", "xx", "--content", write(CONTENT), "--answers",
                        write({"lexiconVersion": 1, "items": [{"form": "aa", "lemmaId": None, "band": None}]}), "--out", out)
        self.assertEqual(code, 1)
        self.assertFalse(os.path.exists(out))
        code, err = run("--language", "xx", "--content", write(CONTENT), "--out", out)
        self.assertEqual(code, 1, "no endpoint, no key, no answers")


if __name__ == "__main__":
    result = unittest.main(exit=False, verbosity=1).result
    sys.exit(0 if result.wasSuccessful() else 1)
