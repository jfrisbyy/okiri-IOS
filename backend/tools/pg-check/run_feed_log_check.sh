#!/bin/bash
# Engine v3 item 1: check migration 0071 (decision logging, server half) on a throwaway local Postgres 17.
#
#   bash backend/tools/pg-check/run_feed_log_check.sh
#
# Starts postgres:17 in Docker and, in two databases, stubs the Supabase pieces the migrations name and applies
# the deployed chain 0002–0037 (without the optional 0006 and the owner-approval file), 0069 and 0070, then 0071
# twice (it must re-apply cleanly). The second database also gets 0072. The undeployed ranges (Kids 0044, school
# 0048–0068, HQ 0080) are NOT applied: 0071 must not need them, nor 0072. Then runs feed_log_check.sql in each:
# the serve log and its purge, the feature snapshots (with and without `item_prior`), the training rows (the
# join with outcomes, the pseudonyms, the allow-list, a Kids build's event skipped, the lag), the account's
# deletion through the unchanged delete_user_data, the 24-month retention, the cron jobs and service-role-only
# access. Exit 0 when every assertion holds. Nothing is left running.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
SEED="$(cd "$HERE/../../seed" && pwd)"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-pg-feedlog-$$"

docker run -d --rm --name "$NAME" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri \
  -v "$MIG":/migrations:ro -v "$SEED":/seed:ro -v "$HERE":/check:ro "$IMAGE" >/dev/null
trap 'docker rm -f "$NAME" >/dev/null 2>&1 || true' EXIT
for _ in $(seq 1 60); do
  docker exec "$NAME" pg_isready -U postgres -d okiri >/dev/null 2>&1 && break
  sleep 1
done
sleep 2  # the image restarts once after initdb

for f in pg_cron.control pg_cron--1.0.sql pg_net.control pg_net--1.0.sql; do
  docker cp "$HERE/ext_stubs/$f" "$NAME:/usr/share/postgresql/17/extension/$f" >/dev/null
done
docker cp "$HERE/ext_stubs/vault_stub.sql" "$NAME:/tmp/vault_stub.sql" >/dev/null

for variant in without_0072 with_0072; do
  db="okiri"
  if [ "$variant" = with_0072 ]; then
    db="okiri_prior"
    docker exec -i "$NAME" psql -v ON_ERROR_STOP=1 -q -U postgres -d okiri -c "create database ${db}"
  fi
  psql_run() { docker exec -i "$NAME" psql -v ON_ERROR_STOP=1 -q -U postgres -d "$db" "$@"; }
  # Roles are cluster-wide (created with the first database); the schema stubs are per database.
  if [ "$variant" = without_0072 ]; then psql_run -f /check/supabase_stubs.sql
  else sed '/^create role /d' "$HERE/supabase_stubs.sql" | psql_run; fi
  psql_run -f /tmp/vault_stub.sql
  psql_run -f /check/tts_cache_stubs.sql
  for f in $(ls "$MIG" | grep -E '^00[0-9][0-9]_' | grep -v OWNER_APPROVAL | sort); do
    n=${f:0:4}
    case "$n" in 0001|0006) continue ;; esac
    # The deployed chain only: up to 0037, then 0069 and 0070.
    if [ "$n" -gt 0037 ] && [ "$n" != 0069 ] && [ "$n" != 0070 ]; then continue; fi
    psql_run -f "/migrations/$f" >/dev/null
    if [ "$n" = "0009" ]; then psql_run -f /seed/topics_v1.sql >/dev/null; fi
  done
  for i in 1 2; do echo "[$variant] apply 0071_feed_serve_log.sql ($i)"; psql_run -f /migrations/0071_feed_serve_log.sql; done
  with_prior=0
  if [ "$variant" = with_0072 ]; then
    echo "[$variant] apply 0072_item_prior.sql"; psql_run -f /migrations/0072_item_prior.sql
    with_prior=1
  fi
  echo "[$variant] run feed_log_check.sql"
  psql_run -v with_prior="$with_prior" -f /check/feed_log_check.sql
done
echo "pg-check: 0071 decision logging OK (with and without 0072)"
