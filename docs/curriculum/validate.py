#!/usr/bin/env python3
"""Validate a per-language concept map in docs/curriculum/<lang>.md.

Usage: python3 docs/curriculum/validate.py docs/curriculum/es.md [more.md ...]

Reads the shared can-do catalogue from docs/curriculum/can-do.md and the
"Implementation list" of each map (fenced ```concepts blocks, one row per
concept, format described in can-do.md §4). Checks:
  1. every id is kebab-case and unique within the language;
  2. category and level are valid (the five GapCategory values, A1..C2);
  3. every prerequisite resolves to an id in the same map;
  4. no prerequisite sits at a higher level than its dependent;
  5. the prerequisite graph has no cycles;
  6. every can-do id a concept cites exists in can-do.md, and every can-do id
     in can-do.md is served by at least one concept (coverage);
  7. the per-level "- Category (N): `id`, ..." bullets in the level sections
     list exactly the ids of the implementation list for that level and
     category, and N equals the number listed.
Exits non-zero on any error and prints per-level / per-category counts.
"""
import re
import sys
from collections import defaultdict
from pathlib import Path

LEVELS = ["A1", "A2", "B1", "B2", "C1", "C2"]
CATS = ["grammar", "vocabulary", "pronunciation", "phrasing", "register"]
KEBAB = re.compile(r"^[a-z0-9]+(-[a-z0-9]+)*$")
CANDO = re.compile(r"cando\.(a1|a2|b1|b2|c1|c2)\.[a-z-]+")
HERE = Path(__file__).resolve().parent


def load_candos():
    text = (HERE / "can-do.md").read_text(encoding="utf-8")
    ids = set()
    for line in text.splitlines():
        m = re.match(r"^\|\s*`(cando\.[a-z0-9.-]+)`\s*\|", line)
        if m:
            ids.add(m.group(1))
    return ids


def parse_rows(text):
    rows, errors = [], []
    for block in re.finditer(r"```concepts\n(.*?)```", text, re.S):
        for raw in block.group(1).splitlines():
            line = raw.strip()
            if not line or line.startswith("#"):
                continue
            parts = [p.strip() for p in line.split("|")]
            if len(parts) != 7:
                errors.append(f"row has {len(parts)} fields, need 7: {line[:90]}")
                continue
            cid, name, cat, lvl, pre, cando, desc = parts
            prereqs = [] if pre in ("", "-") else [p.strip() for p in pre.split(",") if p.strip()]
            candos = [] if cando in ("", "-") else [c.strip() for c in cando.split(",") if c.strip()]
            rows.append(dict(id=cid, name=name, cat=cat, lvl=lvl, pre=prereqs, cando=candos, desc=desc))
    return rows, errors


def check_bullets(text, by_id, errors):
    """Compare the level sections' category bullets with the implementation list."""
    impl_at = text.find("## Implementation list")
    body = text if impl_at < 0 else text[:impl_at]
    level = None
    seen = defaultdict(set)
    for line in body.splitlines():
        h = re.match(r"^#{2,4} .*?\b(A1|A2|B1|B2|C1|C2)\b", line)
        if h and not line.startswith("#####"):
            level = h.group(1)
            continue
        m = re.match(r"^- (Grammar|Vocabulary|Pronunciation|Phrasing|Register) \((\d+)\): (.*)$", line)
        if m and level:
            cat = m.group(1).lower()
            listed = re.findall(r"`([a-z0-9-]+)`", m.group(3))
            if int(m.group(2)) != len(listed):
                errors.append(f"{level} {cat}: bullet says {m.group(2)} but lists {len(listed)}")
            seen[(level, cat)].update(listed)
    if not seen:
        errors.append("no '- Category (N): `id`, ...' bullets found in the level sections")
        return
    expected = defaultdict(set)
    for r in by_id.values():
        expected[(r["lvl"], r["cat"])].add(r["id"])
    for key in set(expected) | set(seen):
        missing = expected[key] - seen[key]
        extra = seen[key] - expected[key]
        if missing:
            errors.append(f"{key[0]} {key[1]}: in implementation list but not in bullets: {sorted(missing)}")
        if extra:
            errors.append(f"{key[0]} {key[1]}: in bullets but not in implementation list (or wrong level/category): {sorted(extra)}")


