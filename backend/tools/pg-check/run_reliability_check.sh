#!/bin/bash
# 24-hour push, session 4 (reliability layer): check migration 0037 on a throwaway local Postgres 17.
#
#   bash backend/tools/pg-check/run_reliability_check.sh
#
# Starts postgres:17 in Docker, stubs the Supabase pieces (pg_cron as plain tables, as for the privacy check, plus a
# cron.job_run_details stand-in), applies the chain 0037 depends on (0002–0004, 0007–0011, 0013, the topic seed, 0014,
# 0016–0020), then 0037 twice (it must re-apply cleanly). Runs reliability_check.sql: alerts de-duplicated while open
# and resolved by prefix, settle_llm_spend counting settlements, the health snapshot (open and errored runs, failed
# cron jobs, LLM reserve/settle counts, provider failures), the schedules, the prune and service-role-only access.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
SEED="$(cd "$HERE/../../seed" && pwd)"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-pg-reliability-$$"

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
psql_run -c "create table if not exists cron.job_run_details (runid bigint generated always as identity, jobid bigint, status text, return_message text, start_time timestamptz);"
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
for i in 1 2; do echo "apply 0037_reliability.sql ($i)"; psql_run -f /migrations/0037_reliability.sql; done
psql_run -f /check/reliability_check.sql
echo "pg-check: 0037 reliability OK"
