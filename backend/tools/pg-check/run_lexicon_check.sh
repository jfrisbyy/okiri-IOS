#!/bin/bash
# FE-5: check migration 0010 (lexicon) and the loader on a throwaway local Postgres 17.
#
#   bash backend/tools/pg-check/run_lexicon_check.sh
#
# Starts postgres:17 in Docker, stubs the Supabase pieces the migrations name, applies
# 0002–0004, 0007 and 0010 (0010 twice: it must re-apply cleanly), builds a lexicon from
# the SYNTHETIC fixture (ios/tools/frequency/fixtures: placeholder words, no real data)
# with ios/tools/build_frequency_resource.py, loads it with backend/tools/lexicon/load_lexicon.sh
# for French and the synthetic "xx", loads a second version for "xx" (ids kept, a dropped
# lemma retired), then runs lexicon_check.sql: bands, teaching order, lookups without
# ranks, the profile columns, the backfill queue, the refusals, and that no client role
# can read the lexicon. Exit 0 when every assertion holds. Nothing is left running.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/../../.." && pwd)"
MIG="$ROOT/backend/migrations"
IMAGE="${PG_IMAGE:-mirror.gcr.io/library/postgres:17}"
NAME="okiri-pg-lexicon-$$"
WORK="$(mktemp -d)"

docker run -d --rm --name "$NAME" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri \
  -v "$MIG":/migrations:ro -v "$HERE":/check:ro "$IMAGE" >/dev/null
trap 'docker rm -f "$NAME" >/dev/null 2>&1 || true; rm -rf "$WORK"' EXIT
for _ in $(seq 1 60); do
  docker exec "$NAME" pg_isready -U postgres -d okiri >/dev/null 2>&1 && break
  sleep 1
done
sleep 2  # the image restarts once after initdb

psql_run() { docker exec -i "$NAME" psql -v ON_ERROR_STOP=1 -q -U postgres -d okiri "$@"; }
export PSQL="docker exec -i $NAME psql -U postgres -d okiri"

psql_run -f /check/supabase_stubs.sql
for f in 0002_clip_pool_schema.sql 0003_clip_pool_rls.sql 0004_measurement_events.sql 0007_languages.sql \
         0010_lexicon.sql 0010_lexicon.sql; do
  echo "apply $f"
  psql_run -f "/migrations/$f"
done
# The synthetic second language; tiny band edges so a dozen lemmas span several bands.
psql_run -c "insert into public.languages (code, display_name_en, enabled, tokenizer_id, band_edges)
             values ('xx', 'Synthetic', true, 'neutral-whitespace-v1', '{1,2,4,6,8,10,12}');"

FIX="$ROOT/ios/tools/frequency/fixtures"
build() {  # build <language> <out> <lexique> [flags-dir]
  python3 -I "$ROOT/ios/tools/build_frequency_resource.py" --language "$1" --source "Synthetic 1.0" \
    --lexique "$3" --licence "$FIX/synthetic_licence.txt" --built-at 2026-12-07T00:00:00+00:00 \
    --sanity-forms aa --sanity-top 3 --sanity-coverage-at 2 --sanity-coverage-range 0.5,1.0 \
    ${4:+--flags-dir "$4"} --out "$2" >/dev/null
}
mkdir -p "$WORK/flags/xx"
printf 'bb\n' > "$WORK/flags/xx/teaching_hold.txt"
printf 'hh\n' > "$WORK/flags/xx/vulgar.txt"
build fr "$WORK/fr1" "$FIX/synthetic_lexique.tsv"
build xx "$WORK/xx1" "$FIX/synthetic_lexique.tsv" "$WORK/flags"
# Version 2 drops lemma jj (it must be retired, not deleted) and keeps every other id.
grep -v '^jj	' "$FIX/synthetic_lexique.tsv" > "$WORK/lexique_v2.tsv"
build xx "$WORK/xx2" "$WORK/lexique_v2.tsv" "$WORK/flags"

bash "$ROOT/backend/tools/lexicon/load_lexicon.sh" fr 1 "$WORK/fr1"
bash "$ROOT/backend/tools/lexicon/load_lexicon.sh" xx 1 "$WORK/xx1"
psql_run -c "create table public.check_ids as select language, lemma, id from public.lemmas;"
# A same-version retry keeps ids; a build for a different target is rejected before loading.
bash "$ROOT/backend/tools/lexicon/load_lexicon.sh" xx 1 "$WORK/xx1"
if bash "$ROOT/backend/tools/lexicon/load_lexicon.sh" fr 1 "$WORK/xx1" >"$WORK/mismatch.log" 2>&1; then
  echo "FAIL a build for another language was loaded"; exit 1
fi
grep -F "recorded language 'xx' does not match target 'fr'" "$WORK/mismatch.log"
bash "$ROOT/backend/tools/lexicon/load_lexicon.sh" xx 2 "$WORK/xx2"
# A failed load (an older version) changes nothing.
if bash "$ROOT/backend/tools/lexicon/load_lexicon.sh" xx 1 "$WORK/xx1" 2>/dev/null; then
  echo "FAIL an older version was loaded"; exit 1
fi
psql_run -f /check/lexicon_check.sql
echo "pg-check: 0010 lexicon OK"
