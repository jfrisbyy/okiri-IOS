#!/bin/bash
# Wave 5 (reverse videos): check migration 0030 on a throwaway local Postgres 17.
#
#   bash backend/tools/pg-check/run_reverse_check.sh
#
# Starts postgres:17 in Docker, stubs the Supabase pieces the migrations name, applies 0002–0004,
# 0007–0011, the topic seed, 0014, 0018 and 0026, then 0030 twice (it must re-apply cleanly; the
# pg_cron schedule is skipped where pg_cron is absent), then runs reverse_check.sql: the native
# language row, the pool role, the reverse source (subtitles ready in the target and variant, the
# natural→simple fallback list, exclusions, blocked creators, seen and completed, region and
# reported-unplayable videos, made-for-kids, other languages, the limit, a stable seeded order), the
# subtitle queue (pending captions, the failure retry window, missing captions never queued), the run
# log's 'reverse' job, and service-role-only access — in French and the synthetic "xx".
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
SEED="$(cd "$HERE/../../seed" && pwd)"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-pg-reverse-$$"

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
for f in 0014_feed_candidates_v2.sql 0018_follows.sql 0026_video_availability.sql; do echo "apply $f"; psql_run -f "/migrations/$f"; done
for i in 1 2; do echo "apply 0030_reverse_videos.sql ($i)"; psql_run -f /migrations/0030_reverse_videos.sql; done
psql_run -f /check/reverse_check.sql
echo "pg-check: 0030 reverse videos OK"
