"""Validate the Lingala concept graph as written in docs/curriculum/ln.md.

Usage: python3 -I validate.py /home/user/okiri-IOS/docs/curriculum/ln.md

Reads two independent renderings of the map from the document:
  1. the per-level concept tables (| `id` | category | ... | prerequisites | source |)
  2. the Implementation list's c("id", "name", .category, .LEVEL, [prereqs], "desc") lines
and checks:
  - ids are kebab-case and unique within ln
  - every category and level is valid
  - every prerequisite resolves to an ln concept, none is the concept itself, none repeats
  - no prerequisite sits above its dependent's level
  - the prerequisite graph has no cycles
  - the tables and the Implementation list agree (same ids, levels, categories, prerequisites)
  - every concept has a source or a (judgement) mark in its table row
Exits non-zero on any failure.
"""
import re
import sys
from collections import Counter, defaultdict

LEVELS = ["A1", "A2", "B1", "B2", "C1", "C2"]
RANK = {l: i for i, l in enumerate(LEVELS)}
CATS = {"grammar", "vocabulary", "pronunciation", "phrasing", "register"}
KEBAB = re.compile(r"^[a-z0-9]+(-[a-z0-9]+)*$")


def parse_tables(text):
    rows, level = [], None
    for line in text.splitlines():
        h = re.match(r"^#{2,4} (A1|A2|B1|B2|C1|C2)\b", line)
        if h:
            level = h.group(1)
            continue
        if line.startswith("## ") and not h:
            level = None
        m = re.match(r"^\| `([^`]+)` \| (\w+) \| (.*) \| (.*) \| (.*) \|$", line)
        if m and m.group(2) in CATS and level:
            cid, cat, desc, pre, src = m.groups()
            pres = re.findall(r"`([^`]+)`", pre)
            rows.append(dict(id=cid, cat=cat, level=level, pre=pres, src=src.strip()))
    return rows


IMPL = re.compile(
    r'c\("([^"]+)", "((?:[^"\\]|\\.)*)", \.(\w+), \.(\w\d), \[([^\]]*)\],\s*\n\s*"((?:[^"\\]|\\.)*)"\),')


def parse_impl(text):
    i = text.find("## Implementation list")
    if i < 0:
        return []
    out = []
    for m in IMPL.finditer(text[i:]):
        cid, name, cat, lvl, pre, desc = m.groups()
        out.append(dict(id=cid, name=name, cat=cat, level=lvl, pre=re.findall(r'"([^"]+)"', pre), desc=desc))
    return out


def find_cycle(byid):
    """Return one prerequisite cycle as a list of ids (first id repeated at the end)."""
    state, stack = {}, []

    def dfs(n):
        state[n] = 1
        stack.append(n)
        for p in byid[n]["pre"]:
            if p not in byid:
                continue
            if state.get(p) == 1:
                return stack[stack.index(p):] + [p]
            if p not in state:
                found = dfs(p)
                if found:
                    return found
        stack.pop()
        state[n] = 2
        return None

    for n in byid:
        if n not in state:
            found = dfs(n)
            if found:
                return found
    return []


def check(rows, label, errors):
    ids = [r["id"] for r in rows]
    for cid, n in Counter(ids).items():
        if n > 1:
            errors.append(f"[{label}] duplicate id: {cid} ({n}x)")
    byid = {r["id"]: r for r in rows}
    for r in rows:
        if not KEBAB.match(r["id"]):
            errors.append(f"[{label}] not kebab-case: {r['id']}")
        if r["cat"] not in CATS:
            errors.append(f"[{label}] bad category {r['cat']} on {r['id']}")
        if r["level"] not in RANK:
            errors.append(f"[{label}] bad level {r['level']} on {r['id']}")
        if len(set(r["pre"])) != len(r["pre"]):
            errors.append(f"[{label}] repeated prerequisite on {r['id']}")
        for p in r["pre"]:
            if p == r["id"]:
                errors.append(f"[{label}] {r['id']} is its own prerequisite")
            elif p not in byid:
                errors.append(f"[{label}] {r['id']}: prerequisite {p} does not resolve")
            elif RANK[byid[p]["level"]] > RANK[r["level"]]:
                errors.append(f"[{label}] {r['id']} ({r['level']}) depends on {p} ({byid[p]['level']}), a higher level")
    # cycle check (Kahn's algorithm)
    indeg = {cid: 0 for cid in byid}
    children = defaultdict(list)
    for r in rows:
        for p in r["pre"]:
            if p in byid:
                indeg[r["id"]] += 1
                children[p].append(r["id"])
    queue = [cid for cid, d in indeg.items() if d == 0]
    seen = 0
    depth = {cid: 0 for cid in queue}
    while queue:
        cur = queue.pop()
        seen += 1
        for ch in children[cur]:
            depth[ch] = max(depth.get(ch, 0), depth[cur] + 1)
            indeg[ch] -= 1
            if indeg[ch] == 0:
                queue.append(ch)
    if seen != len(byid):
        errors.append(f"[{label}] cycle: {' -> '.join(find_cycle(byid))}")
    return byid, (max(depth.values()) if depth else 0)


def main(path):
    text = open(path, encoding="utf-8").read()
    errors = []
    tables = parse_tables(text)
    impl = parse_impl(text)
    if not tables:
        errors.append("no concept table rows found")
    if not impl:
        errors.append("no Implementation list lines found")
    t_by, t_depth = check(tables, "tables", errors)
    i_by, i_depth = check(impl, "impl", errors)
    for cid in sorted(set(t_by) ^ set(i_by)):
        errors.append(f"id only in {'tables' if cid in t_by else 'implementation list'}: {cid}")
    for cid in sorted(set(t_by) & set(i_by)):
        a, b = t_by[cid], i_by[cid]
        for k in ("level", "cat", "pre"):
            if a[k] != b[k]:
                errors.append(f"{cid}: {k} differs (table {a[k]} vs impl {b[k]})")
    for r in tables:
        if not r["src"] or r["src"] in ("—", "-"):
            errors.append(f"{r['id']}: no source or (judgement) mark")
    # heading counts in the Implementation list
    for m in re.finditer(r"^### (A1|A2|B1|B2|C1|C2) \((\d+) concepts\)", text, re.M):
        lvl, n = m.group(1), int(m.group(2))
        actual = sum(1 for r in impl if r["level"] == lvl)
        if actual != n:
            errors.append(f"Implementation list heading {lvl} says {n}, found {actual}")

    per = Counter(r["level"] for r in tables)
    cats = Counter(r["cat"] for r in tables)
    edges = sum(len(r["pre"]) for r in tables)
    roots = sum(1 for r in tables if not r["pre"])
    print(f"file: {path}")
    print(f"concepts (tables): {len(tables)}; (implementation list): {len(impl)}")
    print("per level: " + ", ".join(f"{l} {per[l]}" for l in LEVELS))
    print("per category: " + ", ".join(f"{c} {cats[c]}" for c in sorted(cats)))
    print(f"prerequisite edges: {edges}; concepts with no prerequisite: {roots}; longest chain: {t_depth + 1} concepts")
    if errors:
        print(f"FAILED: {len(errors)} problem(s)")
        for e in errors:
            print("  - " + e)
        sys.exit(1)
    print("OK: ids unique and kebab-case; every prerequisite resolves; none above its dependent's level; "
          "no cycles; tables and Implementation list agree; every row has a source or (judgement)")


if __name__ == "__main__":
    main(sys.argv[1])
