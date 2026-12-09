\set ON_ERROR_STOP on
create schema roster_test;
create function roster_test.check(p_ok boolean, p_case text) returns text language plpgsql as $$
begin
  if p_ok is not true then raise exception 'FAILED: %', p_case; end if;
  return p_case;
end;
$$;
grant usage on schema roster_test to authenticated;

set role service_role;
do $$
begin
  perform school.enroll_student(
    '30000000-0000-0000-0000-000000000001',
    '20000000-0000-0000-0000-000000000002',
    'fr', '10000000-0000-0000-0000-000000000001',
    '45000000-0000-0000-0000-000000000001', '18_plus'
  );
  raise exception 'enrollment unexpectedly available without a classroom relation';
exception when sqlstate 'OK503' then null;
end;
$$;
reset role;

insert into auth.users (id) values
  ('10000000-0000-0000-0000-000000000001'), -- adult student, teacher and school admin
  ('10000000-0000-0000-0000-000000000002'), -- only enrolled in French B
  ('10000000-0000-0000-0000-000000000003'), -- enrolled teenager
  ('10000000-0000-0000-0000-000000000004'), -- substitute
  ('10000000-0000-0000-0000-000000000005'), -- support
  ('10000000-0000-0000-0000-000000000006'), -- district admin
  ('10000000-0000-0000-0000-000000000007'), -- under 13
  ('10000000-0000-0000-0000-000000000008'), -- co-teacher
  ('10000000-0000-0000-0000-000000000009'); -- student with no verified age

insert into school.orgs (id, kind) values ('20000000-0000-0000-0000-000000000001', 'district');
insert into school.orgs (id, kind, district_id) values
  ('20000000-0000-0000-0000-000000000002', 'school', '20000000-0000-0000-0000-000000000001'),
  ('20000000-0000-0000-0000-000000000003', 'school', null);

insert into school.org_memberships (org_id, actor_id, role, valid_from) values
  ('20000000-0000-0000-0000-000000000002', '10000000-0000-0000-0000-000000000001', 'school_admin', statement_timestamp() - interval '7 days'),
  ('20000000-0000-0000-0000-000000000001', '10000000-0000-0000-0000-000000000006', 'district_admin', statement_timestamp() - interval '7 days');

create table roster_test.classes (
  class_id uuid primary key,
  org_id uuid references school.orgs (id),
  target_language text not null,
  status text not null,
  term_start timestamptz not null,
  term_end timestamptz not null,
  policy_revision text
);
insert into roster_test.classes values
  ('30000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000002', 'fr', 'active', statement_timestamp() - interval '7 days', statement_timestamp() + interval '7 days', 'policy-1'),
  ('30000000-0000-0000-0000-000000000002', '20000000-0000-0000-0000-000000000002', 'fr', 'active', statement_timestamp() - interval '7 days', statement_timestamp() + interval '7 days', 'policy-2'),
  ('30000000-0000-0000-0000-000000000003', '20000000-0000-0000-0000-000000000003', 'fr', 'active', statement_timestamp() - interval '7 days', statement_timestamp() + interval '7 days', 'policy-3');

insert into school.class_memberships (id, class_id, actor_id, role, age_band, valid_from) values
  ('40000000-0000-0000-0000-000000000001', '30000000-0000-0000-0000-000000000001', '10000000-0000-0000-0000-000000000001', 'student', '18_plus', statement_timestamp() - interval '3 days'),
  ('40000000-0000-0000-0000-000000000002', '30000000-0000-0000-0000-000000000002', '10000000-0000-0000-0000-000000000001', 'student', '18_plus', statement_timestamp() - interval '3 days'),
  ('40000000-0000-0000-0000-000000000003', '30000000-0000-0000-0000-000000000001', '10000000-0000-0000-0000-000000000001', 'teacher', null, statement_timestamp() - interval '3 days'),
  ('40000000-0000-0000-0000-000000000004', '30000000-0000-0000-0000-000000000002', '10000000-0000-0000-0000-000000000002', 'student', '18_plus', statement_timestamp() - interval '3 days'),
  ('40000000-0000-0000-0000-000000000005', '30000000-0000-0000-0000-000000000001', '10000000-0000-0000-0000-000000000003', 'student', '13_17', statement_timestamp() - interval '3 days'),
  ('40000000-0000-0000-0000-000000000006', '30000000-0000-0000-0000-000000000001', '10000000-0000-0000-0000-000000000007', 'student', 'under_13', statement_timestamp() - interval '3 days'),
  ('40000000-0000-0000-0000-000000000007', '30000000-0000-0000-0000-000000000001', '10000000-0000-0000-0000-000000000008', 'co_teacher', null, statement_timestamp() - interval '3 days'),
  ('40000000-0000-0000-0000-000000000008', '30000000-0000-0000-0000-000000000001', '10000000-0000-0000-0000-000000000009', 'student', null, statement_timestamp() - interval '3 days');

