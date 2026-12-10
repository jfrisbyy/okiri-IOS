"""Split edition-bound local UTF-8 text, preserving locators into its NFC representation."""
import hashlib
import re
import unicodedata
from typing import Protocol

from works import stable_id

class Splitter(Protocol):
    def __call__(self, text: str, form: str): ...


def sha256(value):
    return hashlib.sha256(value.encode("utf-8")).hexdigest()


def split_plain(text, form):
    """Yield (kind, sequence, start, end, parent sequence) for source substrings."""
    if form not in ("prose", "poem", "rhyme"):
        raise ValueError("form must be prose, poem or rhyme")
    heading = re.compile(r"(?im)^#{1,6}[ \t]+\S[^\n]*$") if form == "prose" else None
    pattern = r"[^\n]+(?:\n(?![ \t]*\n)[^\n]+)*" if form == "prose" else r"[^\n]+"
    sequence, parent = 0, None
    def spans(lo, hi):
        nonlocal sequence
        for m in re.compile(pattern).finditer(text, lo, hi):
            first, last = m.span()
            while first < last and text[first].isspace():
                first += 1
            while last > first and text[last-1].isspace():
                last -= 1
            if first < last:
                sequence += 1
                yield ("paragraph" if form == "prose" else "line", sequence, first, last, parent)
    start = 0
    if heading:
        for m in heading.finditer(text):
            yield from spans(start, m.start())
            sequence += 1
            parent = sequence
            yield "chapter", sequence, m.start(), m.end(), None
            start = m.end()
    yield from spans(start, len(text))


def atomize(edition, local_text, form="prose", splitter=split_plain):
    if edition["rights"]["state"] not in ("PUBLIC_DOMAIN", "OPEN_LICENSED"):
        raise ValueError("edition does not pass local rights classification")
    if "text" not in edition["formats"]:
        raise ValueError("edition has no text format")
    normalized = unicodedata.normalize("NFC", local_text.replace("\r\n", "\n").replace("\r", "\n"))
    version = sha256(normalized)
    records = []
    for kind, seq, start, end, parent in splitter(normalized, form):
        piece = normalized[start:end]
        if len(piece.encode("utf-8")) > 8192:
            raise ValueError("atom exceeds 8 KiB; a reviewed splitter is needed")
        records.append({
            "id": stable_id("atom", edition["id"], version, seq), "edition_id": edition["id"],
            "edition_version": version, "kind": kind, "seq": seq,
            "parent_atom_id": stable_id("atom", edition["id"], version, parent) if parent else None,
            "locator": {"unit": "unicode_codepoint", "from": start, "to": end},
            "language": edition["language"], "text": piece, "content_hash": sha256(piece),
            "rights_ref": edition["fingerprint"], "attribution": edition["attribution"],
            "tier": edition["tier"], "audience": "unreviewed", "status": "local_review",
        })
    return records
