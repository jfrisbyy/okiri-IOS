"""Rhymes & tales (skill social-rhyme): the type gate (public-domain source, verbatim performance, literal
glosses, meaning, origin, melody rules, sensitive origins), the full check on the pilot, the render spec
through the Series engine (no chapter cards, the rhyme bed, cues, captions.vtt), voice-take reuse for re-edits,
the cue rate limit and our own synthesised cues. No credits, no downloads."""
import copy
import json
import os
import subprocess
import sys
import tempfile
import unittest

from checks.common import MARKETING, load_config, load_language
from checks.gates import typespec
from checks.gates.base import Ctx
from checks.item import collect_texts, load_item, sources
from checks.run import run_checks
from checks.tests.helpers import ffmpeg, load

ENGINE = os.path.join(MARKETING, "engine")
if ENGINE not in sys.path:
    sys.path.insert(0, ENGINE)
import build_spec  # noqa: E402
import music  # noqa: E402
import series_spec  # noqa: E402
from align import tokenize_script  # noqa: E402

PILOT = os.path.join(MARKETING, "content", "fr", "rhyme", "01-corbeau-renard", "script.json")
FR = load_language("fr")
CFG = load_config("checks")


def type_gate(s):
    return typespec.run(Ctx(load_item(copy.deepcopy(s)), CFG, FR, {}, None, None))


def performed(s):
    return [ln for t in s["takes"] for ln in t["lines"] if ln.get("perform") or t.get("perform")]


def synth(script, work, wps=2.6):
    os.makedirs(os.path.join(work, "takes"), exist_ok=True)
    for tk in script["takes"]:
        toks = tokenize_script(series_spec.take_text(tk))
        words, t = [], 0.1
        for i, w in enumerate(toks):
            words.append({"w": w["w"], "fr": w["fr"], "i": i, "start": round(t, 3), "end": round(t + 0.3, 3)})
            t += 1 / wps
        with open(os.path.join(work, "takes", f"{tk['id']}.words.json"), "w") as f:
            json.dump({"duration": t + 0.2, "words": words}, f)
    vm = {vid: {"src": f"img/{vid}.jpg", "w": 1188, "h": 2112, "fit": "cover", "box": None, "credit": series_spec.panel_credit(v)}
          for vid, v in script["visuals"].items()}
    with open(os.path.join(work, "visuals.json"), "w") as f:
        json.dump(vm, f)


class TypeGate(unittest.TestCase):
    def test_pilot_passes_and_every_line_is_verbatim(self):
        s = load(PILOT)
        r = type_gate(s)
        self.assertEqual(r["status"], "pass", r["reasons"])
        src = [typespec._verbatim(x) for x in s["text_source"]["text"]]
        self.assertEqual([typespec._verbatim(ln["text"]) for ln in performed(s) if not ln.get("replay")], src)
        self.assertTrue(all(ln.get("en") for ln in performed(s)))

    def test_rights_and_source_rules(self):
        base = load(PILOT)
        cases = {
            "not verbatim": lambda s: s["takes"][1]["lines"][0].update(text="Maître Corbeau, sur un arbre perché,"),
            "from memory": lambda s: s["text_source"].update(from_memory=True),
            "only public-domain": lambda s: s["text_source"].update(license="CC BY-NC 4.0"),
            "text_source.url missing": lambda s: s["text_source"].pop("url"),
            "no literal gloss": lambda s: s["takes"][1]["lines"][0].pop("en"),
            "recording must be": lambda s: s["performance"].update(recording="commercial"),
            "meaning.en missing": lambda s: s.pop("meaning"),
            "no origin fact": lambda s: [f.pop("origin", None) for f in s["facts"]],
            "melody.license public domain": lambda s: s["performance"].update(mode="sung"),
        }
        for want, mutate in cases.items():
            s = copy.deepcopy(base)
            mutate(s)
            r = type_gate(s)
            self.assertTrue(any(want in x for x in r["reasons"]), (want, r["reasons"]))

    def test_sung_with_a_public_domain_melody_and_our_arrangement(self):
        s = load(PILOT)
        s["performance"]["mode"] = "sung"
        s["melody"] = {"license": "public domain (traditional)", "url": "https://example.invalid/score", "arrangement": "ours"}
        self.assertEqual(type_gate(s)["status"], "pass")

    def test_a_sensitive_origin_goes_to_the_owner(self):
        s = load(PILOT)
        s["sensitivity"] = {"origin_flag": True, "notes": "the later verses describe a killing"}
        rep = run_checks(load_item(s), mode="mock", pre_render=True, record=False)
        self.assertTrue(rep["owner_review_required"])

    def test_texts_sources_and_full_check(self):
        item = load_item(PILOT)
        texts = collect_texts(item, FR)
        self.assertTrue(any(t["lang"] == "target" and t["text"].startswith("Maître corbeau") for t in texts))
        self.assertTrue(any(t["where"] == "meaning:en" for t in texts))
        ids = {s["id"] for s in sources(item)}
        self.assertIn("text_source", ids)
        rep = run_checks(item, mode="mock", pre_render=True, record=False)
        self.assertEqual(rep["status"], "pass", rep["reasons"])
        self.assertEqual(rep["rights_tier"], "licensed")
        self.assertTrue(rep["promotable"])
        self.assertFalse(rep["publishable"], "mock reviews never publish")
        self.assertEqual(load(PILOT)["official"]["account"], "stories")


