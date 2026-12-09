"""Read local catalogue metadata; source identities never depend on the input filename."""
from dataclasses import dataclass
from hashlib import sha256
import json
import re
from pathlib import Path
from urllib.parse import urlsplit

COLLECTIONS = (
    "african_storybook", "aozora_bunko", "dbnl_pd", "global_storybooks", "hindawi",
    "kalliope", "kb_adl", "librivox", "librivox_en", "project_gutenberg",
    "project_gutenberg_en", "standard_ebooks", "wolne_lektury",
)


@dataclass(frozen=True, slots=True)
class Source:
    catalogue: str
    line: int
    fingerprint: str
    data: dict

    @property
    def key(self):
        return self.data["collection"], self.data["id"]


def strings(values):
    return isinstance(values, list) and all(isinstance(v, str) and v.strip() for v in values)


def read_catalogue(path: Path):
    name = path.stem
    if name not in COLLECTIONS:
        raise ValueError(f"unsupported catalogue {name}")
    with path.open("rb") as stream:
        for number, raw in enumerate(stream, 1):
            try:
                row = json.loads(raw)
                for key in ("collection", "id", "language", "title", "url", "tier"):
                    if not isinstance(row[key], str) or not row[key].strip():
                        raise ValueError(f"invalid {key}")
                if row["collection"] != name.removesuffix("_en"):
                    raise ValueError("collection does not match file")
                if urlsplit(row["url"]).scheme not in ("http", "https") or not urlsplit(row["url"]).hostname:
                    raise ValueError("invalid source URL")
                if not isinstance(row["creators"], list):
                    raise ValueError("invalid creators")
                for creator in row["creators"]:
                    if not all(isinstance(creator[k], str) and creator[k].strip() for k in ("name", "role")):
                        raise ValueError("invalid creator")
                for year in [row["first_published"], *(c["died"] for c in row["creators"])]:
                    if year is not None and type(year) is not int:
                        raise ValueError("invalid year")
                for key in ("formats", "storefront_blocks"):
                    if not strings(row[key]):
                        raise ValueError(f"invalid {key}")
                if any(not re.fullmatch(r"[A-Z]{2}", block) for block in row["storefront_blocks"]):
                    raise ValueError("invalid storefront block")
                for key in ("licence", "kids_suitable", "notes"):
                    if not isinstance(row[key], str):
                        raise ValueError(f"invalid {key}")
            except (ValueError, KeyError, TypeError) as exc:
                raise ValueError(f"{path.name}:{number}: {exc}") from exc
            yield Source(name, number, sha256(raw.rstrip(b"\r\n")).hexdigest(), row)


def sources(directory: Path):
    seen = set()
    paths = sorted(directory.glob("*.jsonl"))
    if {p.stem for p in paths} != set(COLLECTIONS):
        missing = set(COLLECTIONS) - {p.stem for p in paths}
        raise ValueError(f"catalogue set mismatch; missing {sorted(missing)}; found {[p.stem for p in paths]}")
    for path in paths:
        for source in read_catalogue(path):
            if source.key in seen:
                raise ValueError(f"{path.name}:{source.line}: duplicate {source.key}")
            seen.add(source.key)
            yield source
