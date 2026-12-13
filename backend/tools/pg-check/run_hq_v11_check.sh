#!/bin/bash
# Okiri HQ v1.1 (24-hour push, session 11): check migration 0081 on a throwaway local Postgres 17, in two modes.
#
#   bash backend/tools/pg-check/run_hq_v11_check.sh            # both modes
#   MODES=without bash backend/tools/pg-check/run_hq_v11_check.sh
#   R0037=/path/to/0037_reliability.sql bash …                  # 0037 from a file instead of git
#
# Each mode starts postgres:17 in Docker with the pg_cron/pg_net/Vault stubs, applies every numbered migration from
# 0002 (as run_hq_check.sh does; the chain includes 0080 and 0081), then 0081 a second time (it must re-apply
# cleanly), checks user_data_coverage(), then runs hq_v11_check.sql:
#   without  session 4's 0037 absent: the reliability parts answer installed:false, everything else works.
#   with     0037_reliability.sql (from origin/claude/p24-backend, or $R0037) is mounted and applied in its place
#            in the chain, before 0080/0081: hq_reliability, hq_alerts and hq_alert_outbox return real data.
# Prints the number of passed assertions per mode. Nothing is left running.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
SEED="$(cd "$HERE/../../seed" && pwd)"
REPO="$(cd "$HERE/../../.." && pwd)"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
MODES="${MODES:-without with}"
# Since main merged session 4's work, 0037_reliability.sql is in backend/migrations: the chain always carries it,
# so the "without" mode is impossible and only "with" remains.
if ls "$MIG" | grep -q '^0037_'; then MODES="with"; fi
EXTRA="$(mktemp -d)"
NAME=""
cleanup() { [ -n "$NAME" ] && docker rm -f "$NAME" >/dev/null 2>&1; rm -rf "$EXTRA"; true; }
trap cleanup EXIT

if [[ " $MODES " == *" with "* && ! -f "$MIG/0037_reliability.sql" ]]; then
  if [ -n "${R0037:-}" ]; then
    cp "$R0037" "$EXTRA/0037_reliability.sql"
  elif ! git -C "$REPO" show origin/claude/p24-backend:backend/migrations/0037_reliability.sql > "$EXTRA/0037_reliability.sql" 2>/dev/null; then
    echo "cannot read 0037 (git fetch origin claude/p24-backend, or set R0037=<file>)"; exit 1
  fi
fi

run_mode() {
  local mode="$1" with0037=false
  [ "$mode" = "with" ] && with0037=true
  NAME="okiri-pg-hq11-$mode-$$"
  docker run -d --rm --name "$NAME" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri \
    -v "$MIG":/migrations:ro -v "$SEED":/seed:ro -v "$HERE":/check:ro -v "$EXTRA":/extra:ro "$IMAGE" >/dev/null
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
  # The chain in number order; in "with" mode 0037 joins it (from /extra) unless the branch already has one.
  local files
  files=$( { ls "$MIG" | grep -E '^00[0-9][0-9]_' | grep -v OWNER_APPROVAL | sed 's|^|/migrations/|';
             if [ "$mode" = "with" ] && ! ls "$MIG" | grep -q '^0037_'; then echo /extra/0037_reliability.sql; fi; } \
           | awk -F/ '{print $NF "\t" $0}' | sort | cut -f2)
  for p in $files; do
    f=$(basename "$p"); n=${f:0:4}
    [ "$n" = "0001" ] && continue
    [ "$n" = "0006" ] && continue   # optional pgvector
    psql_run -f "$p" >/dev/null
    [ "$n" = "0009" ] && psql_run -f /seed/topics_v1.sql >/dev/null
  done
  echo "[$mode 0037] applied the chain to $(basename "$(echo "$files" | tail -1)")$( [ "$mode" = with ] && echo ' (with 0037_reliability.sql)')"
  echo "[$mode 0037] apply 0081_okiri_hq_v11.sql (2)"; psql_run -f /migrations/0081_okiri_hq_v11.sql >/dev/null
  n=$(docker exec -i "$NAME" psql -tA -U postgres -d okiri -c "select count(*) from public.user_data_coverage() where not covered;")
  [ "$n" = "0" ] || { echo "UNCOVERED learner columns: $n"; exit 1; }
  local out
  if ! out=$(psql_run -v with0037="$with0037" -f /check/hq_v11_check.sql 2>&1); then
    echo "$out" | grep -vE '^psql:.*NOTICE:  ok   ' | tail -20
    echo "[$mode 0037] FAILED after $(echo "$out" | grep -o 'NOTICE:  ok   ' | wc -l) passing assertions"; exit 1
  fi
  [ -n "${VERBOSE:-}" ] && echo "$out"
  echo "[$mode 0037] $(echo "$out" | grep -o 'NOTICE:  ok   ' | wc -l) assertions passed"
  docker rm -f "$NAME" >/dev/null 2>&1 || true
  NAME=""
}

for m in $MODES; do run_mode "$m"; done
echo "pg-check: 0081 Okiri HQ v1.1 OK ($MODES)"
