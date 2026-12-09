-- Isolated S08 + S10 proof. Run after 0048, 0049, 0050 and classroom_fixtures.sql.
\set ON_ERROR_STOP on

begin;

create or replace view school.personal_age_scope as
select id as actor_id,
       case when id = '10000000-0000-4000-8000-000000000107' then '13_17' else '18_plus' end as age_tier,
       'synthetic-age-1'::text as revision
from auth.users;

do $$
declare
  org constant uuid := '10000000-0000-4000-8000-000000000010';
  class_a constant uuid := '10000000-0000-4000-8000-0000000000a1';
  class_b constant uuid := '10000000-0000-4000-8000-0000000000b1';
  teacher constant uuid := '10000000-0000-4000-8000-000000000101';
  co_teacher constant uuid := '10000000-0000-4000-8000-000000000102';
  dual_student constant uuid := '10000000-0000-4000-8000-000000000103';
  b_student constant uuid := '10000000-0000-4000-8000-000000000104';
  parent constant uuid := '10000000-0000-4000-8000-000000000105';
  expired_substitute constant uuid := '10000000-0000-4000-8000-000000000106';
  teen constant uuid := '10000000-0000-4000-8000-000000000107';
  as_of constant timestamptz := '2026-12-08T12:00:00Z';
  actual_now constant timestamptz := statement_timestamp();
  grant_start constant timestamptz := least('2026-09-01T00:00:00Z', actual_now - interval '7 days');
  a_first jsonb;
  a_next jsonb;
  a_grant uuid;
begin
  insert into auth.users (id)
  values (teacher), (co_teacher), (dual_student), (b_student), (parent), (expired_substitute), (teen);

  insert into school.class_memberships (class_id, actor_id, role, age_band, valid_from, valid_until)
  values
    (class_a, teacher, 'teacher', null, grant_start, null),
    (class_a, co_teacher, 'co_teacher', null, grant_start, null),
    (class_a, dual_student, 'student', '18_plus', grant_start, null),
    (class_b, dual_student, 'student', '18_plus', grant_start, null),
    (class_b, b_student, 'student', '18_plus', grant_start, null),
    (class_a, expired_substitute, 'substitute', null, grant_start, grant_start + interval '72 hours'),
    (class_a, teen, 'student', '13_17', grant_start, null);

  assert (select array_agg(g.class_id order by g.class_id) = array[class_a, class_b]
          from school.roster_grants(dual_student, false, as_of) g
          where g.access = 'current' and g.target_language = 'fr');
  assert (select array_agg(g.class_id) = array[class_b]
          from school.roster_grants(b_student, false, as_of) g);
  assert school.roster_record_grant(teacher, true, as_of, 'teacher', class_a, org) is not null;
  assert school.roster_record_grant(co_teacher, true, as_of, 'co_teacher', class_a, org) is not null;
  assert school.roster_record_grant(co_teacher, false, as_of, 'co_teacher', class_a, org) is null;
  assert school.roster_record_grant(co_teacher, true, as_of, 'co_teacher', class_b, org) is null;
  assert not exists (select from school.roster_grants(expired_substitute, true, as_of));
  assert not exists (select from school.roster_grants(parent, true, as_of));
  assert exists (select from school.roster_grants(teen, false, as_of) where age_band = '13_17' and class_id = class_a);

  -- Real scope resolver with the signed-in claims installed by the test stub.
  -- Translate the two fixture terms around now for the RPC's own clock.
  update public.classrooms set term_starts_at = actual_now - interval '3 days',
                               term_ends_at = actual_now + interval '7 days'
  where id in (class_a, class_b);
  set local role authenticated;
  perform set_config('request.jwt.claim.sub', dual_student::text, true);
  perform set_config('request.jwt.claims', '{"aal":"aal1","is_anonymous":false}', true);
  assert public.school_resolve_scope(null, 'fr', true) @>
    '{"workspaceId":"personal","ageTier":"18_plus","classId":null,"grantId":null}'::jsonb;
  a_first := public.school_resolve_scope(class_a, 'fr');
  assert a_first @> jsonb_build_object('workspaceId', class_a, 'targetLanguage', 'fr', 'ageTier', '18_plus');
  a_grant := (a_first->>'grantId')::uuid;
  assert public.school_resolve_scope(class_b, 'fr') @> jsonb_build_object('workspaceId', class_b, 'targetLanguage', 'fr');
  assert public.school_class_grant(a_grant, class_a, 'fr', 'student', 'use_workspace');
  assert not public.school_class_grant(a_grant, class_b, 'fr', 'student', 'use_workspace');
  reset role;

  update public.classrooms set news_enabled = true where id = class_a;
  set local role authenticated;
  a_next := public.school_resolve_scope(class_a, 'fr');
  assert a_next->>'revision' <> a_first->>'revision';
  assert a_next->>'grantId' = a_first->>'grantId';

  perform set_config('request.jwt.claim.sub', b_student::text, true);
  assert public.school_resolve_scope(class_b, 'fr')->>'workspaceId' = class_b::text;
  begin
    perform public.school_resolve_scope(class_a, 'fr');
    raise exception 'B-only student unexpectedly resolved A';
  exception when sqlstate 'OK403' then null;
  end;

  perform set_config('request.jwt.claim.sub', teen::text, true);
  assert public.school_resolve_scope(class_a, 'fr')->>'ageTier' = '13_17';
  begin
    perform public.school_resolve_scope(null, 'fr', true);
    raise exception 'teen Personal route unexpectedly resolved';
  exception when sqlstate 'OK463' then null;
  end;

  reset role;
  update school.class_memberships set revoked_at = actual_now where id = a_grant;
  set local role authenticated;
  perform set_config('request.jwt.claim.sub', dual_student::text, true);
  assert not public.school_class_grant(a_grant, class_a, 'fr', 'student', 'use_workspace');
  begin
    perform public.school_resolve_scope(class_a, 'fr');
    raise exception 'revoked A route unexpectedly resolved';
  exception when sqlstate 'OK403' then null;
  end;
  assert public.school_resolve_scope(class_b, 'fr')->>'workspaceId' = class_b::text;
  reset role;

  -- Archival changes the request-time resolver before roster cleanup completes.
  assert school.roster_record_grant(co_teacher, true, actual_now, 'co_teacher', class_a, org) is not null;
  update public.classrooms set lifecycle_state = 'archiving' where id = class_a;
  assert exists (select from school.class_memberships where class_id = class_a and revoked_at is null);
  assert (select array_agg(g.class_id) = array[class_b]
          from school.roster_grants(dual_student, false, actual_now) g);
  assert school.roster_record_grant(co_teacher, true, actual_now, 'co_teacher', class_a, org) is null;
  update public.classrooms set lifecycle_state = 'archived' where id = class_a;
  assert school.roster_record_grant(co_teacher, true, actual_now, 'co_teacher', class_a, org) is null;
  assert (select array_agg(g.class_id) = array[class_b]
          from school.roster_grants(dual_student, false, actual_now) g);
end
$$;

rollback;
\echo 'Classroom + roster journey passed'
