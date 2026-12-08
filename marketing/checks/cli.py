#!/usr/bin/env python3
"""Checks command line (run from anywhere; paths are resolved).

  python3 -I marketing/checks/cli.py check <script.json|deck.json|item.json> [--spec S] [--video V]
         [--workdir W] [--slides a.jpg b.jpg ...] [--mode mock|live] [--deep] [--pre-render]
         [--no-record] [--json out.json]
  python3 -I marketing/checks/cli.py golden-seed <lang>
  python3 -I marketing/checks/cli.py audit <YYYY-MM> [--lang fr] [--mode mock|live] [--apply] [--md out.md]
  python3 -I marketing/checks/cli.py retire [--rows rows.jsonl]

Exit code 0 = pass (check) / done; 1 = the item failed; 2 = usage error.
Judges default to mock: no network and no spend. Live judges need the key named in
checks.judges.key_env and OKIRI_JUDGE_MODE=live (or --mode live).
"""
import argparse
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from checks import audit, golden, retire  # noqa: E402
from checks.item import load_item  # noqa: E402
from checks.run import format_report, run_checks  # noqa: E402


def main(argv=None):
    ap = argparse.ArgumentParser(prog="checks")
    sub = ap.add_subparsers(dest="cmd", required=True)
    c = sub.add_parser("check")
    c.add_argument("item")
    c.add_argument("--spec")
    c.add_argument("--video")
    c.add_argument("--workdir")
    c.add_argument("--slides", nargs="*")
    c.add_argument("--mode")
    c.add_argument("--deep", action="store_true")
    c.add_argument("--pre-render", action="store_true")
    c.add_argument("--no-record", action="store_true")
    c.add_argument("--json")
    g = sub.add_parser("golden-seed")
    g.add_argument("lang")
    a = sub.add_parser("audit")
    a.add_argument("month")
    a.add_argument("--lang")
    a.add_argument("--mode")
    a.add_argument("--apply", action="store_true")
    a.add_argument("--md")
    r = sub.add_parser("retire")
    r.add_argument("--rows")
    args = ap.parse_args(argv)

    if args.cmd == "check":
        item = load_item(args.item, spec=args.spec, video=args.video, workdir=args.workdir, slides=args.slides)
        rep = run_checks(item, mode=args.mode, deep=args.deep, pre_render=args.pre_render, record=not args.no_record)
        print(format_report(rep))
        if args.json:
            with open(args.json, "w", encoding="utf-8") as f:
                json.dump(rep, f, ensure_ascii=False, indent=1)
        return 0 if rep["status"] == "pass" else 1
    if args.cmd == "golden-seed":
        doc = golden.seed(args.lang)
        print(f"golden set {args.lang}: {len(doc['examples'])} examples -> {golden.path_for(args.lang)}")
        return 0
    if args.cmd == "audit":
        rep = audit.monthly_audit(args.month, langs=[args.lang] if args.lang else None, mode=args.mode, apply=args.apply)
        md = audit.render_markdown(rep)
        print(md)
        if args.md:
            with open(args.md, "w", encoding="utf-8") as f:
                f.write(md)
        return 0
    if args.cmd == "retire":
        rows = None
        if args.rows:
            with open(args.rows, encoding="utf-8") as f:
                rows = [json.loads(ln) for ln in f if ln.strip()]
        out = retire.evaluate(rows=rows)
        for d in out["decisions"]:
            print(f"{d['key']}: {d['from']} -> {d['to']} ({d['why']})")
        if not out["decisions"]:
            print("no format changes")
        return 0
    return 2


if __name__ == "__main__":
    sys.exit(main())
