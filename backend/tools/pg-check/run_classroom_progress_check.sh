#!/bin/bash
# Verify the S08/S10 record and audit path on disposable PostgreSQL 17.
# Run in the isolated combination containing migrations 0048 through 0051.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
migrations="$here/../../migrations"
image="${PG_IMAGE:-postgres:17}"
container="okiri-classroom-progress-$$"
school_migrations=(
  0048_school_organizations 0049_classrooms 0050_school_roster 0051_classroom_assignments_activity
)
for migration in "${school_migrations[@]}"; do
  if [[ ! -f "$migrations/$migration.sql" ]]; then
    echo "Classroom progress check requires $migration.sql in the integration checkout." >&2
    exit 2
  fi
done

docker run -d --rm --name "$container" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri "$image" >/dev/null
trap 'docker rm -f "$container" >/dev/null 2>&1 || true' EXIT
for attempt in $(seq 1 45); do
  if docker exec "$container" pg_isready -h localhost -U postgres -d okiri >/dev/null 2>&1; then break; fi
  sleep 1
done

psql_run() { docker exec -i "$container" psql -v ON_ERROR_STOP=1 -q -U postgres -d okiri; }
psql_run < "$here/supabase_stubs.sql"
psql_run <<'SQL'
create or replace function auth.jwt() returns jsonb language sql stable as $$
  select coalesce(nullif(current_setting('request.jwt.claims', true), '')::jsonb, '{}')
$$;
grant execute on function auth.jwt() to anon, authenticated, service_role;
SQL
for migration in 0002_clip_pool_schema 0003_clip_pool_rls 0004_measurement_events 0007_languages "${school_migrations[@]}"; do
  psql_run < "$migrations/$migration.sql"
done

psql_run < "$here/classroom_progress_fixture.sql"
echo "pg-check: class progress snapshots and audited school records passed"
