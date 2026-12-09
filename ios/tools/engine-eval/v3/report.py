#!/usr/bin/env python3
"""Build the markdown tables of docs/engine-v3-design.md section 4 from the saved scorecards.

    python3 ios/tools/engine-eval/v3/report.py > /tmp/tables.md

Reads `scorecards/` beside this file: the real-engine scorecards (markdown, from
ios/tools/engine-eval/scorecard.py) and the lab's JSON (from feedlab.py --json).
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
SC = os.path.join(HERE, "scorecards")


def load_md(name):
    rows = {}
    path = os.path.join(SC, name)
    if not os.path.exists(path):
        return rows
    for line in open(path, encoding="utf-8"):
        parts = [p.strip() for p in line.strip().split("|")]
        if len(parts) >= 8 and parts[1] not in ("Area", "") and not parts[1].startswith("---"):
            rows[parts[2]] = dict(area=parts[1], result=parts[3].replace("*", ""), value=parts[4], golden=parts[5], desc=parts[6])
    return rows


def load_json(name):
    path = os.path.join(SC, name)
    if not os.path.exists(path):
        return None
    return json.load(open(path))


def ok(g):
    if g["kind"] == "report" or g["bound"] is None:
        return True
    v = g["value"]
    if v != v:
        return False
    return v >= g["bound"] - 1e-9 if g["kind"] == ">=" else v <= g["bound"] + 1e-9


def fmt(g):
    v = g["value"]
    s = "n/a" if v != v else f"{v:.3f}"
    return s if ok(g) else f"**{s}**"


def lab_table(data, cols, rename=None, only=None):
    rename = rename or {}
    out = ["| Golden | Bar | " + " | ".join(rename.get(c, c) for c in cols) + " | What |", "|---|---|" + "---|" * len(cols) + "---|"]
    first = data[cols[0]]
    for i, g in enumerate(first):
        if only and g["id"] not in only:
            continue
        bar = "report" if g["kind"] == "report" else f"{g['kind']} {g['bound']:g}"
        out.append(f"| {g['id']} | {bar} | " + " | ".join(fmt(data[c][i]) for c in cols) + f" | {g['desc']} |")
    return "\n".join(out)


def met(data, col):
    gs = [g for g in data[col] if g["kind"] != "report" and g["value"] == g["value"]]
    return sum(1 for g in gs if ok(g)), len(gs)


def main():
    A, B = load_md("real-engine-A.md"), load_md("real-engine-B.md")
    print("### T1 real engine, audit goldens\n")
    print("| Area | Golden | Bar | A | B | What |\n|---|---|---|---|---|---|")
    ids = list(A) + [i for i in B if i not in A]
    order = {"placement": 0, "level": 1, "mastery": 2, "review": 3, "feed": 4}
    ids.sort(key=lambda i: order.get((B.get(i) or A.get(i))["area"], 9))
    for i in ids:
        a, b = A.get(i), B.get(i)
        ref = b or a

        def cell(r):
            if r is None:
                return "not in A"
            return r["value"] if r["result"] == "PASS" else f"**{r['value']}**"
        print(f"| {ref['area']} | {i} | {ref['golden']} | {cell(a)} | {cell(b)} | {ref['desc']} |")
    pa = sum(1 for r in A.values() if r["result"] == "PASS")
    pb = sum(1 for r in B.values() if r["result"] == "PASS")
    print(f"\nA: {pa} of {len(A)} met. B: {pb} of {len(B)} met.\n")

    print("### T2 real engine, launch goldens\n")
    LA, LB = load_md("real-engine-launch-A.md"), load_md("real-engine-launch-B.md")
    L2A, L2B = load_md("real-engine-launch2-A.md"), load_md("real-engine-launch2-B.md")
    base_ids = [i for i in LA if not i.endswith("-nopop") and not i.endswith("-prior")]
    print("| Golden | Bar | A, population | B, population | A, launch | B, launch | A + content prior | B + content prior | What |")
    print("|---|---|---|---|---|---|---|---|---|")
    for i in base_ids:
        r = LA[i]

        def v(d, key):
            x = d.get(key)
            if not x:
                return "–"
            return x["value"] if x["result"] == "PASS" else f"**{x['value']}**"
        print(f"| {i} | {r['golden']} | {v(L2A or LA, i)} | {v(L2B or LB, i)} | {v(L2A, i + '-nopop')} | {v(L2B, i + '-nopop')} | "
              f"{v(L2A, i + '-prior')} | {v(L2B, i + '-prior')} | {r['desc']} |")

    for title, name, cols, rename, only in [
        ("T3 lab, launch world (8 seeds x 6 viewers)", "final-launch.json", ["A", "B", "C"], None, None),
        ("T4 lab, FE-1 world with population statistics", "final-fe1pop.json", ["A", "B", "C"], None, None),
    ]:
        d = load_json(name)
        if d:
            print(f"\n### {title}\n")
            print(lab_table(d, cols, rename, only))
            print("\n" + ", ".join(f"{c}: {met(d, c)[0]} of {met(d, c)[1]} met" for c in cols))
    d = load_json("final-ablate.json")
    if d:
        print("\n### T5 lab, ablation (6 seeds)\n")
        key = ["F-taste-lift", "F-hidden-interest", "V-cold-20", "V-explore-lift", "V-match", "V-taste-mean", "V-completion",
               "V-gain-15", "V-calibration", "V-react-8"]
        cols = list(d)
        print("| State | " + " | ".join(key) + " |\n|---|" + "---|" * len(key))
        for c in cols:
            vals = {g["id"]: g for g in d[c]}
            print(f"| {c} | " + " | ".join(f"{vals[k]['value']:.3f}" for k in key) + " |")
    key = ["F-incomprehensible", "V-cold-20", "V-match", "V-taste-mean", "V-completion", "V-explore-lift", "V-i+1-minutes",
           "V-div-spacing", "F-taste-lift"]
    print("\n### T6 lab, other conditions\n")
    print("| Condition | State | " + " | ".join(key) + " |\n|---|---|" + "---|" * len(key))
    conds = [("launch world, 5,000 items", "final-launch.json", {}),
             ("300 items", "final-small.json", {}), ("600 items", "final-items-600.json", {}),
             ("1,000 items", "final-items-1000.json", {}), ("2,000 items", "final-items-2000.json", {}),
             ("store mode (no lexical profile on video, 25% of level tags one band off)", "final-store.json",
              {"C+behaviour_level": "C + behaviour offset"}),
             ("5% of topic tags wrong", "final-tags-0.05.json", {}), ("50% of topic tags wrong", "final-tags-0.5.json", {}),
             ("quality proxy correlation 0.2", "final-proxy-0.2.json", {}), ("quality proxy correlation 0.7", "final-proxy-0.7.json", {})]
    for label, name, ren in conds:
        d = load_json(name)
        if not d:
            continue
        for c in d:
            vals = {g["id"]: g for g in d[c]}
            print(f"| {label} | {ren.get(c, c)} | " + " | ".join(fmt(vals[k]) for k in key) + " |")
    for name in ("levellab.txt", "ktlab.txt", "headroom.txt"):
        path = os.path.join(SC, name)
        if os.path.exists(path):
            print(f"\n### {name}\n")
            print("\n".join(l.rstrip() for l in open(path) if l.startswith("|")))


if __name__ == "__main__":
    main()
