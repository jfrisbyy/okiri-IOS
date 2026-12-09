#!/bin/bash
# Verify S10 progress on PostgreSQL with a local test-only roster authority.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
backend="$(cd "$here/../.." && pwd)"
mode="${1:-}"
if [[ -n "$mode" && "$mode" != --csv ]]; then
  echo "usage: $0 [--csv]" >&2
  exit 2
fi
image="${PG_IMAGE:-postgres:17}"
container="okiri-classroom-progress-$$"
docker run -d --rm --name "$container" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri "$image" >/dev/null
trap 'docker rm -f "$container" >/dev/null 2>&1 || true' EXIT
for attempt in $(seq 1 45); do
  if docker exec "$container" pg_isready -h localhost -U postgres -d okiri >/dev/null 2>&1; then break; fi
  sleep 1
done

psql_run() { docker exec -i "$container" psql -v ON_ERROR_STOP=1 -q -U postgres -d okiri "$@"; }
psql_run < "$here/supabase_stubs.sql"
for migration in 0002_clip_pool_schema 0003_clip_pool_rls 0004_measurement_events 0007_languages; do
  psql_run < "$backend/migrations/$migration.sql"
done
psql_run -c "create schema school;"
psql_run < "$backend/migrations/0049_classrooms.sql"
psql_run < "$here/classroom_authority_fixture.sql"
psql_run < "$backend/migrations/0051_classroom_assignments_activity.sql"

if [[ "$mode" == --csv ]]; then
  psql_run < "$backend/migrations/0057_classroom_gradebook_delegation.sql"
  psql_run -v seed_classroom_export=1 < "$here/classroom_progress_fixture.sql"
  "${DENO_BIN:-deno}" run --check --allow-run=docker "$backend/tools/classroom-check/run_export_parity.ts" "$container"
else
  psql_run < "$here/classroom_progress_fixture.sql"
  echo "pg-check: class progress snapshots and audited school records passed"
fi
