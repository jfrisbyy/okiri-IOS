#!/bin/bash
# FE-3: check migration 0008 (feed measurement) on a throwaway local Postgres 17.
#
#   bash backend/tools/pg-check/run_measurement_check.sh
#
# Starts postgres:17 in Docker, stubs the Supabase pieces the migrations name
# (auth.users, auth.uid(), the anon/authenticated/service_role roles), applies
# 0002–0004, 0007 and 0008 (0008 twice: it must re-apply cleanly), then runs
# measurement_check.sql: fixture-shaped events in French and the synthetic "xx",
# the hourly rollup (and a second run that must not double count), user_seen
# updates, every dashboard view, the 0004 views, the purges and the grants.
# Exit 0 when every assertion holds. Nothing is left running.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-pg-check-$$"

docker run -d --rm --name "$NAME" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri \
  -v "$MIG":/migrations:ro -v "$HERE":/check:ro "$IMAGE" >/dev/null
trap 'docker rm -f "$NAME" >/dev/null 2>&1 || true' EXIT
for _ in $(seq 1 60); do
  docker exec "$NAME" pg_isready -U postgres -d okiri >/dev/null 2>&1 && break
  sleep 1
done
sleep 2  # the image restarts once after initdb

psql_run() { docker exec -i "$NAME" psql -v ON_ERROR_STOP=1 -q -U postgres -d okiri "$@"; }

psql_run -f /check/supabase_stubs.sql
for f in 0002_clip_pool_schema.sql 0003_clip_pool_rls.sql 0004_measurement_events.sql 0007_languages.sql \
         0008_feed_measurement.sql 0008_feed_measurement.sql; do
  echo "apply $f"
  psql_run -f "/migrations/$f"
done
psql_run -f /check/measurement_check.sql
echo "pg-check: 0008 feed measurement OK"
# Run the exact read-only launch query against synthetic installs and return visits.
cat "$HERE/beta_fixtures.sql" "$HERE/../beta/launch.sql" "$HERE/beta_check.sql" | psql_run
echo "pg-check: French beta cohorts OK"
