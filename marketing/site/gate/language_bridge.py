#!/usr/bin/env python3
"""Language gate bridge: runs the checks package's two independent language reviewers on a
site page or a newsletter issue, so pages pass exactly the gate videos pass.

  python3 -I marketing/site/gate/language_bridge.py [--mode mock|live] < bundle.json > result.json

Input: the review bundle (contracts/language-review-bundle.schema.json) plus "lang_cfg" (the
languages/<code>.json object). Output: {"mode", "live", "verdict", "reviews": [...], "topics": [...]}.
Mock mode (the default, from checks.judges.mode) makes no network call and is never live.
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
MARKETING = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, MARKETING)

from checks.common import load_config  # noqa: E402
from checks.judges import make_judges  # noqa: E402


def main(argv):
    mode = None
    if "--mode" in argv:
        mode = argv[argv.index("--mode") + 1]
    payload = json.load(sys.stdin)
    lang_cfg = payload.pop("lang_cfg", {}) or {}
    cfg = load_config("checks")
    judges = make_judges(cfg, lang_cfg, mode=mode)
    bundle = {
        "fill": {"lang_name": lang_cfg.get("name", payload.get("lang", "")), "handle": lang_cfg.get("handle", ""), "standard": lang_cfg.get("standard", "")},
        "lang": payload["lang"], "type": payload["type"], "direction": payload.get("direction", "target"),
        "level": payload.get("level") or "A2-B1", "texts": payload["texts"], "claims": payload.get("claims", []),
        "author_review": payload.get("author_review", ""),
    }
    reviews = [r.review(bundle) for r in judges["reviewers"]]
    topics = []
    for clf in judges["topics"]:
        english = " ".join(t["text"] for t in bundle["texts"] if t["lang"] == "en") + " " + " ".join(bundle["claims"])
        res = clf.classify([t for t in bundle["texts"] if t["lang"] != "en"], {"english": english})
        topics += [t for t in res.get("topics", []) if t not in topics]
    live = bool(reviews) and all(r.get("live") for r in reviews)
    verdict = "pass" if reviews and all(r["verdict"] == "pass" for r in reviews) else "fail"
    json.dump({"mode": judges["mode"], "live": live, "verdict": verdict, "topics": topics,
               "reviews": [{"reviewer": r["reviewer"], "verdict": r["verdict"], "live": r.get("live", False), "issues": r.get("issues", [])[:10], "notes": r.get("notes", [])} for r in reviews]},
              sys.stdout, ensure_ascii=False)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
