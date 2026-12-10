#!/usr/bin/env python3
"""Apply drafted rewrites to an authored Foundation pack, then validate; restore the pack if validation fails.

  python3 content/foundation/tools/apply_review_patches.py de content/foundation/reviews/de-proposed-rewrites.jsonl \\
      --only kein-vs-nicht.2,kein-vs-nicht.p3

The patch file holds one JSON object per line (or one JSON array):
  {"id": "<item id | probe id | skill id>", "field": "fr|en|note|ex|exEn|blank|ask|options|alts|teaching.examples.N.fr|…",
   "old": "…", "new": "…"}
`id` is an item ("skill.3"), a probe ("skill.p2") or a skill (for teaching.* fields; N is 1-based). For list fields
(options, alts) old and new are single elements. Lines apply in file order; every `old` must match exactly or nothing
is written. `--only` keeps the lines whose id is listed (a rewrite usually spans several lines of one record, and
some span an item, its probe and a teaching example: take them together).

The *-proposed-rewrites.jsonl files in content/foundation/reviews/ are DRAFTS from the vocabulary-level review
(docs/codex/C2-vocabulary-level-review.md). None is applied. Apply one only after a linguistic and a pedagogy
check of the new sentence, as the Spanish review did. Standard library only."""
import argparse
import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("code")
    parser.add_argument("patches", type=Path)
    parser.add_argument("--only", default="", help="comma-separated record ids to apply")
    args = parser.parse_args()
    pack = ROOT / "content" / "foundation" / f"{args.code}.json"
    text = args.patches.read_text(encoding="utf-8")
    patches = json.loads(text) if text.lstrip().startswith("[") else [json.loads(line) for line in text.splitlines() if line.strip()]
    wanted = {identifier for identifier in args.only.split(",") if identifier}
    if wanted:
        patches = [patch for patch in patches if patch["id"] in wanted]
    raw = pack.read_text(encoding="utf-8")
    data = json.loads(raw)
    index = {}
    for skill in data["skills"]:
        index[skill["id"]] = skill
        for row in skill["items"] + skill["probes"]:
            index[row["id"]] = row
    errors = []
    for number, patch in enumerate(patches):
        node = index.get(patch["id"])
        if node is None:
            errors.append(f"#{number}: unknown id {patch['id']}")
            continue
        parts = patch["field"].split(".")
        try:
            for part in parts[:-1]:
                node = node[int(part) - 1] if part.isdigit() else node[part]
            last = parts[-1]
            current = node[int(last) - 1] if last.isdigit() else node[last]
        except (KeyError, IndexError, TypeError):
            errors.append(f"#{number}: no field {patch['field']} on {patch['id']}")
            continue
        if isinstance(current, list):
            if patch["old"] not in current:
                errors.append(f"#{number}: {patch['id']}.{patch['field']} has no element {patch['old']!r}")
                continue
            current[current.index(patch["old"])] = patch["new"]
        elif current != patch["old"]:
            errors.append(f"#{number}: {patch['id']}.{patch['field']} is {current!r}, not {patch['old']!r}")
        elif last.isdigit():
            node[int(last) - 1] = patch["new"]
        else:
            node[last] = patch["new"]
    if errors:
        print("NOT APPLIED:\n" + "\n".join(errors))
        return 1
    pack.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    for level in ("A1", "A2"):
        check = subprocess.run([sys.executable, str(ROOT / "ios/tools/validate_language_content.py"), str(pack),
                                "--lang", args.code, "--level", level, "--full"], capture_output=True, text=True)
        if check.returncode != 0:
            pack.write_text(raw, encoding="utf-8")
            print(check.stdout[-3000:], check.stderr[-1000:])
            print("VALIDATOR FAILED: pack restored, nothing applied")
            return 1
    print(f"applied {len(patches)} field patches; validator passed A1 and A2")
    return 0


if __name__ == "__main__":
    sys.exit(main())
