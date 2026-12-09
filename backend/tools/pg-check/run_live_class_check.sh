#!/usr/bin/env bash
# Disposable PostgreSQL live class replay. The clock fixture is inaccessible to application clients.
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
name="okiri-live-class-check-$$"
cd "$root"
scratch="$(mktemp -d /tmp/okiri-live-class-pg.XXXXXX)"
docker run --detach --name "$name" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri "${PG_IMAGE:-postgres:17}" >/dev/null
trap 'docker rm -fv "$name" >/dev/null 2>&1 || true; rm -rf "$scratch"' EXIT
wait_for_db() {
  for _ in $(seq 1 60); do
    if docker exec "$name" pg_isready -h 127.0.0.1 -U postgres -d okiri >/dev/null 2>&1; then return; fi
    sleep 1
  done
  return 1
}
wait_for_db
sql() { docker exec -i "$name" psql -Xq -v ON_ERROR_STOP=1 -U postgres -d okiri "$@"; }
sql < backend/tools/pg-check/supabase_stubs.sql
for m in 0002_clip_pool_schema 0003_clip_pool_rls 0004_measurement_events 0007_languages \
  0048_school_organizations 0049_classrooms 0050_school_roster 0061_live_class; do
  sql < "backend/migrations/$m.sql"
done
sql < backend/tools/pg-check/live_class_check.sql

sql < backend/tools/pg-check/live_class_concurrent_setup.sql
class_a="f1000000-0000-4000-8000-0000000000a1"
class_b="f1000000-0000-4000-8000-0000000000b1"
teacher="f1000000-0000-4000-8000-000000000001"
student="f1000000-0000-4000-8000-000000000002"
room_a="$(sql -Atc "select id from school.live_class_sessions where class_id = '$class_a'")"
room_b="$(sql -Atc "select id from school.live_class_sessions where class_id = '$class_b'")"

# Hold the first transaction open after its RPC. A second independent
# connection actually waits on the row lock instead of merely issuing a retry.
request() {
  local actor="$1" assurance="$2" operation="$3" body="$4" settle="$5"
  sql -At <<SQL
begin;
set local role authenticated;
set local request.jwt.claim.sub = '$actor';
set local request.jwt.claims = '{"role":"authenticated","aal":"$assurance"}';
select public.live_class_request('$operation','$body'::jsonb);
select pg_sleep($settle);
commit;
SQL
}
reveal_body="{\"classID\":\"$class_a\",\"sessionID\":\"$room_a\",\"commandID\":\"f1000000-0000-4000-8000-000000000011\",\"expectedSequence\":3,\"action\":\"reveal\"}"
advance_body="{\"classID\":\"$class_a\",\"sessionID\":\"$room_a\",\"commandID\":\"f1000000-0000-4000-8000-000000000012\",\"expectedSequence\":3,\"action\":\"advance\"}"
vote_yes="{\"classID\":\"$class_b\",\"sessionID\":\"$room_b\",\"stepID\":\"vote\",\"optionID\":\"yes\"}"
vote_no="{\"classID\":\"$class_b\",\"sessionID\":\"$room_b\",\"stepID\":\"vote\",\"optionID\":\"no\"}"

request "$teacher" aal2 command "$reveal_body" 1 >"$scratch/reveal" 2>"$scratch/reveal-error" &
first=$!
request "$teacher" aal2 command "$advance_body" 1 >"$scratch/advance" 2>"$scratch/advance-error" &
second=$!
first_status=0
second_status=0
wait "$first" || first_status=$?
wait "$second" || second_status=$?
if [[ "$first_status" == 0 && "$second_status" != 0 ]] && rg -q stale_sequence "$scratch/advance-error"; then
  winning_body="$reveal_body"
elif [[ "$second_status" == 0 && "$first_status" != 0 ]] && rg -q stale_sequence "$scratch/reveal-error"; then
  winning_body="$advance_body"
else
  cat "$scratch/reveal-error" "$scratch/advance-error" >&2
  echo "Expected exactly one competing host command to commit." >&2
  exit 1
fi

request "$student" aal1 submit "$vote_yes" 1 >"$scratch/vote-yes" &
first=$!
request "$student" aal1 submit "$vote_no" 1 >"$scratch/vote-no" &
second=$!
wait "$first"
wait "$second"
[[ "$(rg -o --no-filename '"status": "accepted"' "$scratch/vote-"* | wc -l)" == 1 ]]
[[ "$(rg -o --no-filename '"status": "duplicate"' "$scratch/vote-"* | wc -l)" == 1 ]]

# PostgreSQL restarts with its anonymous data volume still attached. Neither
# retry identity nor the room snapshot comes from process-local memory.
docker restart "$name" >/dev/null
wait_for_db
request "$teacher" aal2 command "$winning_body" 0 >"$scratch/restarted-command"
request "$student" aal1 snapshot "{\"classID\":\"$class_b\",\"sessionID\":\"$room_b\"}" 0 >"$scratch/restarted-snapshot"
request "$student" aal1 submit "$vote_yes" 0 >"$scratch/restarted-vote"
rg -q '"sequence": 4' "$scratch/restarted-command"
rg -q '"answered": true' "$scratch/restarted-snapshot"
rg -q '"status": "duplicate"' "$scratch/restarted-vote"
[[ "$(sql -Atc "select count(*) from school.live_class_answers where session_id='$room_b'")" == 1 ]]
[[ "$(sql -Atc "select count(*) from school.live_class_commands where session_id='$room_a' and expected_sequence=3")" == 1 ]]
before="$(sql -Atc "select jsonb_build_array((select jsonb_agg(s order by id) from school.live_class_sessions s), (select jsonb_agg(a) from school.live_class_answers a))")"
sql < backend/migrations/0061_live_class.sql
after="$(sql -Atc "select jsonb_build_array((select jsonb_agg(s order by id) from school.live_class_sessions s), (select jsonb_agg(a) from school.live_class_answers a))")"
[[ "$before" == "$after" ]]
echo "Live classroom concurrency and restart checks passed"
