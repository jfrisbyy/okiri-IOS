#!/bin/bash
# Disposable PostgreSQL proof. The only enrollment issuer is a test fixture.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MIG="$HERE/../../migrations"
NAME="okiri-classroom-join-$$"
AUTHORITY_FIXTURE="${CLASSROOM_AUTHORITY_FIXTURE:-$HERE/classroom_authority_fixture.sql}"
RESULTS="$(mktemp -d)"
trap 'docker rm -f "$NAME" >/dev/null 2>&1 || true; rm -rf -- "$RESULTS"' EXIT

docker run -d --name "$NAME" -e POSTGRES_PASSWORD=check -e POSTGRES_DB=okiri "${PG_IMAGE:-postgres:17}" >/dev/null
for _ in $(seq 1 60); do
  docker exec "$NAME" pg_isready -h 127.0.0.1 -U postgres -d okiri >/dev/null 2>&1 && break
  sleep 1
done
sql() { docker exec -i "$NAME" psql -XqAt -v ON_ERROR_STOP=1 -U postgres -d okiri "$@"; }
sql < "$HERE/supabase_stubs.sql"
for f in 0002_clip_pool_schema.sql 0003_clip_pool_rls.sql 0004_measurement_events.sql 0007_languages.sql; do
  sql < "$MIG/$f"
done
sql -c "create schema school"
sql < "$MIG/0049_classrooms.sql"
sql < "$AUTHORITY_FIXTURE"
sql < "$MIG/0056_classroom_join_codes.sql"

a=10000000-0000-4000-8000-0000000000a1
b=10000000-0000-4000-8000-0000000000b1
teacher=10000000-0000-4000-8000-000000000011
learner=10000000-0000-4000-8000-000000000012
second_learner=10000000-0000-4000-8000-000000000013
teacher_grant=10000000-0000-4000-8000-000000000021
b_grant=10000000-0000-4000-8000-000000000022
operation=10000000-0000-4000-8000-000000000031
other_operation=10000000-0000-4000-8000-000000000032
replacement=10000000-0000-4000-8000-000000000023

sql -c "insert into school.orgs (id, kind) values ('10000000-0000-4000-8000-000000000010','school');"
sql < "$HERE/classroom_fixtures.sql"
sql <<SQL
update public.classrooms set term_starts_at = now() - interval '2 days', term_ends_at = now() + interval '2 days';
insert into auth.users(id) values ('$teacher'), ('$learner'), ('$second_learner');
insert into school.class_memberships (id, class_id, actor_id, role, age_band)
values ('$teacher_grant', '$a', '$teacher', 'teacher', null),
       ('$b_grant', '$b', '$learner', 'student', '18_plus');
do \$\$
begin
  assert not has_table_privilege('authenticated', 'school.classroom_join_codes', 'select');
  assert not has_function_privilege('anon', 'public.redeem_classroom_join_code(uuid,text,uuid)', 'execute');
end;
\$\$;
SQL

actor_query() {
  sql <<SQL
begin;
set local role authenticated;
set local request.jwt.claim.sub = '$1';
set local request.jwt.claims = '{"aal":"$2","is_anonymous":false}';
${4:-}
select $3;
commit;
SQL
}
issue() {
  actor_query "$teacher" aal2 "public.issue_classroom_join_code('$a', '$teacher_grant', '$1', now() + interval '1 hour')->>'code'"
}
redeem() {
  actor_query "$1" aal1 "public.redeem_classroom_join_code('$2', '$3', '$4') ${5:-}" "${6:-}"
}
expect() {
  if [[ "$1" != "$2" ]]; then
    echo "Expected $1 but received a different result." >&2
    exit 1
  fi
}
wait_event() {
  local event_query="$1"
  for _ in $(seq 1 100); do
    [[ "$(sql -c "$event_query")" == t ]] && return
    sleep 0.05
  done
  echo "Expected concurrent PostgreSQL operation did not reach the synchronization point." >&2
  return 1
}

# An issuer's verified identity, exact grant, MFA, and time bound are mandatory.
issue_sql="public.issue_classroom_join_code('$a', '$teacher_grant', '$learner', now() + interval '1 hour')->>'outcome'"
expect forbidden "$(actor_query "$learner" aal2 "$issue_sql")"
expect forbidden "$(actor_query "$teacher" aal1 "$issue_sql")"
expect forbidden "$(actor_query "$teacher" aal2 "$issue_sql" "set local request.headers = '{\"prefer\":\"tx=rollback\"}';")"
expect invalid_input "$(actor_query "$teacher" aal2 "public.issue_classroom_join_code('$a', '$teacher_grant', '$learner', now() + interval '8 days')->>'outcome'")"

code=$(issue "$learner")
[[ "$code" =~ ^[0-9a-f]{64}$ ]]
expect invalid_code "$(redeem "$second_learner" "$a" "$code" "$operation" "->>'outcome'")"
expect invalid_code "$(redeem "$learner" "$b" "$code" "$operation" "->>'outcome'")"
expect invalid_code "$(redeem "$learner" "$a" "$code" "$operation" "->>'outcome'" "set local request.headers = '{\"prefer\":\"count=exact, tx=rollback\"}';")"
expect authority_unavailable "$(redeem "$learner" "$a" "$code" "$operation" "->>'outcome'")"
expect 0 "$(sql -c "select count(*) from school.class_memberships where actor_id='$learner' and class_id='$a'")"

