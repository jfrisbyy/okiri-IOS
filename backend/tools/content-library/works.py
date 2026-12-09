"""Stable work and edition keys. Keep rights and provenance on individual editions."""
from collections import defaultdict
import json
import re
import unicodedata
from uuid import UUID, uuid5

NAMESPACE = UUID("87a3d152-e34a-4d4b-95d8-c5594cd3645d")
ARTICLES = {
    "en": ("a", "an", "the"), "fr": ("la", "le", "les", "l'"), "de": ("der", "die", "das"),
    "es": ("el", "la", "los", "las"), "it": ("il", "la", "lo", "gli", "i", "le", "l'"),
    "nl": ("de", "het", "een"), "pt-BR": ("o", "a", "os", "as"),
}


def stable_id(kind, *parts):
    return str(uuid5(NAMESPACE, json.dumps([kind, *parts], ensure_ascii=False, separators=(",", ":"))))


def normalized(text):
    return " ".join(unicodedata.normalize("NFC", text.casefold()).replace("’", "'").split())


def author_key(name):
    parts = normalized(name).split(", ")
    if len(parts) == 2:
        return " ".join(reversed(parts))
    return " ".join(parts)


def signature(row):
    title = normalized(row["title"])
    for article in ARTICLES.get(row["language"], ()):
        prefix = article if article.endswith("'") else article + " "
        if title.startswith(prefix) and len(title) > len(prefix):
            title = title[len(prefix):]
            break
    authors = sorted(author_key(c["name"]) for c in row["creators"] if c["role"] == "author")
    if not authors or not title:
        return None
    return row["language"], title, tuple(authors)


def external_key(row):
    collection, local = row["collection"], row["id"]
    if collection == "african_storybook":
        return "asb", local
    if collection == "global_storybooks":
        match = re.search(r"\bsource https?://(?:www\.)?africanstorybook\.org/reader\.php\?id=(\d+)\b", row["notes"])
        if match:
            return "asb", match[1]
        return "gsb", local.split("/")[-1]
    if collection == "project_gutenberg":
        return "pg", local
    if collection == "librivox":
        match = re.search(r"\btext https?://(?:www\.)?gutenberg\.org/(?:ebooks|etext)/(\d+)\b", row["notes"])
        if match:
            return "pg", match[1]
    return None


def group(sources):
    """Use a supported explicit identity first, unambiguous cross-collection names second."""
    by_name = defaultdict(list)
    keys = {}
    results = {}
    for s in sources:
        anchor = external_key(s.data)
        keys[s.key] = ("external", *anchor) if anchor else ("item", *s.key)
        name = signature(s.data)
        if name:
            by_name[name].append(s.key)
    for name, members in by_name.items():
        if len(members) < 2 or len({c for c, _ in members}) < len(members):
            continue
        anchors = {keys[k] for k in members if keys[k][0] == "external"}
        if len(anchors) > 1:
            continue
        shared = next(iter(anchors)) if anchors else ("title_authors", *name)
        for member in members:
            keys[member] = shared
    for key, identity in keys.items():
        results[key] = stable_id("work", *identity)
    return results


def edition_id(row):
    return stable_id("edition", row["collection"], row["id"])
