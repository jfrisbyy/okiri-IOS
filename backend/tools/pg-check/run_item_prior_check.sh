#!/bin/bash
# Engine v3 item 2: check migration 0072 (content-derived item priors) on a throwaway local Postgres 17.
#
#   bash backend/tools/pg-check/run_item_prior_check.sh
#
# Starts postgres:17 in Docker, stubs the Supabase pieces the migrations name, applies the deployed
# chain 0002–0037 (without the optional 0006 and the owner-approval file), 0069 and 0070, then 0072
# twice (it must re-apply cleanly). The undeployed ranges (Kids 0044, school 0048–0068, HQ 0080) are
# NOT applied: 0072 must not need them. Then runs item_prior_check.sql: likes per view, the enrich
# queue (age-adjusted popularity, the channel's own medians, what makes a prior due), the write, the
# candidates with the switch off (0018's behaviour) and on (trending, fresh and starter order by the
# prior; 40 real impressions outweigh it), the delete trigger and service-role-only access.
# Exit 0 when every assertion holds. Nothing is left running.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
SEED="$(cd "$HERE/../../seed" && pwd)"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-pg-itemprior-$$"

docker run -d --rm --name "$NAME" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri \
  -v "$MIG":/migrations:ro -v "$SEED":/seed:ro -v "$HERE":/check:ro "$IMAGE" >/dev/null
trap 'docker rm -f "$NAME" >/dev/null 2>&1 || true' EXIT
for _ in $(seq 1 60); do
  docker exec "$NAME" pg_isready -U postgres -d okiri >/dev/null 2>&1 && break
  sleep 1
done
sleep 2  # the image restarts once after initdb

psql_run() { docker exec -i "$NAME" psql -v ON_ERROR_STOP=1 -q -U postgres -d okiri "$@"; }
for f in pg_cron.control pg_cron--1.0.sql pg_net.control pg_net--1.0.sql; do
  docker cp "$HERE/ext_stubs/$f" "$NAME:/usr/share/postgresql/17/extension/$f" >/dev/null
done
docker cp "$HERE/ext_stubs/vault_stub.sql" "$NAME:/tmp/vault_stub.sql" >/dev/null

psql_run -f /check/supabase_stubs.sql
psql_run -f /tmp/vault_stub.sql
psql_run -f /check/tts_cache_stubs.sql
for f in $(ls "$MIG" | grep -E '^00[0-9][0-9]_' | grep -v OWNER_APPROVAL | sort); do
  n=${f:0:4}
  case "$n" in 0001|0006) continue ;; esac
  # The deployed chain only: up to 0037, then 0069 and 0070.
  if [ "$n" -gt 0037 ] && [ "$n" != 0069 ] && [ "$n" != 0070 ]; then continue; fi
  echo "apply $f"
  psql_run -f "/migrations/$f" >/dev/null
  if [ "$n" = "0009" ]; then echo "apply seed topics_v1.sql"; psql_run -f /seed/topics_v1.sql >/dev/null; fi
done
for i in 1 2; do echo "apply 0072_item_prior.sql ($i)"; psql_run -f /migrations/0072_item_prior.sql; done
psql_run -f /check/item_prior_check.sql
echo "pg-check: 0072 item priors OK"
for i in 1 2; do psql_run -f /migrations/0073_public_video_eligibility.sql; done
psql_run -f /check/public_video_check.sql
echo "pg-check: 0073 public video eligibility OK"
for i in 1 2; do psql_run -f /migrations/0074_caption_retention.OWNER_APPROVAL_REQUIRED.sql; done
psql_run -f /check/caption_retention_check.sql
echo "pg-check: 0074 held caption retention OK"
