#!/usr/bin/env python3
"""Stamp Okiri's own foundation items with lemma ids and frequency bands (FE-5).

Writes Resources/FoundationLemmaBands.json for the app: for each foundation item whose
headword is one written word, `gapId -> {lemmaId, band}`. Bands only, never ranks
(owner decision 1): the ids and bands come from the server's `lexicon` Edge Function,
which reads the server-side lexicon (migration 0010). FE-6 stamps `GapItem.lemmaId` and
`GapItem.frequencyBand` from this file at seed time and tolerates its absence.

    python3 -I ios/tools/stamp_foundation_lemmas.py --language fr \\
        --content ios/FluentFrenchIOS/Resources/FoundationContent.json \\
        --endpoint https://<project>.supabase.co/functions/v1/lexicon \\
        --out ios/FluentFrenchIOS/Resources/FoundationLemmaBands.json

The app key is read from the OKIRI_LEXICON_KEY environment variable (the publishable/anon
key; never a service key), so it is not on the command line. `--answers FILE` reads a saved
answer list instead of calling the function (tests, or a dry run).

Run it only after the language's lexicon is loaded (backend/tools/lexicon/load_lexicon.sh):
with no lexicon the function answers nulls and the tool refuses to write an empty file.

Output:
  {"version": 1, "language": "fr", "lexiconVersion": 1,
   "items": {"<gapId>": {"lemmaId": 123, "band": 2}, ...}}
"""
from __future__ import annotations

import argparse
import json
import os
import re
import sys
import urllib.request

FORMAT_VERSION = 1


class StampError(Exception):
    pass


def headwords(content: dict, field: str) -> dict:
    """gapId -> headword for every item whose target-language field is one written word."""
    out = {}
    for skill in content.get("skills", []):
        for item in skill.get("items", []):
            gap_id, word = item.get("id"), item.get(field)
            if isinstance(gap_id, str) and isinstance(word, str) and word.strip() and not re.search(r"\s", word.strip()):
                out[gap_id] = word.strip()
    return out


def ask_endpoint(endpoint: str, key: str, language: str, forms: list, batch: int) -> tuple:
    answers, version = {}, None
    for i in range(0, len(forms), batch):
        body = json.dumps({"language": language, "forms": forms[i:i + batch]}).encode("utf-8")
        req = urllib.request.Request(endpoint, data=body, method="POST", headers={
            "content-type": "application/json", "authorization": f"Bearer {key}", "apikey": key})
        with urllib.request.urlopen(req, timeout=30) as res:
            reply = json.loads(res.read().decode("utf-8"))
        version = reply.get("lexiconVersion")
        for item in reply.get("items", []):
            answers[item["form"]] = item
    return answers, version


def read_answers(path: str) -> tuple:
    with open(path, encoding="utf-8") as f:
        reply = json.load(f)
    return {item["form"]: item for item in reply.get("items", [])}, reply.get("lexiconVersion")


def stamp(args) -> dict:
    with open(args.content, encoding="utf-8") as f:
        content = json.load(f)
    words = headwords(content, args.field or args.language)
    if not words:
        raise StampError("no single-word headwords found (check --field)")
    forms = sorted(set(words.values()))
    if args.answers:
        answers, version = read_answers(args.answers)
    else:
        key = os.environ.get("OKIRI_LEXICON_KEY", "").strip()
        if not args.endpoint or not key:
            raise StampError("--endpoint and the OKIRI_LEXICON_KEY environment variable are required (or --answers)")
        answers, version = ask_endpoint(args.endpoint, key, args.language, forms, args.batch)
    if version is None:
        raise StampError("the lexicon answered with no version: is the language's lexicon loaded?")
    items = {}
    for gap_id, word in sorted(words.items()):
        a = answers.get(word)
        if a and isinstance(a.get("lemmaId"), int) and isinstance(a.get("band"), int) and 1 <= a["band"] <= 8:
            items[gap_id] = {"lemmaId": a["lemmaId"], "band": a["band"]}
    if not items:
        raise StampError("no item could be stamped; refusing to write an empty file")
    out = {"version": FORMAT_VERSION, "language": args.language, "lexiconVersion": version, "items": items}
    with open(args.out, "w", encoding="utf-8") as f:
        json.dump(out, f, ensure_ascii=False, indent=1, sort_keys=True)
        f.write("\n")
    return {"headwords": len(words), "stamped": len(items)}


def main(argv=None) -> int:
    p = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    p.add_argument("--language", required=True)
    p.add_argument("--content", required=True, help="FoundationContent.json")
    p.add_argument("--field", help="the items' target-language field (default: the language code)")
    p.add_argument("--endpoint", help="the lexicon Edge Function URL")
    p.add_argument("--answers", help="a saved lexicon answer (JSON) instead of calling the function")
    p.add_argument("--batch", type=int, default=50, help="forms per request (CONFIG.lexicon.functionMaxForms)")
    p.add_argument("--out", required=True)
    args = p.parse_args(sys.argv[1:] if argv is None else argv)
    if not re.fullmatch(r"[a-z]{2,3}", args.language):
        print("error: --language must be an ISO 639 code", file=sys.stderr)
        return 1
    try:
        counts = stamp(args)
    except (StampError, OSError, ValueError, KeyError) as e:
        print(f"error: {e}", file=sys.stderr)
        return 1
    print(f"stamped {counts['stamped']} of {counts['headwords']} single-word items -> {args.out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
