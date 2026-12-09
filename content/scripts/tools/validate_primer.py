"""Validate an offline script primer and, when supplied, its private word evidence."""
import argparse
import csv
import json
import re
from pathlib import Path
import sys
import unicodedata
from urllib.parse import urlparse


class InvalidPrimer(ValueError):
    pass


def require(value, message):
    if not value:
        raise InvalidPrimer(message)


def strings(record, names):
    for name in names.split():
        require(isinstance(record.get(name), str) and record[name].strip(), f"missing {name}")


def nfc(value):
    return unicodedata.normalize("NFC", value)


def check_unicode(value):
    if isinstance(value, str):
        require(value == nfc(value), f"non-NFC string: {value!r}")
    elif isinstance(value, list):
        for item in value:
            check_unicode(item)
    elif isinstance(value, dict):
        for key, item in value.items():
            check_unicode(key)
            check_unicode(item)


def load_ranks(directory):
    ranks = {}
    lemma_ranks = {}
    with (directory / "lemmas.tsv").open(encoding="utf-8") as data:
        for r in csv.DictReader(data, delimiter="\t"):
            rank = int(r["rank"])
            lemma_ranks[r["lemma"], r["pos"]] = rank
            ranks.setdefault(("c1-lemma", r["lemma"]), set()).add(rank)
    with (directory / "forms.tsv").open(encoding="utf-8") as data:
        for r in csv.DictReader(data, delimiter="\t"):
            rank = lemma_ranks.get((r["lemma"], r["pos"]))
            if rank is not None:
                ranks.setdefault(("c1-form", r["form"]), set()).add(rank)
    return ranks


def check_examples(symbol, ranks, plan, limit, holds):
    examples = symbol["examples"]
    require(isinstance(examples, list) and len(examples) <= 3, "at most three examples per symbol")
    words = set()
    for e in examples:
        strings(e, "word meaning reading")
        ref = e["evidence"]
        strings(ref, "source entry")
        require(e["word"] == ref["entry"], f"attestation for a different spelling: {e['word']}")
        if ref["source"] in {"c1-lemma", "c1-form"}:
            rank = ref.get("rank")
            require(type(rank) is int and 1 <= rank <= limit, f"outside the eligible rank: {e['word']}")
            if ranks is not None:
                require(rank in ranks.get((ref["source"], ref["entry"]), ()), f"unattested word: {e['word']}")
        elif ref["source"] == "a1-map":
            strings(ref, "section")
            if plan is not None:
                word = re.compile(r"(?<!\w)" + re.escape(ref["entry"]) + r"(?!\w)")
                require(any(ref["section"] in ln and word.search(ln) for ln in plan.splitlines()),
                        f"missing explicit vocabulary attestation: {e['word']}")
        else:
            raise InvalidPrimer("unknown example source")
        words.add(e["word"])
    if len(words) < 2:
        require(isinstance(symbol.get("example_hold"), str) and symbol["example_hold"].strip(),
                f"{symbol['id']}: explain missing distinct examples")
        holds.append(symbol["id"] + ": " + symbol["example_hold"])