select roster_test.check(not exists (
  select 1 from school.roster_grants('10000000-0000-0000-0000-000000000001', true, statement_timestamp())
), 'No memberships before the lifecycle adapter');

-- Synthetic class lifecycle replaces the empty adapter until Session 10 provides it.
create or replace view school.roster_class_lifecycle as
select class_id, org_id, target_language, status, term_start, term_end, policy_revision from roster_test.classes;

select school.issue_substitute_grant(
  '30000000-0000-0000-0000-000000000001', '10000000-0000-0000-0000-000000000004',
  statement_timestamp() - interval '1 hour'
);
insert into school.support_class_grants (class_id, org_id, actor_id, reason, valid_from, valid_until)
values ('30000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000002',
        '10000000-0000-0000-0000-000000000005', 'Synthetic support incident',
        statement_timestamp() - interval '1 hour', statement_timestamp() + interval '1 hour');

-- A parent marker in a synthetic JWT has no authority in school roles.
select roster_test.check(
  not has_schema_privilege('authenticated', 'school', 'USAGE')
  and not has_table_privilege('authenticated', 'school.class_memberships', 'SELECT')
  and not has_function_privilege('anon', 'public.school_workspace_grants()', 'EXECUTE')
  and not has_function_privilege('authenticated', 'school.roster_record_grant(uuid,boolean,timestamptz,text,uuid,uuid)', 'EXECUTE'),
  'Authenticated clients use the current-grant RPC and cannot query private authority or nominate an actor'
);

set role authenticated;
set request.jwt.claim.sub = '10000000-0000-0000-0000-000000000001';
set request.jwt.claims = '{"aal":"aal2","is_anonymous":false,"roles":["parent"]}';
select roster_test.check((select count(*) = 2 from public.school_workspace_grants()
  where target_language = 'fr' and role = 'student'), 'Adult selects French A and B independently');
select roster_test.check(public.school_class_grant(
  '40000000-0000-0000-0000-000000000003', '30000000-0000-0000-0000-000000000001', 'fr', 'teacher', 'read_class'
), 'Parent and teacher can read assigned A as teacher');
select roster_test.check(not public.school_class_grant(
  '40000000-0000-0000-0000-000000000003', '30000000-0000-0000-0000-000000000001', 'fr', 'parent', 'read_class'
), 'Parent role cannot use teacher grant');
select roster_test.check(not public.school_class_grant(
  '40000000-0000-0000-0000-000000000003', '30000000-0000-0000-0000-000000000002', 'fr', 'teacher', 'read_class'
), 'Teacher grant for A cannot read B');
select roster_test.check(not public.school_class_grant(
  '40000000-0000-0000-0000-000000000001', '30000000-0000-0000-0000-000000000001', 'es', 'student', 'use_workspace'
), 'Route denies a target-language mismatch');
set request.jwt.claims = '{"aal":"aal1","is_anonymous":false}';
select roster_test.check((select count(*) = 2 and bool_and(role = 'student')
  from public.school_workspace_grants()), 'Single-factor login keeps student grants only');

set request.jwt.claim.sub = '10000000-0000-0000-0000-000000000002';
select roster_test.check(not public.school_class_grant(
  '40000000-0000-0000-0000-000000000001', '30000000-0000-0000-0000-000000000001', 'fr', 'student', 'read_class'
), 'B-only classmate cannot use an A enrollment ID');

set request.jwt.claim.sub = '10000000-0000-0000-0000-000000000003';
select roster_test.check((select count(*) = 1 and bool_and(age_band = '13_17')
  from public.school_workspace_grants()), 'Teen university enrollee keeps the teen policy input');
set request.jwt.claims = '{"aal":"aal1","is_anonymous":true}';
select roster_test.check(not exists (select 1 from public.school_workspace_grants()), 'Anonymous session cannot select a school workspace');

set request.jwt.claims = '{"aal":"aal1","is_anonymous":false}';
set request.jwt.claim.sub = '10000000-0000-0000-0000-000000000007';
select roster_test.check(not exists (select 1 from public.school_workspace_grants()), 'Under-13 student is withheld from the main-backend selector');
set request.jwt.claim.sub = '10000000-0000-0000-0000-000000000009';
select roster_test.check(not exists (select 1 from public.school_workspace_grants()), 'Unknown age is withheld from the main-backend selector');

set request.jwt.claim.sub = '10000000-0000-0000-0000-000000000004';
set request.jwt.claims = '{"aal":"aal2","is_anonymous":false}';
select roster_test.check((select count(*) = 1 and bool_and(
  public.school_class_grant(grant_id, class_id, target_language, role, 'read_class')
  and public.school_class_grant(grant_id, class_id, target_language, role, 'post_announcement')
  and not public.school_class_grant(grant_id, class_id, target_language, role, 'manage_class')
) from public.school_workspace_grants()), 'Current substitute may read A and announce, with no management');

