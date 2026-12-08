#!/bin/bash
# MZ-1: check migration 0022 (store entitlements) on a throwaway local Postgres 17.
#
#   bash backend/tools/pg-check/run_entitlements_check.sh
#
# Starts postgres:17 in Docker, stubs the Supabase pieces the migrations name, applies 0002–0004, 0007–0011, the
# topic seed and 0014 (user_entitlements), writes three hand-made rows as the owner would have before 0022 (owner,
# promo, an expired promo), applies 0022 twice (it must re-apply cleanly and copy nothing twice), runs every case of
# the shared fixture (backend/supabase/functions/tests/fixtures/entitlements/cases_v1.json) through
# recompute_user_entitlement — the same cases the TS derivation and the iOS resolver read — then
# entitlements_check.sql (the copy, the beta grant on and off, refusals, access). Exit 0 when every assertion holds.
# Nothing is left running.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$(cd "$HERE/../../migrations" && pwd)"
SEED="$(cd "$HERE/../../seed" && pwd)"
FIXTURE="$(cd "$HERE/../../supabase/functions/tests/fixtures/entitlements" && pwd)/cases_v1.json"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-pg-entitlements-$$"
CASES="$(mktemp)"
python3 "$HERE/entitlements_cases_sql.py" "$FIXTURE" > "$CASES"

docker run -d --rm --name "$NAME" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri \
  -v "$MIG":/migrations:ro -v "$SEED":/seed:ro -v "$HERE":/check:ro "$IMAGE" >/dev/null
trap 'docker rm -f "$NAME" >/dev/null 2>&1 || true; rm -f "$CASES"' EXIT
for _ in $(seq 1 60); do
  docker exec "$NAME" pg_isready -U postgres -d okiri >/dev/null 2>&1 && break
  sleep 1
done
sleep 2  # the image restarts once after initdb

psql_run() { docker exec -i "$NAME" psql -v ON_ERROR_STOP=1 -q -U postgres -d okiri "$@"; }

psql_run -f /check/supabase_stubs.sql
for f in 0002_clip_pool_schema.sql 0003_clip_pool_rls.sql 0004_measurement_events.sql 0007_languages.sql \
         0008_feed_measurement.sql 0009_topics.sql 0010_lexicon.sql 0011_originals_store.sql; do
  echo "apply $f"
  psql_run -f "/migrations/$f"
done
echo "apply seed topics_v1.sql"; psql_run -f /seed/topics_v1.sql >/dev/null
echo "apply 0014_feed_candidates_v2.sql"; psql_run -f /migrations/0014_feed_candidates_v2.sql

# The rows an owner wrote by hand before 0022 (0014's columns only).
psql_run <<'SQL'
insert into auth.users (id) values ('aaaaaaaa-0000-4000-8000-000000000001'), ('aaaaaaaa-0000-4000-8000-000000000002'),
  ('aaaaaaaa-0000-4000-8000-000000000003');
insert into public.user_entitlements (user_id, tier, source, expires_at) values
  ('aaaaaaaa-0000-4000-8000-000000000001', 'paid', 'owner', null),
  ('aaaaaaaa-0000-4000-8000-000000000002', 'paid', 'promo', now() + interval '30 days'),
  ('aaaaaaaa-0000-4000-8000-000000000003', 'paid', 'promo', now() - interval '1 day');
SQL

for i in 1 2; do echo "apply 0022_store_entitlements.sql ($i)"; psql_run -f /migrations/0022_store_entitlements.sql; done

EXPECT="create or replace function pg_temp.expect(label text, got anyelement, want anyelement) returns void
language plpgsql as \$\$
begin
  if got is distinct from want then
    raise exception 'FAIL %: got %, want %', label, got, want;
  end if;
  raise notice 'ok   %', label;
end \$\$;"
{ echo '\set ON_ERROR_STOP 1'; echo '\pset tuples_only on'; echo "$EXPECT"; cat "$CASES"; cat "$HERE/entitlements_check.sql"; } \
  | psql_run -o /dev/null
echo "pg-check: 0022 store entitlements OK"
