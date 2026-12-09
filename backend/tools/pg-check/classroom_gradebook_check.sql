\set ON_ERROR_STOP on

create function pg_temp.expect(p_ok boolean, p_case text) returns text language plpgsql as $$
begin
  if p_ok is not true then raise exception 'FAILED: %', p_case; end if;
  return p_case;
end;
$$;

\set a '10000000-0000-4000-8000-0000000000a1'
\set b '10000000-0000-4000-8000-0000000000b1'
\set teacher '25000000-0000-4000-8000-000000000002'
\set student '25000000-0000-4000-8000-000000000004'
\set other '25000000-0000-4000-8000-000000000005'
\set a_student_grant '25000000-0000-4000-8000-000000000009'
\set b_staff_grant '25000000-0000-4000-8000-00000000001a'
\set replacement '25000000-0000-4000-8000-00000000001b'
\set job '26000000-0000-4000-8000-000000000001'
\set staff_job '26000000-0000-4000-8000-000000000002'
\set expiry_job '26000000-0000-4000-8000-000000000003'

select id as a_staff_grant from school.class_memberships where actor_id = :'teacher' and class_id = :'a' and role = 'teacher' \gset
select
  (current_date - 7)::text as date_from,
  (current_date - 2)::text as date_until,
  (current_date - 1)::text as changed_until,
  (current_date - 3)::text as later_activity
\gset

insert into school.class_memberships (id, class_id, actor_id, role, valid_from)
values (:'b_staff_grant', :'b', :'teacher', 'teacher', current_date - 8);

select pg_temp.expect(
  not has_function_privilege('authenticated', 'public.generate_classroom_gradebook(jsonb)', 'execute')
  and not has_function_privilege('authenticated', 'public.check_classroom_gradebook_delivery(jsonb)', 'execute')
  and not has_function_privilege('service_role', 'public.authorize_classroom_gradebook(uuid,uuid,uuid,uuid,timestamptz,timestamptz)', 'execute')
  and not has_table_privilege('service_role', 'school.classroom_gradebook_delegations', 'select'),
  'Signed-in issuance and worker execution have distinct privileges; replay storage is private'
);

set role authenticated;
select set_config('request.jwt.claim.sub', :'teacher', false) \gset
select set_config('request.jwt.claims', '{"aal":"aal1","is_anonymous":false}', false) \gset
select pg_temp.expect(
  public.authorize_classroom_gradebook(:'job', :'a_staff_grant', :'a', null, :'date_from', :'date_until') is null,
  'AAL1 cannot delegate progress'
);
select set_config('request.jwt.claims', jsonb_build_object(
  'aal','aal2','is_anonymous',false,'amr',jsonb_build_array(jsonb_build_object(
    'method','totp','timestamp',extract(epoch from statement_timestamp() - interval '10 minutes')
  ))
)::text, false) \gset
select pg_temp.expect(
  public.authorize_classroom_gradebook(:'job', :'a_staff_grant', :'a', null, :'date_from', :'date_until') is null,
  'Stale TOTP cannot delegate progress'
);
select set_config('request.jwt.claims', jsonb_build_object(
  'aal','aal2','is_anonymous',false,'amr',jsonb_build_array(jsonb_build_object(
    'method','totp','timestamp',extract(epoch from statement_timestamp() - interval '1 minute')
  ))
)::text, false) \gset
select pg_temp.expect(
  public.authorize_classroom_gradebook(:'job', :'b_staff_grant', :'a', null, :'date_from', :'date_until') is null
  and public.authorize_classroom_gradebook(:'job', :'a_staff_grant', :'a', :'other', :'date_from', :'date_until') is null
  and public.authorize_classroom_gradebook(:'job', :'a_staff_grant', :'a', null, current_date - 30, :'date_until') is null,
  'Issuance refuses a mismatched grant, out-of-roster subject, and out-of-term window'
);
reset role;

-- Two students let the fault case prove that the first audit also rolls back.
insert into school.class_memberships (class_id, actor_id, role, age_band, valid_from)
values (:'a', :'other', 'student', '18_plus', current_date - 8);

