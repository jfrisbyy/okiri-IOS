"""Optional rights-gated, single-edition replay. All text and plans stay in the scratch directory."""
import argparse
import gzip
import hashlib
import json
from itertools import zip_longest
from pathlib import Path
import subprocess
import sys
import unicodedata
from urllib.request import Request, urlopen
import xml.etree.ElementTree as ET
import zlib

TOOL = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(TOOL))
from rights import assess, available_in

DATASET = "https://loar.kb.dk/server/api/pid/find?id=1902/49121"
ARCHIVE = "https://loar.kb.dk/server/api/core/bitstreams/039e07ee-b9ba-48f8-8ff5-dee1acefdfc9/content"
EDITION = "baggesen01val"
SECTION = "workid56682"
TEI_HASH = "aa3d4dfc013a7b3021e895f744d8e689b0611de9262f3d072814f058d23ee1ba"
TEXT_HASH = "7ae927cfe565bd05d2009052ccdf9a3ee7978dc1b22ab4409180da203bf38419"
METADATA_SNAPSHOT = "cb0de27e4eeb5785460c9c8060156f69bd9b2aef8664486db16c47c0a765ed74"


def digest(data):
    return hashlib.sha256(data).hexdigest()


def require(condition, explanation):
    if not condition:
        raise ValueError(explanation)


def projected_text(catalogue):
    with (catalogue / "kb_adl.jsonl").open(encoding="utf-8") as source:
        row = next(r for line in source if (r := json.loads(line))["id"] == EDITION)
    decision = assess(row, 2026)
    require(decision["state"] == "PUBLIC_DOMAIN" and available_in(decision, "DK")
            and available_in(decision, "US"), "edition or storefront needs review")
    with urlopen(DATASET, timeout=30) as response:
        metadata = json.load(response)["metadata"]
    require(any(r["value"] == "Public Domain Mark 1.0" for r in metadata["dc.rights"])
            and any(r["value"].rstrip("/") in {"http://creativecommons.org/publicdomain/mark/1.0",
                                               "https://creativecommons.org/publicdomain/mark/1.0"}
                    for r in metadata["dc.rights.uri"]), "dataset rights changed")
    # DEFLATE payload offset from this exact ZIP's central directory and local header.
    # A server returning the whole archive must be rejected before reading the body.
    span = "2669788-3029250"
    req = Request(ARCHIVE + "?range=" + span, headers={"Range": "bytes=" + span, "Accept-Encoding": "identity"})
    with urlopen(req, timeout=45) as response:
        require(response.status == 206 and response.getheader("Content-Range") ==
                "bytes 2669788-3029250/36270732", "archive range changed")
        compressed = response.read(359464)
    require(len(compressed) == 359463, "incorrect member length")
    xml = zlib.decompress(compressed, wbits=-15)
    require(digest(xml) == TEI_HASH, "archived TEI changed")
    ns = {"t": "http://www.tei-c.org/ns/1.0"}
    xml_id = "{http://www.w3.org/XML/1998/namespace}id"
    body = ET.fromstring(xml).find(f".//t:text[@{xml_id}='{SECTION}']/t:body", ns)
    require(body is not None, "source poem missing")
    lines = [" ".join("".join(line.itertext()).split()) for line in body.findall(".//t:l", ns)]
    text = unicodedata.normalize("NFC", "\n".join(lines) + "\n")
    require(len(lines) == 99 and digest(text.encode()) == TEXT_HASH, "verse projection changed")
    return row, text


