#!/usr/bin/env python3
"""Turn one authored Foundation pack (content/foundation/<code>.json + _maps/<code>.md) into a target-pack
manifest for backend/tools/target-pack (schema 1), so it goes through the same staging, activation and
Foundation projection as every other target pack.

  python3 content/foundation/tools/build_target_pack.py es /path/to/scratch/es-pack [--content-version 1]

Writes <out>/manifest.json. Text-only: no media, no sources, no starter items. The pack declares placement
content (concepts and probes) and nothing else; feed, lesson starter and speaking stay off. Admission
evidence is written as it stands today: authored and AI-reviewed, not measured on a device, so no surface
is "ready" and the app's TargetAdmission keeps the language blocked.

Reads the registration (display name, region, tokenizer, band edges, variety) from the language's block in
backend/supabase/functions/_shared/config.ts, so the pack can never disagree with the server config.
Standard library only."""
import argparse
import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
FOUNDATION = ROOT / "content" / "foundation"
CONFIG_TS = ROOT / "backend" / "supabase" / "functions" / "_shared" / "config.ts"
VALIDATOR = ROOT / "ios" / "tools" / "validate_language_content.py"
# Pack code -> the app and server code (ISO 639, two or three letters) and the BCP 47 tag of the variety taught.
TARGETS = {
    "es": ("es", "es-419"), "de": ("de", "de-DE"), "it": ("it", "it-IT"), "pt-BR": ("pt", "pt-BR"),
    "nl": ("nl", "nl-NL"), "sv": ("sv", "sv-SE"), "pl": ("pl", "pl-PL"), "tr": ("tr", "tr-TR"), "id": ("id", "id-ID"),
}
ROW = re.compile(r"[a-z0-9]+(?:-[a-z0-9]+)*")


def map_rows(code):
    """Every machine-readable concept row of the pinned map: id -> name, category, level, prerequisites, description."""
    text = (FOUNDATION / "_maps" / f"{code}.md").read_text(encoding="utf-8")
    pin = re.fullmatch(r"<!-- Source commit: ([0-9a-f]{40}); path: docs/curriculum/" + re.escape(code) + r"\.md -->",
                       text.partition("\n")[0])
    if not pin:
        raise ValueError(f"_maps/{code}.md: missing source pin")
    rows = {}
    for block in re.findall(r"^```concepts[ \t]*\n(.*?)^```[ \t]*$", text, re.M | re.S):
        for line in block.splitlines():
            if not line.strip():
                continue
            parts = [field.strip() for field in line.split("|", 6)]
            if len(parts) != 7 or not ROW.fullmatch(parts[0]):
                raise ValueError(f"_maps/{code}.md: malformed concept row: {line}")
            key, name, category, level, prerequisites, _, description = parts
            rows[key] = {
                "name": name, "category": category, "level": level, "description": description,
                "prerequisites": [] if prerequisites in ("-", "") else [p.strip() for p in prerequisites.split(",")],
            }
    return pin.group(1), rows


def registration(app_code):
    """The language's block in CONFIG.gatedLanguages or CONFIG.languages."""
    text = CONFIG_TS.read_text(encoding="utf-8")
    block = re.search(r"^\s{4}" + app_code + r": \{\n(.*?)^\s{4}\},?$", text, re.M | re.S)
    if not block:
        raise ValueError(f"config.ts: no language block for {app_code}")
    body = block.group(1)

    def value(name, pattern):
        found = re.search(rf"^\s*{name}: {pattern}", body, re.M)
        if not found:
            raise ValueError(f"config.ts: {app_code}.{name} not found")
        return found.group(1)

    charts = [None if c.strip() == "null" else c.strip().strip('"') for c in value("chartCategoryIds", r"\[([^\]]*)\]").split(",")]
    varieties = [v.strip().strip('"') for v in value("allowedVarieties", r"\[([^\]]*)\]").split(",")]
    if len(varieties) != 1:
        raise ValueError(f"config.ts: {app_code} must name exactly one variety for a pack")
    return varieties[0], {
        "displayName": value("displayName", r'"([^"]+)"'),
        "regionCode": value("regionCode", r'"([A-Z]{2})"'),
        "relevanceLanguage": value("relevanceLanguage", r'"([a-z]{2,3})"'),
        "chartCategoryIds": charts,
        "textSearchConfig": value("textSearchConfig", r'"([a-z_.]+)"'),
        "tokenizerId": value("tokenizerId", r'"([^"]+)"'),
        "bandEdges": [int(e.replace("_", "")) for e in value("bandEdges", r"\[([^\]]*)\]").split(",")],
        "lexiconVersion": None,
    }


