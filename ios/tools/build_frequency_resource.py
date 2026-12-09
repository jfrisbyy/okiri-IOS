#!/usr/bin/env python3
"""Build a language's server lexicon load files from a licensed frequency source (FE-5).

Writes the files backend/tools/lexicon/load_lexicon.sh loads into `lemmas` and
`lemma_forms` (migration 0010). The output is SERVER data: the rank list never
ships in the app (pass-3 evening decision; vocabulary plan §1.2). Nothing this
tool reads or writes is committed: run it on the owner's licensed download in
a scratch folder, treat the download as untrusted data, and run with `python3 -I`.

    python3 -I ios/tools/build_frequency_resource.py \\
        --language fr --source "Lexique 4.15" \\
        --lexique /scratch/lexique/Lexique4.tsv \\
        --licence /scratch/lexique/LICENSE.txt \\
        [--book /scratch/lexique3/Lexique383.tsv] \\
        [--flags-dir ios/tools/frequency-flags] \\
        --out /scratch/lexicon-fr-v1

Output (in --out):
  lemmas.tsv       lemma, pos, rank, book_rank, flags, syllables   (rank = coverage rank, 1 = most frequent)
  forms.tsv        form, lemma, share, pos, syllables              (share = the reading's share of the form)
  PROVENANCE.json  source, version, input hashes, counts, coverage curve, normalisations
  LICENSE.txt      the source's licence text, with the attribution line

What it does (vocabulary plan §2.1, §2.6, §3.8):
  * checks that the licence file is CC BY-SA 4.0 (refuses anything else);
  * reads Lexique-shaped TSV (columns Mot, Lemme, Cgram, FreqMot, FreqOrtho, and a
    syllable column when present; Lexique 4 headers may carry an "N_" prefix);
  * the Lexique 4.15 repair: each form's FreqOrtho is re-split over its rows in
    proportion to FreqMot (equally when every FreqMot is 0) — --no-repair disables it;
  * the language's mechanical normalisations (for French: elided clitics folded
    into their full lemma, the Lexique quirks of §2.1, single-letter artefacts);
    the same maps as ios/tools/frequency/analyse.py, copied, not new text;
  * maps the source's part-of-speech tags onto the universal set of migration 0010;
  * applies the reviewed flag lists (flags-dir/<language>/<flag>.txt, one lemma per
    line, # comments) — classification files a reviewer writes, never generated here;
  * fails on the language's sanity checks (French: la, le, de and ma resolve to
    lemmas in the top 200; coverage at 1,000 lemmas between 0.85 and 0.92).

Exit status 0 when the files are written; 1 with a message on any failure.
"""
from __future__ import annotations

import argparse
import collections
import csv
import datetime
import hashlib
import json
import os
import re
import sys
import unicodedata

TOOL_VERSION = 1

# Universal part-of-speech tags of migration 0010 (lexicon.ts LEXICON_POS).
UNIVERSAL_POS = ("NOUN", "ADJ", "VERB", "AUX", "DET", "PRON", "ADP", "ADV", "CONJ", "NUM", "INTJ", "X")

# Lexique's Cgram tags → universal tags. Longest prefix wins ("ADJ:pos" before "ADJ").
LEXIQUE_POS = {
    "NOM": "NOUN", "ADJ": "ADJ", "ADJ:pos": "DET", "ADJ:dem": "DET", "ADJ:int": "DET", "ADJ:ind": "DET",
    "ADJ:num": "NUM", "ART": "DET", "ART:def": "DET", "ART:ind": "DET", "VER": "VERB", "AUX": "AUX",
    "PRO": "PRON", "PRE": "ADP", "CON": "CONJ", "ADV": "ADV", "ONO": "INTJ", "LIA": "X",
}

FLAGS = ("vulgar", "name", "artefact", "teaching_hold")

# Per-language normalisations and sanity checks. French: copied from
# ios/tools/frequency/analyse.py and docs/vocabulary-frequency-plan.md §2.1/§3.8.
LANGUAGES = {
    "fr": {
        "lemma_folds": {
            "c'": "ce", "l'": "le", "j'": "je", "d'": "de", "qu'": "que", "n'": "ne",
            "m'": "me", "t'": "te", "s'": "se", "jusqu'": "jusque", "lorsqu'": "lorsque",
            "puisqu'": "puisque", "quoiqu'": "quoique", "quelqu'": "quelque", "presqu'": "presque",
            "parce qu'": "parce que", "toute": "tout", "aucune": "aucun", "nulle": "nul", "ca": "ça",
        },
        "single_letter_artefacts": True,
        "artefact_keep": ("y", "à"),
        "sanity": {"forms_in_top": ("la", "le", "de", "ma"), "top": 200,
                   "coverage_at": 1000, "coverage_range": (0.85, 0.92)},
    },
}
NEUTRAL = {"lemma_folds": {}, "single_letter_artefacts": False, "artefact_keep": (), "sanity": None}


