#!/bin/bash
# Wave 5 integration: the whole migration chain on one fresh Postgres 17.
#
#   bash backend/tools/pg-check/run_full_chain_check.sh
#
# Applies every numbered migration from 0002 in order (0001 is the legacy schema; *.OWNER_APPROVAL_REQUIRED.sql
# files and the optional pgvector 0006 are skipped), the topic seed after 0009, then re-applies the wave 5 set
# (0029 onwards) to prove it re-runs. pg_cron and pg_net are stub extensions (ext_stubs/, installed into the
# container's extension directory) and Vault is a stub schema, so the guarded cron blocks really run. Asserts
# user_data_coverage() has nothing uncovered and prints the cron jobs and the ingest_runs job list.
# Exit 0 when the chain applies. Nothing is left running.
set -uo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
PGC="$HERE"
MIG="$(cd "$HERE/../../migrations" && pwd)"
SEED="$(cd "$HERE/../../seed" && pwd)"
NAME="okiri-pg-chain-$$"
docker run -d --rm --name "$NAME" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri \
  -v "$MIG":/migrations:ro -v "$SEED":/seed:ro -v "$PGC":/check:ro mirror.gcr.io/library/postgres:17 >/dev/null
trap 'docker rm -f "$NAME" >/dev/null 2>&1 || true' EXIT
for _ in $(seq 1 60); do docker exec "$NAME" pg_isready -U postgres -d okiri >/dev/null 2>&1 && break; sleep 1; done
sleep 3
psql_run() { docker exec -i "$NAME" psql -v ON_ERROR_STOP=1 -q -U postgres -d okiri "$@"; }
for f in pg_cron.control pg_cron--1.0.sql pg_net.control pg_net--1.0.sql; do docker cp "$HERE/ext_stubs/$f" "$NAME:/usr/share/postgresql/17/extension/$f" >/dev/null; done
docker cp "$HERE/ext_stubs/vault_stub.sql" "$NAME:/tmp/vault_stub.sql" >/dev/null
psql_run -f /check/supabase_stubs.sql || exit 1
psql_run -f /tmp/vault_stub.sql || exit 1
psql_run -f /check/tts_cache_stubs.sql || exit 1
for f in $(ls $MIG | grep -E '^00[0-9][0-9]_' | grep -v OWNER_APPROVAL | sort); do
  n=${f:0:4}
  [ "$n" = "0001" ] && continue
  if [ "$n" = "0006" ]; then echo "skip 0006 (optional pgvector; vector extension not in the image)"; continue; fi
  echo "apply $f"
  psql_run -f "/migrations/$f" || { echo "FAILED at $f"; exit 1; }
  if [ "$n" = "0009" ]; then echo "apply seed topics_v1.sql"; psql_run -f /seed/topics_v1.sql >/dev/null || exit 1; fi
done
echo "== second pass of wave 5 (0029-0035) for re-runnability"
for f in $(ls $MIG | grep -E '^(0029|003[0-9]|00[4-9][0-9])_' | grep -v OWNER_APPROVAL | sort); do
  psql_run -f "/migrations/$f" >/dev/null || { echo "RERUN FAILED at $f"; exit 1; }
done
echo "== coverage"
n=$(docker exec -i "$NAME" psql -tA -U postgres -d okiri -c "select count(*) from public.user_data_coverage() where not covered;")
[ "$n" = "0" ] || { echo "UNCOVERED learner columns: $n"; psql_run -c "select * from public.user_data_coverage() where not covered;"; exit 1; }
echo "user_data_coverage: nothing uncovered"
psql_run -c "select jobname, schedule from cron.job order by jobname;"
psql_run -c "select conname, pg_get_constraintdef(oid) from pg_constraint where conname='ingest_runs_job_check';"
echo "pg-check: full chain 0002→$(ls $MIG | grep -E '^00[0-9][0-9]_' | grep -v OWNER_APPROVAL | sort | tail -1 | cut -c1-4) OK"
