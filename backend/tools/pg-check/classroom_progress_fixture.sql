-- Synthetic S08/S10 integration records. Run after 0048–0051.
begin;

create function pg_temp.expect(p_ok boolean, p_case text) returns text language plpgsql as $$
begin
  if p_ok is not true then raise exception 'FAILED: %', p_case; end if;
  return p_case;
end;
$$;

\set class_a '10000000-0000-4000-8000-0000000000a1'
\set class_b '10000000-0000-4000-8000-0000000000b1'
\set historical '10000000-0000-4000-8000-0000000000c1'
\set org '25000000-0000-4000-8000-000000000001'
\set teacher '25000000-0000-4000-8000-000000000002'
\set coteacher '25000000-0000-4000-8000-000000000003'
\set student '25000000-0000-4000-8000-000000000004'
\set b_student '25000000-0000-4000-8000-000000000005'
\set substitute '25000000-0000-4000-8000-000000000006'
\set parent '25000000-0000-4000-8000-000000000007'
\set group '25000000-0000-4000-8000-000000000008'
\set a_grant '25000000-0000-4000-8000-000000000009'
\set b_grant '25000000-0000-4000-8000-00000000000a'
\set scored '25000000-0000-4000-8000-00000000000b'
\set ungraded '25000000-0000-4000-8000-00000000000c'
\set b_assignment '25000000-0000-4000-8000-00000000000d'
select
  (current_date - 8)::text as term_start,
  (current_date + 11)::text as term_end,
  (current_date - 38)::text as history_start,
  (current_date - 37)::text as history_from,
  (current_date - 32)::text as history_until,
  (current_date - 7)::text as date_from,
  (current_date - 6)::text as ungraded_at,
  (current_date - 5)::text as due_at,
  (current_date - 4)::text as completed_at,
  (current_date - 3)::text as practice_at,
  (current_date - 2)::text as date_until,
  (current_date + 1)::text as expires_at,
  statement_timestamp()::text as view_at
\gset

insert into auth.users (id) values (:'teacher'), (:'coteacher'), (:'student'), (:'b_student'), (:'substitute'), (:'parent');
insert into school.orgs (id, kind) values (:'org', 'school');
insert into public.classrooms (
  id, organization_id, name, target_language, target_level, grade, term_starts_at, term_ends_at,
  lifecycle_state, lifecycle_effective_at, news_enabled
) values
  (:'class_a', :'org', 'Synthetic French A', 'fr', 'A1', 'higher_ed', :'term_start', :'term_end', 'active', :'term_start', false),
  (:'class_b', :'org', 'Synthetic French B', 'fr', 'A1', 'higher_ed', :'term_start', :'term_end', 'active', :'term_start', true),
  (:'historical', :'org', 'Synthetic past term', 'fr', 'A1', 'higher_ed', :'history_start', :'term_start', 'archived', :'term_start', false);

insert into school.class_memberships (class_id, actor_id, role, age_band, valid_from, valid_until) values
  (:'class_a', :'teacher', 'teacher', null, :'term_start', null),
  (:'class_a', :'coteacher', 'co_teacher', null, :'term_start', null),
  (:'class_b', :'b_student', 'student', '18_plus', :'term_start', null),
  (:'class_a', :'substitute', 'substitute', null, :'date_from', :'completed_at'),
  (:'historical', :'teacher', 'teacher', null, :'history_start', null),
  (:'historical', :'student', 'student', '18_plus', :'history_start', :'term_start');

insert into school.class_memberships (id, class_id, actor_id, role, age_band, valid_from) values
  (:'a_grant', :'class_a', :'student', 'student', '18_plus', :'term_start'),
  (:'b_grant', :'class_b', :'student', 'student', '18_plus', :'term_start');

insert into public.classroom_assignment_group_members (class_id, group_id, roster_grant_id)
values (:'class_a', :'group', :'a_grant');

insert into public.classroom_assignments
  (id, class_id, target_kind, target_id, subject_kind, subject_id, starts_at, due_at, expires_at, pacing, allow_late)
values
  (:'scored', :'class_a', 'group', :'group', 'item', 'synthetic-item', :'term_start', :'due_at', :'expires_at', 'spread', true),
  (:'ungraded', :'class_a', 'student', :'student', 'item', 'synthetic-item', :'term_start', :'due_at', :'expires_at', 'spread', true),
  (:'b_assignment', :'class_b', 'class', null, 'item', 'synthetic-item', :'term_start', :'due_at', :'expires_at', 'spread', true);

