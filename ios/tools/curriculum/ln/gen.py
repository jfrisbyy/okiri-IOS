"""Fill docs/curriculum/ln.md from template.md + concepts.py.

Usage: python3 -I gen.py <template.md> <out.md>
Placeholders in the template: {{LIST:A1}} {{TABLE:A1}} ... {{COUNTS}} {{EVIDENCE}} {{IMPL}}
"""
import re
import sys
from collections import Counter, OrderedDict

sys.path.insert(0, __file__.rsplit("/", 1)[0])
from concepts import CONCEPTS  # noqa: E402

FRENCH = "/home/user/okiri-IOS/ios/FluentFrenchIOS/Models/ConceptTaxonomy.swift"
VALIDATION = __file__.rsplit("/", 1)[0] + "/validation.txt"
LEVELS = ["A1", "A2", "B1", "B2", "C1", "C2"]
CATS = ["grammar", "vocabulary", "pronunciation", "phrasing", "register"]
CAT_LABEL = {c: c.capitalize() for c in CATS}


def by_level(lvl):
    return [c for c in CONCEPTS if c[3] == lvl]


def evidence(src):
    s = src
    if re.search(r"APiCS|B&M09|\[M\]", s):
        return "read"
    if re.search(r"M20|M95|M97|M01|Bok88|M&B9|G&C88|FSI|K&M04|Nas1|Ses90", s):
        return "named"
    if "CEFR" in s and "(judgement" not in s:
        return "cefr"
    return "judgement"


def md_list(lvl):
    rows = by_level(lvl)
    out = [f"**Concepts ({len(rows)})**"]
    for cat in CATS:
        ids = [c[0] for c in rows if c[2] == cat]
        if ids:
            out.append(f"- {CAT_LABEL[cat]} ({len(ids)}): " + ", ".join(f"`{i}`" for i in ids) + ".")
    return "\n".join(out)


def md_table(lvl):
    out = ["| Id | Category | What it covers | Prerequisites | Source |", "|---|---|---|---|---|"]
    for cid, name, cat, l, pre, desc, src in by_level(lvl):
        pre_s = ", ".join(f"`{p}`" for p in pre) if pre else "—"
        out.append(f"| `{cid}` | {cat} | {desc} | {pre_s} | {src} |")
    return "\n".join(out)


def md_counts():
    head = "| | " + " | ".join(LEVELS) + " | Total |"
    sep = "|---|" + "---|" * (len(LEVELS) + 1)
    rows = [head, sep]
    tot = Counter(c[3] for c in CONCEPTS)
    rows.append("| **Concepts** | " + " | ".join(f"**{tot[l]}**" for l in LEVELS) + f" | **{len(CONCEPTS)}** |")
    for cat in CATS:
        cc = Counter(c[3] for c in CONCEPTS if c[2] == cat)
        rows.append(f"| {CAT_LABEL[cat]} | " + " | ".join(str(cc[l]) for l in LEVELS) + f" | {sum(cc.values())} |")
    lu = Counter(c[3] for c in CONCEPTS if c[2] != "pronunciation")
    rows.append("| **Counted for level-up** (pronunciation excluded, D8) | " + " | ".join(str(lu[l]) for l in LEVELS) + f" | {sum(lu.values())} |")
    return "\n".join(rows)


def md_evidence():
    labels = OrderedDict([
        ("read", "Cites a source read for this map (APiCS values or examples, B&M09 via APiCS) or a WAXAL count [M]. Above B1 this usually supports the phenomenon, not its placement"),
        ("named", "Rests on a named source whose content was not read (Meeuwis 2020 chapter topics, M95, M97, Bok88, M&B, FSI, youth-language studies)"),
        ("cefr", "A CEFR communicative target with no Lingala-specific claim"),
        ("judgement", "My judgement only"),
    ])
    head = "| Strongest evidence | " + " | ".join(LEVELS) + " | Total |"
    sep = "|---|" + "---|" * (len(LEVELS) + 1)
    rows = [head, sep]
    for k, lab in labels.items():
        cc = Counter(c[3] for c in CONCEPTS if evidence(c[6]) == k)
        rows.append(f"| {lab} | " + " | ".join(str(cc[l]) for l in LEVELS) + f" | {sum(cc.values())} |")
    jm = Counter(c[3] for c in CONCEPTS if "(judgement" in c[6])
    rows.append("| *Any part marked (judgement)* | " + " | ".join(str(jm[l]) for l in LEVELS) + f" | {sum(jm.values())} |")
    return "\n".join(rows)


def swift_str(s):
    s = s.replace("*", "")
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def md_impl():
    out = []
    marks = {
        "A1": "A1: Breakthrough", "A2": "A2: Waystage", "B1": "B1: Threshold",
        "B2": "B2: Vantage", "C1": "C1: Effective operational proficiency", "C2": "C2: Mastery",
    }
    for lvl in LEVELS:
        rows = by_level(lvl)
        out.append(f"### {lvl} ({len(rows)} concepts)\n")
        out.append("```swift")
        out.append(f"            // MARK: ln {marks[lvl]} (docs/curriculum/ln.md)")
        for cat in CATS:
            for cid, name, c, l, pre, desc, src in rows:
                if c != cat:
                    continue
                pre_s = "[" + ", ".join(f'"{p}"' for p in pre) + "]"
                out.append(f"            c({swift_str(cid)}, {swift_str(name)}, .{cat}, .{lvl}, {pre_s},")
                out.append(f"              {swift_str(desc)}),")
        out.append("```\n")
    return "\n".join(out).rstrip()


def main(tpl, dst):
    text = open(tpl, encoding="utf-8").read()
    for lvl in LEVELS:
        text = text.replace("{{LIST:%s}}" % lvl, md_list(lvl))
        text = text.replace("{{TABLE:%s}}" % lvl, md_table(lvl))
    text = text.replace("{{COUNTS}}", md_counts())
    text = text.replace("{{EVIDENCE}}", md_evidence())
    text = text.replace("{{IMPL}}", md_impl())
    text = text.replace("{{TOTAL}}", str(len(CONCEPTS)))
    for lvl in LEVELS:
        text = text.replace("{{N:%s}}" % lvl, str(len(by_level(lvl))))
        text = text.replace("{{JMARK:%s}}" % lvl, str(sum(1 for c in by_level(lvl) if "(judgement" in c[6])))
    hi = [c for c in CONCEPTS if c[3] in ("C1", "C2")]
    text = text.replace("{{N:C1C2}}", str(len(hi)))
    text = text.replace("{{WEAKC}}", str(sum(1 for c in hi if evidence(c[6]) in ("judgement", "cefr"))))
    # ids shared with the French taxonomy (read-only)
    fr = set(re.findall(r'c\("([^"]+)"', open(FRENCH, encoding="utf-8").read()))
    shared = sorted(fr & {c[0] for c in CONCEPTS})
    text = text.replace("{{SHARED}}", str(len(shared)))
    text = text.replace("{{SHARED_LIST}}", ", ".join(f"`{s}`" for s in shared))
    try:
        val = open(VALIDATION, encoding="utf-8").read().strip()
    except OSError:
        val = "(validation not yet run)"
    text = text.replace("{{VALIDATION}}", val)
    left = re.findall(r"\{\{[^}]+\}\}", text)
    if left:
        sys.exit(f"unfilled placeholders: {left}")
    open(dst, "w", encoding="utf-8").write(text)
    print(f"wrote {dst}: {len(CONCEPTS)} concepts")


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
