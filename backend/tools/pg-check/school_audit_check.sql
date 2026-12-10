-- Synthetic actors and rollups. Run against the real 0048 and 0050 authority.
\set school 'a0000000-0000-4000-8000-000000000000'
\set adult 'a0000000-0000-4000-8000-000000000001'
\set teacher 'a0000000-0000-4000-8000-000000000002'
\set classmate 'a0000000-0000-4000-8000-000000000003'
\set teen 'a0000000-0000-4000-8000-000000000004'
\set class_a 'a0000000-0000-4000-8000-00000000000a'
\set class_b 'a0000000-0000-4000-8000-00000000000b'

create function public.fixture_assert(p_ok boolean, p_case text) returns text language plpgsql as $$
begin
  if p_ok is distinct from true then raise exception 'failed: %', p_case; end if;
  return p_case;
end;
$$;
create function public.fixture_expect_error(p_query text, p_code text, p_case text) returns text language plpgsql as $$
begin
  execute p_query;
  raise exception 'expected %: %', p_code, p_case;
exception when others then
  if sqlstate <> p_code then raise; end if;
  return p_case;
end;
$$;
create function public.fixture_auth(p_actor uuid, p_aal text, p_mfa_age interval default null) returns void language sql as $$
  select set_config('request.jwt.claim.sub', p_actor::text, false);
  select set_config('request.jwt.claims', jsonb_build_object('sub', p_actor, 'aal', p_aal, 'is_anonymous', false,
    'amr', jsonb_build_array(jsonb_build_object('method', 'totp',
      'timestamp', floor(extract(epoch from statement_timestamp() - p_mfa_age)))))::text, false);
$$;

insert into auth.users (id) values (:'adult'), (:'teacher'), (:'classmate'), (:'teen');
insert into school.orgs (id, kind) values (:'school', 'school');
insert into school.class_memberships (class_id, actor_id, role, age_band, valid_from) values
  (:'class_a', :'adult', 'student', '18_plus', now() - interval '2 days'),
  (:'class_b', :'adult', 'student', '18_plus', now() - interval '2 days'),
  (:'class_a', :'teacher', 'teacher', null, now() - interval '2 days'),
  (:'class_b', :'classmate', 'student', '18_plus', now() - interval '2 days'),
  (:'class_a', :'teen', 'student', '13_17', now() - interval '2 days');

set role authenticated;
select public.fixture_auth(:'adult', 'aal1');
select public.fixture_assert(public.school_resolve_scope(null, 'fr')->>'ageTier' = 'unknown', 'missing Personal age stays unknown');
select public.fixture_expect_error(format('select public.school_resolve_scope(%L, ''fr'')', :'class_a'),
  'OK403', 'unpublished class lifecycle denies a direct route');
select public.fixture_expect_error('select public.school_resolve_scope(null, ''fr'', true)',
  'OK463', 'missing Personal age denies adult route');
reset role;

create table school.fixture_classes (
  class_id uuid primary key, org_id uuid, target_language text, status text,
  term_start timestamptz, term_end timestamptz, policy_revision text
);
insert into school.fixture_classes values
  (:'class_a', :'school', 'fr', 'active', now() - interval '3 days', now() + interval '1 day', 'a-1'),
  (:'class_b', :'school', 'fr', 'active', now() - interval '3 days', now() + interval '1 day', 'b-1');
create or replace view school.roster_class_lifecycle as select * from school.fixture_classes;
create or replace view school.personal_age_scope as
select id as actor_id, case when id = 'a0000000-0000-4000-8000-000000000004' then '13_17' else '18_plus' end as age_tier,
       'age-1'::text as revision from auth.users;

set role authenticated;
select public.fixture_auth(:'adult', 'aal1');
select public.fixture_assert(public.school_resolve_scope(null, 'fr', true) @> '{"workspaceId":"personal","ageTier":"18_plus","classId":null}',
  'adult French Personal is an independent scope');
select public.fixture_assert(public.school_resolve_scope(null, 'fr')->'grantId' = 'null'::jsonb,
  'Personal carries no school grant');
select public.fixture_assert(public.school_resolve_scope(:'class_a', 'fr', true) @> jsonb_build_object(
  'workspaceId', :'class_a', 'schoolId', :'school', 'actorId', :'adult', 'targetLanguage', 'fr', 'effectiveRole', 'student', 'ageTier', '18_plus'),
  'restored A route resolves exact adult learner scope');
select public.fixture_assert(public.school_resolve_scope(:'class_a', 'fr')->>'grantId' is not null,
  'resolved class scope supplies the exact grant ID');
