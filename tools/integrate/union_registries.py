#!/usr/bin/env python3
"""Resolve merge conflicts in the three append-only registries by union.

    python3 tools/integrate/union_registries.py            # resolve whichever are conflicted
    python3 tools/integrate/union_registries.py --check    # exit 1 if any registry has duplicates/markers

Registries (docs/audit-2026-12-09/merge-map.md §2d):
  ios/tools/linuxbuild/engine-files.txt   one path per line, optional trailing "# comment";
                                          union, de-duplicated by path (first spelling wins).
  backend/supabase/functions/deno.json    the one-line "check" task; union of its arguments, order kept.
  backend/supabase/config.toml            [functions.<name>] sections; union, de-duplicated by header.

Only conflict hunks are rewritten; text outside markers is left alone. Anything that is not
one of these shapes is reported and left conflicted for a human.
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
ENGINE = ROOT / "ios/tools/linuxbuild/engine-files.txt"
DENO = ROOT / "backend/supabase/functions/deno.json"
TOML = ROOT / "backend/supabase/config.toml"

HUNK = re.compile(r"^<<<<<<< [^\n]*\n(.*?)^(?:\|\|\|\|\|\|\| [^\n]*\n.*?)?^=======\n(.*?)^>>>>>>> [^\n]*\n", re.S | re.M)


def path_key(line: str) -> str:
    return line.split("#", 1)[0].strip()


def union_lines(ours: str, theirs: str) -> str:
    out, seen = [], set()
    for line in (ours + theirs).splitlines(keepends=True):
        k = path_key(line)
        if k and k in seen:
            continue
        if k:
            seen.add(k)
        out.append(line)
    return "".join(out)


def dedupe_engine(text: str) -> str:
    return union_lines(text, "")


def resolve_engine() -> bool:
    t = ENGINE.read_text()
    t2 = dedupe_engine(HUNK.sub(lambda m: union_lines(m.group(1), m.group(2)), t))
    if t2 != t:
        ENGINE.write_text(t2)
    return "<<<<<<<" not in t2


def check_args(line: str):
    m = re.search(r'"check":\s*"deno check (.*)"', line)
    return m.group(1).split() if m else None


def resolve_deno() -> bool:
    t = DENO.read_text()

    def fix(m):
        a, b = check_args(m.group(1)), check_args(m.group(2))
        if a is None or b is None:
            return m.group(0)
        merged = list(dict.fromkeys(a + b))
        tests = [x for x in merged if x.startswith("tests/")]
        merged = [x for x in merged if not x.startswith("tests/")] + tests
        return re.sub(r'("check":\s*"deno check ).*(")', lambda mm: mm.group(1) + " ".join(merged) + mm.group(2), m.group(1))

    t2 = HUNK.sub(fix, t)
    if t2 != t:
        DENO.write_text(t2)
    if "<<<<<<<" in t2:
        return False
    json.loads(t2)
    return True


def sections(text: str):
    """Split into (header, block) pairs; leading comments travel with the section below them."""
    blocks, cur, header = [], [], None
    pending = []
    for line in text.splitlines(keepends=True):
        if line.startswith("["):
            if header is not None or cur:
                blocks.append((header, "".join(cur)))
            header, cur = line.strip(), pending + [line]
            pending = []
        elif line.startswith("#") or not line.strip():
            pending.append(line)
        else:
            cur += pending + [line]
            pending = []
    if header is not None or cur or pending:
        blocks.append((header, "".join(cur + pending)))
    return blocks


def stage(path: Path, n: int):
    """Full text of a conflicted file at stage n (2 = ours, 3 = theirs), or None."""
    import subprocess
    r = subprocess.run(["git", "show", f":{n}:{path.relative_to(ROOT)}"], cwd=ROOT, capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None


def resolve_toml() -> bool:
    """Whole-file union: git's hunks often split a section header from its shared body, so work
    from the two full sides (index stages 2 and 3) and append theirs' missing sections after ours."""
    t = TOML.read_text()
    if "<<<<<<<" not in t:
        return True
    ours, theirs = stage(TOML, 2), stage(TOML, 3)
    if ours is None or theirs is None:
        return False
    have = {h for h, _ in sections(ours)}
    extra = [b for h, b in sections(theirs) if h and h not in have]
    out = ours if ours.endswith("\n") else ours + "\n"
    for b in extra:
        out += ("\n" if not out.endswith("\n\n") else "") + b.strip("\n") + "\n"
    TOML.write_text(out)
    return True


def check() -> int:
    bad = 0
    keys = [path_key(l) for l in ENGINE.read_text().splitlines() if path_key(l)]
    dups = {k for k in keys if keys.count(k) > 1}
    if dups:
        print("engine-files.txt duplicates:", sorted(dups)); bad = 1
    args = check_args(DENO.read_text()) or []
    if len(args) != len(set(args)):
        print("deno.json check line has duplicates"); bad = 1
    for f in (ENGINE, DENO, TOML):
        if "<<<<<<<" in f.read_text():
            print(f"{f.relative_to(ROOT)}: conflict markers"); bad = 1
    heads = re.findall(r"^\[functions\.[^\]]+\]", TOML.read_text(), re.M)
    if len(heads) != len(set(heads)):
        print("config.toml duplicate function sections"); bad = 1
    # every function directory with an index.ts should be in the check line
    fn = ROOT / "backend/supabase/functions"
    missing = [d.name for d in fn.iterdir() if (d / "index.ts").exists() and f"{d.name}/index.ts" not in args]
    if missing:
        print("deno.json check line misses:", sorted(missing)); bad = 1
    return bad


if __name__ == "__main__":
    if "--check" in sys.argv:
        sys.exit(check())
    ok = {"engine-files.txt": resolve_engine(), "deno.json": resolve_deno(), "config.toml": resolve_toml()}
    for k, v in ok.items():
        print(f"{k}: {'clean' if v else 'STILL CONFLICTED (resolve by hand)'}")
    sys.exit(0 if all(ok.values()) else 1)
