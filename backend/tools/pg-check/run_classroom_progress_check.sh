#!/bin/bash
# Verify the S08/S10 record and audit path on disposable PostgreSQL 17.
# Fetch refs/heads/codex/okiri-20261208/s08 before running if necessary.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
backend="$(cd "$here/../.." && pwd)"
roster_ref="${1:-9da8c1013c56924472624c730baf1d53ef3f6421}"
export_ref="${2:-}"
image="${PG_IMAGE:-postgres:17}"
container="okiri-classroom-progress-$$"
docker run -d --rm --name "$container" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri "$image" >/dev/null
trap 'docker rm -f "$container" >/dev/null 2>&1 || true' EXIT
for attempt in $(seq 1 45); do
  if docker exec "$container" pg_isready -h localhost -U postgres -d okiri >/dev/null 2>&1; then break; fi
  sleep 1
done

psql_run() { docker exec -i "$container" psql -v ON_ERROR_STOP=1 -q -U postgres -d okiri "$@"; }
upstream() { git -C "$backend" show "$roster_ref:$1" | psql_run; }

upstream backend/tools/pg-check/supabase_stubs.sql
for migration in 0002_clip_pool_schema 0003_clip_pool_rls 0004_measurement_events 0007_languages; do
  psql_run < "$backend/migrations/$migration.sql"
done
upstream backend/migrations/0048_school_organizations.sql
psql_run < "$backend/migrations/0049_classrooms.sql"
upstream backend/migrations/0050_school_roster.sql
psql_run < "$backend/migrations/0051_classroom_assignments_activity.sql"

if [[ -z "$export_ref" ]]; then
  psql_run < "$here/classroom_progress_fixture.sql"
  echo "pg-check: class progress snapshots and audited school records passed"
else
  candidate="$(mktemp -d)"
  trap 'docker rm -f "$container" >/dev/null 2>&1 || true; rm -rf "$candidate"' EXIT
  export_shared=backend/supabase/functions/_shared
  export_tools=backend/tools/classroom-check
  git -C "$backend/.." archive "$export_ref" "$export_shared/class_export.ts" \
    "$export_shared/class_export_render.ts" "$export_shared/class_export_types.ts" \
    "$export_shared/class_export_zip.ts" | tar -x -C "$candidate"
  mkdir -p "$candidate/$export_tools"
  cp "$backend/supabase/functions/_shared/classroom_progress.ts" \
    "$backend/supabase/functions/_shared/classroom_progress_http.ts" \
    "$backend/supabase/functions/_shared/classroom_http.ts" "$candidate/$export_shared/"
  cp "$backend/tools/classroom-check/run_export_parity.ts" "$candidate/$export_tools/"
  psql_run -v seed_classroom_export=1 < "$here/classroom_progress_fixture.sql"
  "${DENO_BIN:-deno}" run --check --allow-run=docker "$candidate/$export_tools/run_export_parity.ts" "$container"
fi