select public.fixture_assert(public.school_resolve_scope(:'class_b', 'fr', true) @> jsonb_build_object(
  'workspaceId', :'class_b', 'targetLanguage', 'fr', 'effectiveRole', 'student'), 'same login and target resolve independent B');
select public.fixture_assert(public.school_resolve_scope(:'class_a', 'fr')->>'revision' <>
  public.school_resolve_scope(:'class_b', 'fr')->>'revision', 'same-language classes have different server revisions');
select public.school_resolve_scope(:'class_a', 'fr')->>'revision' as a_revision \gset
reset role;
update school.fixture_classes set policy_revision = 'a-2' where class_id = :'class_a';
set role authenticated;
select public.fixture_assert(public.school_resolve_scope(:'class_a', 'fr')->>'revision' <> :'a_revision', 'policy update changes server revision');
select public.fixture_expect_error(format('select public.school_resolve_scope(%L, ''es'')', :'class_a'), 'OK403', 'wrong target denied');
select public.fixture_auth(:'teen', 'aal1');
select public.fixture_assert(public.school_resolve_scope(:'class_a', 'fr')->>'ageTier' = '13_17', 'college membership preserves teen age tier');
select public.fixture_expect_error(format('select public.school_resolve_scope(%L, ''fr'', true)', :'class_a'),
  'OK463', 'adult route denied for college teen');
select public.fixture_expect_error('select public.school_resolve_scope(null, ''fr'', true)', 'OK463', 'adult Personal route denied for teen');
select public.fixture_auth(:'classmate', 'aal1');
select public.fixture_assert(public.school_resolve_scope(:'class_b', 'fr')->>'workspaceId' = :'class_b',
  'B-only classmate can open B');
select public.fixture_expect_error(format('select public.school_resolve_scope(%L, ''fr'')', :'class_a'), 'OK403', 'B-only classmate denied A');
select public.fixture_expect_error(format('select public.school_student_record(%L, ''fr'', %L, ''read'', ''self_progress'')',
  :'class_a', :'adult'), 'OK403', 'unauthorized subject denied before touching records');
select public.fixture_auth(:'teacher', 'aal2', interval '1 minute');
select public.fixture_expect_error(format('select public.school_student_record(%L, ''fr'', %L, ''read'', ''instruction'')',
  :'class_a', :'adult'), 'OK551', 'rollup provider unavailable fails closed');
reset role;
select public.fixture_assert((select count(*) from school.data_access_log) = 0, 'denials and unavailable records commit no audit row');

create sequence school.fixture_record_reads;
create table school.fixture_activity (origin_class_id uuid, subject_id uuid, target_language text, summary jsonb);
insert into school.fixture_activity values
  (:'class_a', :'adult', 'fr', '{"speakMinutes":6}'),
  (:'class_b', :'adult', 'fr', '{"speakMinutes":24}'),
  (null, :'adult', 'fr', '{"speakMinutes":99}');
create or replace view school.class_record_rollups as
select origin_class_id, subject_id, target_language,
       summary || jsonb_build_object('readSequence', nextval('school.fixture_record_reads')) as summary
from school.fixture_activity;
create or replace function school.class_record_rollups_ready() returns boolean language sql stable as $$ select true $$;

set role authenticated;
select public.fixture_auth(:'classmate', 'aal2', interval '1 minute');
select public.fixture_expect_error(format('select public.school_student_record(%L, ''fr'', %L, ''read'', ''instruction'')',
  :'class_a', :'adult'), 'OK403', 'AAL2 alone does not let B learner read A');
select public.fixture_auth(:'teacher', 'aal1');
select public.fixture_expect_error(format('select public.school_student_record(%L, ''fr'', %L, ''read'', ''instruction'')',
  :'class_a', :'adult'), 'OK403', 'teacher record read requires MFA');
select public.fixture_auth(:'teacher', 'aal2', interval '15 minutes');
select public.fixture_expect_error(format('select public.school_student_record(%L, ''fr'', %L, ''export'', ''gradebook'')',
  :'class_a', :'adult'), 'OK428', 'stale MFA cannot export');
select public.fixture_expect_error(format('select public.school_student_record(%L, ''fr'', %L, ''read'', ''instruction'')',
  :'class_a', :'classmate'), 'OK403', 'teacher cannot see B-only subject in A');
select public.fixture_expect_error(format('select public.school_student_record(%L, ''fr'', %L, ''read'', ''instruction'')',
  :'class_b', :'adult'), 'OK403', 'teacher cannot view another French class');
select public.fixture_expect_error(format('select public.school_student_record(%L, ''es'', %L, ''read'', ''instruction'')',
  :'class_a', :'adult'), 'OK403', 'record RPC rejects wrong target');
