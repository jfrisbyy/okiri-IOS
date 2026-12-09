#!/bin/bash
# Exercise the named directory on the real S08/S10 PostgreSQL authority.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
migrations="$here/../../migrations"
container="okiri-native-class-directory-$$"
docker run -d --rm --name "$container" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri "${PG_IMAGE:-postgres:17}" >/dev/null
trap 'docker rm -f "$container" >/dev/null 2>&1 || true' EXIT
for _ in $(seq 1 30); do
  docker exec "$container" pg_isready -h localhost -U postgres -d okiri >/dev/null 2>&1 && break
  sleep 1
done

psql_run() { docker exec -i "$container" psql -v ON_ERROR_STOP=1 -q -U postgres -d okiri < "$1"; }
psql_run "$here/supabase_stubs.sql"
for migration in 0002_clip_pool_schema 0003_clip_pool_rls 0004_measurement_events 0007_languages \
                 0048_school_organizations 0049_classrooms 0050_school_roster \
                 0051_classroom_assignments_activity 0058_native_classroom_directory; do
  psql_run "$migrations/$migration.sql"
done
psql_run "$here/native_classroom_directory_check.sql"
echo "pg-check: named learner directory, target isolation, archive, child and anonymous policy passed"
