#!/bin/bash
# Okiri HQ v1 (24-hour push, session 11): check migration 0080 on a throwaway local Postgres 17.
#
#   bash backend/tools/pg-check/run_hq_check.sh
#
# Starts postgres:17 in Docker with the pg_cron/pg_net/Vault stubs, applies every numbered migration from 0002 (as
# run_full_chain_check.sh does), then 0080 a second time (it must re-apply cleanly), then runs hq_check.sql:
# the admin rule (hq_admins row AND aal2; revoked, aal1, anonymous, unlisted and anon-role callers refused), every
# read RPC's shape, the one write path hq_set_config (type rules, reason required, unknown keys, optimistic
# concurrency, no-op writes) and its audit row, and that nobody can read or write the HQ tables directly.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
SEED="$(cd "$HERE/../../seed" && pwd)"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-pg-hq-$$"

docker run -d --rm --name "$NAME" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri \
  -v "$MIG":/migrations:ro -v "$SEED":/seed:ro -v "$HERE":/check:ro "$IMAGE" >/dev/null
trap 'docker rm -f "$NAME" >/dev/null 2>&1 || true' EXIT
for _ in $(seq 1 60); do docker exec "$NAME" pg_isready -U postgres -d okiri >/dev/null 2>&1 && break; sleep 1; done
sleep 3  # the image restarts once after initdb

psql_run() { docker exec -i "$NAME" psql -v ON_ERROR_STOP=1 -q -U postgres -d okiri "$@"; }
for f in pg_cron.control pg_cron--1.0.sql pg_net.control pg_net--1.0.sql; do
  docker cp "$HERE/ext_stubs/$f" "$NAME:/usr/share/postgresql/17/extension/$f" >/dev/null
done
docker cp "$HERE/ext_stubs/vault_stub.sql" "$NAME:/tmp/vault_stub.sql" >/dev/null
psql_run -f /check/supabase_stubs.sql
psql_run -f /tmp/vault_stub.sql
psql_run -f /check/tts_cache_stubs.sql
psql_run -f /check/hq_stubs.sql
for f in $(ls "$MIG" | grep -E '^00[0-9][0-9]_' | grep -v OWNER_APPROVAL | sort); do
  n=${f:0:4}
  [ "$n" = "0001" ] && continue
  [ "$n" = "0006" ] && continue   # optional pgvector
  psql_run -f "/migrations/$f" >/dev/null
  [ "$n" = "0009" ] && psql_run -f /seed/topics_v1.sql >/dev/null
done
echo "applied the chain to $(ls "$MIG" | grep -E '^00[0-9][0-9]_' | grep -v OWNER_APPROVAL | sort | tail -1)"
echo "apply 0080_okiri_hq.sql (2)"; psql_run -f /migrations/0080_okiri_hq.sql >/dev/null
n=$(docker exec -i "$NAME" psql -tA -U postgres -d okiri -c "select count(*) from public.user_data_coverage() where not covered;")
[ "$n" = "0" ] || { echo "UNCOVERED learner columns: $n"; exit 1; }
psql_run -f /check/hq_check.sql
echo "pg-check: 0080 Okiri HQ OK"
# The health report runs entirely within the test DB. Every fixture and test-only grant rolls back.
{
  echo 'begin; delete from public.health_checks; create temp view beta_health as'
  cat "$HERE/../beta/health.sql"
  echo 'create temp view beta_usage as'
  cat "$HERE/../beta/usage.sql" "$HERE/beta_health_check.sql"
} | psql_run
echo "pg-check: beta service readiness OK"
