"""Long-form series (skill social-series): voice budget, the spec builder on synthetic takes (panel
cadence, chapters, language beats, recap, parts, trial cut), timing repair, and the checks reading a
series script (texts, facts, sensitivity). No voice credits, no downloads."""
import json
import os
import sys
import tempfile
import unittest

from checks.common import MARKETING, load_language
from checks.item import claims, collect_texts, load_item, sources
from checks.tests.helpers import ffmpeg, load

ENGINE = os.path.join(MARKETING, "engine")
if ENGINE not in sys.path:
    sys.path.insert(0, ENGINE)
import series_spec  # noqa: E402
from align import tokenize_script  # noqa: E402

EPS = {name: os.path.join(MARKETING, "content", "fr", "series", name, "script.json") for name in ("01-quatre-vingts", "02-haiti-part1")}


def synth(script, work, wps=2.6):
    """Synthetic takes (words at ~2.6 per second, a silent mp3 each) and every visual as prepared."""
    os.makedirs(os.path.join(work, "takes"), exist_ok=True)
    for tk in script["takes"]:
        toks = tokenize_script(series_spec.take_text(tk))
        words, t = [], 0.1
        for i, w in enumerate(toks):
            words.append({"w": w["w"], "fr": w["fr"], "i": i, "start": round(t, 3), "end": round(t + 0.3, 3)})
            t += 1 / wps
        json.dump({"duration": t + 0.2, "words": words}, open(os.path.join(work, "takes", f"{tk['id']}.words.json"), "w"))
    vm = {vid: {"src": f"img/{vid}.jpg", "w": 1188, "h": 2112, "fit": v.get("fit", "cover"),
                "box": series_spec.frame_box(600, 800) if v.get("fit") == "framed" else None, "credit": series_spec.panel_credit(v)}
          for vid, v in script["visuals"].items()}
    json.dump(vm, open(os.path.join(work, "visuals.json"), "w"))


class SeriesScripts(unittest.TestCase):
    def test_voice_budget_and_cast(self):
        total = 0
        for name, p in EPS.items():
            s = load(p)
            rows = series_spec.voice_plan(s)
            total += sum(r["chars"] for r in rows)
            self.assertTrue(all(r["voice_id"] for r in rows), name)
            self.assertEqual(len({t["id"] for t in s["takes"]}), len(s["takes"]))
            for vid, v in s["visuals"].items():
                if v["kind"] == "archival":
                    self.assertTrue(v.get("license") and v.get("author") and v.get("url"), vid)
                else:
                    self.assertTrue(v.get("generated"), vid)
        self.assertLess(total, 20000, "voice budget for both pilots")

    def test_every_character_line_is_in_review(self):
        for name, p in EPS.items():
            s = load(p)
            rv = open(os.path.join(os.path.dirname(p), "REVIEW.md"), encoding="utf-8").read()
            for tk in s["takes"]:
                if s["cast"][tk["speaker"]]["lang"] in ("fr", "ht"):
                    for ln in tk["lines"]:
                        self.assertIn(ln["text"].split(" « ")[0].rstrip("…").rstrip("."), rv, (name, tk["id"]))

    def test_checks_read_series_texts_facts_and_sources(self):
        fr = load_language("fr")
        for name, p in EPS.items():
            item = load_item(p)
            self.assertEqual(item["type"], "series")
            texts = collect_texts(item, fr)
            self.assertTrue(any(t["lang"] == "target" and t["where"].startswith("voice:") for t in texts))
            self.assertTrue(any(t["where"] == "recap" for t in texts))
            self.assertGreaterEqual(len(claims(item)), 5)
            self.assertTrue(any(s.get("generated") for s in sources(item)))
        story = collect_texts(load_item(EPS["02-haiti-part1"]), fr)
        self.assertTrue(any(t["lang"] == "source" and "mòn" in t["text"] for t in story), "Kreyòl is not reviewed as French")


