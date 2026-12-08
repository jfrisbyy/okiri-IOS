#!/bin/bash
# Wave 5 (first open): check migration 0029 on a throwaway local Postgres 17.
#
#   bash backend/tools/pg-check/run_first_open_check.sh
#
# Starts postgres:17 in Docker, stubs the Supabase pieces the migrations name, applies 0002–0004,
# 0007–0011, the topic seed and 0014, then 0029 twice (it must re-apply cleanly), then runs
# first_open_check.sql: the discover source (kinds, level versions first, interests, expiry,
# exclusions, blocked topics, seen and completed, the limit, a stable seeded order), the tone flags
# before and after the news package's `tone_ok` column exists, the starter review view, and
# service-role-only access — in French and the synthetic "xx". Exit 0 when every assertion holds.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
SEED="$(cd "$HERE/../../seed" && pwd)"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-pg-firstopen-$$"

docker run -d --rm --name "$NAME" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri \
  -v "$MIG":/migrations:ro -v "$SEED":/seed:ro -v "$HERE":/check:ro "$IMAGE" >/dev/null
trap 'docker rm -f "$NAME" >/dev/null 2>&1 || true' EXIT
for _ in $(seq 1 60); do
  docker exec "$NAME" pg_isready -U postgres -d okiri >/dev/null 2>&1 && break
  sleep 1
done
sleep 2  # the image restarts once after initdb

psql_run() { docker exec -i "$NAME" psql -v ON_ERROR_STOP=1 -q -U postgres -d okiri "$@"; }

psql_run -f /check/supabase_stubs.sql
for f in 0002_clip_pool_schema.sql 0003_clip_pool_rls.sql 0004_measurement_events.sql 0007_languages.sql \
         0008_feed_measurement.sql 0009_topics.sql 0010_lexicon.sql 0011_originals_store.sql; do
  echo "apply $f"
  psql_run -f "/migrations/$f"
done
echo "apply seed topics_v1.sql"; psql_run -f /seed/topics_v1.sql >/dev/null
echo "apply 0014_feed_candidates_v2.sql"; psql_run -f /migrations/0014_feed_candidates_v2.sql
for i in 1 2; do echo "apply 0029_first_open.sql ($i)"; psql_run -f /migrations/0029_first_open.sql; done
psql_run -f /check/first_open_check.sql
echo "pg-check: 0029 first open OK"
