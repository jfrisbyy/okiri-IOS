#!/bin/bash
# FE-4: check migration 0009 (topics) and the generated seed on a throwaway local Postgres 17.
#
#   bash backend/tools/pg-check/run_topics_check.sh
#
# Starts postgres:17 in Docker, stubs the Supabase pieces the migrations name,
# applies 0002–0004, 0007, 0008 and 0009 (0009 twice: it must re-apply cleanly),
# then the seed backend/seed/topics_v1.sql twice, then runs topics_check.sql:
# the tree's shape, the level-1 trigger and backfill, set_item_topics (owner
# rows kept, an unknown node refused), the queue order, cascades, the ledger's
# new provider and the grants — in French and the synthetic "xx".
# Exit 0 when every assertion holds. Nothing is left running.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
SEED="$(cd "$HERE/../../seed" && pwd)"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-pg-topics-$$"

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
         0008_feed_measurement.sql 0009_topics.sql 0009_topics.sql; do
  echo "apply $f"
  psql_run -f "/migrations/$f"
done
# A video ingested BEFORE the seed exists: the seed's backfill must tag it.
psql_run -c "insert into public.videos (id, title, audio_match, duration_seconds, is_short, kind, topic, source, pool_status)
             values ('PRESEED0001', 't0', 'target', 600, false, 'clip', 'music', 'channel', 'ready');"
for i in 1 2; do echo "apply seed topics_v1.sql ($i)"; psql_run -f /seed/topics_v1.sql >/dev/null; done
psql_run -f /check/topics_check.sql
echo "pg-check: 0009 topics OK"
