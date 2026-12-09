#!/usr/bin/env bash
# Isolated SQLite and Edge configuration replay; no deployment.
set -euo pipefail
tool="$(cd "$(dirname "$0")" && pwd)"
root="$(cd "$tool/../../.." && pwd)"
cd "$root"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

pack() { python3 -B "$tool/import_pack.py" "$@"; }

mkdir -p "$work/edge"
cp -R "$root/backend/supabase/functions/"{_shared,feed,lessons,lesson_starter} "$work/edge/"
registry="$work/edge/_shared/active_target_packs.json"
store="$work/target-packs.sqlite"

node --experimental-strip-types --no-warnings "$tool/replay.mjs" "$work/edge" before
cp -R "$tool/fixtures/eo-v1" "$work/mutated"
python3 - "$work/mutated" <<'PY'
import copy
import json
import subprocess
import sys
from pathlib import Path

directory = Path(sys.argv[1])
path = directory / "manifest.json"
original = json.loads(path.read_text())
original["target"]["admission"] = {
    "capabilities": [],
    "surfaces": {"placement": {
        "status": "ready", "reason": "Synthetic placement replay",
        "evidence": "fixture:placement-probe",
    }},
}
example = {
    "fr": "Saluton, cafe\u0301",
    "en": "Synthetic example",
    "reviewedReading": {
        "targetLanguageCode": "eo", "conceptId": "greetings",
        "sourceText": "Saluton, cafe\u0301", "reading": "Synthetic reading",
    },
}
original["concepts"][0]["teaching"] = {
    "rule": "Synthetic teaching fixture",
    "examples": [example],
    "contrast": [copy.deepcopy(example), {"fr": "Saluton", "en": "Hello"}],
}
original["concepts"][0]["items"] = [{"id": "greetings-word-1", "fr": "Saluton", "en": "Hello"}]
example_path = "$.concepts[0].teaching.examples[0].reviewedReading"
contrast_path = "$.concepts[0].teaching.contrast[0].reviewedReading"
cases = {
    "reference": {"code": "BROKEN_REFERENCE", "path": "$.probes[0].conceptId"},
    "schema": {"code": "UNSUPPORTED_SCHEMA", "path": "$.schemaVersion"},
    "checksum": {"code": "CHECKSUM_MISMATCH", "path": "$.assets[0].sha256"},
    "review": {"code": "MISSING_REVIEW", "path": "$.items[0].review"},
    "admission": {"code": "UNSUPPORTED_CAPABILITY", "path": "$.target.admission.surfaces.feed.status"},
    "reading-target": {"code": "BROKEN_REFERENCE", "path": f"{example_path}.targetLanguageCode"},
    "reading-concept": {"code": "BROKEN_REFERENCE", "path": f"{contrast_path}.conceptId"},
    "reading-source": {"code": "INVALID_FIELD", "path": f"{example_path}.sourceText"},
    "reading-empty": {"code": "INVALID_FIELD", "path": f"{example_path}.reading"},
}
for name, expected in cases.items():
    manifest = copy.deepcopy(original)
    teaching = manifest["concepts"][0]["teaching"]
    if name == "reference":
        manifest["probes"][0]["conceptId"] = "unknown"
    elif name == "schema":
        manifest["schemaVersion"] = 99
    elif name == "checksum":
        manifest["assets"][0]["sha256"] = "0" * 64
    elif name == "review":
        del manifest["items"][0]["review"]
    elif name == "admission":
        manifest["target"]["admission"] = {
            "capabilities": [],
            "surfaces": {"feed": {
                "status": "ready", "reason": "Synthetic contradictory claim", "evidence": "fixture:probe"
            }},
        }
    elif name == "reading-target":
        teaching["examples"][0]["reviewedReading"]["targetLanguageCode"] = "fr"
    elif name == "reading-concept":
        other_concept = {key: value for key, value in manifest["concepts"][0].items() if key != "teaching"}
        other_concept["id"] = "another-concept"
        manifest["concepts"].append(other_concept)
        teaching["contrast"][0]["reviewedReading"]["conceptId"] = "another-concept"
    elif name == "reading-source":
        teaching["examples"][0]["reviewedReading"]["sourceText"] = "Saluton, café"
    elif name == "reading-empty":
        teaching["examples"][0]["reviewedReading"]["reading"] = " "
    path.write_text(json.dumps(manifest))
    cli = Path.cwd() / "backend/tools/target-pack/import_pack.py"
    result = subprocess.run(
        [sys.executable, "-B", str(cli), "dry-run", str(directory)],
        capture_output=True, text=True,
    )
    observed = json.loads(result.stderr)
    assert result.returncode == 2 and all(observed[k] == v for k, v in expected.items()), result
    print(result.stderr.strip())
