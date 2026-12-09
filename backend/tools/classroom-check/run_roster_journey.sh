#!/usr/bin/env bash
# Verify the S10 lifecycle through the pinned S08 grant resolvers on disposable PostgreSQL.
set -euo pipefail
root="$(git rev-parse --show-toplevel)"
producer="${1:-9da8c1013c56924472624c730baf1d53ef3f6421}"
name="okiri-classroom-roster-$$"

for producer_file in backend/tools/pg-check/supabase_stubs.sql \
  backend/migrations/0048_school_organizations.sql backend/migrations/0050_school_roster.sql; do
  git -C "$root" cat-file -e "$producer:$producer_file"
done

docker run --rm --detach --name "$name" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri \
  "${PG_IMAGE:-postgres:17}" >/dev/null
trap 'docker rm -f "$name" >/dev/null 2>&1 || true' EXIT

for _ in $(seq 1 60); do
  if docker exec "$name" pg_isready -h 127.0.0.1 -U postgres -d okiri >/dev/null 2>&1; then break; fi
  sleep 1
done

psql_run() { docker exec -i "$name" psql -v ON_ERROR_STOP=1 -q -U postgres -d okiri; }
for relative_path in \
  backend/tools/pg-check/supabase_stubs.sql \
  backend/migrations/0002_clip_pool_schema.sql \
  backend/migrations/0003_clip_pool_rls.sql \
  backend/migrations/0004_measurement_events.sql \
  backend/migrations/0007_languages.sql \
  backend/migrations/0048_school_organizations.sql \
  backend/migrations/0049_classrooms.sql \
  backend/migrations/0050_school_roster.sql \
  backend/tools/pg-check/classroom_fixtures.sql \
  backend/tools/classroom-check/roster_journey.sql; do
  case "$relative_path" in
    */supabase_stubs.sql|*/0048_*|*/0050_*) git -C "$root" show "$producer:$relative_path" | psql_run ;;
    */classroom_fixtures.sql)
      psql_run <<'SQL'
insert into school.orgs (id, kind) values ('10000000-0000-4000-8000-000000000010', 'school');
SQL
      psql_run < "$root/$relative_path" ;;
    *) psql_run < "$root/$relative_path" ;;
  esac
done
