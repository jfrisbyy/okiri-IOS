#!/bin/bash
# Task #35: check migration 0023 (official Okiri accounts) on a throwaway local Postgres 17.
#
#   bash backend/tools/pg-check/run_official_check.sh
#
# Starts postgres:17 in Docker, stubs the Supabase pieces the migrations name,
# applies 0002–0004, 0007 and 0008, then 0023 twice (it must re-apply cleanly), then
# runs official_check.sql: the publisher's upsert (insert, re-publish, withdrawal),
# every eligibility rule of `official_candidates` (status, in-app gate, expiry,
# rights, kinds, levels, exclusions, seen and completed), the followed-first order,
# and service-role-only access — in French and the synthetic "xx". Exit 0 when every
# assertion holds. Nothing is left running.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-pg-official-$$"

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
         0008_feed_measurement.sql; do
  echo "apply $f"
  psql_run -f "/migrations/$f"
done
for i in 1 2; do echo "apply 0023_official_items.sql ($i)"; psql_run -f /migrations/0023_official_items.sql; done
psql_run -f /check/official_check.sql
echo "pg-check: 0023 official items OK"