path.write_text(json.dumps(original))
PY

pack stage "$store" "$tool/fixtures/fr-v1"
pack activate "$store" fr 1
pack stage "$store" "$work/mutated"
pack activate "$store" eo 1
pack stage "$store" "$work/mutated"
pack activate "$store" eo 1
if pack export "$store" "$registry" 2>"$work/error"; then
  exit 1
fi
rg -F SYNTHETIC_EXPORT "$work/error"
pack export "$store" "$registry" --allow-synthetic
cp "$registry" "$work/placement-active-v1.json"
node --experimental-strip-types --no-warnings "$tool/replay.mjs" "$work/edge" active
python3 -B ios/tools/content-staging/import_foundation_pack.py \
  "$registry" eo standard "$work" --allow-synthetic > "$work/foundation-report.json"
python3 - "$work" <<'PY'
import json
import sys
from pathlib import Path

work = Path(sys.argv[1])
source = json.loads((work / "mutated/manifest.json").read_text())
projection = json.loads((work / "FoundationContent.eo.standard.json").read_text())
report = json.loads((work / "foundation-report.json").read_text())
assert report["errors"] == [] and report["unresolved"] == []
assert projection["target"] == {"code": "eo", "variety": "standard"}
assert projection["version"] == source["contentVersion"]
assert [skill["id"] for skill in projection["skills"]] == source["target"]["refs"]["conceptIds"] == ["greetings"]
projected = projection["skills"][0]
assert [probe["id"] for probe in projected["probes"]] == source["target"]["refs"]["probeIds"] == ["greet-probe"]
assert [item["id"] for item in projected["items"]] == ["greetings-word-1"]
assert projected["teaching"] == source["concepts"][0]["teaching"]
print("Foundation projection preserves eo/standard/1, greetings, greet-probe, greetings-word-1, and exact reviewed teaching")
PY
pack admission-profile "$store" eo "$work/profile.json" --allow-synthetic
python3 - "$work/profile.json" "$registry" <<'PY'
import json
import sys
from pathlib import Path

profile = json.loads(Path(sys.argv[1]).read_text())
registry = json.loads(Path(sys.argv[2]).read_text())
assert profile == next(row for row in registry["targetProfiles"] if row["code"] == "eo")
assert profile["code"] == "eo" and profile["provenance"] == "synthetic"
assert profile["packVersion"] == "1" and profile["textLanguageTag"] == "eo"
assert profile["rightToLeft"] is False and "analyzerID" not in profile
assert profile["capabilities"] == [] and profile["surfaces"] == {
    "placement": {"status": "ready", "reason": "Synthetic placement replay"},
}
print("Admission profile preserves identity and leaves unmeasured readiness to the consumer")
PY
pack registration-sql "$store" "$work/registration.sql" --allow-synthetic
ffprobe -v error -show_entries stream=codec_name,duration -of compact "$work/mutated/tone.wav"

if [[ ${1:-} == --postgres ]]; then
  image="${PG_IMAGE:-postgres:17}"
  database="okiri-target-pack-verify-$$"
  docker run -d --rm --name "$database" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri "$image" >/dev/null
  trap 'docker rm -f "$database" >/dev/null 2>&1 || true; rm -rf "$work"' EXIT
  for _ in $(seq 1 30); do
    docker exec "$database" pg_isready -h localhost -U postgres -d okiri >/dev/null 2>&1 && break
    sleep 1
  done
  sql() { docker exec -i "$database" psql -v ON_ERROR_STOP=1 -qAt -U postgres -d okiri "$@"; }
  sql < "$root/backend/tools/pg-check/supabase_stubs.sql"
  for migration in 0002_clip_pool_schema 0003_clip_pool_rls 0004_measurement_events 0007_languages 0010_lexicon; do
    sql < "$root/backend/migrations/$migration.sql"
  done
  [[ "$(sql -c "SELECT count(*) FROM public.languages WHERE code = 'eo'")" == "0" ]]
  sql < "$work/registration.sql"
  sql < "$work/registration.sql"
  registered="$(sql -c "SELECT code, enabled, feed_ready, text_search_config, tokenizer_id,
                               allowed_varieties, lexicon_version FROM public.languages WHERE code = 'eo'")"
  [[ "$registered" == "eo|t|f|simple|neutral-whitespace-v1|{standard}|" ]]
  printf '%s\n' 'Generated SQL registered eo once and preserved independent readiness and lexicon state'