class BuildError(Exception):
    pass


APOSTROPHES = re.compile("[’ʼ‘`´]")
UNICODE_HYPHENS = re.compile("[‐‑]")


def norm(s: str) -> str:
    """The stored form: the same key as the server's `normaliseForm` (backend _shared/lexicon.ts).

    NFC, apostrophe variants to ', Unicode hyphens to -, lower case, then the ligatures folded
    (œ → oe, æ → ae; after lower-casing, so Œ and Æ fold too).
    """
    s = unicodedata.normalize("NFC", s)
    s = UNICODE_HYPHENS.sub("-", APOSTROPHES.sub("'", s)).strip().lower()
    return s.replace("œ", "oe").replace("æ", "ae")


def universal_pos(tag: str) -> str:
    """The universal tag of a source tag: the exact tag, else its family before ":", else X."""
    tag = (tag or "").strip()
    return LEXIQUE_POS.get(tag) or LEXIQUE_POS.get(tag.split(":")[0]) or "X"


def sha256(path: str) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def read_rows(path: str):
    """Header map and rows of a TSV (no quoting). Header names lose an "N_" prefix."""
    with open(path, encoding="utf-8", newline="") as f:
        reader = csv.reader(f, delimiter="\t", quoting=csv.QUOTE_NONE)
        try:
            header = next(reader)
        except StopIteration:
            raise BuildError(f"{path}: empty file")
        names = [re.sub(r"^\d+_", "", h.strip()) for h in header]
        index = {n: i for i, n in enumerate(names)}
        rows = [r for r in reader if len(r) >= len(names) - 3]
    return index, rows


def column(index, *names, required=True):
    for n in names:
        if n in index:
            return index[n]
    if required:
        raise BuildError(f"missing column: one of {', '.join(names)}")
    return None


def number(raw: str) -> float:
    try:
        v = float((raw or "0").replace(",", "."))
    except ValueError:
        return 0.0
    return v if v == v and v >= 0 else 0.0  # NaN and negatives count as 0


def check_licence(path: str) -> str:
    with open(path, encoding="utf-8", errors="replace") as f:
        text = f.read()
    flat = " ".join(text.split()).lower()
    if not ("attribution-sharealike 4.0" in flat or "cc by-sa 4.0" in flat or "cc-by-sa 4.0" in flat):
        raise BuildError(f"{path}: not a CC BY-SA 4.0 licence; refusing to build (vocabulary plan §1)")
    return text


def read_flags(flags_dir: str | None, language: str) -> dict:
    flags = collections.defaultdict(set)
    if not flags_dir:
        return flags
    folder = os.path.join(flags_dir, language)
    if not os.path.isdir(folder):
        return flags
    for name in sorted(os.listdir(folder)):
        stem, ext = os.path.splitext(name)
        if ext != ".txt":
            continue
        if stem not in FLAGS:
            raise BuildError(f"{folder}/{name}: unknown flag list (expected one of {', '.join(FLAGS)})")
        with open(os.path.join(folder, name), encoding="utf-8") as f:
            for line in f:
                lemma = norm(line.split("#", 1)[0])
                if lemma:
                    flags[lemma].add(stem)
    return flags