insert into public.classroom_activity_ledger (
  class_id, student_id, grant_id, operation_id, evidence_id, assignment_id, target_language,
  item_id, activity_mode, attempted, completed, accuracy, mastered, active_seconds, occurred_at, accepted_at
) values
  (:'class_a', :'student', :'a_grant', '25000000-0000-4000-8000-000000000101', '25000000-0000-4000-8000-000000000201',
   :'scored', 'fr', 'synthetic-item', 'interpretive', true, false, 0, false, 20, :'date_from', :'date_from'),
  (:'class_a', :'student', :'a_grant', '25000000-0000-4000-8000-000000000102', '25000000-0000-4000-8000-000000000202',
   :'scored', 'fr', 'synthetic-item', 'interpretive', true, true, 1, true, 40, :'completed_at', :'completed_at'),
  (:'class_a', :'student', :'a_grant', '25000000-0000-4000-8000-000000000103', '25000000-0000-4000-8000-000000000203',
   :'ungraded', 'fr', 'synthetic-item', 'review', true, false, null, false, 15, :'ungraded_at', :'ungraded_at'),
  (:'class_a', :'student', :'a_grant', '25000000-0000-4000-8000-000000000104', '25000000-0000-4000-8000-000000000204',
   null, 'fr', 'synthetic-item', 'review', true, false, null, false, 5, :'practice_at', :'practice_at'),
  (:'class_b', :'student', :'b_grant', '25000000-0000-4000-8000-000000000105', '25000000-0000-4000-8000-000000000205',
   :'b_assignment', 'fr', 'synthetic-item', 'interpretive', true, true, 1, true, 400, :'date_from', :'date_from');

insert into public.events (user_id, install_id, session_id, event_name, properties, client_ts)
values (:'student', '25000000-0000-4000-8000-000000000301', 'synthetic_personal',
  'lesson_complete', '{"targetLanguage":"fr","itemId":"synthetic-item","activeSeconds":999}', :'date_from');

\if :{?seed_classroom_export}
\else
select pg_temp.expect(
  not has_function_privilege('authenticated', 'public.read_classroom_progress_snapshot(uuid,text,uuid[],jsonb,timestamptz,timestamptz,timestamptz)', 'EXECUTE')
  and not has_function_privilege('anon', 'public.resolve_classroom_progress_grant(uuid,uuid,uuid,boolean,boolean,boolean,timestamptz)', 'EXECUTE')
  and not has_function_privilege('service_role', 'public.confirm_classroom_progress_read(uuid,uuid,text,timestamptz,timestamptz,boolean,text)', 'EXECUTE'),
  'Only the service may resolve progress grants and read rollups; only signed-in actors may confirm delivery'
);

set local role service_role;
select public.resolve_classroom_progress_grant(:'teacher', :'class_a', null, true, true, true, :'view_at') as grant \gset
select pg_temp.expect(
  :'grant'::jsonb ->> 'role' = 'teacher' and :'grant'::jsonb -> 'studentIds' = jsonb_build_array(:'student'::text)
  and :'grant'::jsonb -> 'groupsByStudent' -> :'student' = jsonb_build_array(:'group'::text),
  'S08 teacher grant resolves exact French A student and grant-bound group'
);
select public.read_classroom_progress_snapshot(
  :'class_a', 'fr', array[:'student'::uuid], :'grant'::jsonb -> 'groupsByStudent', :'date_from', :'date_until', :'view_at'
) as snapshot \gset

