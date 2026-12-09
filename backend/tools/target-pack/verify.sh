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
import json
import sys
from pathlib import Path

directory = Path(sys.argv[1])
path = directory / "manifest.json"
original = json.loads(path.read_text())
cases = {
    "reference": {"code": "BROKEN_REFERENCE", "path": "$.probes[0].conceptId"},
    "schema": {"code": "UNSUPPORTED_SCHEMA", "path": "$.schemaVersion"},
    "checksum": {"code": "CHECKSUM_MISMATCH", "path": "$.assets[0].sha256"},
    "review": {"code": "MISSING_REVIEW", "path": "$.items[0].review"},
    "admission": {"code": "UNSUPPORTED_CAPABILITY", "path": "$.target.admission.surfaces.feed.status"},
}
for name, expected in cases.items():
    import copy
    import subprocess

    manifest = copy.deepcopy(original)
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
node --experimental-strip-types --no-warnings "$tool/replay.mjs" "$work/edge" active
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
assert profile["capabilities"] == [] and profile["surfaces"] == {}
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
path.write_text(json.dumps(manifest))
PY
pack stage "$store" "$work/mutated"
pack activate "$store" eo 2
pack rollback "$store" eo 1
pack activate "$store" eo 2

mkdir "$work/withdrawn"
python3 - "$tool/fixtures/eo-v2-withdrawn/manifest.json" "$work/withdrawn/manifest.json" <<'PY'
import json
import sys
from pathlib import Path

manifest = json.loads(Path(sys.argv[1]).read_text())
manifest["contentVersion"] = 3
Path(sys.argv[2]).write_text(json.dumps(manifest))
PY
pack stage "$store" "$work/withdrawn"
pack activate "$store" eo 3
if pack rollback "$store" eo 1 2>"$work/error"; then
  exit 1
fi
rg -F WITHDRAWN_ITEM "$work/error"
pack export "$store" "$registry" --allow-synthetic
node --experimental-strip-types --no-warnings "$tool/replay.mjs" "$work/edge" withdrawn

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
