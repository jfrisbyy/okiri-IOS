#!/bin/bash
# Source pages: check migrations 0031 and 0036 on a throwaway local Postgres 17.
#
#   bash backend/tools/pg-check/run_source_pages_check.sh
#
# Starts postgres:17 in Docker, stubs the Supabase pieces the migrations name, applies 0002–0004,
# 0007–0011, the topic seed, 0014, 0018, 0023, 0026, 0029 and 0030, then 0031, 0034 and 0036 (the
# pg_cron schedule is skipped where pg_cron is absent), then runs source_pages_check.sql: a channel's
# checked pool videos (target and reverse, ready and queued; made-for-kids, age-restricted, other
# channels and languages, stale metadata, region-blocked and reported-unplayable videos left out), the
# upload exclusions (rejected and reported ids), an outlet's stories with their level version, the
# enrich queue putting played videos first, the cache table's checks and pruning, and service-role-only
# access, plus source catalogue keysets — in French and the synthetic "xx".
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
SEED="$(cd "$HERE/../../seed" && pwd)"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-pg-source-pages-$$"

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
psql_run -f /check/account_deletion_stubs.sql # pg_cron stand-ins for 0034
for f in 0002_clip_pool_schema.sql 0003_clip_pool_rls.sql 0004_measurement_events.sql 0007_languages.sql \
         0008_feed_measurement.sql 0009_topics.sql 0010_lexicon.sql 0011_originals_store.sql; do
  echo "apply $f"
  psql_run -f "/migrations/$f"
done
echo "apply seed topics_v1.sql"; psql_run -f /seed/topics_v1.sql >/dev/null
for f in 0014_feed_candidates_v2.sql 0018_follows.sql 0023_official_items.sql 0026_video_availability.sql \
         0029_first_open.sql 0030_reverse_videos.sql; do
  echo "apply $f"; psql_run -f "/migrations/$f"
done
for i in 1 2; do echo "apply 0031_source_pages.sql ($i)"; psql_run -f /migrations/0031_source_pages.sql; done
# Match the news-quality runner's 0020 prerequisite without applying unrelated migrations.
psql_run -c "alter table public.news_sources add column if not exists approved boolean not null default false;"
echo "apply 0034_news_quality.sql"; psql_run -f /migrations/0034_news_quality.sql
for i in 1 2; do echo "apply 0036_source_catalogue_paging.sql ($i)"; psql_run -f /migrations/0036_source_catalogue_paging.sql; done
psql_run -f /check/source_pages_check.sql
echo "pg-check: source pages and catalogue keysets OK"
