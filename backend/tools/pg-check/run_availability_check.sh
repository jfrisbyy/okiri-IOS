#!/bin/bash
# 0026: check migration 0026 (video availability) on a throwaway local Postgres 17.
#
#   bash backend/tools/pg-check/run_availability_check.sh
#
# Starts postgres:17 in Docker, stubs the Supabase pieces the migrations name,
# applies 0002–0004, 0007–0011, the topic seed, 0014 and 0018, then 0026 twice (it
# must re-apply cleanly). It then runs, on that schema:
#   • feed_v2_check.sql and follows_check.sql — the existing feed v2 assertions, which
#     must still hold with the new eligibility (no country = no region filtering);
#   • availability_check.sql — region lists, the report rule and its threshold,
#     window and codes, old requests, ingest/refresh writes, and access.
# Each check runs in its own database so their fixtures do not meet. Exit 0 when every
# assertion holds. Nothing is left running.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
SEED="$(cd "$HERE/../../seed" && pwd)"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-pg-availability-$$"

docker run -d --rm --name "$NAME" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri \
  -v "$MIG":/migrations:ro -v "$SEED":/seed:ro -v "$HERE":/check:ro "$IMAGE" >/dev/null
trap 'docker rm -f "$NAME" >/dev/null 2>&1 || true' EXIT
for _ in $(seq 1 60); do
  docker exec "$NAME" pg_isready -U postgres -d okiri >/dev/null 2>&1 && break
  sleep 1
done
sleep 2  # the image restarts once after initdb

docker exec -i "$NAME" psql -v ON_ERROR_STOP=1 -q -U postgres -d okiri -f /check/supabase_stubs.sql

for check in feed_v2_check follows_check availability_check; do
  db="okiri_${check}"
  docker exec -i "$NAME" psql -v ON_ERROR_STOP=1 -q -U postgres -d okiri -c "create database ${db}"
  run() { docker exec -i "$NAME" psql -v ON_ERROR_STOP=1 -q -U postgres -d "$db" "$@"; }
  # Roles are cluster-wide (created above); the schema stubs are per database.
  run -c "create schema auth; create table auth.users (id uuid primary key);
          create function auth.uid() returns uuid language sql stable
            as \$\$ select nullif(current_setting('request.jwt.claim.sub', true), '')::uuid \$\$;
          grant usage on schema auth to anon, authenticated, service_role;
          grant execute on function auth.uid() to anon, authenticated, service_role;
          grant usage on schema public to anon, authenticated, service_role;
          alter default privileges in schema public grant all on tables to service_role;
          alter default privileges in schema public grant all on sequences to service_role;"
  for f in 0002_clip_pool_schema.sql 0003_clip_pool_rls.sql 0004_measurement_events.sql 0007_languages.sql \
           0008_feed_measurement.sql 0009_topics.sql 0010_lexicon.sql 0011_originals_store.sql; do
    run -f "/migrations/$f"
  done
  run -f /seed/topics_v1.sql >/dev/null
  run -f /migrations/0014_feed_candidates_v2.sql
  run -f /migrations/0018_follows.sql
  for i in 1 2; do echo "[$check] apply 0026_video_availability.sql ($i)"; run -f /migrations/0026_video_availability.sql; done
  echo "[$check] run $check.sql"
  run -f "/check/$check.sql"
done
echo "pg-check: 0026 video availability OK (feed v2 and follows checks still pass)"
