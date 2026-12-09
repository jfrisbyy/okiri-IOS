#!/bin/bash
# S10 persistence with a local test authority and synthetic activity evidence.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
BACKEND="$(cd "$HERE/../.." && pwd)"
NAME="okiri-classroom-activity-$$"
RESULTS="$(mktemp -d)"
trap 'docker rm -f "$NAME" >/dev/null 2>&1 || true; rm -rf -- "$RESULTS"' EXIT

docker run -d --name "$NAME" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri "${PG_IMAGE:-postgres:17}" >/dev/null
ready() {
  for _ in $(seq 1 60); do
    if docker exec "$NAME" pg_isready -h 127.0.0.1 -U postgres -d okiri >/dev/null 2>&1; then return; fi
    sleep 1
  done
  return 1
}
sql() { docker exec -i "$NAME" psql -X -v ON_ERROR_STOP=1 -qAt -U postgres -d okiri "$@"; }

ready
sql < "$HERE/supabase_stubs.sql"
sql < "$BACKEND/migrations/0002_clip_pool_schema.sql"
sql < "$BACKEND/migrations/0003_clip_pool_rls.sql"
sql < "$BACKEND/migrations/0004_measurement_events.sql"
sql < "$BACKEND/migrations/0007_languages.sql"
sql -c "create schema school;"
sql < "$BACKEND/migrations/0049_classrooms.sql"
sql < "$HERE/classroom_authority_fixture.sql"
sql < "$BACKEND/migrations/0051_classroom_assignments_activity.sql"
sql < "$HERE/classroom_assignment_check.sql"

A=10000000-0000-4000-8000-0000000000a1
B=10000000-0000-4000-8000-0000000000b1
organization=10000000-0000-4000-8000-000000000010
student=10000000-0000-4000-8000-000000000001
grant_a=10000000-0000-4000-8000-0000000000a7
grant_b=10000000-0000-4000-8000-0000000000b7
assignment=10000000-0000-4000-8000-0000000000aa
group=10000000-0000-4000-8000-0000000000ab
operation=10000000-0000-4000-8000-000000000002
evidence=10000000-0000-4000-8000-000000000003
item=micro:synthetic-agreement

sql -c "insert into school.orgs (id, kind) values ('$organization', 'school');"
sql < "$HERE/classroom_fixtures.sql"
sql <<SQL
update public.classrooms
set term_starts_at = least(term_starts_at, now() - interval '2 days'),
    term_ends_at = greatest(term_ends_at, now() + interval '2 days');
insert into auth.users (id) values ('$student');
insert into school.class_memberships (id, class_id, actor_id, role, age_band, valid_from) values
  ('$grant_a', '$A', '$student', 'student', '18_plus', now() - interval '1 day'),
  ('$grant_b', '$B', '$student', 'student', '18_plus', now() - interval '1 day');
insert into public.classroom_assignment_group_members values ('$A', '$group', '$grant_a');
insert into public.classroom_assignments values
  ('$assignment', '$A', 'group', '$group', 'item', '$item',
   now() - interval '12 hours', now() + interval '12 hours', now() + interval '12 hours',
   'all_at_once', false, null);
SQL

request() {
  sql <<SQL
set role service_role;
begin;
select public.persist_classroom_activity(
  '$1', '$student', '$2', '18_plus', '$3', '$4', $5, 'fr', '$item', 'interpretive',
  true, true, $6, false, 90, now() - interval '1 minute',
  ${9:-(select policy_revision from public.classrooms where id = '$1')}
) ->> '$7';
select pg_sleep($8);
commit;
SQL
}

# The first independent transaction holds its credit open while the second
# tries the actual RPC against the concurrent unique index entry.
request "$A" "$grant_a" "$operation" "$evidence" "'$assignment'" 0 status 5 > "$RESULTS/first" &
first=$!
for _ in $(seq 1 100); do
  if [[ -s "$RESULTS/first" ]]; then break; fi
  sleep 0.05
done
[[ "$(head -n 1 "$RESULTS/first")" == credited ]]
request "$A" "$grant_a" "$operation" "$evidence" "'$assignment'" 1 status 0 > "$RESULTS/second" &
second=$!
for _ in $(seq 1 30); do
  observed_lock="$(sql -c "select exists (select from pg_stat_activity where wait_event_type = 'Lock' and query like 'select public.persist_classroom_activity(%');")"
  if [[ "$observed_lock" == t ]]; then break; fi
  sleep 0.1
done
wait "$first"
wait "$second"
[[ "$observed_lock" == t && "$(head -n 1 "$RESULTS/second")" == duplicate ]]

docker restart "$NAME" >/dev/null
ready
retry="$(request "$A" "$grant_a" "$operation" "$evidence" "'$assignment'" 1 activity 0)"
[[ "$(sql -c "select '$retry'::jsonb ->> 'accuracy'")" == 0 ]]
[[ "$(request "$B" "$grant_b" "$operation" "$evidence" null 1 status 0)" == conflict ]]
[[ "$(request "$A" "$grant_b" "$operation" "$evidence" "'$assignment'" 1 status 0)" == denied ]]
[[ "$(sql -c "select count(*) = 1 and sum(active_seconds) = 90 and bool_and(class_id = '$A') from public.classroom_activity_ledger")" == t ]]
[[ "$(sql -c "select accuracy from public.classroom_assignment_first_attempts where assignment_id = '$assignment'")" == 0 ]]

