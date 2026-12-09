#!/usr/bin/env python3
"""Screen the authored pack against private C1 tables, without copying those tables."""

import argparse
import csv
from collections import Counter, defaultdict
from hashlib import sha256
import json
from pathlib import Path
import re
import sys
import unicodedata

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "ios" / "tools"))
from validate_language_content import read_map  # noqa: E402

WORD = re.compile(r"[^\W\d_]+(?:[-'’][^\W\d_]+)*")
CUTOFF = {"A1": 1000, "A2": 2000}


def normalize(word, language):
    if language == "tr":
        word = word.replace("I", "ı").replace("İ", "i")
    return unicodedata.normalize("NFC", word.casefold().replace("’", "'"))


def read_ranks(lemmas_file, forms_file, language):
    by_lemma = defaultdict(dict)
    ranks = defaultdict(set)
    for row in csv.DictReader(lemmas_file, delimiter="\t"):
        lemma = normalize(row["lemma"], language)
        rank = int(row["rank"])
        by_lemma[lemma][row["pos"]] = rank
        ranks[lemma].add(rank)
    for row in csv.DictReader(forms_file, delimiter="\t"):
        readings = by_lemma.get(normalize(row["lemma"], language), {})
        if readings:
            pos = row["pos"]
            ranks[normalize(row["form"], language)].update(
                (readings[pos],) if pos in readings else readings.values()
            )
    return ranks


def target_texts(skill):
    for field in ("examples", "contrast"):
        for index, example in enumerate(skill["teaching"][field], 1):
            yield f"{skill['id']}.teaching.{field}.{index}", example["fr"]
    for row in skill["items"]:
        yield row["id"] + ".fr", row["fr"]
        yield row["id"] + ".ex", row["ex"]
    for probe in skill["probes"]:
        yield probe["id"] + ".ex", probe["ex"]


def screen_skill(skill, language, level, ranks):
    locations = {}
    for location, phrase in target_texts(skill):
        for word in WORD.findall(phrase):
            locations.setdefault(normalize(word, language), location)
    for word, location in locations.items():
        readings = ranks.get(word)
        if not readings:
            outcome = "unmatched"
        elif max(readings) <= CUTOFF[level]:
            outcome = "all_available_in_band"
        elif min(readings) > CUTOFF[level]:
            outcome = "all_available_above"
        else:
            outcome = "mixed_readings"
        yield word, location, outcome


def digest(path):
    with path.open("rb") as handle:
        return sha256(handle.read()).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pack", type=Path)
    parser.add_argument("tables", type=Path, help="Private C1 directory with lemmas.tsv and forms.tsv")
    parser.add_argument("--cases", type=Path, help="Optional private TSV of authored surfaces to adjudicate")
    parser.add_argument("--include-mixed", action="store_true", help="Include forms with both high and low readings in the private cases file")
    args = parser.parse_args()
    data = json.loads(args.pack.read_text(encoding="utf-8"))
    language = data["language"]
    concepts = read_map(ROOT / "content" / "foundation" / "_maps" / f"{language}.md", language)
    lemmas, forms = args.tables / "lemmas.tsv", args.tables / "forms.tsv"
    with lemmas.open(encoding="utf-8") as lemmas_file, forms.open(encoding="utf-8") as forms_file:
        ranks = read_ranks(lemmas_file, forms_file, language)
    counts = Counter()
    cases = []
    for skill in data["skills"]:
        level = concepts[skill["id"]].level
        for word, location, outcome in screen_skill(skill, language, level, ranks):
            counts[outcome] += 1
            if args.cases is not None:
                unresolved = outcome in ("unmatched", "all_available_above")
                if unresolved or (args.include_mixed and outcome == "mixed_readings"):
                    cases.append((skill["id"], level, location, word, outcome))
    if args.cases is not None:
        with args.cases.open("w", encoding="utf-8", newline="") as handle:
            writer = csv.writer(handle, delimiter="\t")
            writer.writerow(("skill", "level", "first_location", "authored_word", "outcome"))
            writer.writerows(cases)
    result = dict(language=language, skills=len(data["skills"]), unique_skill_surface_pairs=sum(counts.values()),
                  possible_in_band=counts["all_available_in_band"] + counts["mixed_readings"],
                  all_available_in_band=counts["all_available_in_band"], mixed_readings=counts["mixed_readings"],
                  all_available_above=counts["all_available_above"],
                  unmatched=counts["unmatched"], pack_sha256=digest(args.pack),
                  lemmas_sha256=digest(lemmas), forms_sha256=digest(forms))
    print(json.dumps(result, ensure_ascii=False))


if __name__ == "__main__":
    main()
