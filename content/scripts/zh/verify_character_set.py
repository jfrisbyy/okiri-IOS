"""Verify the curated character inventory against the pinned local source inputs."""
import argparse
from collections import Counter, defaultdict
import csv
import gzip
from hashlib import sha256
import json
from pathlib import Path
import re

DIGESTS = {
    "counts": "25599e00347b893e55c3058a748819b3fe19403291cd12f7c03af128e7f3fe45",
    "characters": "6b5a0a799bea2bb22c001f635eaa3fc2904310f0c08addbff275477a80ecf09a",
    "phrases": "504169029c43f7f234b8e2ae470720af3657675c5574ff8aa0feb257e1dc5ce2",
    "dictionary": "378d7ead86412232bb733cc0c37bd0f1d2d8d7a23cedd5a8c4adf6171cd5a843",
}
EXPECTED_ORDER_HASH = "b81b0b897bb048315752d133e03daa6bc97b3156b1ff886476c4d7e62ad6d701"
DICTIONARY_ENTRY = re.compile(r"^\S+ (\S+) \[([^\]]+)\] /(.+)/")


def require(condition, message):
    if not condition:
        raise ValueError(message)


def simplifications(paths):
    mapping = {}
    for path in paths:
        with path.open(encoding="utf-8") as stream:
            for line in stream:
                if not line.startswith("#") and "\t" in line:
                    source, choices = line.split("\t")
                    mapping[source] = choices.split()[0]
    return mapping


def simplify(word, mapping, lengths):
    out = []
    offset = 0
    while offset < len(word):
        for size in lengths:
            token = word[offset:offset + size]
            if len(token) == size and token in mapping:
                out.append(mapping[token])
                offset += size
                break
        else:
            out.append(word[offset])
            offset += 1
    return "".join(out)


def proper_entries(path):
    roles = defaultdict(set)
    with gzip.open(path, "rt", encoding="utf-8") as stream:
        for line in stream:
            match = DICTIONARY_ENTRY.match(line)
            if match is None:
                continue
            word, reading, senses = match.groups()
            is_name = any(s[0].isupper() for s in reading.split()) or (
                "surname " in senses and "/" not in senses
            )
            roles[word].add(is_name)
    return {word for word, options in roles.items() if options == {True}}


def measure(args):
    for field, expected in DIGESTS.items():
        require(sha256(getattr(args, field).read_bytes()).hexdigest() == expected,
                f"source changed: {field}")
    mapping = simplifications((args.characters, args.phrases))
    lengths = sorted({len(k) for k in mapping}, reverse=True)
    names = proper_entries(args.dictionary)
    counts = Counter()
    with args.counts.open(encoding="utf-8") as stream:
        for line in stream:
            source, weight = line.split()
            if not all("\u3400" <= glyph <= "\u9fff" for glyph in source):
                continue
            word = simplify(source, mapping, lengths)
            if word not in names:
                for glyph in word:
                    counts[glyph] += int(weight)
    ranked = sorted(counts, key=lambda glyph: (-counts[glyph], glyph))[:150]
    require(sha256("".join(ranked).encode()).hexdigest() == EXPECTED_ORDER_HASH,
            "character measurement differs from the recorded edition")
    data = json.loads(args.primer.read_text(encoding="utf-8"))
    hanzi = [symbol for unit in data["units"] for symbol in unit["symbols"]
             if symbol["id"].startswith("hz-")]
    require(len(hanzi) == 150 and {s["forms"][0] for s in hanzi} == set(ranked),
            "primer membership differs from measured top 150")
    with args.lemmas.open(encoding="utf-8") as stream:
        local_ranks = {r["lemma"]: int(r["rank"]) for r in csv.DictReader(stream, delimiter="\t")
                       if int(r["rank"]) <= data["max_rank"]}
    held = []
    for symbol in hanzi:
        glyph = symbol["forms"][0]
        admitted = {word for word in local_ranks if glyph in word}
        used = {e["word"] for e in symbol["examples"]}
        require(used <= admitted, "unsupported example membership for " + glyph)
        if symbol.get("example_hold"):
            require(len(admitted) == len(used) == 1, "unnecessary word hold for " + glyph)
            contexts = set()
            for example in symbol["examples"]:
                pieces = example["context_evidence"]
                context = "".join(piece["word"] for piece in pieces)
                require(context == example["context"] and all(
                    local_ranks.get(piece["word"]) == piece["rank"] for piece in pieces
                ), "unsupported context for " + glyph)
                contexts.add(context)
            require(len(contexts) == 2, "expected two independent contexts for " + glyph)
            held.append(glyph)
    return {"unique_characters_measured": len(counts), "character_occurrences": sum(counts.values()),
            "first_150_occurrences": sum(counts[g] for g in ranked), "first_150_in_primer": len(hanzi),
            "only_one_attested_word": len(held), "ranked_set_sha256": EXPECTED_ORDER_HASH}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for name in (*DIGESTS, "lemmas"):
        parser.add_argument("--" + name, type=Path, required=True)
    parser.add_argument("--primer", type=Path, default=Path(__file__).with_name("primer.json"))
    print(json.dumps(measure(parser.parse_args()), indent=2))