sql < "$HERE/classroom_join_fixture.sql"
expect invalid_code "$(redeem "$learner" "$a" "$code" "$operation" "->>'outcome'" "set local fixture.join_bad_result = 'true';")"
expect 0 "$(sql -c "select count(*) from school.class_memberships where actor_id='$learner' and class_id='$a'")"

revoked_code=$(issue "$second_learner")
revoke_sql="public.revoke_classroom_join_code('$a', '$teacher_grant', '$revoked_code')->>'outcome'"
expect revoked "$(actor_query "$teacher" aal2 "$revoke_sql")"
expect revoked "$(actor_query "$teacher" aal2 "$revoke_sql")"
expect invalid_code "$(redeem "$second_learner" "$a" "$revoked_code" "$operation" "->>'outcome'")"
expired_code=$(issue "$second_learner")
sql -c "update school.classroom_join_codes set issued_at=now()-interval '2 minutes', expires_at=now()-interval '1 minute' where code_hash=sha256(convert_to('$expired_code','UTF8'))"
expect invalid_code "$(redeem "$second_learner" "$a" "$expired_code" "$operation" "->>'outcome'")"

# First request holds writes open; the second hits PostgreSQL's class row lock.
sql > "$RESULTS/first" <<SQL &
set application_name = 'join_first';
begin;
set local role authenticated;
set local request.jwt.claim.sub = '$learner';
set local request.jwt.claims = '{"aal":"aal1","is_anonymous":false}';
select public.redeem_classroom_join_code('$a','$code','$operation');
select pg_sleep(5);
commit;
SQL
first=$!
wait_event "select exists (select 1 from pg_stat_activity where application_name='join_first' and wait_event='PgSleep')"
redeem "$learner" "$a" "$code" "$operation" "" \
  "set local application_name = 'join_second';" > "$RESULTS/second" &
second=$!
wait_event "select exists (select 1 from pg_stat_activity where application_name='join_second' and wait_event_type='Lock')"
wait "$first"
wait "$second"
python3 - "$RESULTS" <<'PYTHON'
import json
from pathlib import Path
import sys

results = Path(sys.argv[1])
first = json.loads((results / "first").read_text().splitlines()[0])
second = json.loads((results / "second").read_text())
assert first["outcome"] == "enrolled"
assert second == {**first, "outcome": "replayed"}
(results / "original-grant").write_text(first["grantId"])
PYTHON
original=$(cat "$RESULTS/original-grant")
expect 1 "$(sql -c "select count(*) from school.class_memberships where actor_id='$learner' and class_id='$a'")"
expect replayed "$(redeem "$learner" "$a" "$code" "$operation" "->>'outcome'")"
expect invalid_code "$(redeem "$learner" "$a" "$code" "$other_operation" "->>'outcome'")"

# The original request stays denied after its grant is revoked and a different
# grant is issued. The preexisting B grant can still be resolved.
sql -c "update school.class_memberships set revoked_at = now() where id='$original';
  insert into school.class_memberships(id,class_id,actor_id,role,age_band)
    values ('$replacement','$a','$learner','student','18_plus');"
expect invalid_code "$(redeem "$learner" "$a" "$code" "$operation" "->>'outcome'")"
expect "$replacement" "$(actor_query "$learner" aal1 "grant_id from public.school_workspace_grants() where class_id='$a'")"
expect "$b_grant" "$(actor_query "$learner" aal1 "grant_id from public.school_workspace_grants() where class_id='$b'")"

# Verify that a redemption attempted during a locked archive observes the
# committed denial and creates no enrollment in the archived class.
archive_code=$(issue "$second_learner")
sql >/dev/null <<SQL &
set application_name = 'join_archive';
begin;
update public.classrooms set lifecycle_state='archiving' where id='$a';
select pg_sleep(5);
commit;
SQL
archive=$!
wait_event "select exists (select 1 from pg_stat_activity where application_name='join_archive' and wait_event='PgSleep')"
redeem "$second_learner" "$a" "$archive_code" "$other_operation" "->>'outcome'"   "set local application_name = 'join_archive_racer';" > "$RESULTS/archive" &
racer=$!
wait_event "select exists (select 1 from pg_stat_activity where application_name='join_archive_racer' and wait_event_type='Lock')"
wait "$archive"
wait "$racer"
expect invalid_code "$(cat "$RESULTS/archive")"
expect 0 "$(sql -c "select count(*) from school.class_memberships where actor_id='$second_learner' and class_id='$a'")"
expect "$b_grant" "$(actor_query "$learner" aal1 "grant_id from public.school_workspace_grants() where class_id='$b'")"

sql < "$MIG/0056_classroom_join_codes.sql"
expect "$original" "$(sql -c "select enrollment_grant_id from school.classroom_join_codes where operation_id='$operation'")"
expect t "$(sql -c "select exists (select from school.classroom_join_codes where learner_id='$second_learner')")"
sql -c "delete from auth.users where id='$second_learner'"
expect 0 "$(sql -c "select count(*) from school.classroom_join_codes where learner_id='$second_learner'")"
echo "pg-check: classroom join-code authority, retry, scope isolation, archive race, migration replay, and account cleanup passed"
