"""Stage, activate, rollback and export behaviour of import_pack.py against a temporary SQLite store."""

import copy
import json
import sqlite3
import subprocess
import sys
from contextlib import closing

import pytest

from conftest import FIXTURES, TOOL, load_fixture
import import_pack
import manifest as manifest_module

CLI = TOOL / "import_pack.py"


@pytest.fixture
def store(tmp_path):
    with closing(import_pack.database(tmp_path / "packs.sqlite")) as connection:
        yield connection


def stage_dir(connection, directory):
    return import_pack.stage(connection, *manifest_module.load_pack(directory))


def stage_pack(connection, write_pack, pack):
    return stage_dir(connection, write_pack(pack))


def error_code(call, *args, **kwargs):
    with pytest.raises(manifest_module.PackError) as caught:
        call(*args, **kwargs)
    return caught.value.details


def bumped(pack, version):
    pack = copy.deepcopy(pack)
    pack["contentVersion"] = version
    return pack


def test_stage_is_idempotent_and_detects_conflicts(store, write_pack):
    eo = load_fixture("eo-v1")
    first = stage_pack(store, write_pack, eo)
    assert first["status"] == "staged" and first["language"] == "eo" and first["contentVersion"] == 1
    again = stage_pack(store, write_pack, eo)
    assert again == {**first, "status": "already_staged"}
    changed = copy.deepcopy(eo)
    changed["concepts"][0]["description"] = "Changed synthetic description"
    details = error_code(stage_pack, store, write_pack, changed)
    assert details["code"] == "VERSION_CONFLICT" and details["path"] == "$.contentVersion"
    assert store.execute("SELECT count(*) FROM revisions").fetchone() == (1,)
    assert store.execute("SELECT count(*) FROM assets").fetchone() == (1,)


def test_activate_requires_staged_revision(store):
    assert error_code(import_pack.activate, store, "eo", 1)["code"] == "VERSION_NOT_STAGED"


@pytest.mark.parametrize("language, version", [("EO", 1), ("eo", 0)])
def test_activate_validates_arguments(store, language, version):
    assert error_code(import_pack.activate, store, language, version)["code"] == "INVALID_FIELD"


def test_activate_rollback_and_withdrawal(store, write_pack):
    eo = load_fixture("eo-v1")
    stage_dir(store, FIXTURES / "eo-v1")
    assert import_pack.activate(store, "eo", 1)["status"] == "activated"
    assert import_pack.activate(store, "eo", 1)["status"] == "already_active"

    v2 = bumped(eo, 2)
    v2["concepts"][0]["description"] = "Revised synthetic description"
    stage_pack(store, write_pack, v2)
    assert import_pack.activate(store, "eo", 2)["status"] == "activated"
    assert error_code(import_pack.activate, store, "eo", 1)["code"] == "STALE_VERSION"
    assert import_pack.activate(store, "eo", 1, rollback=True)["status"] == "rolled_back"
    assert error_code(import_pack.activate, store, "eo", 2, rollback=True)["code"] == "INVALID_ROLLBACK"
    assert import_pack.activate(store, "eo", 2)["status"] == "activated"

    withdrawn = load_fixture("eo-v2-withdrawn")
    withdrawn["contentVersion"] = 3
    stage_pack(store, write_pack, withdrawn)
    assert import_pack.activate(store, "eo", 3)["status"] == "activated"
    details = error_code(import_pack.activate, store, "eo", 1, rollback=True)
    assert details == {**details, "code": "WITHDRAWN_ITEM", "path": "$.items[0].readiness"}
    assert store.execute("SELECT version FROM active WHERE language = 'eo'").fetchone() == (3,)


def test_withdrawn_source_cannot_be_recleared(store, write_pack):
    stage_dir(store, FIXTURES / "eo-v1")
    import_pack.activate(store, "eo", 1)
    stage_dir(store, FIXTURES / "eo-v2-withdrawn")
    import_pack.activate(store, "eo", 2)
    # Re-clear the source while keeping the item withdrawn.
    restored = load_fixture("eo-v2-withdrawn")
    restored["contentVersion"] = 3
    restored["sources"][0]["rights"]["status"] = "cleared"
    stage_pack(store, write_pack, restored)
    details = error_code(import_pack.activate, store, "eo", 3)
    assert details["code"] == "WITHDRAWN_SOURCE" and details["path"] == "$.sources[0].rights.status"


@pytest.mark.parametrize("change, code, path", [
    (lambda p: p["items"][0].update(revision=1, topicHandles=["fixture/changed"]), "STALE_REVISION",
     "$.items[0].revision"),
    (lambda p: p["sources"][0]["origin"].update(id="eo-other-tone"), "IDENTITY_CONFLICT", "$.items[0].sourceId"),
    (lambda p: p.update(synthetic=False), "FIXTURE_MODE_CONFLICT", "$.synthetic"),
])
def test_transition_rejections(store, write_pack, change, code, path):
    stage_dir(store, FIXTURES / "eo-v1")
    import_pack.activate(store, "eo", 1)
    v2 = bumped(load_fixture("eo-v1"), 2)
    change(v2)
    stage_pack(store, write_pack, v2)
    details = error_code(import_pack.activate, store, "eo", 2)
    assert (details["code"], details["path"]) == (code, path)
    assert store.execute("SELECT version FROM active WHERE language = 'eo'").fetchone() == (1,)