select public.fixture_expect_error(format('select public.school_student_record(null, ''fr'', %L, ''read'', ''instruction'')', :'adult'),
  'OK400', 'record RPC cannot operate on Personal');
select public.fixture_expect_error(format('select public.school_student_record(%L, ''fr'', %L, ''read'', ''secret-url'')',
  :'class_a', :'adult'), 'OK400', 'record RPC rejects unrestricted reason');
select set_config('request.headers', '{"prefer":"return=representation, tx = rollback"}', false) \gset
select public.fixture_expect_error(format('select public.school_student_record(%L, ''fr'', %L, ''read'', ''instruction'')',
  :'class_a', :'adult'), 'OK400', 'record RPC rejects a request to roll back its audit');
select set_config('request.headers', '', false) \gset
reset role;
select public.fixture_assert((select not is_called from school.fixture_record_reads), 'denials did not read any school summary');

set role authenticated;
select public.fixture_assert(public.school_student_record(:'class_a', 'fr', :'adult', 'read', 'instruction') @>
  jsonb_build_object('effectiveRole', 'teacher', 'workspaceId', :'class_a', 'summaries', '[{"speakMinutes":6}]'::jsonb),
  'teacher read shows only exact class French rollup');
select public.fixture_auth(:'teacher', 'aal2', interval '1 minute');
select public.fixture_assert(public.school_student_record(:'class_a', 'fr', :'adult', 'export', 'gradebook') @>
  jsonb_build_object('effectiveRole', 'teacher', 'workspaceId', :'class_a', 'summaries', '[{"speakMinutes":6}]'::jsonb),
  're-authenticated export shows only exact class French rollup');
select public.fixture_expect_error('select * from school.data_access_log', '42501', 'authenticated callers cannot browse audit');
select public.fixture_expect_error('select * from school.class_record_rollups', '42501', 'authenticated callers cannot bypass audit');
reset role;
select public.fixture_assert((select count(*) = 2 and count(*) filter (where actor_id = :'teacher' and subject_id = :'adult'
  and school_id = :'school' and class_id = :'class_a' and target_language = 'fr' and accessed_at is not null
  and ((action = 'read' and reason = 'instruction') or (action = 'export' and reason = 'gradebook'))) = 2
  from school.data_access_log), 'teacher read and export wrote two exact-scope metadata-only rows');
select public.fixture_assert((select last_value from school.fixture_record_reads) = 2,
  'only A rows were read; B and Personal Speak contributed zero rows');

create function school.fixture_drop_audit_insert() returns trigger language plpgsql as $$ begin return null; end $$;
create trigger fixture_drop_audit_insert before insert on school.data_access_log for each row execute function school.fixture_drop_audit_insert();
set role authenticated;
select public.fixture_expect_error(format('select public.school_student_record(%L, ''fr'', %L, ''read'', ''instruction'')',
  :'class_a', :'adult'), 'OK550', 'silent audit insert failure denies read');
select public.fixture_expect_error(format('select public.school_student_record(%L, ''fr'', %L, ''export'', ''gradebook'')',
  :'class_a', :'adult'), 'OK550', 'silent audit insert failure denies export');
reset role;
drop trigger fixture_drop_audit_insert on school.data_access_log;
select public.fixture_assert((select last_value from school.fixture_record_reads) = 2 and (select count(*) from school.data_access_log) = 2,
  'audit failure disclosed no records and committed no audit row');

update school.class_memberships set revoked_at = clock_timestamp() where class_id = :'class_a' and actor_id = :'teacher';
set role authenticated;
select public.fixture_expect_error(format('select public.school_student_record(%L, ''fr'', %L, ''export'', ''gradebook'')',
  :'class_a', :'adult'), 'OK403', 'export retry after grant revocation denied');
select public.fixture_expect_error(format('select public.school_resolve_scope(%L, ''fr'')', :'class_a'),
  'OK403', 'restored route rechecks revoked membership');
reset role;
set role service_role;
select public.fixture_expect_error('select count(*) from school.data_access_log', '42501', 'service role cannot browse audit directly');
select public.fixture_expect_error('insert into school.data_access_log default values', '42501', 'service role cannot forge audit directly');
select public.fixture_expect_error('select count(*) from school.class_record_rollups', '42501', 'service role cannot bypass audit directly');
reset role;
select public.fixture_expect_error('update school.data_access_log set reason = reason', 'P0001', 'append-only trigger prevents update');
select public.fixture_expect_error('delete from school.data_access_log', 'P0001', 'append-only trigger prevents delete');
select public.fixture_expect_error('truncate school.data_access_log', 'P0001', 'append-only trigger prevents truncate');