set role authenticated;
select public.authorize_classroom_gradebook(:'job', :'a_staff_grant', :'a', null, :'date_from', :'date_until') as binding \gset
select pg_temp.expect(
  :'binding'::jsonb ->> 'actorId' = :'teacher' and :'binding'::jsonb ->> 'grantId' = :'a_staff_grant'
  and :'binding'::jsonb -> 'subjectIds' = jsonb_build_array(:'student'::text, :'other'::text)
  and public.authorize_classroom_gradebook(:'job', :'a_staff_grant', :'a', null, :'date_from', :'date_until') = :'binding'::jsonb,
  'Lost authorization response replays the original actor, grant, class, two subjects and unchanged expiry'
);
select pg_temp.expect(
  public.authorize_classroom_gradebook(:'job', :'a_staff_grant', :'a', null, :'date_from', :'changed_until') is null
  and public.authorize_classroom_gradebook(:'job', :'a_staff_grant', :'a', :'student', :'date_from', :'date_until') is null
  and public.authorize_classroom_gradebook(:'job', :'b_staff_grant', :'b', null, :'date_from', :'date_until') is null,
  'The signed caller cannot rebind the original job to a new window, subject scope, or class'
);
reset role;

set role service_role;
select pg_temp.expect(
  not public.check_classroom_gradebook_delivery(:'binding'::jsonb)
  and public.generate_classroom_gradebook(:'binding'::jsonb || jsonb_build_object('classId', :'b')) is null
  and public.generate_classroom_gradebook(:'binding'::jsonb || jsonb_build_object('grantId', :'b_staff_grant')) is null
  and public.generate_classroom_gradebook(:'binding'::jsonb || jsonb_build_object('actorId', :'other')) is null
  and public.generate_classroom_gradebook(:'binding'::jsonb || jsonb_build_object('until', :'changed_until')) is null
  and public.generate_classroom_gradebook(:'binding'::jsonb || jsonb_build_object('subjectIds', jsonb_build_array(:'student'))) is null
  and public.generate_classroom_gradebook(:'binding'::jsonb || jsonb_build_object('studentId', :'other')) is null
  and public.generate_classroom_gradebook(:'binding'::jsonb || jsonb_build_object('jobId', 'bad-uuid')) is null,
  'The worker cannot deliver before generation or substitute the original job, actor, grant, class, dates or subjects'
);
reset role;

create function pg_temp.fail_gradebook_audit() returns trigger language plpgsql as $$
begin
  if new.subject_id = '25000000-0000-4000-8000-000000000005' then return null; end if;
  return new;
end;
$$;
create trigger fail_gradebook_audit before insert on school.data_access_log
for each row execute function pg_temp.fail_gradebook_audit();

create function pg_temp.expect_audit_failure(p_binding jsonb) returns boolean language plpgsql as $$
begin
  perform public.generate_classroom_gradebook(p_binding);
  return false;
exception when sqlstate 'OK550' then return true;
end;
$$;

set role service_role;
select pg_temp.expect(pg_temp.expect_audit_failure(:'binding'),
  'A worker receives audit_unavailable when the second required audit is omitted');
select pg_temp.expect(not public.check_classroom_gradebook_delivery(:'binding'),
  'An audit failure creates no releasable snapshot');
reset role;
select pg_temp.expect((select count(*) = 0 from school.data_access_log)
  and (select snapshot is null from school.classroom_gradebook_delegations where job_id = :'job'),
  'Both the first audit and snapshot roll back when any subject audit fails');
drop trigger fail_gradebook_audit on school.data_access_log;