def test_missing_withdrawal_rejected(store, write_pack):
    stage_dir(store, FIXTURES / "eo-v1")
    import_pack.activate(store, "eo", 1)
    v2 = bumped(load_fixture("eo-v1"), 2)
    item = v2["items"][0]
    item["id"] = "replacement-item"
    v2["cues"][0]["itemId"] = "replacement-item"
    v2["target"]["refs"]["starterItemIds"] = ["replacement-item"]
    stage_pack(store, write_pack, v2)
    assert error_code(import_pack.activate, store, "eo", 2)["code"] == "MISSING_WITHDRAWAL"


def test_export_and_profiles(store):
    stage_dir(store, FIXTURES / "eo-v1")
    stage_dir(store, FIXTURES / "fr-v1")
    import_pack.activate(store, "eo", 1)
    import_pack.activate(store, "fr", 1)
    assert error_code(import_pack.active_pack_export, store, False)["code"] == "SYNTHETIC_EXPORT"
    artifact = import_pack.active_pack_export(store, True)
    assert [pack["target"]["code"] for pack in artifact["targets"]] == ["eo", "fr"]

    sql = import_pack.postgres_registration(artifact)
    assert sql.startswith("BEGIN;") and sql.rstrip().endswith("COMMIT;")
    encoded = sql.split("decode('", 1)[1].split("'", 1)[0]
    rows = json.loads(bytes.fromhex(encoded).decode("utf-8"))
    assert [row["code"] for row in rows] == ["eo", "fr"]
    assert rows[1]["allowed_varieties"] == ["standard-european"]

    profile = import_pack.admission_profile(artifact["targets"][0])
    assert profile["code"] == "eo" and profile["provenance"] == "synthetic" and profile["packVersion"] == "1"
    assert profile["capabilities"] == [] and profile["surfaces"] == {} and "analyzerID" not in profile
    assert profile["configVersion"].startswith("1-")


def test_admission_profile_carries_analyzer(ko_pack):
    profile = import_pack.admission_profile(ko_pack)
    assert profile["code"] == "ko" and profile["analyzerID"] == ko_pack["target"]["admission"]["analyzerID"]


def test_reviewed_script_pack_stages_and_activates(store, write_pack, ko_pack):
    assert stage_pack(store, write_pack, ko_pack)["status"] == "staged"
    assert import_pack.activate(store, "ko", 1)["status"] == "activated"
    exported = import_pack.active_pack_export(store, True)["targets"][0]
    assert exported["items"][0]["media"]["cues"][0]["scriptAnalysis"] == \
        ko_pack["items"][0]["media"]["cues"][0]["scriptAnalysis"]


# ----------------------------------------------------------------- CLI


def cli(*args):
    return subprocess.run([sys.executable, "-B", str(CLI), *map(str, args)], capture_output=True, text=True)


def test_cli_dry_run_valid():
    result = cli("dry-run", FIXTURES / "fr-v1")
    assert result.returncode == 0, result.stderr
    assert json.loads(result.stdout) == {"status": "valid", "language": "fr", "contentVersion": 1}


def test_cli_reports_error_json(eo_pack, write_pack):
    eo_pack["probes"][0]["conceptId"] = "unknown"
    result = cli("dry-run", write_pack(eo_pack))
    assert result.returncode == 2
    details = json.loads(result.stderr)
    assert (details["code"], details["path"]) == ("BROKEN_REFERENCE", "$.probes[0].conceptId")


def test_cli_store_lifecycle(tmp_path):
    store = tmp_path / "packs.sqlite"
    missing = cli("activate", store, "eo", 1)
    assert missing.returncode == 2 and json.loads(missing.stderr)["code"] == "STORE_NOT_FOUND"
    assert json.loads(cli("stage", store, FIXTURES / "eo-v1").stdout)["status"] == "staged"
    assert json.loads(cli("activate", store, "eo", 1).stdout)["status"] == "activated"

    same = cli("export", store, store, "--allow-synthetic")
    assert same.returncode == 2 and json.loads(same.stderr)["code"] == "INVALID_OUTPUT"
    output = tmp_path / "active.json"
    assert cli("export", store, output).returncode == 2
    assert json.loads(cli("export", store, output, "--allow-synthetic").stdout) == {"status": "exported", "targets": 1}
    artifact = json.loads(output.read_text())
    assert artifact["targetProfiles"][0]["code"] == "eo"

    sha = load_fixture("eo-v1")["assets"][0]["sha256"]
    wav = tmp_path / "tone.wav"
    assert json.loads(cli("asset", store, sha, wav).stdout)["status"] == "exported"
    assert wav.read_bytes() == (FIXTURES / "eo-v1/tone.wav").read_bytes()
    absent = cli("asset", store, "0" * 64, wav)
    assert absent.returncode == 2 and json.loads(absent.stderr)["code"] == "INACTIVE_ASSET"

    inactive = cli("admission-profile", store, "fr", tmp_path / "fr.json", "--allow-synthetic")
    assert json.loads(inactive.stderr)["code"] == "INACTIVE_TARGET"

    with closing(sqlite3.connect(store)) as connection:
        assert connection.execute("SELECT * FROM active").fetchall() == [("eo", 1)]
