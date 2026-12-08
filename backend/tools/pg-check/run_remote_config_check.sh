#!/bin/bash
# Wave 5 (FE-19 remote config and store mode): check migration 0032 on a throwaway local Postgres 17.
#
#   bash backend/tools/pg-check/run_remote_config_check.sh
#
# Starts postgres:17 in Docker, stubs the Supabase pieces the migrations name, applies 0002–0004, 0007, 0008 and
# 0023 (official items), then 0032 twice (it must re-apply cleanly and keep an owner's edits), then runs
# remote_config_check.sql: the seeded defaults, the snapshot and its version, the key check, updated_at on change,
# store_mode_allows_captions (off: everything; on: only live in-app originals, licensed and public-domain official
# items, never a pool video or a clip_commentary item), and service-role-only access — in French and "xx".
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-pg-remote-config-$$"

docker run -d --rm --name "$NAME" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri \
  -v "$MIG":/migrations:ro -v "$HERE":/check:ro "$IMAGE" >/dev/null
trap 'docker rm -f "$NAME" >/dev/null 2>&1 || true' EXIT
for _ in $(seq 1 60); do
  docker exec "$NAME" pg_isready -U postgres -d okiri >/dev/null 2>&1 && break
  sleep 1
done
sleep 2  # the image restarts once after initdb

psql_run() { docker exec -i "$NAME" psql -v ON_ERROR_STOP=1 -q -U postgres -d okiri "$@"; }

psql_run -f /check/supabase_stubs.sql
for f in 0002_clip_pool_schema.sql 0003_clip_pool_rls.sql 0004_measurement_events.sql 0007_languages.sql \
         0008_feed_measurement.sql 0023_official_items.sql; do
  echo "apply $f"
  psql_run -f "/migrations/$f"
done
echo "apply 0032_remote_config.sql (1)"; psql_run -f /migrations/0032_remote_config.sql
# An owner's edit survives a re-apply (the seed never overwrites).
psql_run -c "update public.remote_config set value = 'false'::jsonb where key = 'news';"
echo "apply 0032_remote_config.sql (2)"; psql_run -f /migrations/0032_remote_config.sql
psql_run -f /check/remote_config_check.sql
echo "pg-check: 0032 remote config OK"
