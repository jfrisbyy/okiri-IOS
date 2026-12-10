#!/usr/bin/env bash
# Run the locale- and class-scoped roster checks against a disposable PostgreSQL.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
migrations="$(cd "$here/../../migrations" && pwd)"
name="okiri-school-roster-$$"
image="${OKIRI_PG_IMAGE:-postgres:17}"

docker run -d --rm --name "$name" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri \
  -v "$migrations":/migrations:ro -v "$here":/check:ro "$image" >/dev/null
trap 'docker rm -f "$name" >/dev/null 2>&1 || true' EXIT

wait_for_pg() {
  for _ in $(seq 1 60); do
    if docker exec "$name" pg_isready -h 127.0.0.1 -U postgres -d okiri >/dev/null 2>&1; then return; fi
    sleep 1
  done
  return 1
}

psql_run() { docker exec "$name" psql -qAX -v ON_ERROR_STOP=1 -U postgres -d okiri "$@"; }

wait_for_pg
psql_run -f /check/supabase_stubs.sql
psql_run -f /migrations/0048_school_organizations.sql -f /migrations/0050_school_roster.sql
psql_run -f /check/school_roster_fixture.sql
psql_run -f /migrations/0048_school_organizations.sql -f /migrations/0050_school_roster.sql
docker restart "$name" >/dev/null
wait_for_pg
psql_run -f /check/school_roster_restart_check.sql