def records(directory, name):
    with gzip.open(directory / (name + ".jsonl.gz"), "rt", encoding="utf-8") as data:
        for line in data:
            yield json.loads(line)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--catalogue", type=Path, required=True)
    parser.add_argument("--baseline", type=Path, required=True,
                        help="existing default metadata snapshot, not its parent")
    parser.add_argument("--scratch", type=Path, required=True)
    args = parser.parse_args()
    require(args.baseline.name == METADATA_SNAPSHOT, "expected the pinned metadata snapshot")
    scratch = args.scratch.resolve()
    require(not scratch.is_relative_to(TOOL.parents[2]), "scratch must be outside the checkout")
    scratch.mkdir(parents=True, exist_ok=True)
    row, text = projected_text(args.catalogue)
    (scratch / "selection.txt").write_bytes(text.encode())
    manifest = scratch / "text-manifest.json"
    manifest.write_text(json.dumps([{"collection": "kb_adl", "id": EDITION, "path": "selection.txt",
                                    "form": "poem", "sha256": TEXT_HASH, "evidence_url": row["url"]}]))
    cli = [sys.executable, str(TOOL / "cli.py")]
    output = scratch / "output"
    subprocess.run(cli + ["build", "--catalogue", args.catalogue, "--out", output, "--text-manifest", manifest],
                   check=True)
    snapshot = output / (output / "CURRENT").read_text().strip()
    # A real excerpt must only change its source edition and its own manifest.
    changed = []
    count = 0
    for old, new in zip_longest(records(args.baseline, "editions"), records(snapshot, "editions")):
        require(old and new and old["id"] == new["id"], "edition set or order changed")
        if old != new:
            changed.append(new)
        count += 1
    require(len(changed) == 1 and (changed[0]["source"], changed[0]["source_item"]) ==
            ("kb_adl", EDITION), "unrelated edition changed")
    edition = changed[0]
    require(edition["edition_version"] == TEXT_HASH, "edition version mismatch")
    changed_manifests = []
    for old, new in zip_longest(records(args.baseline, "atom-manifests"), records(snapshot, "atom-manifests")):
        require(old and new and old["edition_id"] == new["edition_id"], "manifest identity changed")
        if old != new:
            changed_manifests.append(new)
    atoms = list(records(snapshot, "atoms"))
    ids = [a["id"] for a in atoms]
    require(len(set(ids)) == len(atoms) == 99 and len(changed_manifests) == 1
            and changed_manifests[0]["edition_id"] == edition["id"] and changed_manifests[0]["atom_ids"] == ids,
            "wrong atom lineage")
    for atom, line in zip(atoms, text.splitlines()):
        loc = atom["locator"]
        require(atom["edition_id"] == edition["id"] and atom["text"] == line ==
                text[loc["from"]:loc["to"]] and digest(line.encode()) == atom["content_hash"],
                "atom text, digest or locator mismatch")
    # Two synthetic downstream references depend on a real atom; the control has no such dependency.
    derivatives = [
        {"id": "local-review", "kind": "review", "inputs": [{"type": "atom", "id": ids[0]}]},
        {"id": "local-index", "kind": "index", "inputs": [{"type": "derivative", "id": "local-review"}]},
        {"id": "local-control", "kind": "review", "inputs": []},
    ]
    edges = scratch / "derivatives.jsonl"
    edges.write_text("".join(json.dumps(d) + "\n" for d in derivatives))
    plan_path = scratch / "withdrawal.json"
    subprocess.run(cli + ["takedown", "--snapshot", snapshot, "--source", "kb_adl", "--item", EDITION,
                          "--derivatives", edges, "--plan", plan_path], check=True)
    plan = json.loads(plan_path.read_text())
    require(plan["editions"] == [edition["id"]] and plan["atoms"] == sorted(ids)
            and plan["derivatives"] == ["local-index", "local-review"] and set(plan["block_hashes"]) ==
            ({TEXT_HASH} | {a["content_hash"] for a in atoms}), "withdrawal exceeded or missed its lineage")
    print(json.dumps({"snapshot": snapshot.name, "edition": edition["id"], "work": edition["work_id"],
                      "source_row_sha256": edition["fingerprint"], "unchanged_editions": count - 1,
                      "atom_count": len(ids), "first_atom": ids[0], "last_atom": ids[-1],
                      "block_hash_count": len(plan["block_hashes"]), "plan_sha256": digest(plan_path.read_bytes())}))


if __name__ == "__main__":
    main()