reset role;
select roster_test.check((select valid_until = valid_from + interval '72 hours'
  from school.class_memberships where role = 'substitute'), 'Substitute defaults to exactly 72 hours');
select roster_test.check(not exists (
  select 1 from school.class_memberships m
  cross join lateral school.roster_grants(m.actor_id, true, m.valid_until) g
  where m.role = 'substitute'
), 'Substitute automatically loses access at exact expiration');
select roster_test.check(school.roster_record_grant(
  '10000000-0000-0000-0000-000000000004', true, statement_timestamp(), 'substitute',
  '30000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000002'
) is null, 'Substitute cannot read individual education records');
select roster_test.check(school.roster_record_grant(
  '10000000-0000-0000-0000-000000000001', true, statement_timestamp(), 'school_admin',
  '30000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000002'
) is not null, 'School admin may request an audited record in their own school');
select roster_test.check(school.roster_record_grant(
  '10000000-0000-0000-0000-000000000001', true, statement_timestamp(), 'school_admin',
  '30000000-0000-0000-0000-000000000003', '20000000-0000-0000-0000-000000000003'
) is null, 'School admin role does not extend to another school');
select roster_test.check(school.roster_record_grant(
  '10000000-0000-0000-0000-000000000001', true, statement_timestamp(), 'teacher',
  '30000000-0000-0000-0000-000000000002', '20000000-0000-0000-0000-000000000002'
) is null, 'School admin cannot substitute for the requested teacher role');
select roster_test.check(school.roster_aggregate_grant(
  '10000000-0000-0000-0000-000000000006', true, statement_timestamp(), 'district_admin',
  '20000000-0000-0000-0000-000000000001'
) is not null and school.roster_record_grant(
  '10000000-0000-0000-0000-000000000006', true, statement_timestamp(), 'district_admin',
  '30000000-0000-0000-0000-000000000001', '20000000-0000-0000-0000-000000000002'
) is null, 'District admin gets aggregate authority but no individual record authority');

select roster_test.check(school.roster_record_grant(
  g.actor_id, true, g.valid_from, 'support', g.class_id, g.org_id
) = g.id and school.roster_record_grant(
  g.actor_id, true, g.valid_until, 'support', g.class_id, g.org_id
) is null and school.roster_record_grant(
  g.actor_id, true, g.valid_from, 'support', '30000000-0000-0000-0000-000000000002', g.org_id
) is null, 'Support break-glass is exact-class and time-limited') from school.support_class_grants g;

select roster_test.check((select count(*) = 1 and bool_and(access = 'historical')
  from school.roster_grants('10000000-0000-0000-0000-000000000008', true, c.term_end)
  where class_id = c.class_id
) and not exists (
  select 1 from school.roster_grants('10000000-0000-0000-0000-000000000008', true, c.term_end + interval '720 hours')
), 'Co-teacher has a separate 30-day historical record grant at term end')
from roster_test.classes c where c.class_id = '30000000-0000-0000-0000-000000000001';

update roster_test.classes set status = 'archived' where class_id = '30000000-0000-0000-0000-000000000001';
select roster_test.check(not exists (
  select 1
  from school.roster_grants('10000000-0000-0000-0000-000000000008', true, c.term_end - interval '1 second')
) and exists (
  select 1
  from school.roster_grants('10000000-0000-0000-0000-000000000008', true, c.term_end)
  where access = 'historical'
), 'Completed archive never reopens A and permits only eligible class records after term')
from roster_test.classes c where c.class_id = '30000000-0000-0000-0000-000000000001';

update roster_test.classes set status = 'reconciling' where class_id = '30000000-0000-0000-0000-000000000001';
select roster_test.check(
  array(select class_id from school.roster_grants('10000000-0000-0000-0000-000000000001', true, statement_timestamp()))
    = array['30000000-0000-0000-0000-000000000002'::uuid], 'Incomplete archive withholds A and leaves B live'
);
update roster_test.classes set status = 'active', policy_revision = null
where class_id = '30000000-0000-0000-0000-000000000001';
select roster_test.check(not exists (
  select 1 from school.roster_grants('10000000-0000-0000-0000-000000000001', true, statement_timestamp())
  where class_id = '30000000-0000-0000-0000-000000000001'
), 'Class policy is unavailable until lifecycle publishes its revision');
update roster_test.classes set policy_revision = 'policy-1' where class_id = '30000000-0000-0000-0000-000000000001';

update school.class_memberships set revoked_at = statement_timestamp()
where id = '40000000-0000-0000-0000-000000000001';
update school.class_memberships set valid_until = statement_timestamp()
where role = 'substitute';

do $$
begin
  update school.class_memberships set revoked_at = null
  where id = '40000000-0000-0000-0000-000000000001';
  raise exception 'revoked grant could be reactivated';
exception when raise_exception then
  if SQLERRM <> 'issue a new roster grant' then raise; end if;
end
$$;
select 'Revoked grant ID cannot be reactivated' as check;