set role service_role;
select public.generate_classroom_gradebook(:'binding'::jsonb) as generated \gset
select pg_temp.expect(
  :'generated'::jsonb -> 'binding' = :'binding'::jsonb
  and :'generated'::jsonb #>> '{snapshot,assignments,0,firstAttemptAccuracy}' = '0'
  and :'generated'::jsonb #> '{snapshot,assignments,1,firstAttemptAccuracy}' = 'null'::jsonb
  and :'generated'::jsonb #>> '{snapshot,activity,0,activeSeconds}' = '80'
  and public.check_classroom_gradebook_delivery(:'binding'),
  'Retry returns the exact audited A snapshot with zero and missing grades distinct and no Personal or B time'
);
reset role;
select pg_temp.expect(
  (select count(*) = 2 and count(distinct subject_id) = 2 from school.data_access_log
    where actor_id = :'teacher' and class_id = :'a' and action = 'export' and reason = 'gradebook'),
  'A successful generation has exactly one durable audit per original subject'
);

insert into public.classroom_activity_ledger (
  class_id, student_id, grant_id, operation_id, evidence_id, target_language, item_id, activity_mode,
  attempted, completed, accuracy, mastered, active_seconds, occurred_at, accepted_at
) values (
  :'a', :'student', :'a_student_grant', gen_random_uuid(), gen_random_uuid(), 'fr', 'synthetic-item', 'review',
  true, false, null, false, 7, :'later_activity', statement_timestamp()
);
set role service_role;
select pg_temp.expect(
  public.generate_classroom_gradebook(:'binding') = :'generated'::jsonb,
  'Replay of the same authorized job returns the saved result when live progress changes'
);
reset role;
select pg_temp.expect((select count(*) = 2 from school.data_access_log),
  'Replay appends zero further audits');

update school.class_memberships set revoked_at = clock_timestamp() where id = :'a_student_grant';
set role service_role;
select pg_temp.expect(
  not public.check_classroom_gradebook_delivery(:'binding')
  and public.generate_classroom_gradebook(:'binding') is null,
  'Revoking any original subject denies a cached retry and delivery'
);
reset role;

set role authenticated;
select public.authorize_classroom_gradebook(:'staff_job', :'a_staff_grant', :'a', null, :'date_from', :'date_until') as staff_binding \gset
select public.authorize_classroom_gradebook(:'expiry_job', :'a_staff_grant', :'a', null, :'date_from', :'date_until') as expiry_binding \gset
reset role;
set role service_role;
select public.generate_classroom_gradebook(:'staff_binding') is not null as generated_staff \gset
select public.generate_classroom_gradebook(:'expiry_binding') is not null as generated_expiry \gset
select pg_temp.expect(:'generated_staff'::boolean and :'generated_expiry'::boolean, 'Distinct jobs can be authorized for the current subject');
reset role;

-- Move only the fixture expiry clock. The cleanup leaves the original ID tombstone.
update school.classroom_gradebook_delegations set expires_at = clock_timestamp() - interval '1 second'
  where job_id = :'expiry_job';
set role service_role;
select pg_temp.expect(
  not public.check_classroom_gradebook_delivery(:'expiry_binding')
  and public.generate_classroom_gradebook(:'expiry_binding') is null,
  'Expiry independently withholds the stored rows'
);
select public.clear_expired_classroom_gradebooks();
reset role;
select pg_temp.expect(
  (select binding is null and grant_revision is null and snapshot is null
    from school.classroom_gradebook_delegations where job_id = :'expiry_job'),
  'Expiry cleanup removes the private scope and data while retaining the immutable job ID'
);
set role authenticated;
select pg_temp.expect(
  public.authorize_classroom_gradebook(:'expiry_job', :'a_staff_grant', :'a', null, :'date_from', :'date_until') is null,
  'A tombstoned job ID cannot be authorized again'
);
reset role;

update school.class_memberships set revoked_at = clock_timestamp() where id = :'a_staff_grant';
insert into school.class_memberships(id,class_id,actor_id,role,valid_from)
values (:'replacement', :'a', :'teacher', 'co_teacher', current_date - 1);
set role service_role;
select pg_temp.expect(
  not public.check_classroom_gradebook_delivery(:'staff_binding') and public.generate_classroom_gradebook(:'staff_binding') is null,
  'Revoking the original staff grant denies generation and delivery even after another staff grant is issued'
);
reset role;
select pg_temp.expect((select count(*) = 4 from school.data_access_log),
  'Invalid replay, revocation, expiry and denied delivery append no worker audits');