class Engine(unittest.TestCase):
    def test_spec_through_the_series_engine(self):
        s = load(PILOT)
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
            self.assertEqual(spec["type"], "rhyme")
            self.assertFalse(any(c["card"] for c in spec["chapters"]), "rhymes keep chapters as the chip only")
            self.assertEqual(len(spec["cards"]), 1)
            cues = spec["sfx"]["cues"]
            self.assertTrue(any(c["cue"] == "riser" for c in cues))
            self.assertTrue(all(b["t"] - a["t"] >= s["sfx"]["cue_gap_s"] for a, b in zip(cues, cues[1:])))
            self.assertLessEqual(max(p["end"] - p["start"] for p in spec["panels"][:-1]), 3.5)
            vtt = open(os.path.join(d, "captions.vtt"), encoding="utf-8").read()
            self.assertTrue(vtt.startswith("WEBVTT"))
            self.assertIn("Held a cheese in his beak.", vtt)
        self.assertEqual(music.choose_bed(s, kind="rhyme"), "story-warm")

    def test_cues_are_rate_limited_and_clear_of_whooshes(self):
        audio, kept = build_spec.plan_cues([(1, 10.0, "sting"), (1, 12.0, "sting"), (2, 30.0, "riser"), (1, 30.5, "sting"), (1, 50.0, "sting")],
                                           [49.5], {})
        self.assertEqual([k["t"] for k in kept], [10.0, 30.0])
        riser = next(a for a in audio if a["src"].endswith("riser.mp3"))
        self.assertAlmostEqual(riser["start"], 30.0 - build_spec.RISER_PEAK, places=2)
        self.assertEqual(build_spec.plan_cues([(1, 10.0, "sting")], [], {"sfx": {"cues": False}}), ([], []))

    def test_our_cue_sounds_exist_and_are_small(self):
        for name in ("sting", "riser"):
            p = os.path.join(MARKETING, "assets", "sfx", f"{name}.mp3")
            self.assertLess(os.path.getsize(p), 20000)
            self.assertIn(f"{name}.mp3", open(os.path.join(MARKETING, "assets", "CREDITS.md"), encoding="utf-8").read())

    def test_reuse_takes_cuts_old_audio_word_exactly_and_speeds_it_up(self):
        old = {"voice_tempo": 1.0, "cast": {"narrator": {"voice_id": "n"}},
               "takes": [{"id": "o1", "speaker": "narrator", "lines": [{"text": "One two three."}, {"text": "Four five six."}, {"text": "Seven eight."}]}]}
        new = {"voice_tempo": 1.1, "cast": {"narrator": {"voice_id": "n"}},
               "takes": [{"id": "n1", "speaker": "narrator", "lines": [{"text": "Four five six."}]},
                         {"id": "n2", "speaker": "narrator", "lines": [{"text": "Something new."}]}]}
        with tempfile.TemporaryDirectory() as d:
            ow, nw = os.path.join(d, "old"), os.path.join(d, "new")
            os.makedirs(os.path.join(ow, "takes"))
            ffmpeg("-f", "lavfi", "-i", "sine=f=300:d=4", "-c:a", "libmp3lame", os.path.join(ow, "takes", "o1.mp3"))
            words = [{"w": w, "start": 0.2 + 0.45 * i, "end": 0.2 + 0.45 * i + 0.35} for i, w in
                     enumerate(["One", "two", "three.", "Four", "five", "six.", "Seven", "eight."])]
            with open(os.path.join(ow, "takes", "o1.words.json"), "w") as f:
                json.dump({"duration": 4.0, "words": words}, f)
            rep = series_spec.reuse_takes(new, old, ow, nw)
            self.assertEqual((rep["reused"], rep["new"], rep["chars_to_generate"]), (1, 1, len("Something new.")))
            wj = load(os.path.join(nw, "takes", "n1.words.json"))
            self.assertEqual([w["w"] for w in wj["words"]], ["Four", "five", "six."])
            self.assertAlmostEqual(wj["words"][1]["start"] - wj["words"][0]["start"], 0.45 / 1.1, places=2)
            dur = float(subprocess.run(["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "csv=p=0",
                                        os.path.join(nw, "takes", "n1.mp3")], capture_output=True, text=True).stdout)
            self.assertAlmostEqual(dur, wj["duration"], delta=0.12)
            with self.assertRaises(SystemExit):
                series_spec.reuse_takes(new, old, ow, ow)

    def test_quatre_vingts_revision_2_reuses_most_takes(self):
        r2 = load(os.path.join(MARKETING, "content", "fr", "series", "01-quatre-vingts", "script.json"))
        r1 = copy.deepcopy(r2)  # revision 1 itself lives in git history; its lines are recorded per take
        plan = series_spec.find_reuse(r2, r1)
        self.assertEqual(len(plan), len(r2["takes"]))
        new = [t["id"] for t in r2["takes"] if "reuse_of_r1" not in t]
        self.assertEqual(new, ["t02", "t11", "t14", "t18"])
        self.assertLess(sum(len(series_spec.take_text(t)) for t in r2["takes"] if t["id"] in new), 400)


if __name__ == "__main__":
    unittest.main()
