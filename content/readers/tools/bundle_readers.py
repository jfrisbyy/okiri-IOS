#!/usr/bin/env python3
"""Project the verified graded readers into the iOS bundle, or check the bundled file is in step.

  python3 content/readers/tools/bundle_readers.py            # write ios/Okiri/Resources/GradedReaders.json
  python3 content/readers/tools/bundle_readers.py --check    # exit 1 if the bundled file is missing or stale

Only the sets named in VERIFIED are bundled: the language and level pairs whose readers passed both reviews, the
lexical screen and structural validation (docs/codex/C8-REPORT.md). A reader file of any other language or level
is refused rather than skipped, so a draft copied into content/readers cannot reach the app by being present.
Every file is validated with validate_reader.py first. The app shows a language's readers only while that
language is the learner's active language, so a reader of a language behind the readiness gate is never shown.
Standard library only."""
import argparse
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import validate_reader  # noqa: E402

ROOT = HERE.parents[2]
READERS = ROOT / "content" / "readers"
OUTPUT = ROOT / "ios" / "Okiri" / "Resources" / "GradedReaders.json"
# Pack code -> app code, and the levels that passed. Eight readers per level.
VERIFIED = {"fr": ("fr", ("A1", "A2")), "id": ("id", ("A1", "A2"))}
PER_LEVEL = 8


def project():
    readers, seen = [], set()
    paths = sorted(READERS.glob("*/*.json"))
    for path in paths:
        data = validate_reader.read_json(path)
        words = validate_reader.validate(data, path)
        if data["language"] not in VERIFIED or data["level"] not in VERIFIED[data["language"]][1]:
            raise ValueError(f"{path.relative_to(ROOT)}: {data['language']} {data['level']} is not a verified set")
        key = (data["language"], validate_reader.comparison(data["source"]["work"]), data["source"]["edition"])
        if key in seen:
            raise ValueError(f"{path.relative_to(ROOT)}: this target already has this story from this edition")
        seen.add(key)
        source = data["source"]
        readers.append({
            "id": data["id"], "language": VERIFIED[data["language"]][0], "level": data["level"], "title": data["title"],
            "words": words,
            "source": {"work": source["work"], "author": source["author"], "edition": source["edition"],
                       "year": source["year"], "url": source["url"], "rights": source["rights"],
                       "rightsUrl": source["rights_url"]},
            "paragraphs": data["paragraphs"],
            "glossary": [{"term": g["term"], "meaning": g["meaning_en"]} for g in data["glossary"]],
            "questions": data["questions"], "discussion": data["discussion"],
        })
    for code, (app_code, levels) in VERIFIED.items():
        for level in levels:
            count = sum(r["language"] == app_code and r["level"] == level for r in readers)
            if count != PER_LEVEL:
                raise ValueError(f"{code} {level}: {count} readers, expected {PER_LEVEL}")
    order = {level: i for i, level in enumerate(("A1", "A2", "B1"))}
    readers.sort(key=lambda r: (r["language"], order[r["level"]], r["id"]))
    return json.dumps({"version": 1, "readers": readers}, ensure_ascii=False, indent=1) + "\n", readers


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    try:
        text, readers = project()
    except (OSError, ValueError, TypeError, KeyError) as error:
        print(error, file=sys.stderr)
        return 2
    summary = f"{len(readers)} readers, {sum(r['words'] for r in readers)} story words"
    if args.check:
        if not OUTPUT.exists() or OUTPUT.read_text(encoding="utf-8") != text:
            print(f"{OUTPUT.relative_to(ROOT)} is missing or stale", file=sys.stderr)
            return 1
        print(f"{OUTPUT.name}: in step ({summary})")
        return 0
    OUTPUT.write_text(text, encoding="utf-8")
    print(f"{OUTPUT.relative_to(ROOT)}: {summary}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
