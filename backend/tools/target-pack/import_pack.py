#!/usr/bin/env python3
"""Validate, stage and activate a versioned target pack in a local SQLite store."""

import argparse
import hashlib
import json
import os
import sqlite3
import sys
import tempfile
from contextlib import closing
from pathlib import Path

from manifest import LANGUAGE, SHA256, PackError, fail, integer, load_pack, text


def canonical(value):
    return json.dumps(value, ensure_ascii=False, sort_keys=True, separators=(",", ":"))


def database(path):
    connection = sqlite3.connect(path)
    connection.execute("PRAGMA foreign_keys = ON")
    with connection:
        connection.executescript("""
            CREATE TABLE IF NOT EXISTS revisions (
                language TEXT NOT NULL,
                version INTEGER NOT NULL,
                digest TEXT NOT NULL,
                manifest TEXT NOT NULL,
                PRIMARY KEY (language, version)
            );
            CREATE TABLE IF NOT EXISTS assets (
                sha256 TEXT PRIMARY KEY,
                content BLOB NOT NULL
            );
            CREATE TABLE IF NOT EXISTS active (
                language TEXT PRIMARY KEY,
                version INTEGER NOT NULL,
                FOREIGN KEY (language, version) REFERENCES revisions(language, version)
            );
            CREATE TABLE IF NOT EXISTS activated_versions (
                language TEXT NOT NULL,
                version INTEGER NOT NULL,
                PRIMARY KEY (language, version),
                FOREIGN KEY (language, version) REFERENCES revisions(language, version)
            );
        """)
    return connection


def stage(connection, manifest, assets):
    language, version = manifest["target"]["code"], manifest["contentVersion"]
    encoded = canonical(manifest)
    digest = hashlib.sha256(encoded.encode("utf-8")).hexdigest()
    with connection:
        connection.execute("BEGIN IMMEDIATE")
        current = connection.execute(
            "SELECT digest FROM revisions WHERE language = ? AND version = ?", (language, version),
        ).fetchone()
        if current:
            if current[0] != digest:
                fail("VERSION_CONFLICT", "$.contentVersion", "version is already staged with different content")
            return {"status": "already_staged", "language": language, "contentVersion": version, "digest": digest}
        connection.executemany("INSERT OR IGNORE INTO assets VALUES (?, ?)", assets.items())
        connection.execute("INSERT INTO revisions VALUES (?, ?, ?, ?)", (language, version, digest, encoded))
    return {"status": "staged", "language": language, "contentVersion": version, "digest": digest}


def check_transition(previous, manifest):
    if previous["synthetic"] != manifest["synthetic"]:
        fail("FIXTURE_MODE_CONFLICT", "$.synthetic", "synthetic and reviewed revisions require separate stores")

    before_items = {item["id"]: item for item in previous["items"]}
    after_items = {item["id"]: (index, item) for index, item in enumerate(manifest["items"])}
    before_sources = {row["id"]: row["origin"] for row in previous["sources"]}
    after_sources = {row["id"]: row["origin"] for row in manifest["sources"]}
    for item_id, before in before_items.items():
        if item_id not in after_items:
            fail("MISSING_WITHDRAWAL", "$.items", f"carry forward {item_id!r} or include its withdrawal")
        index, after = after_items[item_id]
        path = f"$.items[{index}]"
        source_id = before["sourceId"]
        if after["sourceId"] != source_id or after_sources[source_id] != before_sources[source_id]:
            fail("IDENTITY_CONFLICT", f"{path}.sourceId", "stable item IDs retain source identity")
        if after["revision"] < before["revision"] or (
            after["revision"] == before["revision"] and after != before
        ):
            fail("STALE_REVISION", f"{path}.revision", "an item change requires a newer item revision")


def check_revocations(history, manifest):
    withdrawn_items = set()
    withdrawn_origins = set()
    for previous in history:
        withdrawn_items.update(item["id"] for item in previous["items"] if item["readiness"] == "withdrawn")
        withdrawn_origins.update(
            (source["origin"]["provider"], source["origin"]["id"])
            for source in previous["sources"] if source["rights"]["status"] == "withdrawn"
        )
    for index, item in enumerate(manifest["items"]):
        if item["id"] in withdrawn_items and item["readiness"] == "playable":
            fail("WITHDRAWN_ITEM", f"$.items[{index}].readiness", "a withdrawn item cannot be made playable")
    for index, source in enumerate(manifest["sources"]):
        origin = (source["origin"]["provider"], source["origin"]["id"])
        if origin in withdrawn_origins and source["rights"]["status"] == "cleared":
            fail("WITHDRAWN_SOURCE", f"$.sources[{index}].rights.status", "source rights were withdrawn")