def build(code, content_version):
    app_code, locale = TARGETS[code]
    pack_path = FOUNDATION / f"{code}.json"
    raw = pack_path.read_bytes()
    pack = json.loads(raw)
    if pack.get("version") != 2 or pack.get("language") != code:
        raise ValueError(f"{pack_path.name}: expected version 2 and language {code}")
    for level in ("A1", "A2"):
        check = subprocess.run([sys.executable, str(VALIDATOR), str(pack_path), "--lang", code, "--level", level, "--full"],
                               capture_output=True, text=True)
        if check.returncode != 0:
            raise ValueError(f"validator failed for {code} {level}: {check.stdout[-500:]}{check.stderr[-500:]}")
    map_commit, rows = map_rows(code)
    variety, registered = registration(app_code)
    digest = hashlib.sha256(raw).hexdigest()
    register = FOUNDATION / "reviews" / f"{code}-context-review.tsv"
    evidence = (f"AI review, two independent passes (linguistic A, pedagogy B): docs/codex/C2-{code}-resolution.md. "
                f"Pack content/foundation/{code}.json sha256 {digest}; map docs/curriculum/{code}.md at {map_commit}. "
                + (f"Vocabulary-level register content/foundation/reviews/{code}-context-review.tsv. " if register.exists() else "")
                + "No native-speaker review and no learner trial.")
    review = {"status": "approved", "reviewerId": "codex-c2-ai-review", "evidence": evidence}
    ids = [skill["id"] for skill in pack["skills"]]
    present = set(ids)
    concepts, probes, prompts, dropped = [], [], [], []
    for skill in pack["skills"]:
        row = rows.get(skill["id"])
        if row is None:
            raise ValueError(f"{code}: skill {skill['id']} is not in the pinned map")
        if row["category"] != skill["category"]:
            raise ValueError(f"{code}: {skill['id']} category differs from the map")
        prerequisites = [p for p in row["prerequisites"] if p in present]
        dropped += [f"{skill['id']} -> {p}" for p in row["prerequisites"] if p not in present]
        teaching = skill["teaching"]
        concepts.append({
            "id": skill["id"], "level": row["level"], "category": row["category"], "name": row["name"],
            "description": row["description"], "prerequisiteIds": prerequisites, "review": review,
            "items": skill["items"],
            "teaching": {
                "rule": teaching["rule"],
                "examples": [{k: e[k] for k in ("fr", "en", "note") if e.get(k)} for e in teaching.get("examples", [])],
                "contrast": [{k: e[k] for k in ("fr", "en", "note") if e.get(k)} for e in teaching.get("contrast", [])],
                **({"commonMistake": teaching["commonMistake"]} if teaching.get("commonMistake") else {}),
            },
        })
        for probe in skill["probes"]:
            # Table ids allow no dot: "<skill>.p<n>" becomes "<skill>-p<n>" (one-to-one; item ids keep their dot).
            probe_id = probe["id"].replace(".", "-")
            prompt_id = probe_id + "-prompt"
            prompts.append({"id": prompt_id, "conceptId": skill["id"], "text": probe["fr"], "review": review,
                            **({"ask": probe["ask"]} if probe.get("ask") else {})})
            probes.append({"id": probe_id, "conceptId": skill["id"], "promptId": prompt_id, "answer": probe["en"],
                           "options": [probe["en"], *probe["options"]], "review": review,
                           **({"example": probe["ex"]} if probe.get("ex") else {}),
                           **({"exampleTranslation": probe["exEn"]} if probe.get("exEn") else {})})

    def surface(status, reason):
        return {"status": status, "reason": reason, "evidence": evidence}

    manifest = {
        "schemaVersion": 1, "contentVersion": content_version, "synthetic": False,
        "target": {
            "code": app_code, "variety": variety, "locale": locale, "direction": "ltr",
            "registration": registered,
            "capabilities": {"feed": False, "lessonStarter": False, "placement": True, "speaking": False},
            "refs": {"probeIds": [p["id"] for p in probes], "conceptIds": ids, "sourceIds": [], "cueIds": [],
                     "senseIds": [], "starterItemIds": [], "speakingRouteIds": []},
            "admission": {
                "capabilities": ["conceptMap"],
                "surfaces": {
                    "placement": surface("unverified", "Probes are authored and AI-reviewed. No placement run on a device yet"),
                    "content": surface("limited", "A1 and A2 Foundation skills are authored and AI-reviewed. No starter media yet"),
                    "review": surface("unverified", "Practice items are authored. Spaced review not run on a device yet"),
                    "grading": surface("unverified", "Typed-answer grading rules for this language are not measured yet"),
                    "layout": surface("unverified", "Latin script, left to right. Not checked on a device yet"),
                    "imeTiles": surface("unverified", "System keyboard for this language. Accented input not checked on a device yet"),
                    "sourceSelection": surface("unverified", "No reviewed source text to select from yet"),
                },
            },
        },
        "assets": [], "sources": [], "items": [], "cues": [], "senses": [],
        "concepts": concepts, "probes": probes, "prompts": prompts, "speakingRoutes": [],
    }
    return manifest, {"code": code, "appCode": app_code, "variety": variety, "concepts": len(concepts),
                      "items": sum(len(c["items"]) for c in concepts), "probes": len(probes),
                      "packSha256": digest, "mapCommit": map_commit, "prerequisitesOutsidePack": dropped}


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("code", choices=sorted(TARGETS))
    parser.add_argument("out", type=Path, help="pack directory to write manifest.json into (outside the repo for a scratch run)")
    parser.add_argument("--content-version", type=int, default=1)
    args = parser.parse_args()
    try:
        manifest, report = build(args.code, args.content_version)
    except (OSError, ValueError, KeyError) as error:
        print(json.dumps({"error": str(error)}), file=sys.stderr)
        return 2
    args.out.mkdir(parents=True, exist_ok=True)
    (args.out / "manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(report, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
