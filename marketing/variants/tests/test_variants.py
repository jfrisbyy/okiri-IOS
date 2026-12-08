"""Variant derivation, builds through the unchanged engine/build_spec.py, voice merging and
carousel decks. No downloads, no voice credits: synthetic workdirs and ffmpeg tones."""
import copy
import json
import os
import tempfile
import unittest

from checks.common import load_config, load_language, norm_words, strip_marks
from checks.item import collect_texts, load_item
from checks.run import run_checks
from checks.store import MemoryStore
from checks.tests.helpers import ES, build_spec, ffmpeg, fr_script, load, synth_workdir
from checks.tests.test_gates import CFG, NOW, live_judges
from checks.tests.test_store_item import as_es
from variants.build import build_variant, item_descriptor, merge_words
from variants.carousel import build_deck
from variants.derive import derive_variants, plan_from_order

VC = load_config("variants")
FR = load_language("fr")
ESC = load(os.path.join(ES, "es.json"))
COPY = {  # stands in for a reviewed copy sidecar; reuses the script's own reviewed lines
    "hooks": {"question": {"text": "What is she **actually** saying?", "voice": None},
              "bold_claim": {"text": "France has been quoting this since **2013**", "voice": "Listen: « T'es une fille, t'as pas de shampoing ? »"}},
    "ending_question": {"text": "How would **you** say it?", "voice": None},
}


class DeriveTest(unittest.TestCase):
    def test_default_plan_per_type(self):
        for name, want in {"01-viral": ["hook", "ending", "format"], "04-phrase": ["ending", "format", "cut"],
                           "06-understand": ["hook", "ending", "cut"]}.items():
            r = derive_variants(load(fr_script(name)), VC, FR)
            self.assertEqual([v["axis"] for v in r["variants"]], want, name)
            for v in r["variants"]:
                self.assertTrue(v["reuse_voice"])
                self.assertEqual(v["needs_voice"], [])
                self.assertEqual(v["parent"], load(fr_script(name))["id"])
        skipped = {s["spec"].get("format") for s in derive_variants(load(fr_script("06-understand")), VC, FR, n=8)["skipped"] if s["spec"]}
        self.assertIn("card_first", skipped)  # would give the answer away

    def test_copy_driven_variants_and_new_voice(self):
        s = load(fr_script("01-viral"))
        plan = [{"hook": "question"}, {"hook": "bold_claim"}, {"ending": "question"}]
        r = derive_variants(s, VC, FR, plan=plan, copy_=COPY)
        q, b, e = r["variants"]
        self.assertEqual(next(x for x in q["script"]["events"] if x["type"] == "hook")["text"], COPY["hooks"]["question"]["text"])
        self.assertEqual(q["needs_voice"], [])
        self.assertEqual(len(b["needs_voice"]), 1)
        self.assertEqual(b["script"]["beats"][0]["voice"], [len(s["voice"]["lines"])] * 2)
        self.assertEqual(b["voice_chars"], len(COPY["hooks"]["bold_claim"]["voice"]))
        self.assertEqual(next(x for x in e["script"]["events"] if x["type"] == "endcard")["text"], COPY["ending_question"]["text"])
        none = derive_variants(s, VC, FR, plan=plan)
        self.assertEqual(none["variants"], [])
        self.assertTrue(all("copy sidecar" in x["why"] for x in none["skipped"][:3]))

    def test_unsupported_and_parent_untouched(self):
        s = load(fr_script("01-viral"))
        before = json.dumps(s, sort_keys=True)
        r = derive_variants(s, VC, FR, plan=[{"format": "split_screen"}, {"hook": "cold_open"}, {"ending": "loop"}])
        self.assertIn("not supported", r["skipped"][0]["why"])
        self.assertEqual(json.dumps(s, sort_keys=True), before)

    def test_trial_plan_from_the_production_order(self):
        trial = {"variants": [
            {"variant_id": "idea1-v1", "label": "A", "changes": [], "dims": {"hook": "bold_claim", "cut": "standard", "format": "clip_first", "ending": "loop"}},
            {"variant_id": "idea1-v2", "label": "B", "changes": ["hook"], "dims": {"hook": "cold_open", "cut": "standard", "format": "clip_first", "ending": "loop"}},
            {"variant_id": "idea1-v3", "label": "C", "changes": ["format", "ending"], "dims": {"hook": "bold_claim", "cut": "standard", "format": "card_first", "ending": "question"}},
        ]}
        r = derive_variants(load(fr_script("01-viral")), VC, FR, plan=plan_from_order(trial), copy_=COPY)
        ids = [v["id"] for v in r["variants"]]
        self.assertEqual(ids, ["idea1-v1", "idea1-v2", "idea1-v3"])
        a, b, c = r["variants"]
        self.assertEqual(a["dims"], {"ending": "loop"})  # the control keeps the parent's hook line
        self.assertEqual(b["dims"], {"hook": "cold_open", "ending": "loop"})
        self.assertEqual(c["dims"], {"format": "card_first", "ending": "question"})
        self.assertEqual(c["label"], "C")
        no_copy = derive_variants(load(fr_script("01-viral")), VC, FR, plan=plan_from_order(trial))
        self.assertNotIn("idea1-v3", [v["id"] for v in no_copy["variants"]])  # a changed axis must apply


class BuildTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.tmp = tempfile.TemporaryDirectory()
        cls.parents = {}
        for name in ("01-viral", "04-phrase", "05-song", "02-news"):
            w = synth_workdir(load(fr_script(name)), os.path.join(cls.tmp.name, "parent", name))
            cls.parents[name] = (w, build_spec(fr_script(name), w))

    @classmethod
    def tearDownClass(cls):
        cls.tmp.cleanup()

    def build(self, name, plan, **kw):
        s = load(fr_script(name))
        r = derive_variants(s, VC, FR, plan=plan, copy_=kw.pop("copy_", None))
        v = r["variants"][0]
        out = os.path.join(self.tmp.name, "v", v["id"])
        spec_path = build_variant(v, self.parents[name][0], out, VC, **kw)
        return v, load(spec_path), out

    def test_cold_open_starts_on_the_key_moment(self):
        v, spec, _ = self.build("01-viral", [{"hook": "cold_open"}])
        parent = self.parents["01-viral"][1]
        self.assertGreater(spec["duration"], parent["duration"])
        self.assertLessEqual(spec["duration"] - parent["duration"], VC["cold_open"]["max_s"] + 0.01)
        self.assertGreater(spec["media"][0]["from"], parent["media"][0]["from"])
        self.assertEqual(spec["captions"][0]["fr"], parent["captions"][-1]["fr"].replace(" ", " "))

    def test_loop_returns_to_the_first_frame_and_keeps_credits(self):
        v, spec, _ = self.build("04-phrase", [{"ending": "loop"}])
        parent = self.parents["04-phrase"][1]
        self.assertEqual(spec["media"][-1]["src"], parent["media"][0]["src"])
        self.assertFalse(any(o["kind"] == "endcard" for o in spec["overlays"]))
        self.assertTrue(v["caption_credits"])
        self.assertTrue(v["script"]["loop"])

    def test_fast_cut_changes_only_the_cadence(self):
        _, spec, _ = self.build("05-song", [{"cut": "fast"}])
        parent = self.parents["05-song"][1]
        shots = lambda sp: sum(len(m["shots"]) for m in sp["media"])  # noqa: E731
        self.assertGreater(shots(spec), shots(parent))
        self.assertAlmostEqual(spec["duration"], parent["duration"], places=2)
        import build_spec as bs  # the engine module's constants are restored
        self.assertEqual((bs.SHOT_MIN, bs.SHOT_MAX), (1.5, 3.0))

    def test_card_first_opens_on_the_card(self):
        _, spec, _ = self.build("02-news", [{"format": "card_first"}])
        self.assertLess(min(c["start"] for c in spec["cards"]), 1.0)

    def test_new_voice_line_is_appended_to_the_take(self):
        name = "01-viral"
        pw = self.parents[name][0]
        ffmpeg("-f", "lavfi", "-i", "sine=frequency=220:duration=40", "-c:a", "libmp3lame", os.path.join(pw, "voice.mp3"))
        take = os.path.join(self.tmp.name, "take.mp3")
        ffmpeg("-f", "lavfi", "-i", "sine=frequency=440:duration=3", "-c:a", "libmp3lame", take)
        import sys
        sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))), "engine"))
        from align import tokenize_script
        toks = tokenize_script(COPY["hooks"]["bold_claim"]["voice"])
        tw = {"duration": 3.0, "words": [{"w": t["w"], "fr": t["fr"], "i": i, "start": 0.2 + i * 0.3, "end": 0.45 + i * 0.3}
                                         for i, t in enumerate(toks)]}
        twp = os.path.join(self.tmp.name, "take.words.json")
        with open(twp, "w") as f:
            json.dump(tw, f)
        with self.assertRaises(ValueError):
            self.build(name, [{"hook": "bold_claim"}], copy_=COPY)
        v, spec, out = self.build(name, [{"hook": "bold_claim"}], copy_=COPY, new_take={"mp3": take, "words": twp})
        merged = load(os.path.join(out, "voice.words.json"))
        parent_words = load(os.path.join(pw, "voice.words.json"))["words"]
        self.assertEqual(len(merged["words"]), len(parent_words) + len(toks))
        self.assertGreater(merged["words"][len(parent_words)]["start"], 40)
        hook_audio = spec["audio"][0]
        self.assertEqual(hook_audio["src"], "voice.mp3")
        self.assertGreater(hook_audio["from"], 40)  # the hook line plays from the appended take
        self.assertEqual(merge_words({"words": [{"w": "a", "i": 0, "start": 0, "end": 1}]},
                                     {"words": [{"w": "b", "i": 0, "start": 0, "end": 1}]}, 5)["words"][1]["i"], 1)

    def test_variant_item_passes_checks_like_any_item(self):
        v, spec, out = self.build("04-phrase", [{"ending": "loop"}])
        v["review"] = os.path.join(os.path.dirname(fr_script("04-phrase")), "REVIEW.md")
        d = item_descriptor(v, out)
        p = os.path.join(out, "item.json")
        with open(p, "w") as f:
            json.dump(d, f)
        st = MemoryStore()
        run_checks(load_item(fr_script("04-phrase")), cfg=CFG, now=NOW, pre_render=True, judges=live_judges(), store=st)
        rep = run_checks(load_item(p), cfg=CFG, now=NOW, pre_render=True, judges=live_judges(), store=st)
        self.assertEqual(rep["status"], "pass", rep["reasons"])
        self.assertEqual(rep["group"], "fr-04-phrase")  # siblings are not duplicates


