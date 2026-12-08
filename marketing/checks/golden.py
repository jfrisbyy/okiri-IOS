"""The golden set: approved examples the rubric judge scores against, per language
(checks/golden/<lang>.json, committed).

  seed(lang)            from content/<lang>/*/script.json, the owner-approved first batch
  add(item, scores, why) when the owner approves an item on the review page (or a trial
                        Reel wins), it joins the golden set of its type

Each example keeps only what a judge needs: type, direction, hook, teaching moment, the
narration and on-screen lines (already reviewed), the beat plan and, if known, the duration.
"""
import glob
import json
import os

from checks.common import MARKETING, iso, load_json, load_language, now_utc, strip_marks
from checks.item import collect_texts, load_item

GOLDEN_DIR = os.path.join(MARKETING, "checks", "golden")
SEED_SCORES = {"hook": 4, "clarity": 4, "accuracy": 4, "pacing": 4}


def example(item, lang_cfg, scores, why, duration=None):
    s = item.get("script_data") or {}
    hook = next((e.get("text") for e in s.get("events", []) if e["type"] == "hook"), None)
    return {
        "id": item["id"], "type": item["type"],
        "direction": "adaptation" if item.get("source_language", item["lang"]) != item["lang"] else "target",
        "title": s.get("title"), "hook": strip_marks(hook) if hook else None,
        "teaching_moment": s.get("teaching_moment"),
        "beats": [{"id": b["id"], "voice": b.get("voice"), "dur": b.get("dur")} for b in s.get("beats", [])],
        "events": [e["type"] for e in s.get("events", [])],
        "lines": [{"text": t["text"], "lang": t["lang"], "where": t["where"]} for t in collect_texts(item, lang_cfg)][:40],
        "duration_s": duration, "scores": scores, "why": why,
    }


def path_for(lang):
    return os.path.join(GOLDEN_DIR, f"{lang}.json")


def seed(lang, content_dir=None, out=None):
    lang_cfg = load_language(lang)
    examples = []
    for p in sorted(glob.glob(os.path.join(content_dir or os.path.join(MARKETING, "content", lang), "*", "script.json"))):
        item = load_item(p)
        examples.append(example(item, lang_cfg, dict(SEED_SCORES),
                                "owner-approved first batch (template v2), seeded from content/"))
    doc = {"lang": lang, "seeded_from": f"content/{lang}", "updated": iso(now_utc()), "examples": examples}
    with open(out or path_for(lang), "w", encoding="utf-8") as f:
        json.dump(doc, f, ensure_ascii=False, indent=1)
        f.write("\n")
    return doc


def add(item, scores, why, duration=None, path=None):
    p = path or path_for(item["lang"])
    doc = load_json(p, {"lang": item["lang"], "examples": []})
    doc["examples"] = [e for e in doc["examples"] if e["id"] != item["id"]]
    doc["examples"].append(example(item, load_language(item["lang"]), scores, why, duration))
    doc["updated"] = iso(now_utc())
    with open(p, "w", encoding="utf-8") as f:
        json.dump(doc, f, ensure_ascii=False, indent=1)
        f.write("\n")
    return doc
