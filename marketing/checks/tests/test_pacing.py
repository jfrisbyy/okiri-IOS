"""Writing and pacing gate (owner, 8 Dec 2026): banned AI-tell patterns, time to the point, dialogue runs,
measured speaking rate, visual holds, the editor pass and the music rule. Synthetic scripts and
timings only: no voice credits."""
import copy
import json
import os
import tempfile
import unittest

from checks.common import MARKETING, load_config, load_language
from checks.gates import pacing
from checks.gates.base import Ctx
from checks.item import load_item
from checks.tests.helpers import fr_script, load

CFG = load_config("checks")
FR = load_language("fr")
SERIES = os.path.join(MARKETING, "content", "fr", "series", "01-quatre-vingts", "script.json")


def series(takes, **extra):
    """A minimal long-form script: narrator + two characters, the given takes."""
    s = {"id": "t-series", "lang": "fr", "type": "series", "format": "explainer",
         "cast": {"narrator": {"voice_id": "n", "lang": "en"}, "a": {"voice_id": "a", "lang": "fr"}, "b": {"voice_id": "b", "lang": "fr"}},
         "chapters": [{"id": "c1", "title": "One"}], "takes": takes, "cards": [], "fx": [],
         "editor_pass": {"by": "test", "words_before": 1000, "words_after": 0}}
    s.update(extra)
    s["editor_pass"]["words_after"] = pacing.word_count(s) or 1
    if not pacing.word_count(s):
        s["editor_pass"]["words_before"] = 1
    return s


def tk(i, speaker, *lines, **kw):
    d = {"id": f"t{i:02d}", "speaker": speaker, "lines": [ln if isinstance(ln, dict) else {"text": ln, "en": "x"} for ln in lines]}
    if i == 1:
        d["chapter"] = "c1"
    d.update(kw)
    return d


def gate(script, workdir=None, spec=None, lang=FR):
    item = load_item(copy.deepcopy(script))
    if workdir:
        item["workdir"] = workdir
    if spec:
        item["spec_data"] = spec
    return pacing.run(Ctx(item, CFG, lang, {}, None, None))


POINT = {"text": "So why does France count like this?", "point": True}


class Banned(unittest.TestCase):
    def test_owner_example_and_the_template_family_fail(self):
        for line in ("That's not a number, that's a pin code.", "Ninety-seven isn't one word. It's a little maths problem.",
                     "Plot twist: it was the Gauls.", "Let that sink in.", "Get it? A cheesy fable.", "Buckle up."):
            r = gate(series([tk(1, "narrator", POINT, line)]))
            self.assertEqual(r["status"], "fail", line)

    def test_soft_patterns_warn_and_imagine_only_as_opener(self):
        r = gate(series([tk(1, "narrator", POINT, "Here's the twist: counting in twenties is old.")]))
        self.assertEqual(r["status"], "pass")
        self.assertTrue(any("signpost" in w for w in r["warnings"]))
        self.assertEqual(gate(series([tk(1, "narrator", {"text": "Imagine a market in 1260.", "point": True})]))["status"], "fail")
        self.assertEqual(gate(series([tk(1, "narrator", POINT, "Now imagine the scribes.")]))["status"], "pass")

    def test_french_template_from_the_language_file(self):
        r = gate(series([tk(1, "narrator", POINT), tk(2, "a", {"text": "Ce n'est pas un nombre, c'est un code.", "en": "x", "key": "nombre"})]))
        self.assertEqual(r["status"], "fail")

    def test_agree_then_fact_and_over_neat_callback(self):
        r = gate(series([tk(1, "narrator", POINT), tk(2, "a", {"text": "Exactement, et les Romains comptaient par dix.", "en": "Exactly, and the Romans counted in tens.", "key": "Romains"})]))
        self.assertTrue(any("agrees, then adds a fact" in x for x in r["reasons"]))
        cb = series([tk(1, "a", {"text": "Zéro six, quatre-vingt-dix-sept.", "en": "x", "key": "six"}), tk(2, "narrator", POINT),
                     tk(3, "b", {"text": "Septante.", "en": "x", "key": "Septante"}), tk(4, "a", {"text": "Zéro six, quatre-vingt-dix-sept !", "en": "x", "info": True})])
        self.assertTrue(any("callback" in w for w in gate(cb)["warnings"]))

    def test_the_performed_sourced_text_is_never_flagged(self):
        s = series([tk(1, "narrator", POINT), tk(2, "a", {"text": "Ce n'est pas un nombre, c'est un code.", "en": "x", "perform": True})])
        self.assertFalse(any("template" in x for x in gate(s)["reasons"]))


