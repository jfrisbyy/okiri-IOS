#!/bin/bash
# Run in a disposable integration checkout with S10's 0049 classroom migration.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
migrations="$here/../../migrations"
if [[ ! -f "$migrations/0049_classrooms.sql" ]]; then
  echo "This check requires the S10 0049_classrooms.sql migration." >&2
  exit 2
fi
container="okiri-school-classroom-bridge-$$"
docker run -d --rm --name "$container" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri "${PG_IMAGE:-postgres:17}" >/dev/null
trap 'docker rm -f "$container" >/dev/null 2>&1 || true' EXIT
for attempt in $(seq 1 30); do
  if docker exec "$container" pg_isready -h localhost -U postgres -d okiri >/dev/null 2>&1; then break; fi
  sleep 1
done

psql_run() { docker exec -i "$container" psql -v ON_ERROR_STOP=1 -q -U postgres -d okiri < "$1"; }
psql_run "$here/supabase_stubs.sql"
for migration in 0002_clip_pool_schema 0003_clip_pool_rls 0004_measurement_events 0007_languages \
                 0048_school_organizations 0049_classrooms 0050_school_roster; do
  psql_run "$migrations/$migration.sql"
done
psql_run "$here/school_classroom_bridge_check.sql"
echo "pg-check: four classroom lifecycle and roster assertions passed"
