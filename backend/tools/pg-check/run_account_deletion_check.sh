#!/bin/bash
# AS-1a: check migration 0021 (account deletion, consents, AI reports) on a throwaway local Postgres 17.
#
#   bash backend/tools/pg-check/run_account_deletion_check.sh
#
# Starts postgres:17 in Docker, stubs the Supabase pieces the migrations name, applies every migration with a
# learner table (0002–0004, 0007–0011, 0013, the topic seed, 0014, 0016–0020, with pg_cron stubbed), then 0021 twice (it must re-apply
# cleanly), then 0025–0027 (0026's install reports and 0027's signed-out allowance rows are install data) and 0021 once
# more (the live order: 0025/0026 were applied before 0021), then runs account_deletion_check.sql: two users and a guest seeded across every learner table, user
# A deleted, zero rows left for A, B and the guest untouched, the registry (user_data_coverage) with nothing
# uncovered, guest and recordings deletion, and the grants. Exit 0 when every assertion holds. Nothing is left
# running.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
SEED="$(cd "$HERE/../../seed" && pwd)"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-pg-deletion-$$"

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
psql_run -f /check/account_deletion_stubs.sql
for f in 0002_clip_pool_schema.sql 0003_clip_pool_rls.sql 0004_measurement_events.sql 0007_languages.sql \
         0008_feed_measurement.sql 0009_topics.sql 0010_lexicon.sql 0011_originals_store.sql 0013_key_proxy_usage.sql; do
  echo "apply $f"
  psql_run -f "/migrations/$f"
done
echo "apply seed topics_v1.sql"; psql_run -f /seed/topics_v1.sql >/dev/null
for f in 0014_feed_candidates_v2.sql 0016_lesson_library.sql 0017_speak_transcribe.sql 0018_follows.sql \
         0019_lesson_rejections_retention.sql 0020_security_hardening.sql; do
  echo "apply $f"
  psql_run -f "/migrations/$f"
done
for i in 1 2; do echo "apply 0021_app_store_blockers.sql ($i)"; psql_run -f /migrations/0021_app_store_blockers.sql; done
for f in 0025_video_captions.sql 0026_video_availability.sql 0027_smart_search.sql 0021_app_store_blockers.sql \
         0028_deletion_coverage_legacy.sql; do
  echo "apply $f"
  psql_run -f "/migrations/$f"
done
psql_run -f /check/account_deletion_check.sql
echo "pg-check: 0021 account deletion OK"