def build(args) -> dict:
    lang = LANGUAGES.get(args.language, NEUTRAL)
    folds = lang["lemma_folds"]
    keep_single = set(lang["artefact_keep"])
    licence = check_licence(args.licence)

    index, rows = read_rows(args.lexique)
    c_form = column(index, "Mot", "ortho")
    c_lemma = column(index, "Lemme", "lemme")
    c_pos = column(index, "Cgram", "cgram")
    c_fmot = column(index, "FreqMot", "freqfilms2")
    c_fortho = column(index, "FreqOrtho", required=False)
    c_syll = column(index, *(args.syllables_column or ["NbSyll", "nbsyll", "Nbsyll", "NbSyllabes"]), required=False)
    repair = args.repair and c_fortho is not None

    # Rows per form: (lemma, universal pos, frequency, syllables).
    raw = collections.defaultdict(list)
    ortho = {}
    for r in rows:
        form = norm(r[c_form])
        lemma = norm(r[c_lemma])
        if not form or not lemma:
            continue
        lemma = folds.get(lemma, lemma)
        syll = None
        if c_syll is not None and c_syll < len(r):
            try:
                syll = int(float(r[c_syll])) or None
            except ValueError:
                syll = None
        raw[form].append((lemma, universal_pos(r[c_pos]), number(r[c_fmot]), syll))
        if c_fortho is not None:
            ortho[form] = max(ortho.get(form, 0.0), number(r[c_fortho]))
    if not raw:
        raise BuildError(f"{args.lexique}: no usable rows")

    # The Lexique 4.15 repair (vocabulary plan §2.6): FreqOrtho re-split by FreqMot.
    repaired = {}
    for form, rs in raw.items():
        total = sum(x[2] for x in rs)
        if repair:
            target = ortho.get(form, 0.0)
            rs = [(l, p, target * (f / total if total > 0 else 1 / len(rs)), s) for l, p, f, s in rs]
        repaired[form] = rs

    lemma_freq = collections.Counter()
    lemma_pos = collections.defaultdict(collections.Counter)
    for form, rs in repaired.items():
        for lemma, pos, f, _ in rs:
            lemma_freq[lemma] += f
            lemma_pos[lemma][pos] += f
    total_freq = sum(lemma_freq.values())
    if total_freq <= 0:
        raise BuildError("total frequency is 0")

    flags = read_flags(args.flags_dir, args.language)

    def is_artefact(lemma: str) -> bool:
        return lang["single_letter_artefacts"] and len(lemma) == 1 and lemma not in keep_single

    # Coverage ranks: most frequent first, ties by lemma; artefacts are flagged and unranked.
    ordered = sorted(lemma_freq, key=lambda l: (-lemma_freq[l], l))
    rank = {}
    for lemma in ordered:
        if is_artefact(lemma):
            flags[lemma].add("artefact")
            continue
        rank[lemma] = len(rank) + 1

    book_rank = {}
    if args.book:
        bindex, brows = read_rows(args.book)
        b_lemma = column(bindex, "lemme", "Lemme")
        b_freq = column(bindex, "freqlivres", "FreqLivres")
        book = collections.Counter()
        for r in brows:
            lemma = norm(r[b_lemma])
            if lemma:
                book[folds.get(lemma, lemma)] += number(r[b_freq])
        for i, (lemma, f) in enumerate(sorted(((l, f) for l, f in book.items() if f > 0), key=lambda x: (-x[1], x[0]))):
            book_rank[lemma] = i + 1

    unknown_flagged = sorted(l for l in flags if l not in lemma_freq)
    if unknown_flagged:
        print(f"warning: {len(unknown_flagged)} flagged lemmas are not in the source (ignored)", file=sys.stderr)

    # Lemma syllables: those of the form spelled like the lemma, when the source has it.
    lemma_syll = {}
    for form, rs in repaired.items():
        for lemma, _, _, s in rs:
            if form == lemma and s:
                lemma_syll[lemma] = s

    lemmas_out = []
    for lemma in ordered:
        if any(ch in lemma for ch in "\t\n\r"):
            continue
        lemmas_out.append((lemma, lemma_pos[lemma].most_common(1)[0][0], rank.get(lemma), book_rank.get(lemma),
                           ",".join(sorted(flags.get(lemma, set()) & set(FLAGS))), lemma_syll.get(lemma)))

    # Forms: one reading per (form, lemma); share of the form's frequency (equal when all 0).
    forms_out = []
    for form in sorted(repaired):
        if re.search(r"\s", form):
            continue  # a multiword source entry: the lemmatiser's tokens never hold a space
        by_lemma = collections.defaultdict(lambda: [0.0, collections.Counter(), None])
        for lemma, pos, f, s in repaired[form]:
            entry = by_lemma[lemma]
            entry[0] += f
            entry[1][pos] += f + 1e-12
            entry[2] = entry[2] or s
        total = sum(e[0] for e in by_lemma.values())
        for lemma, (f, poses, s) in sorted(by_lemma.items()):
            share = f / total if total > 0 else 1 / len(by_lemma)
            forms_out.append((form, lemma, round(share, 6), poses.most_common(1)[0][0], s))

    # Coverage curve over ranked lemmas.
    ranked_freqs = [lemma_freq[l] for l in sorted(rank, key=rank.get)]
    def coverage(n: int) -> float:
        return sum(ranked_freqs[:n]) / total_freq
    curve = {str(n): round(coverage(n), 4) for n in (100, 500, 1000, 2000, 3000, 5000, 8000, 12000) if n <= len(ranked_freqs)}

    sanity = lang["sanity"]
    if args.sanity_forms is not None:
        sanity = {"forms_in_top": tuple(norm(x) for x in args.sanity_forms.split(",") if x.strip()),
                  "top": args.sanity_top, "coverage_at": args.sanity_coverage_at,
                  "coverage_range": tuple(float(x) for x in args.sanity_coverage_range.split(","))}
    problems = []
    if sanity:
        for form in sanity["forms_in_top"]:
            readings = repaired.get(form, [])
            if not readings:
                problems.append(f"sanity: form {form!r} is not in the source")
                continue
            best = max(readings, key=lambda x: x[2])[0]
            if rank.get(best, 10**9) > sanity["top"]:
                problems.append(f"sanity: form {form!r} resolves to a lemma ranked {rank.get(best)} (> {sanity['top']})")
        lo, hi = sanity["coverage_range"]
        cov = coverage(sanity["coverage_at"])
        if not (lo <= cov <= hi):
            problems.append(f"sanity: coverage at {sanity['coverage_at']} lemmas is {cov:.4f}, outside {lo}…{hi}")
    if problems:
        raise BuildError("\n".join(problems))

    os.makedirs(args.out, exist_ok=True)
    def cell(v):
        return "" if v is None else str(v)
    with open(os.path.join(args.out, "lemmas.tsv"), "w", encoding="utf-8", newline="") as f:
        f.write("lemma\tpos\trank\tbook_rank\tflags\tsyllables\n")
        for row in lemmas_out:
            f.write("\t".join(cell(v) for v in row) + "\n")
    with open(os.path.join(args.out, "forms.tsv"), "w", encoding="utf-8", newline="") as f:
        f.write("form\tlemma\tshare\tpos\tsyllables\n")
        for row in forms_out:
            f.write("\t".join(cell(v) for v in row) + "\n")
    attribution = (f"{args.source}, licensed CC BY-SA 4.0. Derived by Okiri ({os.path.basename(__file__)} v{TOOL_VERSION}): "
                   f"frequency {'repaired, ' if repair else ''}normalised, re-ranked and flagged. Server-side data.")
    with open(os.path.join(args.out, "LICENSE.txt"), "w", encoding="utf-8") as f:
        f.write(attribution + "\n\n" + licence)
    provenance = {
        "tool": os.path.basename(__file__), "toolVersion": TOOL_VERSION, "language": args.language,
        "source": args.source, "builtAt": args.built_at or datetime.datetime.now(datetime.timezone.utc).isoformat(timespec="seconds"),
        "inputs": {os.path.basename(p): sha256(p) for p in [args.lexique, args.licence] + ([args.book] if args.book else [])},
        "repair": repair, "normalisations": sorted(folds.items()), "artefactKeep": sorted(keep_single),
        "counts": {"lemmas": len(lemmas_out), "ranked": len(rank), "forms": len(forms_out),
                   "flagged": sum(1 for r in lemmas_out if r[4])},
        "coverage": curve, "sanity": None if not sanity else {k: list(v) if isinstance(v, tuple) else v for k, v in sanity.items()},
    }
    with open(os.path.join(args.out, "PROVENANCE.json"), "w", encoding="utf-8") as f:
        json.dump(provenance, f, ensure_ascii=False, indent=2, sort_keys=True)
        f.write("\n")
    return provenance


