#!/bin/bash
# Wave 5 privacy package: check migration 0035 (privacy retention) on a throwaway local Postgres 17.
#
#   bash backend/tools/pg-check/run_privacy_check.sh
#
# Starts postgres:17 in Docker, stubs the Supabase pieces (pg_cron as a plain table, as for the account-deletion
# check), applies the account-deletion chain (0002–0004, 0007–0011, 0013, the topic seed, 0014, 0016–0021, 0025–0028)
# plus 0022 (revenue_events, store_subscriptions), then 0035 twice (it must re-apply cleanly), and 0048/0050
# (school roster and audit). Runs the existing
# account_deletion_check.sql against the 0035 function (nothing it asserted may change), then privacy_check.sql:
# financial rows kept and unlinked on deletion, B untouched, the registry, the three jobs scheduled once, the
# deletion-audit prune, and independent school and Personal retention. Nothing is left running.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
SEED="$(cd "$HERE/../../seed" && pwd)"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-pg-privacy-$$"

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
         0019_lesson_rejections_retention.sql 0020_security_hardening.sql 0021_app_store_blockers.sql \
         0022_store_entitlements.sql 0025_video_captions.sql 0026_video_availability.sql 0027_smart_search.sql \
         0028_deletion_coverage_legacy.sql; do
  echo "apply $f"
  psql_run -f "/migrations/$f"
done
for i in 1 2; do echo "apply 0035_privacy_retention.sql ($i)"; psql_run -f /migrations/0035_privacy_retention.sql; done
for f in 0048_school_organizations.sql 0050_school_roster.sql; do
  echo "apply $f"
  psql_run -f "/migrations/$f"
done
psql_run -f /check/account_deletion_check.sql
psql_run -f /check/privacy_check.sql
echo "pg-check: 0035 privacy retention OK"