select pg_temp.expect(
  jsonb_array_length(:'snapshot'::jsonb -> 'assignments') = 2
  and :'snapshot'::jsonb #>> '{assignments,0,firstAttemptAccuracy}' = '0'
  and (:'snapshot'::jsonb #>> '{assignments,0,completedAt}')::timestamptz = :'completed_at'::timestamptz
  and :'snapshot'::jsonb #>> '{assignments,0,mastered}' = 'true'
  and :'snapshot'::jsonb #> '{assignments,1,firstAttemptAccuracy}' = 'null'::jsonb
  and :'snapshot'::jsonb #>> '{activity,0,activeSeconds}' = '80'
  and :'snapshot'::jsonb #>> '{activity,0,completions}' = '1'
  and :'snapshot'::jsonb #>> '{activity,0,attempts}' = '4',
  'A snapshot includes group and student assignments, first grades, and unassigned time, excluding B and Personal time'
);
select pg_temp.expect(
  public.resolve_classroom_progress_grant(:'coteacher', :'class_a', null, true, false, false, :'view_at') ->> 'role' = 'co_teacher'
  and public.resolve_classroom_progress_grant(:'coteacher', :'class_a', null, false, true, false, :'view_at') is null
  and public.resolve_classroom_progress_grant(:'coteacher', :'class_a', null, true, false, true, :'view_at') is null,
  'Co-teacher dashboard requires MFA and the dataset also requires export reauthentication'
);
select pg_temp.expect(
  public.resolve_classroom_progress_grant(:'student', :'class_a', :'student', false, false, false, :'view_at') ->> 'role' = 'student'
  and public.resolve_classroom_progress_grant(:'student', :'class_a', null, true, true, true, :'view_at') is null
  and public.resolve_classroom_progress_grant(:'substitute', :'class_a', null, true, true, false, :'view_at') is null
  and public.resolve_classroom_progress_grant(:'parent', :'class_a', :'student', true, true, false, :'view_at') is null
  and public.resolve_classroom_progress_grant(:'b_student', :'class_a', null, false, false, false, :'view_at') is null,
  'Student self permitted; student export, expired substitute, unauthorized parent and B-only student denied'
);
select pg_temp.expect(
  public.resolve_classroom_progress_grant(:'teacher', :'historical', null, true, true, false, :'view_at') ->> 'role' = 'teacher'
  and public.resolve_classroom_progress_grant(:'student', :'historical', null, false, false, false, :'view_at') is null
  and public.read_classroom_progress_snapshot(:'historical', 'fr', array[:'student'::uuid], '{}'::jsonb, :'history_from', :'history_until', :'view_at') is not null,
  'Staff can read authorized historical records after term; the student cannot reopen the old workspace'
);


reset role;
set local role authenticated;
select set_config('request.jwt.claim.sub', :'teacher', true) \gset
select set_config('request.jwt.claims', jsonb_build_object(
  'aal', 'aal2', 'is_anonymous', false, 'amr', jsonb_build_array(jsonb_build_object(
    'method', 'totp', 'timestamp', extract(epoch from clock_timestamp() - interval '1 minute')
  ))
)::text, true) \gset
select public.school_student_record(:'class_a', 'fr', :'student', 'read', 'instruction') as audited_view \gset
select public.school_student_record(:'class_a', 'fr', :'student', 'export', 'gradebook') as audited_export \gset
select pg_temp.expect(
  public.confirm_classroom_progress_read(:'class_a', null, 'fr', :'date_from', :'date_until', false, :'grant'::jsonb ->> 'revision')
  and public.confirm_classroom_progress_read(:'class_a', null, 'fr', :'date_from', :'date_until', true, :'grant'::jsonb ->> 'revision'),
  'Signed-in confirmation audits both date-filtered delivery paths against the exact grant'
);
select pg_temp.expect(
  not public.confirm_classroom_progress_read(:'class_a', null, 'fr', :'history_from', :'date_until', false, :'grant'::jsonb ->> 'revision')
  and not public.confirm_classroom_progress_read(:'class_b', null, 'fr', :'date_from', :'date_until', false, :'grant'::jsonb ->> 'revision'),
  'Out-of-term filter and a different French class cannot confirm delivery'
);
select set_config('request.headers', '{"prefer":"tx=rollback"}', true) \gset
select pg_temp.expect(
  not public.confirm_classroom_progress_read(:'class_a', null, 'fr', :'date_from', :'date_until', true, :'grant'::jsonb ->> 'revision'),
  'Rollback preference cannot confirm an export'
);
select set_config('request.headers', '', true) \gset
select pg_temp.expect(
  :'audited_view'::jsonb -> 'summaries' = :'audited_export'::jsonb -> 'summaries'
  and :'audited_view'::jsonb #>> '{summaries,0,activity,0,activeSeconds}' = '80'
  and :'audited_view'::jsonb #>> '{summaries,0,assignments,0,firstAttemptAccuracy}' = '0',
  'Audited school dashboard and export read the same A-only persisted rollup'
);

reset role;
select pg_temp.expect(
  (select count(*) = 4 and count(distinct action) = 2 from school.data_access_log
    where actor_id = :'teacher' and subject_id = :'student' and class_id = :'class_a' and target_language = 'fr')
  and not has_table_privilege('service_role', 'school.data_access_log', 'INSERT')
  and not has_table_privilege('authenticated', 'school.class_record_rollups', 'SELECT'),
  'S08 writes all four exact-scope audits; private view and audit cannot be bypassed'
);

insert into school.class_memberships (class_id, actor_id, role, age_band, valid_from)
values (:'class_a', :'b_student', 'student', '18_plus', :'term_start');
select public.resolve_classroom_progress_grant(:'teacher', :'class_a', null, true, true, true, :'view_at') as expanded_grant \gset

create function public.classroom_progress_fixture_reject_audit() returns trigger language plpgsql as $$
begin
  if new.subject_id = '25000000-0000-4000-8000-000000000005' then return null; end if;
  return new;
end;
$$;
create trigger classroom_progress_fixture_reject_audit before insert on school.data_access_log
for each row execute function public.classroom_progress_fixture_reject_audit();

create function pg_temp.expect_audit_failure(p_sql text) returns text language plpgsql as $$
begin
  execute p_sql;
  raise exception 'FAILED: audit failure should withhold date-filtered snapshot';
exception when sqlstate 'OK550' then
  return 'Second audit failure withholds the date-filtered snapshot';
end;
$$;

set local role authenticated;
select pg_temp.expect_audit_failure(format(
  'select public.confirm_classroom_progress_read(%L, null, ''fr'', %L, %L, true, %L)',
  :'class_a', :'date_from', :'date_until', :'expanded_grant'::jsonb ->> 'revision'
));
reset role;
select pg_temp.expect((select count(*) = 4 from school.data_access_log where class_id = :'class_a'),
  'When one subject audit fails, earlier audits in that confirmation roll back');
drop trigger classroom_progress_fixture_reject_audit on school.data_access_log;
drop function public.classroom_progress_fixture_reject_audit();

set local role service_role;
update school.class_memberships set revoked_at = :'view_at' where id = :'a_grant';
select pg_temp.expect(
  public.resolve_classroom_progress_grant(:'student', :'class_a', null, false, false, false, :'view_at') is null
  and public.resolve_classroom_progress_grant(:'student', :'class_b', null, false, false, false, :'view_at') is not null
  and public.resolve_classroom_progress_grant(:'teacher', :'class_a', null, true, true, true, :'view_at') ->> 'revision' <> (:'grant'::jsonb ->> 'revision'),
  'Revoking A changes the scoped teacher revision and keeps B available'
);
set local role authenticated;
select pg_temp.expect(
  not public.confirm_classroom_progress_read(
    :'class_a', null, 'fr', :'date_from', :'date_until', true, :'expanded_grant'::jsonb ->> 'revision'
  ),
  'A gathered snapshot with the old revision cannot be delivered after revocation'
);
set local role service_role;

update public.classrooms set lifecycle_state = 'archiving' where id = :'class_a';
select pg_temp.expect(
  public.resolve_classroom_progress_grant(:'teacher', :'class_a', null, true, true, true, :'view_at') is null
  and public.read_classroom_progress_snapshot(:'class_a', 'fr', array[:'student'::uuid], '{}'::jsonb, :'date_from', :'date_until', :'view_at') is null,
  'Archiving rejects both grant and snapshot before reconciliation completes'
);
update public.classrooms set lifecycle_state = 'archived' where id = :'class_a';
select pg_temp.expect(
  public.resolve_classroom_progress_grant(:'teacher', :'class_a', null, true, true, true, :'view_at') is null,
  'An early archived class cannot be read during term'
);
select pg_temp.expect(
  public.read_classroom_progress_snapshot(
    :'class_b', 'fr', array[:'student'::uuid], '{}'::jsonb, :'date_from', :'date_until', :'view_at'
  ) #>> '{activity,0,activeSeconds}' = '400',
  'The same learner retains independently credited B time after A revocation and archive'
);
reset role;
select pg_temp.expect(
  (select count(*) = 1 and min((properties->>'activeSeconds')::integer) = 999
    from public.events where user_id = :'student' and target_language = 'fr'
      and properties->>'itemId' = 'synthetic-item'),
  'Class reads, exports, revocation and archive preserve the same Personal event'
);
\endif
commit;
