#!/usr/bin/env python3
"""Generate or check the French gate map (docs/curriculum/fr.md) from ConceptTaxonomy.swift.

The Swift taxonomy owns every id, name, category, level, prerequisite list and description of
the French map (docs/languages/STANDARD.md §2.1, acceptance check C1-fr). This script reads the
Swift file (never writes it) and:

  python3 ios/tools/languages/fr_map.py            # check: exit 1 and list every field that differs
  python3 ios/tools/languages/fr_map.py --write    # regenerate the `## Implementation list` section

On --write the can-do ids already in fr.md are kept per concept (a concept new to the Swift file
gets the level's `cando.<level>.<category>` id, to be refined by hand); everything else in the
section is rewritten from the Swift file. The rest of fr.md (header, levels, checklist) is left
untouched. Standard library only.
"""
from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
SWIFT = ROOT / "ios" / "Okiri" / "Models" / "ConceptTaxonomy.swift"
FR_MD = ROOT / "docs" / "curriculum" / "fr.md"
LEVELS = ["A1", "A2", "B1", "B2", "C1", "C2"]
CAT_CANDO = {"grammar": "grammar", "vocabulary": "vocabulary", "pronunciation": "phonology",
             "phrasing": "speaking", "register": "speaking"}

CONCEPT = re.compile(
    r'c\("([a-z0-9-]+)",\s*"((?:[^"\\]|\\.)*)",\s*\.(\w+),\s*\.(\w\d),\s*\[([^\]]*)\],\s*'
    r'"((?:[^"\\]|\\.)*)"\)', re.S)


def unescape(s: str) -> str:
    return s.replace('\\"', '"').replace("\\\\", "\\")


def swift_concepts(text: str) -> list[dict]:
    out = []
    for m in CONCEPT.finditer(text):
        pre = re.findall(r'"([a-z0-9-]+)"', m.group(5))
        out.append(dict(id=m.group(1), name=unescape(m.group(2)), cat=m.group(3), lvl=m.group(4),
                        pre=pre, desc=unescape(m.group(6))))
    return out


def recognition_only(text: str) -> set[str]:
    m = re.search(r"recognitionOnlyIds:\s*Set<String>\s*=\s*\[([^\]]*)\]", text)
    return set(re.findall(r'"([a-z0-9-]+)"', m.group(1))) if m else set()


def md_rows(text: str) -> dict[str, dict]:
    """Every row of the ```concepts blocks of fr.md, by id."""
    out = {}
    for block in re.findall(r"```concepts\n(.*?)```", text, re.S):
        for line in block.splitlines():
            if not line.strip() or line.startswith("#"):
                continue
            parts = [p.strip() for p in line.split("|")]
            if len(parts) < 7:
                continue
            cid, name, cat, lvl, pre, cando, desc = parts[0], parts[1], parts[2], parts[3], parts[4], parts[5], "|".join(parts[6:]).strip()
            out[cid] = dict(id=cid, name=name, cat=cat, lvl=lvl,
                            pre=[] if pre in ("-", "") else [p.strip() for p in pre.split(",")],
                            cando=cando, desc=desc)
    return out


def expected_desc(c: dict, rec: set[str]) -> str:
    return c["desc"] + ("; recognition only" if c["id"] in rec else "")


def check(swift: list[dict], rec: set[str], md: dict[str, dict]) -> list[str]:
    msgs = []
    sids = {c["id"] for c in swift}
    for c in swift:
        row = md.get(c["id"])
        if not row:
            msgs.append(f"missing in fr.md: {c['id']}")
            continue
        for k in ("name", "cat", "lvl"):
            if row[k] != c[k]:
                msgs.append(f"{c['id']}: {k} differs (fr.md {row[k]!r}, Swift {c[k]!r})")
        if sorted(row["pre"]) != sorted(c["pre"]):
            msgs.append(f"{c['id']}: prerequisites differ (fr.md {row['pre']}, Swift {c['pre']})")
        if row["desc"] != expected_desc(c, rec):
            msgs.append(f"{c['id']}: description differs")
    for cid in md:
        if cid not in sids:
            msgs.append(f"in fr.md but not in Swift: {cid}")
    return msgs


def render(swift: list[dict], rec: set[str], md: dict[str, dict]) -> str:
    lines = ["## Implementation list", "",
             "One fenced `concepts` block per level, in the seven-field format of `can-do.md` §4:",
             "`id | Display name | category | level | prerequisites | can-do ids | description`. Id, name,",
             "category, level, prerequisites and description are copied from `ConceptTaxonomy.swift` in its",
             "order by `ios/tools/languages/fr_map.py`; only the can-do ids are added here.", ""]
    for lvl in LEVELS:
        cs = [c for c in swift if c["lvl"] == lvl]
        lines.append(f"### {lvl} ({len(cs)} concepts)")
        lines.append("")
        lines.append("```concepts")
        for c in cs:
            row = md.get(c["id"])
            cando = row["cando"] if row else f"cando.{lvl.lower()}.{CAT_CANDO[c['cat']]}"
            pre = ", ".join(c["pre"]) if c["pre"] else "-"
            lines.append(f"{c['id']} | {c['name']} | {c['cat']} | {lvl} | {pre} | {cando} | {expected_desc(c, rec)}")
        lines.append("```")
        lines.append("")
    return "\n".join(lines).rstrip() + "\n"


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--write", action="store_true", help="regenerate the Implementation list section of fr.md")
    a = ap.parse_args(argv)
    swift_text = SWIFT.read_text(encoding="utf-8")
    swift = swift_concepts(swift_text)
    rec = recognition_only(swift_text)
    md_text = FR_MD.read_text(encoding="utf-8")
    md = md_rows(md_text)
    if a.write:
        i = md_text.find("## Implementation list")
        if i < 0:
            print("fr.md has no '## Implementation list' section", file=sys.stderr)
            return 2
        new = md_text[:i] + render(swift, rec, md)
        FR_MD.write_text(new, encoding="utf-8")
        print(f"fr.md: implementation list regenerated from {len(swift)} Swift concepts")
        md = md_rows(new)
    msgs = check(swift, rec, md)
    print(f"Swift concepts: {len(swift)}; fr.md rows: {len(md)}; recognition-only: {sorted(rec)}")
    for m in msgs:
        print(f"  - {m}")
    print("fr.md matches ConceptTaxonomy.swift" if not msgs else f"{len(msgs)} difference(s)")
    return 0 if not msgs else 1


if __name__ == "__main__":
    sys.exit(main())
