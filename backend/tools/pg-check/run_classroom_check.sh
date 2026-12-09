#!/bin/bash
# Apply the proposed classroom migration and synthetic cases in disposable PostgreSQL.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-classroom-check-$$"

docker run -d --rm --name "$NAME" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri \
  "$IMAGE" >/dev/null
trap 'docker rm -f "$NAME" >/dev/null 2>&1 || true' EXIT
for _ in $(seq 1 60); do
  docker exec "$NAME" pg_isready -h localhost -U postgres -d okiri >/dev/null 2>&1 && break
  sleep 1
done

psql_run() { docker exec -i "$NAME" psql -v ON_ERROR_STOP=1 -q -U postgres -d okiri < "$1"; }
psql_run "$HERE/supabase_stubs.sql"
for f in 0002_clip_pool_schema.sql 0003_clip_pool_rls.sql 0004_measurement_events.sql 0007_languages.sql; do
  psql_run "$MIG/$f"
done
if [ -f "$MIG/0048_school_organizations.sql" ]; then
  psql_run "$MIG/0048_school_organizations.sql"
else
  # The isolated lifecycle branch does not import the organization migration.
  docker exec -i "$NAME" psql -v ON_ERROR_STOP=1 -q -U postgres -d okiri <<'SQL'
create schema school;
grant usage on schema school to service_role;
SQL
fi
psql_run "$MIG/0049_classrooms.sql"
psql_run "$HERE/classroom_fixtures.sql"
psql_run "$HERE/classroom_check.sql"
psql_run "$MIG/0049_classrooms.sql"
docker exec -i "$NAME" psql -v ON_ERROR_STOP=1 -q -U postgres -d okiri <<'SQL'
do $$
begin
  assert (select count(*) = 2 from public.classrooms), 'replay preserves classrooms';
  assert (select lifecycle_state = 'archived' and policy_revision = 3
          from public.classrooms where id = '10000000-0000-4000-8000-0000000000a1'),
         'replay preserves the archive and its policy revision';
  assert (select lifecycle_state = 'active' and policy_revision = 2 and not news_enabled
          from public.classrooms where id = '10000000-0000-4000-8000-0000000000b1'),
         'replay preserves the active class and its changed policy';
end;
$$;
SQL
echo "pg-check: classroom lifecycle, grade bounds and service-only grants OK"