fi

python3 - "$store" "$registry" <<'PY'
import json
import sqlite3
import sys
from pathlib import Path

conn = sqlite3.connect(sys.argv[1])
assert conn.execute("SELECT * FROM active ORDER BY language").fetchall() == [("eo", 1), ("fr", 1)]
assert conn.execute("SELECT count(*) FROM revisions").fetchone() == (2,)
target = json.loads(Path(sys.argv[2]).read_text())["targets"][0]
assert target["items"][0]["review"]["status"] == "approved"
assert target["sources"][0]["rights"]["status"] == "cleared"
print("SQLite contains one revision and one active pointer per target")
PY

# First exercise rollback across an ordinary revision, then apply the revocation.
python3 - "$work/mutated/manifest.json" <<'PY'
import json
import sys
from pathlib import Path

path = Path(sys.argv[1])
manifest = json.loads(path.read_text())
manifest["contentVersion"] = 2
manifest["target"]["capabilities"]["placement"] = False
manifest["target"]["admission"]["surfaces"]["placement"] = {
    "status": "blocked", "reason": "Fixture placement disabled", "evidence": "fixture:placement-disable",
}
path.write_text(json.dumps(manifest))
PY
pack stage "$store" "$work/mutated"
# Fault-inject process exit after the active pointer and activation history are
# written, with the transaction still open. Use a disposable importer copy.
mkdir "$work/interrupted"
cp "$tool/manifest.py" "$work/interrupted/"
python3 - "$tool/import_pack.py" "$work/interrupted/import_pack.py" <<'PY'
import sys
from pathlib import Path

source = Path(sys.argv[1]).read_text()
line = '        connection.execute("INSERT OR IGNORE INTO activated_versions VALUES (?, ?)", (language, version))'
assert source.count(line) == 1
Path(sys.argv[2]).write_text(source.replace(line, line + "\n        os._exit(91)"))
PY
interruption_status=0
python3 -B "$work/interrupted/import_pack.py" activate "$store" eo 2 || interruption_status=$?
[[ "$interruption_status" == 91 ]]
python3 - "$store" <<'PY'
import sqlite3
import sys

conn = sqlite3.connect(sys.argv[1])
assert conn.execute("SELECT language, version FROM active ORDER BY language").fetchall() == [("eo", 1), ("fr", 1)]
assert conn.execute("SELECT version FROM activated_versions WHERE language = 'eo'").fetchall() == [(1,)]
print("Interrupted activation left both active pointers and activation history intact")
PY
pack activate "$store" eo 2
pack export "$store" "$work/placement-active-v2.json" --allow-synthetic
pack rollback "$store" eo 1
pack activate "$store" eo 2

mkdir "$work/withdrawn"
python3 - "$tool/fixtures/eo-v2-withdrawn/manifest.json" "$work/withdrawn/manifest.json" <<'PY'
import json
import sys
from pathlib import Path

manifest = json.loads(Path(sys.argv[1]).read_text())
manifest["contentVersion"] = 3
manifest["target"]["capabilities"]["placement"] = False
Path(sys.argv[2]).write_text(json.dumps(manifest))
PY
pack stage "$store" "$work/withdrawn"
pack activate "$store" eo 3
if pack rollback "$store" eo 1 2>"$work/error"; then
  exit 1
fi
rg -F WITHDRAWN_ITEM "$work/error"
pack export "$store" "$registry" --allow-synthetic
cp "$registry" "$work/placement-withdrawn.json"
node --experimental-strip-types --no-warnings "$tool/replay.mjs" "$work/edge" withdrawn
node --experimental-strip-types --no-warnings "$tool/placement_replay.mjs" "$work"

python3 - "$store" "$registry" <<'PY'
import json
import sqlite3
import sys
from pathlib import Path

conn = sqlite3.connect(sys.argv[1])
assert conn.execute("SELECT * FROM active ORDER BY language").fetchall() == [("eo", 3), ("fr", 1)]
withdrawn = json.loads(Path(sys.argv[2]).read_text())["targets"][0]
assert withdrawn["items"][0]["review"]["status"] == "withdrawn"
assert withdrawn["sources"][0]["rights"]["status"] == "withdrawn"
assert withdrawn["assets"] == []
print("SQLite retained the withdrawal and legacy fallback")
PY
