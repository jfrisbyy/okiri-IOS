#!/bin/bash
# Wave 2: check migration 0016 (the shared lesson library) on a throwaway local Postgres 17.
#
#   bash backend/tools/pg-check/run_lesson_library_check.sh
#
# Starts postgres:17 in Docker, stubs the Supabase pieces the migrations name, applies
# 0002–0004, 0007–0011, the topic seed and 0014, then 0016 twice (it must re-apply cleanly),
# then runs lesson_library_check.sql: the candidate lookup by concept, targets, source and
# level (French and the synthetic "xx"), retired items left out, atomic outcome and serve
# counts, the comprehension-check source constraint, the run log's new job, and grants.
# Exit 0 when every assertion holds. Nothing is left running.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
SEED="$(cd "$HERE/../../seed" && pwd)"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-pg-lessons-$$"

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
  psql_run -f "/migrations/$f" >/dev/null
done
echo "apply seed topics_v1.sql"; psql_run -f /seed/topics_v1.sql >/dev/null
echo "apply 0014_feed_candidates_v2.sql"; psql_run -f /migrations/0014_feed_candidates_v2.sql >/dev/null 2>&1
for pass in 1 2; do
  echo "apply 0016_lesson_library.sql (pass $pass)"
  psql_run -f /migrations/0016_lesson_library.sql >/dev/null 2>&1
done
psql_run -f /check/lesson_library_check.sql
