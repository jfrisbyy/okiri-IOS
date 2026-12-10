#!/usr/bin/env python3
"""Stage the Codex C4 rhymes and tales (content/rhymes/<lang>/*.md) in the Kids rhyme catalogue format.

    python3 -I ios/tools/kids/build_rhyme_candidates.py           # write ios/tools/kids/rhyme-candidates.json
    python3 -I ios/tools/kids/build_rhyme_candidates.py --check   # exit 1 if that file is stale

This is a STAGING catalogue. Nothing here is bundled into Okiri Kids: the Kids pack is built only by
build_kids_content.py from rhymes-<lang>.json, and Kids is French-only today. Each entry has the shape of a
rhymes-fr.json entry (id, backlogId, title, kind, minBand, source, lines), so a piece the owner approves can be
moved across by hand with its dossier as the source of record.

Never invents target-language text: `lines` are the dossier's "Original text" lines verbatim. `gloss` is the
dossier's own English line gloss (Codex's, new, AI-written); the Kids pack keeps rhyme `english` null because
we do not ship our own translations there, so the gloss stays out of `lines`.

A piece is `eligible` only under the Kids build's existing rules, applied without loosening:
  - an empty `sensitivity` list on its backlog item (marketing/ideas/data/rhymes/<lang>.json);
  - no hit of the Kids English denylist (build_kids_content.DENY_EN) in its title gloss or line glosses;
  - an age line in the dossier that starts at 12 or younger.
Everything else is `held`, with the reasons. Stdlib only; deterministic output.
"""
from __future__ import annotations

import importlib.util
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, "..", "..", ".."))
DOSSIERS = os.path.join(ROOT, "content", "rhymes")
BACKLOG = os.path.join(ROOT, "marketing", "ideas", "data", "rhymes")
OUT = os.path.join(HERE, "rhyme-candidates.json")
HEADINGS = ["Original text", "Source", "Rights", "Okiri gloss", "Age suitability", "Flags"]


def kids_rules():
    spec = importlib.util.spec_from_file_location("build_kids_content", os.path.join(HERE, "build_kids_content.py"))
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module.DENY_EN, module.denied, module.BANDS


def min_band(age_text: str) -> str | None:
    """The youngest Kids band the dossier's age line allows: 4-6, 7-9 or 10-12."""
    found = re.search(r"(\d{1,2})\s*[–-]\s*(\d{1,2})", age_text)
    if not found:
        return None
    youngest = int(found.group(1))
    if youngest <= 6:
        return "4-6"
    if youngest <= 9:
        return "7-9"
    return "10-12" if youngest <= 12 else None


def build() -> dict:
    deny, denied, bands = kids_rules()
    entries = []
    for lang in sorted(name for name in os.listdir(DOSSIERS) if os.path.isdir(os.path.join(DOSSIERS, name))):
        with open(os.path.join(BACKLOG, lang + ".json"), encoding="utf-8") as handle:
            backlog = {item["id"]: item for item in json.load(handle)["items"]}
        for name in sorted(os.listdir(os.path.join(DOSSIERS, lang))):
            if not name.endswith(".md"):
                continue
            stem = name[:-3]
            path = os.path.join(DOSSIERS, lang, name)
            with open(path, encoding="utf-8") as handle:
                text = handle.read()
            if re.findall(r"^## (.+)$", text, flags=re.M) != HEADINGS:
                raise SystemExit(f"{path}: sections missing or out of order")
            parts = re.split(r"^## .+\n", text, flags=re.M)
            lines = re.findall(r"^    (.+)$", parts[1], re.M)
            gloss = re.findall(r"^    (.+)$", parts[4], re.M)
            if not lines or len(lines) != len(gloss):
                raise SystemExit(f"{path}: original/gloss line mismatch")
            item = backlog.get(stem)
            if item is None:
                raise SystemExit(f"{path}: no backlog item")
            checksum = re.search(r"`([0-9a-f]{64})`", parts[3])
            age = re.sub(r"^\[I\]\s*", "", parts[5].strip())
            band = min_band(age)
            reasons = []
            if item.get("sensitivity"):
                reasons.append("sensitivity: " + "; ".join(item["sensitivity"]))
            hits = sorted(set(denied(" ".join([item.get("title_en") or ""] + gloss), deny)))
            if hits:
                reasons.append("denylist: " + ", ".join(hits))
            if band is None:
                reasons.append("no age band within 4-12 in the dossier")
            entries.append({
                "id": f"{lang}.rhyme.{stem}", "backlogId": stem, "language": lang,
                "title": item["title"], "kind": item["kind"], "minBand": band,
                "source": {"title": item["source"]["edition"], "url": item["source"]["url"],
                           "licence": item["source"]["license"], "credit": item.get("author")},
                "lines": lines, "gloss": gloss,
                "dossier": f"content/rhymes/{lang}/{name}", "evidenceSha256": checksum.group(1) if checksum else None,
                "ageSuitability": age, "flags": item.get("sensitivity") or [],
                "status": "held" if reasons else "eligible", "heldFor": reasons,
            })
    eligible = [e for e in entries if e["status"] == "eligible"]
    by_lang: dict[str, dict[str, int]] = {}
    for e in entries:
        row = by_lang.setdefault(e["language"], {"eligible": 0, "held": 0})
        row[e["status"]] += 1
    return {
        "_doc": "Staging only: Codex C4 pieces in the Kids rhyme format. Not bundled. See build_rhyme_candidates.py.",
        "bands": list(bands), "counts": {"pieces": len(entries), "eligible": len(eligible), "held": len(entries) - len(eligible)},
        "byLanguage": by_lang, "rhymes": entries,
    }


def main() -> int:
    rendered = json.dumps(build(), ensure_ascii=False, indent=1, sort_keys=True) + "\n"
    if "--check" in sys.argv[1:]:
        try:
            with open(OUT, encoding="utf-8") as handle:
                current = handle.read()
        except OSError:
            current = None
        if current != rendered:
            print("rhyme-candidates.json is stale: run ios/tools/kids/build_rhyme_candidates.py", file=sys.stderr)
            return 1
        return 0
    with open(OUT, "w", encoding="utf-8") as handle:
        handle.write(rendered)
    return 0


if __name__ == "__main__":
    sys.exit(main())
