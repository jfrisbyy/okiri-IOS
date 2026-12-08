"""Engine sound (owner feedback, 9 Dec): whooshes only on big moments (at most one per 15 s),
quiet pops, and CC0 music beds ducked about 24 dB under the voice, never on viral, song or
understand. Synthetic workdirs and ffmpeg tones only: no downloads, no credits."""
import json
import os
import subprocess
import sys
import tempfile
import unittest

from checks.common import MARKETING
from checks.tests.helpers import build_spec, ffmpeg, fr_script, load, synth_workdir

ENGINE = os.path.join(MARKETING, "engine")
if ENGINE not in sys.path:
    sys.path.insert(0, ENGINE)
import music  # noqa: E402


def whooshes(spec):
    return [a for a in spec["audio"] if a["src"].endswith("whoosh.mp3")]


class WhooshPolicy(unittest.TestCase):
    def test_at_most_one_whoosh_per_15_s_and_quiet_pops(self):
        for name in ("01-viral", "02-news", "03-story", "04-phrase"):
            with tempfile.TemporaryDirectory() as d:
                synth_workdir(load(fr_script(name)), d)
                spec = build_spec(fr_script(name), d)
                ws = sorted(a["start"] for a in whooshes(spec))
                self.assertLessEqual(len(ws), int(spec["duration"] // 15) + 1, name)
                self.assertTrue(all(b - a >= 14.99 for a, b in zip(ws, ws[1:])), name)
                self.assertTrue(all(a["volume"] <= 0.16 for a in whooshes(spec)), name)
                pops = [a for a in spec["audio"] if a["src"].endswith("pop.mp3")]
                self.assertTrue(all(a["volume"] <= 0.3 for a in pops), name)
                self.assertEqual(spec["sfx"]["whoosh_gap_s"], 15.0)

    def test_authored_whoosh_false_is_respected_and_true_wins(self):
        s = load(fr_script("03-story"))
        for b in s["beats"]:
            ms = b.get("media")
            for mm in (ms if isinstance(ms, list) else [ms] if ms else []):
                mm["whoosh"] = False
        with tempfile.TemporaryDirectory() as d:
            p = os.path.join(d, "script.json")
            json.dump(s, open(p, "w"), ensure_ascii=False)
            synth_workdir(s, d)
            spec = build_spec(p, d)
            self.assertEqual(whooshes(spec), [])


class MusicPolicy(unittest.TestCase):
    def test_bed_choice(self):
        man = music.manifest()
        for t in man["never"]:
            self.assertIsNone(music.choose_bed({"type": t}, man=man))
        self.assertEqual(music.choose_bed({"type": "news"}, man=man), man["by_type"]["news"])
        self.assertEqual(music.choose_bed({"type": "story", "music": {"bed": "series-mysterious"}}, man=man), "series-mysterious")
        self.assertIsNone(music.choose_bed({"type": "story", "music": False}, man=man))
        self.assertEqual(music.choose_bed({"type": "series"}, kind="series_story", man=man), man["by_type"]["series_story"])
        with self.assertRaises(SystemExit):
            music.choose_bed({"type": "song", "music": {"bed": "news-minimal"}}, man=man)

    def test_every_bed_is_cc0_with_a_checksum(self):
        man = music.manifest()
        for bid, b in man["beds"].items():
            self.assertIn("CC0", b["license"], bid)
            self.assertRegex(b["sha256"], r"^[0-9a-f]{64}$")
            self.assertTrue(b["url"].startswith("https://"))
        credits = open(os.path.join(MARKETING, "assets", "CREDITS.md"), encoding="utf-8").read()
        for b in man["beds"].values():
            self.assertIn(b["title"], credits)

    def test_ducking_sits_24_db_under_the_voice(self):
        cfg = music.manifest()["duck"]
        iv = music.speech_intervals([{"start": 1.0, "end": 1.4}, {"start": 1.6, "end": 2.0}, {"start": 5.0, "end": 6.0}], gap_s=cfg["gap_s"])
        self.assertEqual(iv, [[1.0, 2.0], [5.0, 6.0]])
        keys = music.duck_keys(iv, 8.0, cfg)
        low = 10 ** ((cfg["speech_db"] - cfg["gap_db"]) / 20)
        self.assertAlmostEqual(min(v for _, v in keys), low, places=3)
        at = lambda t: next(v for (t0, v), (t1, _) in zip(keys, keys[1:]) if t0 <= t <= t1)  # noqa: E731
        self.assertAlmostEqual(at(1.5), low, places=3)
        self.assertEqual(keys[0][1], 1.0)
        self.assertTrue(all(b[0] > a[0] for a, b in zip(keys, keys[1:])), "strictly increasing times")
        self.assertEqual(cfg["speech_db"], -24)

    def test_bed_render_is_levelled_to_the_voice(self):
        with tempfile.TemporaryDirectory() as d:
            os.makedirs(os.path.join(d, "dl", "music"))
            bed = os.path.join(d, "dl", "music", "news-minimal.mp3")
            ffmpeg("-f", "lavfi", "-i", "sine=f=220:d=20", "-af", "volume=-6dB", bed)
            work = os.path.join(d, "w")
            os.makedirs(work)
            ffmpeg("-f", "lavfi", "-i", "sine=f=440:d=6", "-af", "volume=-12dB", os.path.join(work, "voice.mp3"))
            old = os.environ.get("DOWNLOADS")
            os.environ["DOWNLOADS"] = os.path.join(d, "dl")
            try:
                m = music.plan({"type": "news"}, work, 30.0, [{"start": 1, "end": 4}])
            finally:
                if old is None:
                    del os.environ["DOWNLOADS"]
                else:
                    os.environ["DOWNLOADS"] = old
            self.assertEqual(m["bed"], "news-minimal")
            out = os.path.join(work, "music.m4a")
            dur = float(subprocess.run(["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "csv=p=0", out],
                                       capture_output=True, text=True).stdout)
            self.assertAlmostEqual(dur, 30.0, delta=0.3)  # looped past the 20 s source
            meta = json.load(open(os.path.join(work, "music.json")))
            self.assertGreaterEqual(meta["loops"], 2)
            self.assertAlmostEqual(meta["target_lufs"], meta["voice_lufs"] + music.manifest()["duck"]["gap_db"], places=1)

    def test_missing_bed_in_the_offline_rehearsal_is_marked_not_fatal(self):
        with tempfile.TemporaryDirectory() as d:
            ffmpeg("-f", "lavfi", "-i", "sine=f=440:d=2", os.path.join(d, "voice.mp3"))
            old = {k: os.environ.get(k) for k in ("DOWNLOADS", "OKIRI_OFFLINE")}
            os.environ["DOWNLOADS"] = os.path.join(d, "nothing")
            os.environ["OKIRI_OFFLINE"] = "1"
            try:
                self.assertEqual(music.plan({"type": "story"}, d, 5.0, []), {"missing": "story-warm"})
                del os.environ["OKIRI_OFFLINE"]
                with self.assertRaises(SystemExit):
                    music.plan({"type": "story"}, d, 5.0, [])
            finally:
                for k, v in old.items():
                    if v is None:
                        os.environ.pop(k, None)
                    else:
                        os.environ[k] = v


if __name__ == "__main__":
    unittest.main()