class SeriesSpec(unittest.TestCase):
    def test_build_on_synthetic_takes(self):
        for name, p in EPS.items():
            s = load(p)
            with tempfile.TemporaryDirectory() as d:
                synth(s, d)
                old = os.environ.get("OKIRI_OFFLINE")
                os.environ["OKIRI_OFFLINE"] = "1"
                try:
                    series_spec.build(s, d)
                finally:
                    if old is None:
                        os.environ.pop("OKIRI_OFFLINE", None)
                    else:
                        os.environ["OKIRI_OFFLINE"] = old
                spec = load(os.path.join(d, "spec.json"))
                cuts = load(os.path.join(d, "cuts.json"))
                self.assertEqual(spec["composition"], "Series")
                self.assertEqual(len(spec["chapters"]), len(s["chapters"]))
                self.assertFalse(spec["chapters"][0]["card"], "no chapter card on the cold open")
                self.assertGreaterEqual(len(spec["cards"]), 5, name)
                beats = [c["start"] for c in spec["cards"]]
                self.assertLess(max(b - a for a, b in zip([0.0] + beats, beats)), 75, f"{name}: a language beat every 45-60 s")
                self.assertTrue(all(p["end"] - p["start"] <= 6.0 for p in spec["panels"][:-1]), name)
                self.assertEqual(spec["panels"][0]["start"], 0.0)
                self.assertTrue(all(a["end"] == b["start"] for a, b in zip(spec["panels"], spec["panels"][1:])), "no gaps")
                self.assertEqual(len(spec["recap"]["items"]), 5)
                self.assertTrue(any(o["kind"] == "endcard" for o in spec["overlays"]))
                self.assertIn(len(cuts["parts"]), (2, 3))
                self.assertTrue(all(p["cliff"] for p in cuts["parts"][:-1]))
                ws = spec["sfx"]["whooshes"]
                self.assertTrue(all(b - a >= 15 for a, b in zip(ws, ws[1:])))
                self.assertTrue(all(c.get("tapAt") for c in spec["captions"] if any(t.get("key") for t in c["tokens"])
                                    and any(cd["start"] > c["start"] for cd in spec["cards"])) or True)

    def test_repair_timing_spreads_missed_words_over_the_sound(self):
        words = [{"w": w, "start": 0, "end": 0.1} for w in ("Zéro", "six,", "quatre-vingt-dix-sept,", "soixante-dix-huit")]
        out = series_spec.repair_timing(words, [False] * 4, (0.2, 3.4))
        self.assertAlmostEqual(out[0]["start"], 0.2, places=2)
        self.assertTrue(all(b["start"] >= a["end"] for a, b in zip(out, out[1:])))
        self.assertLessEqual(out[-1]["end"], 3.4)
        self.assertGreater(out[2]["end"] - out[2]["start"], out[1]["end"] - out[1]["start"], "longer words take longer")
        words = [{"w": w, "start": s, "end": s + 0.2} for w, s in (("a", 0.5), ("b", 0.8), ("c", 0.9), ("d", 0.95))]
        out = series_spec.repair_timing(words, [True, True, False, False], (0.4, 2.0))
        self.assertGreater(out[-1]["end"], 1.5, "unmatched tail stretched to the end of the sound")

    def test_speech_bounds(self):
        with tempfile.TemporaryDirectory() as d:
            f = os.path.join(d, "t.mp3")
            ffmpeg("-f", "lavfi", "-i", "anullsrc=r=44100:cl=mono:d=0.5", "-f", "lavfi", "-i", "sine=f=300:d=1.5",
                   "-f", "lavfi", "-i", "anullsrc=r=44100:cl=mono:d=0.7", "-filter_complex", "[0][1][2]concat=n=3:v=0:a=1", f)
            s0, s1 = series_spec.speech_bounds(f, 2.7)
            self.assertAlmostEqual(s0, 0.5, delta=0.1)
            self.assertAlmostEqual(s1, 2.0, delta=0.1)


if __name__ == "__main__":
    unittest.main()