def parse_args(argv):
    p = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    p.add_argument("--language", required=True, help="target-language code, e.g. fr")
    p.add_argument("--source", required=True, help='pinned source name and version, e.g. "Lexique 4.15"')
    p.add_argument("--lexique", required=True, help="the source TSV (Lexique-shaped columns)")
    p.add_argument("--licence", required=True, help="the licence file shipped with the source")
    p.add_argument("--book", help="optional Lexique 3.83 TSV for book ranks (lemme, freqlivres)")
    p.add_argument("--flags-dir", help="reviewed flag lists: <dir>/<language>/<flag>.txt")
    p.add_argument("--syllables-column", action="append", help="syllable column name (repeatable; default: auto)")
    p.add_argument("--no-repair", dest="repair", action="store_false", help="disable the FreqOrtho repair")
    p.add_argument("--sanity-forms", help="override the language's sanity forms (comma-separated)")
    p.add_argument("--sanity-top", type=int, default=200)
    p.add_argument("--sanity-coverage-at", type=int, default=1000)
    p.add_argument("--sanity-coverage-range", default="0.85,0.92")
    p.add_argument("--built-at", help="fixed build timestamp (reproducible output)")
    p.add_argument("--out", required=True, help="output folder (scratch; never committed)")
    return p.parse_args(argv)


def main(argv=None) -> int:
    args = parse_args(sys.argv[1:] if argv is None else argv)
    if not re.fullmatch(r"[a-z]{2,3}", args.language):
        print("error: --language must be an ISO 639 code", file=sys.stderr)
        return 1
    try:
        provenance = build(args)
    except (BuildError, OSError) as e:
        print(f"error: {e}", file=sys.stderr)
        return 1
    c = provenance["counts"]
    print(f"wrote {c['lemmas']} lemmas ({c['ranked']} ranked), {c['forms']} forms to {args.out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