def activate(connection, language, version, rollback=False):
    text(language, "$.target.code", LANGUAGE)
    integer(version, "$.contentVersion")
    with connection:
        connection.execute("BEGIN IMMEDIATE")
        staged = connection.execute(
            "SELECT digest, manifest FROM revisions WHERE language = ? AND version = ?", (language, version),
        ).fetchone()
        if staged is None:
            fail("VERSION_NOT_STAGED", "$.contentVersion", "stage this revision before activation")
        current = connection.execute("SELECT version FROM active WHERE language = ?", (language,)).fetchone()
        receipt = {"language": language, "contentVersion": version, "digest": staged[0]}
        if current is not None and version == current[0]:
            return {"status": "already_active", **receipt}
        history = connection.execute("""
            SELECT r.version, r.manifest FROM activated_versions a JOIN revisions r USING(language, version)
            WHERE a.language = ? ORDER BY r.version DESC
        """, (language,)).fetchall()
        manifest = json.loads(staged[1])
        if rollback:
            if current is None or version >= current[0] or not any(row[0] == version for row in history):
                fail("INVALID_ROLLBACK", "$.contentVersion", "rollback requires an older, previously active revision")
        elif history and version < history[0][0]:
            fail("STALE_VERSION", "$.contentVersion", "an older revision requires an explicit rollback")
        elif history:
            check_transition(json.loads(history[0][1]), manifest)
        check_revocations((json.loads(row[1]) for row in history), manifest)
        connection.execute("""
            INSERT INTO active VALUES (?, ?) ON CONFLICT(language) DO UPDATE SET version = excluded.version
        """, (language, version))
        connection.execute("INSERT OR IGNORE INTO activated_versions VALUES (?, ?)", (language, version))
    return {"status": "rolled_back" if rollback else "activated", **receipt}


def active_pack_export(connection, allow_synthetic):
    rows = connection.execute("""
        SELECT r.manifest FROM active a JOIN revisions r USING(language, version) ORDER BY r.language
    """).fetchall()
    targets = [json.loads(row[0]) for row in rows]
    if not allow_synthetic and any(pack["synthetic"] for pack in targets):
        fail("SYNTHETIC_EXPORT", "$.targets", "synthetic fixtures require --allow-synthetic")
    return {"schemaVersion": 1, "targets": targets}


def atomic_write(path, payload):
    with tempfile.NamedTemporaryFile(dir=path.parent, delete=False) as temporary:
        temp_path = Path(temporary.name)
        try:
            temporary.write(payload)
            temporary.flush()
            os.fsync(temporary.fileno())
            os.replace(temp_path, path)
        finally:
            temp_path.unlink(missing_ok=True)


def postgres_registration(artifact):
    """Load existing language registration columns without stamping a lexicon version."""
    rows = []
    for pack in artifact["targets"]:
        target = pack["target"]
        config = target["registration"]
        rows.append({
            "code": target["code"],
            "display_name_en": config["displayName"],
            "text_search_config": config["textSearchConfig"],
            "tokenizer_id": config["tokenizerId"],
            "allowed_varieties": [target["variety"]],
            "chart_region_codes": [config["regionCode"]],
            "band_edges": config["bandEdges"],
        })
    # Use a hex-encoded JSON parameter so provider- or reviewer-supplied strings
    # cannot be interpreted as SQL. feed_ready and lexicon_version are separate lifecycles.
    encoded = canonical(rows).encode("utf-8").hex()
    return f"""BEGIN;
INSERT INTO public.languages (
    code, display_name_en, enabled, text_search_config, tokenizer_id,
    allowed_varieties, chart_region_codes, band_edges
)
SELECT code, display_name_en, true, text_search_config::regconfig, tokenizer_id,
       allowed_varieties, chart_region_codes, band_edges
FROM jsonb_to_recordset(convert_from(decode('{encoded}', 'hex'), 'UTF8')::jsonb)
     AS target (
       code text, display_name_en text, text_search_config text, tokenizer_id text,
       allowed_varieties text[], chart_region_codes text[], band_edges integer[]
     )
ON CONFLICT (code) DO UPDATE SET
    display_name_en = excluded.display_name_en,
    enabled = excluded.enabled,
    text_search_config = excluded.text_search_config,
    tokenizer_id = excluded.tokenizer_id,
    allowed_varieties = excluded.allowed_varieties,
    chart_region_codes = excluded.chart_region_codes,
    band_edges = excluded.band_edges;
COMMIT;
"""