class CarouselDeckTest(unittest.TestCase):
    def test_decks_fit_safe_areas_and_reuse_script_text(self):
        for name in ("01-viral", "02-news", "04-phrase", "05-song", "07-viral-en"):
            s = load(fr_script(name))
            corpus = norm_words(strip_marks(json.dumps(s, ensure_ascii=False))) + " " + norm_words(FR["handle"])
            for size in VC["carousel"]["sizes"]:
                deck, why = build_deck(s, FR, size, VC)
                self.assertIsNone(why, name)
                self.assertTrue(VC["carousel"]["slides"]["min"] <= len(deck["slides"]) <= VC["carousel"]["slides"]["max"])
                self.assertEqual(deck["slides"][0]["role"], "hook")
                self.assertEqual(deck["slides"][-1]["role"], "cta")
                safe = VC["carousel"]["safe"][f"{size[0]}x{size[1]}"]
                for sl in deck["slides"]:
                    for el in sl["elements"]:
                        x, y, w, h = el["box"]
                        self.assertGreaterEqual(y, safe["top"])
                        self.assertLessEqual(y + h, safe["bottom"], (name, size, el["role"]))
                        self.assertIn(norm_words(strip_marks(el["text"])), corpus, (name, el["text"]))

    def test_understand_has_too_little_for_a_carousel(self):
        deck, why = build_deck(load(fr_script("06-understand")), FR, [1080, 1350], VC)
        self.assertIsNone(deck)
        self.assertIn("5-7", why)

    def test_deck_passes_the_carousel_gates_and_inherits_rights(self):
        for name, tier in (("04-phrase", "original"), ("05-song", "copyrighted_music")):
            deck, _ = build_deck(load(fr_script(name)), FR, [1080, 1920], VC,
                                 review=os.path.join(os.path.dirname(fr_script(name)), "REVIEW.md"))
            rep = run_checks(load_item(deck), cfg=CFG, now=NOW, pre_render=True, judges=live_judges(), store=MemoryStore())
            self.assertEqual(rep["rights_tier"], tier)
            self.assertEqual(rep["status"], "pass", (name, rep["reasons"]))
            texts = collect_texts(load_item(deck), FR)
            self.assertTrue(all(t["where"].startswith("slide:") for t in texts))

    def test_spanish_deck_uses_the_spanish_account(self):
        deck, _ = build_deck(as_es(load(fr_script("04-phrase"))), ESC, [1080, 1350], VC)
        self.assertEqual(deck["handle"], "@okiries")
        self.assertEqual(deck["langLabel"], "ES")
        self.assertEqual(deck["slides"][-1]["elements"][-2]["text"], "@okiries")
        es = copy.deepcopy(deck)
        self.assertEqual(es["lang"], "es")


if __name__ == "__main__":
    unittest.main()
