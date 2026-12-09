#!/usr/bin/env bash
# Disposable PostgreSQL live class replay. The clock fixture is inaccessible to application clients.
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
name="okiri-live-class-check-$$"
cd "$root"
docker run --rm --detach --name "$name" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri "${PG_IMAGE:-postgres:17}" >/dev/null
trap 'docker rm -f "$name" >/dev/null 2>&1 || true' EXIT
for _ in $(seq 1 60); do
  if docker exec "$name" pg_isready -h 127.0.0.1 -U postgres -d okiri >/dev/null 2>&1; then break; fi
  sleep 1
done
sql() { docker exec -i "$name" psql -Xq -v ON_ERROR_STOP=1 -U postgres -d okiri "$@"; }
sql < backend/tools/pg-check/supabase_stubs.sql
for m in 0002_clip_pool_schema 0003_clip_pool_rls 0004_measurement_events 0007_languages \
  0048_school_organizations 0049_classrooms 0050_school_roster 0061_live_class; do
  sql < "backend/migrations/$m.sql"
done
sql < backend/tools/pg-check/live_class_check.sql
