"""Build or inspect an offline, immutable content-library snapshot."""
import argparse
from collections import Counter, defaultdict
import gzip
import hashlib
import io
import json
import os
from pathlib import Path
import tempfile
import time

from atoms import atomize
from catalogue_reader import sources
from rights import apply_extension_evidence, assess
from takedown import plan
from works import edition_id, group


def encoded(record):
    return json.dumps(record, ensure_ascii=False, sort_keys=True, separators=(",", ":"))


def write_records(directory, name, records):
    with (directory / (name + ".jsonl.gz")).open("wb") as out:
        with gzip.GzipFile(filename="", fileobj=out, mode="wb", mtime=0, compresslevel=5) as compressed:
            with io.TextIOWrapper(compressed, encoding="utf-8", newline="\n") as stream:
                for row in records:
                    stream.write(encoded(row) + "\n")


def read_records(directory, name):
    with gzip.open(directory / (name + ".jsonl.gz"), "rt", encoding="utf-8") as stream:
        for line in stream:
            yield json.loads(line)


def local_texts(path):
    if not path:
        return {}
    result = {}
    for record in json.loads(path.read_text(encoding="utf-8")):
        key = record["collection"], record["id"]
        if key in result:
            raise ValueError(f"duplicate text manifest entry {key}")
        if not record.get("evidence_url"):
            raise ValueError("local input needs per-item rights evidence URL")
        raw = (path.parent / record["path"]).read_bytes()
        if hashlib.sha256(raw).hexdigest() != record["sha256"]:
            raise ValueError(f"local text failed SHA-256 for {key}")
        result[key] = raw.decode("utf-8"), record["form"], record["evidence_url"]
    return result


def extension_checks(path):
    by_item = defaultdict(dict)
    if path:
        for record in json.loads(path.read_text(encoding="utf-8")):
            key = record["collection"], record["id"]
            territory = record["storefront"]
            if territory in by_item[key]:
                raise ValueError("duplicate territorial determination")
            by_item[key][territory] = record
    return by_item


