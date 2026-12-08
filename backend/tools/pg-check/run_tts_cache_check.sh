#!/bin/bash
# Wave 5 (task #41, routed text-to-speech): check migration 0033 on a throwaway local Postgres 17.
#
#   bash backend/tools/pg-check/run_tts_cache_check.sh
#
# Starts postgres:17 in Docker, stubs the Supabase roles and the Storage tables 0033 writes, applies 0033 twice (it must
# re-apply cleanly and keep an owner's edit of the bucket), then runs tts_cache_check.sql: one public, MP3-only bucket
# and no storage policy, so anon and authenticated can neither list nor write objects (fr and "xx" paths), while the
# service role (tts-proxy) can.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-pg-tts-cache-$$"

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
psql_run -f /check/tts_cache_stubs.sql
echo "apply 0033_tts_shared_cache.sql (1)"; psql_run -f /migrations/0033_tts_shared_cache.sql
# An owner's edit survives a re-apply.
psql_run -c "update storage.buckets set file_size_limit = 3000000 where id = 'tts-cache';"
echo "apply 0033_tts_shared_cache.sql (2)"; psql_run -f /migrations/0033_tts_shared_cache.sql
psql_run -f /check/tts_cache_check.sql
echo "pg-check: 0033 tts shared cache OK"
