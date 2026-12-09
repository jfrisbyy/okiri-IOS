#!/usr/bin/env python3
"""Materialize Foundation content for one target from the active target-pack export."""

import argparse
import json
import os
import re
import sys
import tempfile
from collections import Counter, defaultdict
from pathlib import Path


LEVELS = ("A1", "A2", "B1", "B2", "C1", "C2")
CATEGORIES = {"vocabulary", "grammar", "pronunciation", "phrasing", "register"}
ID = r"[a-z0-9][a-z0-9_-]{0,63}"


def text(value):
    return isinstance(value, str) and bool(value.strip())


def project(pack):
    """Join only within a single active target. A failed projection has no output file."""
    target = {key: pack["target"][key] for key in ("code", "variety")}
    refs = pack["target"]["refs"]
    fields = defaultdict(Counter)
    errors = []
    unresolved = []
    reviews = Counter()

    def required(row, names, group, path):
        for name in names.split():
            counts = fields[f"{group}.{name}"]
            counts["required"] += 1
            counts["present"] += name in row and row[name] is not None
            if name not in row or row[name] is None:
                errors.append(f"{path}.{name}: required")

    def selected(name, ids):
        table = {row["id"]: row for row in pack[name]}
        for identifier in ids:
            if identifier in table:
                yield table[identifier]
            else:
                unresolved.append(f"{name}/{identifier}")

    def review(row, path):
        value = row.get("review") or {}
        valid = isinstance(value, dict) and value.get("status") == "approved" and all(
            text(value.get(key)) for key in ("reviewerId", "evidence")
        )
        reviews["required"] += 1
        reviews["approved"] += valid
        if not valid:
            errors.append(f"{path}.review: approved reviewer and evidence required")

    concepts = {row["id"]: row for row in selected("concepts", refs["conceptIds"])}
    probes = list(selected("probes", refs["probeIds"]))
    prompts = {row["id"]: row for row in selected("prompts", dict.fromkeys(
        row.get("promptId") for row in probes if row.get("promptId") is not None
    ))}
    by_concept = defaultdict(list)
    for probe in probes:
        path = f"probes/{probe['id']}"
        required(probe, "id conceptId promptId answer options review", "probes", path)
        review(probe, path)
        prompt = prompts.get(probe.get("promptId"))
        concept = probe.get("conceptId")
        if concept not in concepts:
            unresolved.append(f"{path}.conceptId -> {concept}")
        if not prompt:
            continue
        if prompt.get("conceptId") != concept:
            unresolved.append(f"{path}.promptId -> {prompt['id']} for {prompt.get('conceptId')}")
        answer, options = probe.get("answer"), probe.get("options")
        if not text(answer) or not isinstance(options, list) or len(options) < 2 or not all(map(text, options)):
            errors.append(f"{path}: answer and distractors are required")
            continue
        if answer not in options or len({choice.strip().casefold() for choice in options}) != len(options):
            errors.append(f"{path}.options: expected distinct choices including the answer")
        by_concept[concept].append({
            "id": probe["id"], "fr": prompt.get("text"), "en": answer,
            "options": [option for option in options if option != answer],
            **({"ask": prompt["ask"]} if "ask" in prompt else {}),
            **({"ex": probe["example"]} if "example" in probe else {}),
            **({"exEn": probe["exampleTranslation"]} if "exampleTranslation" in probe else {}),
        })

    for prompt in prompts.values():
        path = f"prompts/{prompt['id']}"
        required(prompt, "id conceptId text review", "prompts", path)
        review(prompt, path)
        if not text(prompt.get("text")):
            errors.append(f"{path}.text: prompt text is required")

    skills = []
    item_ids = set()
    visiting, visited = set(), set()

    def visit(concept):
        if concept in visiting:
            errors.append(f"concepts/{concept}: prerequisite cycle")
            return
        if concept in visited:
            return
        visiting.add(concept)
        row = concepts[concept]
        level = row.get("level")
        prerequisites = row.get("prerequisiteIds")
        if not isinstance(prerequisites, list) or not all(map(text, prerequisites)):
            errors.append(f"concepts/{concept}.prerequisiteIds: expected a list of concept IDs")
            prerequisites = []
        for prerequisite in prerequisites:
            if prerequisite not in concepts:
                unresolved.append(f"concepts/{concept}.prerequisiteIds -> {prerequisite}")
                continue
            earlier = concepts[prerequisite].get("level")
            if earlier in LEVELS and level in LEVELS and LEVELS.index(earlier) > LEVELS.index(level):
                errors.append(f"concepts/{concept}.prerequisiteIds: {prerequisite} is above {level}")
            visit(prerequisite)
        visiting.remove(concept)
        visited.add(concept)

    for identifier, row in concepts.items():
        path = f"concepts/{identifier}"
        required(row, "id category level name description prerequisiteIds review", "concepts", path)
        review(row, path)
        if row.get("category") not in CATEGORIES or row.get("level") not in LEVELS:
            errors.append(f"{path}: invalid category or CEFR level")
        if not all(text(row.get(field)) for field in ("name", "description")):
            errors.append(f"{path}: name and description are required")
        visit(identifier)
        items = row.get("items", [])
        for index, item in enumerate(items):
            if not isinstance(item, dict):
                errors.append(f"{path}.items[{index}]: expected an item object")
                continue
            item_id = item.get("id")
            item_path = f"{path}.items/{item_id}"
            required(item, "id fr en", "items", item_path)
            if not text(item_id) or not re.fullmatch(r"[a-z0-9][a-z0-9_.-]*", item_id) or item_id in item_ids:
                errors.append(f"{item_path}.id: invalid or duplicate stable content ID")
            if isinstance(item_id, str):
                item_ids.add(item_id)
            if not all(text(item.get(field)) for field in ("fr", "en")):
                errors.append(f"{item_path}: target text and translation are required")
            if "alts" in item and (not isinstance(item["alts"], list) or not all(map(text, item["alts"]))):
                errors.append(f"{item_path}.alts: expected an array of accepted answers")
            if "blank" in item and (
                not text(item["blank"]) or not text(item.get("ex")) or item["blank"] not in item["ex"]
            ):
                errors.append(f"{item_path}.blank: must occur verbatim in the example")
            for field in ("note", "ex", "exEn"):
                if field in item and not isinstance(item[field], str):
                    errors.append(f"{item_path}.{field}: expected a string")
            if "diff" in item and item["diff"] not in ("easy", "okay", "hard"):
                errors.append(f"{item_path}.diff: expected easy, okay, or hard")
            if "testable" in item and type(item["testable"]) is not bool:
                errors.append(f"{item_path}.testable: expected a boolean")
        skills.append({
            **{key: row.get(key) for key in ("id", "category", "level", "name", "description")},
            "prerequisites": row.get("prerequisiteIds"),
            "probes": by_concept[identifier],
            "items": items,
            **({"teaching": row["teaching"]} if "teaching" in row else {}),
        })

    report = {
        "target": target, "contentVersion": pack["contentVersion"], "synthetic": pack["synthetic"],
        "fields": fields, "reviews": reviews, "unresolvedCount": len(unresolved), "unresolved": unresolved,
        "errors": errors, "conceptCount": len(skills), "probeCount": len(probes), "itemCount": len(item_ids),
    }
    content = {"target": target, "version": pack["contentVersion"], "synthetic": pack["synthetic"], "skills": skills}
    return content, report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("export", type=Path, help="JSON from target-pack import_pack.py export")
    parser.add_argument("language")
    parser.add_argument("variety")
    parser.add_argument("output_directory", type=Path)
    parser.add_argument("--allow-synthetic", action="store_true")
    args = parser.parse_args()
    if not re.fullmatch(r"[a-z]{2,3}", args.language) or not re.fullmatch(ID, args.variety):
        parser.error("use a two- or three-letter language code and a target variety ID")

    try:
        artifact = json.loads(args.export.read_text(encoding="utf-8"))
        if artifact["schemaVersion"] != 1:
            raise ValueError("unsupported active target-pack export schema")
        packs = [pack for pack in artifact["targets"] if
                 (pack["target"]["code"], pack["target"]["variety"]) == (args.language, args.variety)]
        if len(packs) != 1:
            raise ValueError("expected exactly one active pack for the requested language and variety")
        if packs[0]["synthetic"] and not args.allow_synthetic:
            raise ValueError("synthetic content requires --allow-synthetic")
        content, report = project(packs[0])
        if not report["errors"] and not report["unresolved"]:
            output = args.output_directory / f"FoundationContent.{args.language}.{args.variety}.json"
            with tempfile.NamedTemporaryFile(mode="w", encoding="utf-8", dir=output.parent, delete=False) as temporary:
                filename = Path(temporary.name)
                try:
                    json.dump(content, temporary, ensure_ascii=False, indent=2)
                    temporary.write("\n")
                    temporary.flush()
                    os.fsync(temporary.fileno())
                    os.replace(filename, output)
                finally:
                    filename.unlink(missing_ok=True)
            report["output"] = str(output)
        print(json.dumps(report, ensure_ascii=False))
        return 2 if report["errors"] or report["unresolved"] else 0
    except (KeyError, OSError, TypeError, ValueError) as error:
        print(json.dumps({"error": str(error)}), file=sys.stderr)
        return 2


if __name__ == "__main__":
    sys.exit(main())