# Reapplying 0051 must preserve both the earned credit and the current steering snapshot.
steering_snapshot() {
  sql -c "set role service_role; select public.classroom_steering_snapshot('$student', '$A', '$grant_a')"
}
steering_before="$(steering_snapshot)"
[[ -n "$steering_before" ]]
sql < "$BACKEND/migrations/0051_classroom_assignments_activity.sql"
[[ "$(steering_snapshot)" == "$steering_before" ]]
[[ "$(sql -c "select not has_table_privilege('authenticated','public.classroom_activity_ledger','SELECT') and
  not has_function_privilege('authenticated','public.persist_classroom_activity(uuid,uuid,uuid,text,uuid,uuid,uuid,text,text,text,boolean,boolean,numeric,boolean,integer,timestamptz,bigint)','EXECUTE')")" == t ]]

old_revision="$(sql -c "select policy_revision from public.classrooms where id = '$A'")"
sql -c "update public.classrooms set news_enabled = true where id = '$A';"
[[ "$(request "$A" "$grant_a" "$operation" "$evidence" "'$assignment'" 1 status 0 "$old_revision")" == denied ]]
[[ "$(request "$A" "$grant_a" "$operation" "$evidence" "'$assignment'" 1 status 0)" == duplicate ]]

sql -c "delete from public.classroom_assignment_group_members where class_id = '$A' and group_id = '$group';"
[[ "$(request "$A" "$grant_a" "$operation" "$evidence" "'$assignment'" 1 status 0)" == denied ]]
sql -c "insert into public.classroom_assignment_group_members values ('$A', '$group', '$grant_a');"

if [[ "${CLASSROOM_ACTIVITY_HTTP:-0}" == 1 ]]; then
  "${DENO_BIN:-deno}" run --check --allow-net=127.0.0.1 --allow-run=docker "$BACKEND/tools/classroom-check/run_activity_http.ts" "$NAME"
fi

# A replay that races a revocation must wait for the grant lock and then
# recheck it. This request started while the former grant was still visible.
sql > "$RESULTS/revoke" <<SQL &
begin;
update school.class_memberships set revoked_at = now() where id = '$grant_a' returning 'revoked';
select pg_sleep(5);
commit;
SQL
revoker=$!
for _ in $(seq 1 100); do
  if [[ -s "$RESULTS/revoke" ]]; then break; fi
  sleep 0.05
done
[[ "$(head -n 1 "$RESULTS/revoke")" == revoked ]]
request "$A" "$grant_a" "$operation" "$evidence" "'$assignment'" 1 status 0 > "$RESULTS/racing-replay" &
replayer=$!
for _ in $(seq 1 30); do
  observed_lock="$(sql -c "select exists (select from pg_stat_activity where wait_event_type = 'Lock' and query like 'select public.persist_classroom_activity(%');")"
  if [[ "$observed_lock" == t ]]; then break; fi
  sleep 0.1
done
wait "$revoker"
wait "$replayer"
[[ "$observed_lock" == t && "$(head -n 1 "$RESULTS/racing-replay")" == denied ]]
[[ "$(request "$A" "$grant_a" "$operation" "$evidence" "'$assignment'" 1 status 0)" == denied ]]
replacement=10000000-0000-4000-8000-0000000000a8
sql -c "insert into school.class_memberships (id, class_id, actor_id, role, age_band, valid_from)
  values ('$replacement', '$A', '$student', 'student', '18_plus', now() - interval '5 minutes');"
[[ "$(request "$A" "$grant_a" "$operation" "$evidence" "'$assignment'" 1 status 0)" == denied ]]
[[ "$(sql -c "select count(*) from school.roster_grants('$student',false,now())")" == 2 ]]
# Give the replacement enrollment eligible work with fresh evidence. The same
# replay must fail through both archive states while retaining the earned row.
replacement_operation=10000000-0000-4000-8000-000000000004
replacement_evidence=10000000-0000-4000-8000-000000000005
unbooked_operation=10000000-0000-4000-8000-000000000006
unbooked_evidence=10000000-0000-4000-8000-000000000007
[[ "$(request "$A" "$grant_a" "$unbooked_operation" "$unbooked_evidence" null 1 status 0)" == denied ]]
[[ "$(sql -c "select not exists (select from public.classroom_activity_ledger where operation_id = '$unbooked_operation')")" == t ]]
[[ "$(request "$A" "$replacement" "$replacement_operation" "$replacement_evidence" null 1 status 0)" == credited ]]
sql -c "update public.classrooms set lifecycle_state = 'archiving' where id = '$A';"
[[ "$(request "$A" "$replacement" "$replacement_operation" "$replacement_evidence" null 1 status 0)" == denied ]]
sql -c "update public.classrooms set lifecycle_state = 'archived' where id = '$A';"
[[ "$(request "$A" "$replacement" "$replacement_operation" "$replacement_evidence" null 1 status 0)" == denied ]]
[[ "$(sql -c "select count(*) = 1 and bool_and(completed) and sum(active_seconds) = 90
  from public.classroom_activity_ledger where operation_id = '$replacement_operation'")" == t ]]
[[ "$(sql -c "select class_id from school.roster_grants('$student',false,now())")" == "$B" ]]
echo "pg-check: concurrent and restarted class activity, group and policy revisions, concurrent revocation, first grade, and origin isolation OK"
