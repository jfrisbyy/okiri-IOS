"""The "French in Lingala" recognition group (owner, 8 December 2026, night).

Kinshasa Lingala keeps French function words (le, du, des ...) in real speech: radio and web text
code-switch, so they rank high in the balanced-v2 list. They are NOT dropped from the core-words
proposal. They form their own group, `fr-in-ln`, taught for recognition first (understand them in
listening and reading; never required in the learner's own production), outside the Lingala
core-tier production slots. See docs/lingala-frequency.md section 8.5.

What is in the group: French closed-class words (articles, prepositions, conjunctions, pronouns)
as the frequency scripts normalise them (lntext: lowercase, tones and accents stripped). Excluded:
  - forms that are also everyday Lingala words (LN_HOMOGRAPHS: "a", "se", "ma", ...): a count of
    "a" is mostly Lingala, so it cannot be called French;
  - the spoken fillers "mais", "donc", "bon": the `spoken-fillers` concept already teaches them as
    correct, productive Lingala speech (section 6, item 4).
Content loans (societe, democratique ...) stay where they were: the separate loan tier.

    python3 -I ios/tools/frequency/ln/fr_in_ln.py            # rewrite the group TSV and annotate balanced v2
    python3 -I ios/tools/frequency/ln/fr_in_ln.py --check    # verify both files are up to date (exit 1 if not)
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
DATA = os.path.join(HERE, "data")
BALANCED = os.path.join(DATA, "balanced_v2_top1000_forms.tsv")
GROUP_TSV = os.path.join(DATA, "fr_in_ln_recognition.tsv")
GROUP = "fr-in-ln"

# French closed-class forms, normalised as lntext normalises (no accents: "à" would be "a").
FR_FUNCTION_FORMS = frozenset({
    # articles and contractions
    "le", "la", "les", "un", "une", "des", "du", "au", "aux",
    # prepositions
    "de", "en", "dans", "pour", "par", "sur", "avec", "sans", "chez", "entre", "vers", "contre", "selon",
    # conjunctions and relatives
    "et", "que", "qui", "quand", "comme",
    # pronouns and determiners
    "je", "tu", "il", "elle", "nous", "vous", "ils", "elles", "moi", "toi", "lui", "leur", "ce", "cette",
    "ces", "son", "ses", "mon", "mes", "ton", "tes", "notre", "nos", "votre", "vos",
})
# Forms that are also common Lingala words: never labelled French.
# ("ou" and "si" are left out of the French set for the same reason: their counts cannot be told apart.)
LN_HOMOGRAPHS = frozenset({"a", "se", "sa", "ma", "na", "te", "to", "ya", "on"})
# Fillers taught productively by the spoken-fillers concept, not as recognition-only French.
PRODUCTIVE_FILLERS = frozenset({"mais", "donc", "bon"})


def group_of(form):
    """The group a balanced-v2 form belongs to: "fr-in-ln" or "" (the ordinary tiers)."""
    if form in LN_HOMOGRAPHS or form in PRODUCTIVE_FILLERS:
        return ""
    return GROUP if form in FR_FUNCTION_FORMS else ""


def read_tsv(path):
    with open(path, encoding="utf-8") as fh:
        lines = [ln.rstrip("\n").split("\t") for ln in fh if ln.strip()]
    return lines[0], lines[1:]


def annotated(header, rows):
    """The balanced-v2 table with a `group` column (added once, recomputed every time)."""
    if "group" in header:
        gi = header.index("group")
        return header, [r[:gi] + [group_of(r[1])] + r[gi + 1:] for r in rows]
    return header + ["group"], [r + [group_of(r[1])] for r in rows]


def group_rows(header, rows):
    """The fr-in-ln members in balanced-v2 order, with the counts a reviewer needs."""
    col = {name: i for i, name in enumerate(header)}
    out = []
    for r in rows:
        if group_of(r[col["form"]]) != GROUP:
            continue
        out.append([r[col["balanced_v2_rank"]], r[col["form"]], r[col["score_per_million"]], r[col["waxal_count"]],
                    r[col["radio_count"]], r[col["web_count"]], r[col["fleurs_count"]], r[col["skew"]], "recognition"])
    return ["balanced_v2_rank", "form", "score_per_million", "waxal_count", "radio_count", "web_count",
            "fleurs_count", "skew", "taught_for"], out


def render(header, rows):
    return "".join("\t".join(map(str, r)) + "\n" for r in [header] + rows)


def main(argv):
    header, rows = read_tsv(BALANCED)
    ah, ar = annotated(header, rows)
    gh, gr = group_rows(ah, ar)
    want = {BALANCED: render(ah, ar), GROUP_TSV: render(gh, gr)}
    if "--check" in argv:
        stale = [p for p, text in want.items() if not os.path.exists(p) or open(p, encoding="utf-8").read() != text]
        for p in stale:
            print("stale:", os.path.relpath(p, HERE))
        return 1 if stale else 0
    for p, text in want.items():
        with open(p, "w", encoding="utf-8") as fh:
            fh.write(text)
    print(f"{len(gr)} forms in the {GROUP} recognition group")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
