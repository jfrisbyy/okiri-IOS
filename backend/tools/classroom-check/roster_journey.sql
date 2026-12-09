-- Isolated S08 + S10 proof. Run after 0048, 0049, 0050 and classroom_fixtures.sql.
\set ON_ERROR_STOP on

begin;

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
  grant_start constant timestamptz := '2026-09-01T00:00:00Z';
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
    (class_a, expired_substitute, 'substitute', null, grant_start, '2026-09-04T00:00:00Z'),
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

  -- Archival changes the request-time resolver before roster cleanup completes.
  update public.classrooms set lifecycle_state = 'archiving' where id = class_a;
  assert exists (select from school.class_memberships where class_id = class_a and revoked_at is null);
  assert (select array_agg(g.class_id) = array[class_b]
          from school.roster_grants(dual_student, false, as_of) g);
  assert school.roster_record_grant(co_teacher, true, as_of, 'co_teacher', class_a, org) is null;
  update public.classrooms set lifecycle_state = 'archived' where id = class_a;
  assert (select array_agg(g.class_id) = array[class_b]
          from school.roster_grants(dual_student, false, as_of) g);
end
$$;

rollback;
\echo 'Classroom + roster journey passed'