def admission_profile(pack):
    target = pack["target"]
    admission = target.get("admission", {})
    config_digest = hashlib.sha256(canonical(target).encode("utf-8")).hexdigest()
    profile = {
        "code": target["code"],
        "displayName": target["registration"]["displayName"],
        "configVersion": f'{pack["schemaVersion"]}-{config_digest}',
        "packVersion": str(pack["contentVersion"]),
        "provenance": "synthetic" if pack["synthetic"] else "reviewed",
        "textLanguageTag": target["locale"],
        "rightToLeft": target["direction"] == "rtl",
        "capabilities": admission.get("capabilities", []),
        "surfaces": {
            name: {"status": row["status"], "reason": row["reason"]}
            for name, row in admission.get("surfaces", {}).items()
        },
    }
    if "analyzerID" in admission:
        profile["analyzerID"] = admission["analyzerID"]
    return profile


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="command", required=True)
    dry_run = commands.add_parser("dry-run")
    dry_run.add_argument("pack", type=Path)
    for name in ("stage", "activate", "rollback", "export", "registration-sql", "admission-profile", "asset"):
        command = commands.add_parser(name)
        command.add_argument("store", type=Path)
        if name == "stage":
            command.add_argument("pack", type=Path)
        elif name in ("activate", "rollback"):
            command.add_argument("language")
            command.add_argument("version", type=int)
        elif name == "asset":
            command.add_argument("sha256")
            command.add_argument("output", type=Path)
        else:
            if name == "admission-profile":
                command.add_argument("language")
            command.add_argument("output", type=Path)
            command.add_argument("--allow-synthetic", action="store_true")
    args = parser.parse_args()

    if args.command in ("dry-run", "stage"):
        manifest, assets = load_pack(args.pack)
    if args.command == "dry-run":
        return {"status": "valid", "language": manifest["target"]["code"], "contentVersion": manifest["contentVersion"]}
    if args.command != "stage" and not args.store.is_file():
        fail("STORE_NOT_FOUND", "$", "stage a pack before using this store")
    with closing(database(args.store)) as connection:
        if args.command == "stage":
            return stage(connection, manifest, assets)
        if args.command in ("activate", "rollback"):
            return activate(connection, args.language, args.version, rollback=args.command == "rollback")
        if args.output.resolve() == args.store.resolve():
            fail("INVALID_OUTPUT", "$", "output must be different from the store")
        if args.command == "asset":
            sha = text(args.sha256, "$.sha256", SHA256)
            artifact = active_pack_export(connection, allow_synthetic=True)
            if not any(asset["sha256"] == sha for pack in artifact["targets"] for asset in pack["assets"]):
                fail("INACTIVE_ASSET", "$.sha256", "asset is absent from active revisions")
            row = connection.execute("SELECT content FROM assets WHERE sha256 = ?", (sha,)).fetchone()
            if row is None:
                fail("MISSING_ASSET", "$.sha256", "asset is absent from the store")
            atomic_write(args.output, row[0])
            return {"status": "exported", "sha256": sha}

        artifact = active_pack_export(connection, args.allow_synthetic)
        if args.command == "registration-sql":
            output = postgres_registration(artifact)
        elif args.command == "admission-profile":
            language = text(args.language, "$.target.code", LANGUAGE)
            pack = next((row for row in artifact["targets"] if row["target"]["code"] == language), None)
            if pack is None:
                fail("INACTIVE_TARGET", "$.target.code", "no active version for the requested target")
            output = json.dumps(admission_profile(pack), ensure_ascii=False, indent=2) + "\n"
        else:
            artifact["targetProfiles"] = [admission_profile(pack) for pack in artifact["targets"]]
            output = json.dumps(artifact, ensure_ascii=False, indent=2) + "\n"
        atomic_write(args.output, output.encode("utf-8"))
        return {"status": "exported", "targets": len(artifact["targets"])}


if __name__ == "__main__":
    try:
        print(canonical(main()))
    except PackError as error:
        print(canonical(error.details), file=sys.stderr)
        sys.exit(2)
    except (OSError, sqlite3.Error) as error:
        print(canonical({"code": "STORE_IO", "path": "$", "message": str(error)}), file=sys.stderr)
        sys.exit(2)
