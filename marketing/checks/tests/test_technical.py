"""Technical QA on real (tiny, locally generated) media and on render specs built by the
unchanged engine/build_spec.py from synthetic workdirs."""
import copy
import os
import tempfile
import unittest

from checks.common import load_config, load_language
from checks.gates import technical
from checks.gates.base import Ctx
from checks.item import load_item
from checks.media import MediaProbe
from checks.store import MemoryStore
from checks.tests.helpers import build_spec, fr_script, load, make_image, make_video, synth_workdir
from checks.tests.test_gates import NOW, live_judges

CFG = load_config("checks")
VCFG = load_config("variants")
FR = load_language("fr")


def cfg_short_video(dur=2.0):
    c = copy.deepcopy(CFG)
    c["content_types"]["phrase"]["duration_s"] = [1, 60]
    return c


def ctx(item, cfg=None, pre_render=False, deep=False):
    return Ctx(item, cfg or CFG, FR, live_judges(), MemoryStore(), NOW, deep=deep, pre_render=pre_render,
               media=MediaProbe(), cfg_variants=VCFG)


class TechnicalVideoTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.tmp = tempfile.TemporaryDirectory()
        d = cls.tmp.name
        cls.good = make_video(os.path.join(d, "good.mp4"), dur=2.0)
        cls.quiet = make_video(os.path.join(d, "quiet.mp4"), dur=2.0, loud_lufs=-30)
        cls.small = make_video(os.path.join(d, "small.mp4"), dur=2.0, w=720, h=1280)
        cls.work = synth_workdir(load(fr_script("04-phrase")), os.path.join(d, "wd"))
        cls.spec = build_spec(fr_script("04-phrase"), cls.work)

    @classmethod
    def tearDownClass(cls):
        cls.tmp.cleanup()

    def item(self, video, spec=None):
        it = load_item(fr_script("04-phrase"), video=video)
        if spec is not None:
            it["spec_data"] = spec
        return it

    def test_good_render_passes(self):
        r = technical.run(ctx(self.item(self.good), cfg_short_video()))
        self.assertEqual(r["status"], "pass", r["reasons"])
        self.assertAlmostEqual(r["data"]["loudness"]["i"], -14, delta=1.5)
        self.assertEqual(len(r["data"]["frames"]), CFG["technical"]["frames"]["samples"])

    def test_quiet_and_wrong_size_fail(self):
        r = technical.run(ctx(self.item(self.quiet), cfg_short_video()))
        self.assertTrue(any("loudness" in x for x in r["reasons"]), r["reasons"])
        r = technical.run(ctx(self.item(self.small), cfg_short_video()))
        self.assertTrue(any("width is 720" in x for x in r["reasons"]))

    def test_type_duration_and_spec_mismatch(self):
        r = technical.run(ctx(self.item(self.good, self.spec)))  # 2 s render, ~28 s spec, phrase is 15-32 s
        joined = " ".join(r["reasons"])
        self.assertIn("outside 15-32s", joined)
        self.assertIn("truncated render", joined)

    def test_missing_render(self):
        self.assertEqual(technical.run(ctx(self.item(None)))["status"], "fail")
        self.assertEqual(technical.run(ctx(self.item(None), pre_render=True))["status"], "pass")

    def test_black_frames(self):
        p = os.path.join(self.tmp.name, "black.mp4")
        from checks.tests.helpers import ffmpeg
        ffmpeg("-f", "lavfi", "-i", "color=c=black:size=1080x1920:rate=30:duration=2", "-f", "lavfi", "-i",
               "sine=frequency=330:sample_rate=48000:duration=2", "-af", "loudnorm=I=-14:TP=-2", "-c:v", "libx264",
               "-pix_fmt", "yuv420p", "-preset", "ultrafast", "-c:a", "aac", "-ar", "48000", "-shortest", p)
        r = technical.run(ctx(self.item(p), cfg_short_video()))
        self.assertTrue(any("black or flat" in x for x in r["reasons"]))


class SpecChecksTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.tmp = tempfile.TemporaryDirectory()
        cls.specs = {}
        for name in ("01-viral", "02-news", "04-phrase", "06-understand"):
            w = synth_workdir(load(fr_script(name)), os.path.join(cls.tmp.name, name))
            cls.specs[name] = build_spec(fr_script(name), w)

    @classmethod
    def tearDownClass(cls):
        cls.tmp.cleanup()

    def run_spec(self, name, spec):
        it = load_item(fr_script(name))
        it["spec_data"] = spec
        return technical.run(ctx(it, pre_render=True))

    def test_authored_specs_pass_safe_zones_and_timing(self):
        for name, spec in self.specs.items():
            r = self.run_spec(name, spec)
            self.assertEqual(r["status"], "pass", (name, r["reasons"]))
            self.assertGreater(r["data"]["boxes"], 0)

    def test_text_outside_safe_zone_fails(self):
        spec = copy.deepcopy(self.specs["04-phrase"])
        next(o for o in spec["overlays"] if o["kind"] == "swap")["top"] = 120
        r = self.run_spec("04-phrase", spec)
        self.assertTrue(any("outside the safe zone" in x and "top 120" in x for x in r["reasons"]), r["reasons"])
        spec = copy.deepcopy(self.specs["01-viral"])
        spec["captions"][0]["bottom"] = 1700
        self.assertIn("bottom", " ".join(self.run_spec("01-viral", spec)["reasons"]))

    def test_caption_out_of_sync_fails(self):
        spec = copy.deepcopy(self.specs["04-phrase"])
        vc = spec["voiceCaptions"][3]
        vc["words"][0]["start"] = vc["end"] + 2.0
        r = self.run_spec("04-phrase", spec)
        self.assertTrue(any("out of sync" in x for x in r["reasons"]), r["reasons"])
        spec = copy.deepcopy(self.specs["01-viral"])
        cap = next(c for c in spec["captions"] if c.get("tapAt") is not None)
        cap["tapAt"] = cap["end"] + 1
        self.assertIn("tap at", " ".join(self.run_spec("01-viral", spec)["reasons"]))

    def test_softness_warning(self):
        spec = copy.deepcopy(self.specs["04-phrase"])
        for m in spec["media"]:
            m["srcW"], m["srcH"] = 480, 320
        r = self.run_spec("04-phrase", spec)
        self.assertTrue(any(w.startswith("soft:") for w in r["warnings"]))
        self.assertEqual(r["status"], "pass")  # softness only warns


class CarouselPinTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.tmp = tempfile.TemporaryDirectory()

    @classmethod
    def tearDownClass(cls):
        cls.tmp.cleanup()

    def deck_item(self, size, slide_size=None, n=None):
        from variants.carousel import build_deck
        deck, why = build_deck(load(fr_script("01-viral")), FR, size, VCFG)
        self.assertIsNone(why)
        files = [make_image(os.path.join(self.tmp.name, f"{size[1]}_{i}.jpg"), *(slide_size or size))
                 for i in range(n or len(deck["slides"]))]
        return load_item(deck, slides=files)

    def test_rendered_slides_pass(self):
        for size in VCFG["carousel"]["sizes"]:
            r = technical.run(ctx(self.deck_item(size)))
            self.assertEqual(r["status"], "pass", (size, r["reasons"]))

    def test_wrong_slide_size_and_count(self):
        r = technical.run(ctx(self.deck_item([1080, 1350], slide_size=[1080, 1080], n=3)))
        joined = " ".join(r["reasons"])
        self.assertIn("expected 1080x1350", joined)
        self.assertIn("3 rendered slides", joined)

    def test_pin_image(self):
        ok = make_image(os.path.join(self.tmp.name, "pin.jpg"), 1000, 1500)
        bad = make_image(os.path.join(self.tmp.name, "pin_sq.jpg"), 1000, 1000)
        item = {"id": "p", "lang": "fr", "type": "pin", "format": "pin", "pin": {"image": ok}}
        self.assertEqual(technical.run(ctx(item))["status"], "pass")
        item["pin"]["image"] = bad
        self.assertIn("not 2:3", " ".join(technical.run(ctx(item))["reasons"]))


if __name__ == "__main__":
    unittest.main()