def build(catalogue, output, year=2026, text_manifest=None, territory_evidence=None):
    start = time.monotonic()
    material = local_texts(text_manifest)
    extensions = extension_checks(territory_evidence)
    items = list(sources(catalogue))
    work_ids = group(items)
    by_work = defaultdict(list)
    reasons, states = Counter(), Counter()
    use = defaultdict(Counter)
    totals = defaultdict(Counter)
    samples = defaultdict(list)
    all_atoms = []
    editions = []
    for source in items:
        row = source.data
        rights = assess(row, year)
        if source.key in extensions:
            rights = apply_extension_evidence(source, rights, extensions.pop(source.key))
        state = rights["state"]
        states[state] += 1
        if state == "UNKNOWN":
            reasons[rights["reason"]] += 1
        totals[source.catalogue][state] += 1
        use[row["language"]][state] += 1
        record = {"id": edition_id(row), "source": row["collection"], "source_item": row["id"],
                  "work_id": work_ids[source.key], "language": row["language"], "formats": row["formats"],
                  "fingerprint": source.fingerprint, "catalogue": source.catalogue, "line": source.line,
                  "title": row["title"], "tier": row["tier"], "kids_guess": row["kids_suitable"],
                  "first_published": row["first_published"], "rights": rights,
                  "attribution": {"title": row["title"], "creators": row["creators"],
                                  "licence_as_listed": row["licence"], "source_url": row["url"]},
                  "atom_status": "awaiting_source_bytes"}
        if source.key in material:
            text, form, url = material.pop(source.key)
            if url != row["url"]:
                raise ValueError("text evidence URL differs from the source item")
            atoms = atomize(record, text, form)
            if not atoms:
                raise ValueError("local text has no atoms")
            all_atoms.extend(atoms)
            record["atom_status"] = "local_review"
            record["edition_version"] = atoms[0]["edition_version"]
        editions.append(record)
        by_work[record["work_id"]].append(record)
        if len(samples[source.catalogue]) < 200:
            samples[source.catalogue].append({k: record[k] for k in (
                "catalogue", "source_item", "language", "id", "work_id", "fingerprint", "atom_status"
            )} | {"rights_state": state, "reason": rights["reason"]})
    if extensions:
        raise ValueError(f"unknown territorial evidence key {next(iter(extensions))}")
    if material:
        raise ValueError(f"text manifest contains unknown source key {next(iter(material))}")
    output.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix=".pending-", dir=output) as build_dir:
        directory = Path(build_dir)
        write_records(directory, "editions", editions)
        write_records(directory, "sources", ({"source": source, "catalogues": sorted({
            s.catalogue for s in items if s.key[0] == source
        })} for source in sorted({s.key[0] for s in items})))
        write_records(directory, "works", ({"id": work, "title": group_[0]["title"],
                      "languages": sorted({e["language"] for e in group_}),
                      "edition_count": len(group_)}
                     for work, group_ in sorted(by_work.items())))
        write_records(directory, "atoms", all_atoms)
        atom_ids = defaultdict(list)
        for atom in all_atoms:
            atom_ids[atom["edition_id"]].append(atom["id"])
        write_records(directory, "atom-manifests", (
            {"edition_id": e["id"], "language": e["language"], "formats": e["formats"],
             "state": e["atom_status"], "source_row_sha256": e["fingerprint"],
             "atom_ids": atom_ids.get(e["id"], [])} for e in editions
        ))
        # Interleave each collection's first rows to preserve breadth in the committed sample.
        sample = [samples[k][i] for i in range(200) for k in sorted(samples) if i < len(samples[k])][:200]
        (directory / "sample.jsonl").write_text("".join(encoded(r) + "\n" for r in sample), encoding="utf-8")
        summary = {"policy_year": year, "rows": len(items), "works": len(by_work), "editions": len(editions),
                   "atoms": len(all_atoms), "shared_works": sum(len(g)>1 for g in by_work.values()),
                   "extra_editions_grouped": len(editions)-len(by_work), "by_catalogue": totals,
                   "by_language": use, "rights": states, "unknown_reasons": reasons}
        (directory / "summary.json").write_text(encoded(summary) + "\n", encoding="utf-8")
        hashes = {}
        for p in sorted(directory.iterdir()):
            hashes[p.name] = hashlib.sha256(p.read_bytes()).hexdigest()
        snapshot = hashlib.sha256(encoded(hashes).encode()).hexdigest()
        (directory / "checksums.json").write_text(encoded(hashes) + "\n", encoding="utf-8")
        final = output / snapshot
        try:
            directory.rename(final)
        except OSError:
            if not final.is_dir() or not all((final / name).is_file() and
                    hashlib.sha256((final / name).read_bytes()).hexdigest() == digest for name,digest in hashes.items()):
                raise
        with tempfile.NamedTemporaryFile(mode="w", dir=output, delete=False) as pointer:
            pointer.write(snapshot + "\n")
        os.replace(pointer.name, output / "CURRENT")
    return snapshot, summary, time.monotonic() - start


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="command", required=True)
    b = commands.add_parser("build")
    b.add_argument("--catalogue", type=Path, default=Path("backend/seed/catalogue"))
    b.add_argument("--out", type=Path, default=Path("/tmp/content-library-out"))
    b.add_argument("--year", type=int, default=2026)
    b.add_argument("--text-manifest", type=Path)
    b.add_argument("--territory-evidence", type=Path)
    t = commands.add_parser("takedown")
    t.add_argument("--snapshot", type=Path, required=True, help="specific snapshot directory")
    t.add_argument("--source", required=True)
    t.add_argument("--item")
    t.add_argument("--derivatives", type=Path, help="JSONL lineage rows for derivative outputs")
    t.add_argument("--plan", type=Path, required=True)
    args = parser.parse_args()
    if args.command == "build":
        snapshot, summary, elapsed = build(args.catalogue, args.out, args.year, args.text_manifest, args.territory_evidence)
        print(encoded({"snapshot": snapshot, "rows": summary["rows"], "seconds": round(elapsed, 3)}))
    else:
        derivatives = []
        if args.derivatives:
            with args.derivatives.open(encoding="utf-8") as stream:
                derivatives = [json.loads(line) for line in stream]
        report = plan(args.source, read_records(args.snapshot, "editions"), read_records(args.snapshot, "atoms"),
                      derivatives, item=args.item)
        args.plan.write_text(encoded(report) + "\n", encoding="utf-8")
        print(encoded({k:len(report[k]) for k in ("editions", "atoms", "derivatives")}))


if __name__ == "__main__":
    main()
