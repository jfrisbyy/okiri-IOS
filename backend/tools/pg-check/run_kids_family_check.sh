#!/bin/bash
# Okiri Kids: check migration 0044 (kids schema, family, pairing, progress, packs) on a throwaway local Postgres 17.
#
#   bash backend/tools/pg-check/run_kids_family_check.sh
#
# Starts postgres:17 in Docker, stubs the Supabase pieces (pg_cron as a plain table), applies the 0035 privacy chain
# exactly as run_privacy_check.sh does (0002–0004, 0007–0011, 0013, the topic seed, 0014, 0016–0022, 0025–0028, 0035),
# then 0044 twice (it must re-apply cleanly). Runs account_deletion_check.sql and privacy_check.sql against the 0044
# delete_user_data (nothing they assert may change), then kids_family_check.sql: RLS on every kids table, anon and
# authenticated cannot read or execute, the security-definer functions, a family end to end (consent before a profile,
# the nickname/avatar/band checks, controls CAS, pairing once and never after expiry, counts-only progress), the
# 90-day retention fold, the profile purge and the account deletion cascade (the other family untouched), and the
# pack manifest pointer; then kids_store_pg_check.ts runs the kids handler on the Postgres adapter. Exit 0 when every assertion holds. Nothing is left running.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
SEED="$(cd "$HERE/../../seed" && pwd)"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-pg-kids-$$"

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
for i in 1 2; do echo "apply 0044_kids_family.sql ($i)"; psql_run -f /migrations/0044_kids_family.sql; done
# privacy_check.sql reads school.orgs since the hub landed (as run_privacy_check.sh applies). 0044 itself
# does not depend on the school range: it is applied first, above.
for f in 0048_school_organizations.sql 0050_school_roster.sql; do
  echo "apply $f"
  psql_run -f "/migrations/$f"
done
psql_run -f /check/account_deletion_check.sql
psql_run -f /check/privacy_check.sql
psql_run -f /check/kids_family_check.sql
# The kids handler against the real functions (PostgresKidsFamilyRepo through an rpc shim), when deno is installed.
if command -v deno >/dev/null 2>&1; then
  IP="$(docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' "$NAME")"
  deno run --allow-net --allow-env --allow-read --allow-sys "$HERE/kids_store_pg_check.ts" "postgres://postgres:check@$IP:5432/okiri"
else
  echo "deno not found: kids_store_pg_check.ts skipped"
fi
echo "pg-check: 0044 Okiri Kids family OK"
