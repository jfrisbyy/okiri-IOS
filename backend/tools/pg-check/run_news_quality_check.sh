#!/bin/bash
# Wave 5 (task #39): check migration 0034 (news quality, images, first-open seeding) on a throwaway local Postgres 17.
#
#   bash backend/tools/pg-check/run_news_quality_check.sh
#
# Starts postgres:17 in Docker, stubs the Supabase pieces the migrations name (roles, auth, pg_cron),
# applies 0002–0004, 0007–0011, the topic seed, 0014, 0029 and 0030, stands in for 0020's
# `news_sources.approved` column, then 0034 twice (it must re-apply cleanly), then runs
# news_quality_check.sql: verdicts and expiry, the tone flag 0029 reads, news candidates (judged only,
# gentle, the topic cap, followed and blocked and approved outlets), images, first-open seeding, the
# headline lines queue and failures, access, the schedule and the run log — in French and "xx".
# Exit 0 when every assertion holds. Nothing is left running.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
SEED="$(cd "$HERE/../../seed" && pwd)"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-pg-newsquality-$$"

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
psql_run -f /check/account_deletion_stubs.sql   # pg_cron stand-ins
for f in 0002_clip_pool_schema.sql 0003_clip_pool_rls.sql 0004_measurement_events.sql 0007_languages.sql \
         0008_feed_measurement.sql 0009_topics.sql 0010_lexicon.sql 0011_originals_store.sql; do
  echo "apply $f"
  psql_run -f "/migrations/$f"
done
echo "apply seed topics_v1.sql"; psql_run -f /seed/topics_v1.sql >/dev/null
for f in 0014_feed_candidates_v2.sql 0029_first_open.sql 0018_follows.sql 0026_video_availability.sql 0030_reverse_videos.sql; do
  echo "apply $f"; psql_run -f "/migrations/$f"
done
# 0020's one column 0034 reads (0020 itself needs the lesson library and more).
psql_run -c "alter table public.news_sources add column if not exists approved boolean not null default false;"
for i in 1 2; do echo "apply 0034_news_quality.sql ($i)"; psql_run -f /migrations/0034_news_quality.sql; done
psql_run -f /check/news_quality_check.sql
echo "pg-check: 0034 news quality OK"