def validate(path, candos):
    text = Path(path).read_text(encoding="utf-8")
    rows, errors = parse_rows(text)
    if not rows:
        errors.append("no ```concepts rows found")
    by_id = {}
    for r in rows:
        if not KEBAB.match(r["id"]):
            errors.append(f"not kebab-case: {r['id']}")
        if r["id"] in by_id:
            errors.append(f"duplicate id: {r['id']}")
        by_id[r["id"]] = r
        if r["cat"] not in CATS:
            errors.append(f"{r['id']}: bad category {r['cat']}")
        if r["lvl"] not in LEVELS:
            errors.append(f"{r['id']}: bad level {r['lvl']}")
        if not r["desc"] or not r["name"]:
            errors.append(f"{r['id']}: missing name or description")
        if not r["cando"]:
            errors.append(f"{r['id']}: cites no can-do id")
        for c in r["cando"]:
            if c not in candos:
                errors.append(f"{r['id']}: unknown can-do id {c}")
    for r in rows:
        for p in r["pre"]:
            if p == r["id"]:
                errors.append(f"{r['id']}: lists itself as a prerequisite")
            elif p not in by_id:
                errors.append(f"{r['id']}: prerequisite does not resolve: {p}")
            elif r["lvl"] in LEVELS and by_id[p]["lvl"] in LEVELS and \
                    LEVELS.index(by_id[p]["lvl"]) > LEVELS.index(r["lvl"]):
                errors.append(f"{r['id']} ({r['lvl']}): prerequisite {p} sits higher ({by_id[p]['lvl']})")
    # cycles (iterative DFS)
    state = {}
    for start in by_id:
        if state.get(start):
            continue
        stack = [(start, iter(by_id[start]["pre"]))]
        state[start] = 1
        path_ids = [start]
        while stack:
            node, it = stack[-1]
            nxt = next(it, None)
            if nxt is None:
                state[node] = 2
                stack.pop()
                path_ids.pop()
                continue
            if nxt not in by_id:
                continue
            if state.get(nxt) == 1:
                cyc = path_ids[path_ids.index(nxt):] + [nxt]
                errors.append("cycle: " + " -> ".join(cyc))
            elif not state.get(nxt):
                state[nxt] = 1
                stack.append((nxt, iter(by_id[nxt]["pre"])))
                path_ids.append(nxt)
    used = {c for r in rows for c in r["cando"]}
    for c in sorted(candos - used):
        errors.append(f"can-do not served by any concept: {c}")
    check_bullets(text, by_id, errors)

    counts = defaultdict(lambda: defaultdict(int))
    for r in rows:
        counts[r["lvl"]][r["cat"]] += 1
    print(f"\n{path}: {len(rows)} concepts")
    print("level  " + "  ".join(f"{c[:5]:>5}" for c in CATS) + "  total")
    for lvl in LEVELS:
        print(f"{lvl:5}  " + "  ".join(f"{counts[lvl][c]:>5}" for c in CATS) + f"  {sum(counts[lvl].values()):>5}")
    if errors:
        print(f"FAIL: {len(errors)} error(s)")
        for e in errors:
            print("  - " + e)
    else:
        print("OK: ids unique, prerequisites resolve, none above its dependent, no cycles, can-dos covered, bullets match")
    return not errors


if __name__ == "__main__":
    candos = load_candos()
    if not candos:
        sys.exit("no can-do ids found in can-do.md")
    ok = all([validate(p, candos) for p in sys.argv[1:]])
    sys.exit(0 if ok else 1)