def validate(data, ranks=None, plan=None, strict=False):
    check_unicode(data)
    strings(data, "language direction system")
    require(data["version"] == 1, "unsupported schema")
    require(data["direction"] == ("rtl" if data["language"] == "ar" else "ltr"), "wrong reading direction")
    refs = set()
    for ref in data["source_refs"]:
        strings(ref, "id url checked tag")
        require(urlparse(ref["url"]).scheme == "https" and ref["tag"] in {"[V]", "[V-doc]", "[I]"},
                "invalid source reference")
        require(ref["id"] not in refs, "duplicate source ID")
        refs.add(ref["id"])
    require(refs and data["units"], "source references and units are required")
    known = {}
    primary = set()
    unit_ids = set()
    holds = []
    count_drills = 0
    for u in data["units"]:
        strings(u, "id title")
        require(u["id"] not in unit_ids, "duplicate unit")
        unit_ids.add(u["id"])
        require(4 <= len(u["symbols"]) <= 8, f"{u['id']}: expected four to eight symbols")
        current = set()
        for s in u["symbols"]:
            strings(s, "id name romanisation system ipa hint")
            key = s["id"]
            require(key not in known, f"duplicate symbol {key}")
            forms = s["forms"]
            require(isinstance(forms, list) and forms and all(isinstance(f, str) and f.strip() for f in forms)
                    and len(set(forms)) == len(forms), f"{key}: invalid display forms")
            require(forms[0] not in primary, f"duplicate primary symbol {forms[0]}")
            primary.add(forms[0])
            if data["language"] == "ar":
                joining = s["joining"]
                require(joining.get("type") in {"dual", "right", "none", "mark"}, "unknown joining class")
                for field in ("isolated", "initial", "medial", "final"):
                    require(field in joining and (joining[field] is None or isinstance(joining[field], str)),
                            "incomplete Arabic joining forms")
                require(joining["isolated"], "Arabic base display missing")
                if joining["type"] == "right":
                    require(not joining["initial"] and not joining["medial"], "right-joining letter has left joins")
            if data["language"] == "hi":
                require(s.get("kind") in {"vowel", "consonant", "matra", "conjunct", "sign"}, "missing Hindi kind")
                if s["kind"] in {"matra", "conjunct"}:
                    strings(s, "formation")
            if data["language"] == "zh":
                strings(s, "tone")
            check_examples(s, ranks, plan, data.get("max_rank", 2000), holds)
            known[key] = set(forms)
            current.add(key)
        actual = set()
        for d in u["drills"]:
            strings(d, "kind symbol prompt answer")
            pair = d["symbol"], d["kind"]
            require(d["symbol"] in current and pair not in actual, "duplicate or misplaced recognition drill")
            require(d["kind"] in {"symbol-to-sound", "sound-to-symbol"}, "unknown drill")
            if d["kind"] == "sound-to-symbol":
                require(d["answer"] in known[d["symbol"]], "inverse answer is not this symbol")
            actual.add(pair)
        require(actual == {(i, d) for i in current for d in ("symbol-to-sound", "sound-to-symbol")},
                f"{u['id']}: missing bidirectional recognition")
        read = u["reading"]
        strings(read, "text reading meaning")
        pieces = []
        for token in read["tokens"]:
            strings(token, "id form")
            require(token["id"] in known and token["form"] in known[token["id"]],
                    f"{u['id']}: untaught reading symbol/form {token}")
            pieces.append(token["form"])
        require(pieces and nfc("".join(pieces)) == "".join(read["text"].split()),
                f"{u['id']}: reading tokens differ from displayed text")
        count_drills += len(u["drills"]) + 1
    holds.extend(data.get("holds", []))
    if strict:
        require(not holds, "qualification holds: " + "; ".join(holds))
        require(ranks is not None or plan is not None, "strict qualification needs private evidence")
        sources = {e["evidence"]["source"] for u in data["units"] for s in u["symbols"] for e in s["examples"]}
        require(ranks is not None or not sources & {"c1-lemma", "c1-form"}, "C1 data required")
        require(plan is not None or "a1-map" not in sources, "A1 frequency plan required")
    return dict(language=data["language"], units=len(unit_ids), symbols=len(known), drills=count_drills, holds=holds)


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("primer", type=Path)
    p.add_argument("--lexicon", type=Path)
    p.add_argument("--frequency-plan", type=Path)
    p.add_argument("--strict", action="store_true")
    a = p.parse_args()
    try:
        result = validate(json.loads(a.primer.read_text()), load_ranks(a.lexicon) if a.lexicon else None,
                          a.frequency_plan.read_text() if a.frequency_plan else None, a.strict)
    except (KeyError, TypeError, OSError, ValueError) as error:
        print(f"invalid primer: {error}", file=sys.stderr)
        return 1
    print(json.dumps(result, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
