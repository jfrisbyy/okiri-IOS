import copy
import datetime as dt
import json
import os
import tempfile
import unittest

from checks.common import load_language, split_quoted
from checks.item import claims, clip_ranges, collect_texts, load_item, narration_is_target, phrase_keys
from checks.store import FileStore, MemoryStore
from checks.tests.helpers import ES, fr_script, load

ES_CFG = load(os.path.join(ES, "es.json"))
FR_CFG = load_language("fr")


def as_es(script):
    s = copy.deepcopy(script)
    s["lang"], s["id"], s["langLabel"], s["handle"] = "es", s["id"].replace("fr-", "es-"), "ES", "@okiries"
    return s


class StoreTest(unittest.TestCase):
    def check_store(self, st):
        st.append("checks/reports", {"id": "a", "ts": "2026-11-01T00:00:00Z"})
        st.append("checks/reports", {"id": "b", "ts": "2026-12-01T00:00:00Z"})
        st.append("checks/reports", {"id": "c"})  # stamped now
        self.assertEqual([r["id"] for r in st.read("checks/reports")], ["a", "b", "c"])
        since = dt.datetime(2026, 11, 15, tzinfo=dt.timezone.utc)
        self.assertEqual([r["id"] for r in st.read("checks/reports", since=since)], ["b", "c"])
        self.assertEqual(st.prune("checks/reports", since), 1)
        self.assertEqual(len(st.read("checks/reports")), 2)
        self.assertEqual(st.get_doc("checks/formats", {"x": 1}), {"x": 1})
        st.put_doc("checks/formats", {"formats": {"fr/tiktok/viral": {"status": "active"}}})
        self.assertEqual(st.get_doc("checks/formats")["formats"]["fr/tiktok/viral"]["status"], "active")
        self.assertEqual(st.read("missing/log"), [])

    def test_memory_store(self):
        self.check_store(MemoryStore())

    def test_file_store_layout(self):
        with tempfile.TemporaryDirectory() as d:
            st = FileStore(d)
            self.check_store(st)
            self.assertTrue(os.path.exists(os.path.join(d, "checks", "reports.log.jsonl")))
            self.assertTrue(os.path.exists(os.path.join(d, "checks", "formats.json")))
            with open(os.path.join(d, "checks", "reports.log.jsonl")) as f:
                line = f.readline()
            self.assertNotIn(" ", line.split('"id"')[0])  # compact rows
            with self.assertRaises(ValueError):
                st.append("../escape", {})


class ItemTest(unittest.TestCase):
    def test_load_script_item(self):
        it = load_item(fr_script("04-phrase"))
        self.assertEqual((it["id"], it["type"], it["format"], it["lang"]), ("fr-04-phrase", "phrase", "video", "fr"))
        self.assertTrue(it["review"].endswith("04-phrase/REVIEW.md"))
        self.assertEqual(it["group"], "fr-04-phrase")

    def test_split_quoted(self):
        spans, rest = split_quoted("[warmly] In class: « tu es », « tu as ». Out loud!")
        self.assertEqual(spans, ["tu es", "tu as"])
        self.assertNotIn("tu es", rest)
        self.assertNotIn("[warmly]", rest)

    def test_texts_english_narration_with_target_spans(self):
        it = load_item(fr_script("01-viral"))
        tx = collect_texts(it, FR_CFG)
        target = [t for t in tx if t["lang"] == "target"]
        self.assertTrue(any(t["text"] == "t'es" for t in target))
        self.assertTrue(any(t["where"].startswith("caption") for t in target))
        en = [t["text"] for t in tx if t["lang"] == "en" and t["where"].startswith("voice")]
        self.assertTrue(all("«" not in t for t in en))
        # trimmed voice lines (not in any beat) are never heard, so never reviewed
        self.assertFalse(any(t["where"] == "voice:0" for t in tx))

    def test_target_narration_routes_by_language_file(self):
        fr_news = load_item(fr_script("02-news"))
        self.assertTrue(narration_is_target(fr_news, FR_CFG))
        es_news = load_item(as_es(load(fr_script("02-news"))))
        self.assertTrue(narration_is_target(es_news, ES_CFG))
        self.assertFalse(narration_is_target(load_item(as_es(load(fr_script("04-phrase")))), ES_CFG))
        adapt = load_item(fr_script("07-viral-en"))
        tx = collect_texts(adapt, FR_CFG)
        self.assertTrue(any(t["lang"] == "source" for t in tx))  # English clip lines
        self.assertTrue(any(t["lang"] == "target" and t["where"].endswith(":sub") for t in tx))

    def test_claims_and_sources(self):
        story = claims(load_item(fr_script("03-story")))
        self.assertTrue(any(len(c["sources"]) >= 2 for c in story))
        news = claims(load_item(fr_script("02-news")))
        self.assertTrue(all(len(c["sources"]) == 1 for c in news))

    def test_phrase_keys_and_clips(self):
        keys = phrase_keys(load_item(fr_script("04-phrase")))
        self.assertIn("on va au cine", keys)
        clips = clip_ranges(load_item(fr_script("01-viral")))
        self.assertTrue(all(u.startswith("dailymotion.com/video/") for u, _, _ in clips))
        self.assertEqual(clip_ranges(load_item(fr_script("04-phrase"))), [])

    def test_descriptor_paths_resolve(self):
        with tempfile.TemporaryDirectory() as d:
            p = os.path.join(d, "item.json")
            with open(p, "w") as f:
                json.dump({"id": "x", "lang": "fr", "type": "pin", "pin": {"image": "pin.jpg"}}, f)
            it = load_item(p)
            self.assertEqual(it["format"], "pin")
            self.assertEqual(it["source_path"], p)


if __name__ == "__main__":
    unittest.main()
