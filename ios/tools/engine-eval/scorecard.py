#!/usr/bin/env python3
"""Turn an engine-eval harness log into a markdown scorecard.

    bash ios/tools/linuxbuild/run.sh --filter 'Eval[A-Za-z]+Tests' > eval.log 2>&1
    python3 ios/tools/engine-eval/scorecard.py eval.log            # table
    python3 ios/tools/engine-eval/scorecard.py eval.log --details  # plus distributions

Reads the `EVAL|area|id|PASS/FAIL|value|golden|description` and
`EVALDETAIL|area|id|text` lines the EngineEval suites print (EvalSupport.swift).
"""
import sys


def main() -> int:
    if len(sys.argv) < 2:
        print(__doc__)
        return 2
    details = "--details" in sys.argv
    metrics, extra = [], []
    with open(sys.argv[1], encoding="utf-8", errors="replace") as fh:
        for line in fh:
            line = line.rstrip("\n")
            i = line.find("EVAL|")
            j = line.find("EVALDETAIL|")
            if j >= 0:
                parts = line[j:].split("|", 3)
                if len(parts) == 4:
                    extra.append(parts[1:])
            elif i >= 0:
                parts = line[i:].split("|", 6)
                if len(parts) == 7:
                    metrics.append(parts[1:])
    seen = set()
    rows = []
    for m in metrics:
        key = (m[0], m[1])
        if key in seen:
            continue
        seen.add(key)
        rows.append(m)
    passed = sum(1 for r in rows if r[2] == "PASS")
    print(f"**{passed} of {len(rows)} goldens met.**\n")
    print("| Area | ID | Result | Value | Golden | What |")
    print("|---|---|---|---|---|---|")
    for area, mid, res, val, golden, desc in rows:
        mark = "PASS" if res == "PASS" else "**FAIL**"
        print(f"| {area} | {mid} | {mark} | {val} | {golden} | {desc} |")
    if details and extra:
        print("\n<details><summary>Distributions and traces</summary>\n")
        for area, mid, text in extra:
            print(f"- `{area}/{mid}`: {text}")
        print("\n</details>")
    return 0


if __name__ == "__main__":
    sys.exit(main())
