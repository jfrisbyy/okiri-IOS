#!/bin/bash
# FE-22: check migration 0018 (follows) on a throwaway local Postgres 17.
#
#   bash backend/tools/pg-check/run_follows_check.sh
#
# Starts postgres:17 in Docker, stubs the Supabase pieces the migrations name,
# applies 0002–0004, 0007–0011, the topic seed and 0014, then 0018 twice (it must
# re-apply cleanly), then runs follows_check.sql: the newest-wins write with
# tombstones, follower counts, follow discovery, follower-only visibility (served
# to followers only, opened on approval, hidden from the client policy, v1 and
# search), the round-robin follows source, followed outlets in news demand, and
# own-row access — in French and the synthetic "xx". Exit 0 when every assertion
# holds. Nothing is left running.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
SEED="$(cd "$HERE/../../seed" && pwd)"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-pg-follows-$$"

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
for i in 1 2; do echo "apply 0018_follows.sql ($i)"; psql_run -f /migrations/0018_follows.sql; done
psql_run -f /check/follows_check.sql
echo "pg-check: 0018 follows OK"