class Timing(unittest.TestCase):
    def test_time_to_point_long_and_short(self):
        slow = series([tk(1, "narrator", " ".join(["word"] * 60)), tk(2, "narrator", POINT)])
        r = gate(slow)
        self.assertEqual(r["status"], "fail")
        self.assertGreater(r["data"]["time_to_point_s"], 10)
        fast = series([tk(1, "narrator", POINT, " ".join(["word"] * 60))])
        self.assertLess(gate(fast)["data"]["time_to_point_s"], 1)
        rhyme = dict(series([tk(1, "narrator", "Generations of French kids learned this fable by heart at school, and here it is.", POINT)]), type="rhyme")
        r = gate(rhyme)
        self.assertTrue(any("max 3 s" in x for x in r["reasons"]), r["reasons"])

    def test_no_point_marked_fails(self):
        self.assertTrue(any("point" in x for x in gate(series([tk(1, "narrator", "Hello there.")]))["reasons"]))

    def test_short_hook_must_be_on_screen_by_3_s(self):
        s = load(fr_script("04-phrase"))
        s["editor_pass"] = {"by": "t", "words_before": 1000, "words_after": pacing.word_count(s)}
        self.assertEqual(gate(s)["status"], "pass")
        s["events"][0]["start"] = {"beat": "p1", "t": 0}
        self.assertTrue(any("hook appears" in x for x in gate(s)["reasons"]))

    def test_dialogue_runs(self):
        line = lambda n: {"text": " ".join(["mot"] * n), "en": "x"}  # noqa: E731
        talky = series([tk(1, "narrator", POINT), tk(2, "a", line(10)), tk(3, "b", line(10)), tk(4, "a", line(10))])
        r = gate(talky)
        self.assertTrue(any("of dialogue with no new information" in x for x in r["reasons"]))
        broken = copy.deepcopy(talky)
        broken["takes"][2]["lines"][0]["key"] = "mot"
        self.assertLess(gate(broken)["data"]["longest_dialogue_run_s"], 8)

    def test_measured_rate_floor_and_slow_lines(self):
        s = series([tk(1, "narrator", POINT, " ".join(["word"] * 20)), tk(2, "narrator", " ".join(["list"] * 20))])
        with tempfile.TemporaryDirectory() as d:
            os.makedirs(os.path.join(d, "takes"))
            from checks.gates.pacing import _tokens
            for t, wpm in (("t01", 175), ("t02", 110)):
                text = " ".join(ln["text"] for ln in next(x for x in s["takes"] if x["id"] == t)["lines"])
                toks = _tokens(text)
                step = 60 / wpm
                ws = [{"w": w["w"], "start": round(i * step, 3), "end": round(i * step + step * 0.9, 3)} for i, w in enumerate(toks)]
                with open(os.path.join(d, "takes", f"{t}.words.json"), "w") as f:
                    json.dump({"duration": len(toks) * step, "words": ws}, f)
            r = gate(s, workdir=d)
            self.assertTrue(any("t02 (narrator) speaks at" in x for x in r["reasons"]), r["reasons"])
            self.assertFalse(any("t01" in x for x in r["reasons"]))
            s["takes"][1]["lines"][0]["pace"] = "slow"
            self.assertFalse(any("speaks at" in x for x in gate(s, workdir=d)["reasons"]))

    def test_visual_hold_from_the_built_spec(self):
        s = series([tk(1, "narrator", POINT)])
        spec = {"panels": [{"start": 0, "end": 2}, {"start": 2, "end": 7.5}, {"start": 7.5, "end": 9}]}
        self.assertTrue(any("without a visual change" in x for x in gate(s, spec=spec)["reasons"]))
        spec["panels"][1]["end"] = 6.4
        self.assertTrue(any("without a visual change" in w for w in gate(s, spec=spec)["warnings"]))


class EditorPassAndMusic(unittest.TestCase):
    def test_editor_pass_required_for_series_warning_elsewhere(self):
        s = series([tk(1, "narrator", POINT)])
        del s["editor_pass"]
        self.assertTrue(any("no editor_pass" in x for x in gate(s)["reasons"]))
        p = load(fr_script("04-phrase"))
        r = gate(p)
        self.assertEqual(r["status"], "pass")
        self.assertTrue(any("no editor_pass" in w for w in r["warnings"]))

    def test_stale_and_too_small_cut(self):
        s = series([tk(1, "narrator", POINT, " ".join(["word"] * 40))])
        s["editor_pass"] = {"by": "t", "words_before": 1000, "words_after": 10}
        self.assertTrue(any("stale" in x for x in gate(s)["reasons"]))
        n = pacing.word_count(s)
        s["editor_pass"] = {"by": "t", "words_before": n + 2, "words_after": n}
        self.assertTrue(any("min 20%" in x for x in gate(s)["reasons"]))
        s["editor_pass"]["cut_waived"] = "already tight"
        self.assertEqual(gate(s)["status"], "pass")

    def test_music_off_needs_a_reason(self):
        s = series([tk(1, "narrator", POINT)], music=False)
        self.assertTrue(any("music bed turned off" in w for w in gate(s)["warnings"]))


class Pilots(unittest.TestCase):
    def test_quatre_vingts_revision_2_passes_and_gets_to_the_point(self):
        r = gate(load(SERIES))
        self.assertEqual(r["status"], "pass", r["reasons"])
        self.assertLessEqual(r["data"]["time_to_point_s"], 10)
        self.assertGreaterEqual(r["data"]["editor_cut"], 0.2)
        self.assertLess(r["data"]["duration_est_s"], 180)

    def test_every_short_still_passes(self):
        for name in ("01-viral", "02-news", "03-story", "04-phrase", "05-song", "06-understand", "07-viral-en"):
            self.assertEqual(gate(load(fr_script(name)))["status"], "pass", name)


if __name__ == "__main__":
    unittest.main()
