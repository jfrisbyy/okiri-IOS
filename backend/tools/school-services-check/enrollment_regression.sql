-- Disposable database only. All fixture rows and the synthetic age projection roll back.
\set ON_ERROR_STOP on
begin;
set local plpgsql.check_asserts = on;
create table school.join_check_age (actor_id uuid, age_tier text, revision text);
create or replace view school.personal_age_scope as
  select actor_id, age_tier, revision from school.join_check_age;

do $$
declare
  teacher uuid := gen_random_uuid();
  learner uuid := gen_random_uuid();
  org uuid := gen_random_uuid();
  class_a uuid := gen_random_uuid();
  staff_grant uuid;
  old_op uuid := gen_random_uuid();
  new_op uuid := gen_random_uuid();
  original uuid;
  replacement uuid;
  code text;
  decision record;
begin
  assert not exists (
    select from unnest(array['anon', 'authenticated', 'service_role']) as r(name)
    where has_function_privilege(name, 'school.enroll_classroom_join_student(uuid,uuid,uuid)', 'execute')
  ), 'join adapter is private';
  insert into auth.users(id) values (teacher), (learner);
  insert into school.orgs(id, kind) values (org, 'school');
  insert into public.classrooms(id, organization_id, name, grade, target_language, target_level,
    term_starts_at, term_ends_at, lifecycle_state, lifecycle_effective_at)
  values (class_a, org, 'Synthetic enrollment regression', 'higher_ed', 'fr', 'A1',
    now() - interval '1 day', now() + interval '1 day', 'active', now() - interval '1 day');
  insert into school.class_memberships (actor_id, class_id, role)
    values (teacher, class_a, 'teacher') returning id into staff_grant;

  perform set_config('request.jwt.claim.sub', teacher::text, true);
  perform set_config('request.jwt.claims', jsonb_build_object('sub', teacher, 'aal','aal2')::text, true);
  code := public.issue_classroom_join_code(class_a, staff_grant, learner, now() + interval '1 hour')->>'code';
  assert code is not null, 'AAL2 teacher issued code';

  perform set_config('request.jwt.claim.sub', learner::text, true);
  perform set_config('request.jwt.claims', jsonb_build_object('sub', learner, 'aal','aal1',
    'user_metadata', jsonb_build_object('age_tier','18_plus'))::text, true);
  for decision in select * from (values
      (null::text, null::text, 0), ('18_plus', '', 1), ('under_13', 'v1', 1), ('18_plus', 'v1', 2)
    ) d(tier, revision, copies)
  loop
    delete from school.join_check_age;
    insert into school.join_check_age
      select learner, decision.tier, decision.revision from generate_series(1, decision.copies);
    assert public.redeem_classroom_join_code(class_a, code, new_op)->>'outcome' = 'invalid_code',
      'missing, unversioned, under-13 and ambiguous decisions deny redemption';
    assert not exists (select from school.enrollment_receipts where actor_id = learner);
    assert not exists (select from school.class_memberships where actor_id = learner);
    assert exists (select from school.classroom_join_codes where learner_id = learner and operation_id is null);
  end loop;

  delete from school.join_check_age;
  insert into school.join_check_age values (learner, '13_17', 'synthetic-v1');
  original := school.enroll_student(class_a, org, 'fr', learner, old_op, '13_17');
  update school.class_memberships set revoked_at = clock_timestamp() where id = original;
  assert school.enroll_student(class_a, org, 'fr', learner, old_op, '13_17') = original,
    'trusted roster retries return the immutable historical receipt';
  assert public.redeem_classroom_join_code(class_a, code, old_op)->>'outcome' = 'invalid_code';
  assert exists (select from school.classroom_join_codes where learner_id = learner and operation_id is null);

  replacement := (public.redeem_classroom_join_code(class_a, code, new_op)->>'grantId')::uuid;
  assert replacement is not null and replacement <> original;
  assert exists (select from school.enrollment_receipts where actor_id = learner and operation_id = new_op
    and grant_id = replacement and class_id = class_a and school_id = org and target_language = 'fr' and age_band = '13_17');
end;
$$;

-- The public workspace check compares valid_from to the request's statement
-- timestamp. Exercise it in a new statement after enrollment has finished.
do $$
declare
  grant_row record;
begin
  for grant_row in select * from school.class_memberships where actor_id = auth.uid() loop
    assert public.school_class_grant(grant_row.id, grant_row.class_id, 'fr', 'student', 'use_workspace')
      = (grant_row.revoked_at is null);
  end loop;
end;
$$;
rollback;
\echo 'Enrollment provider denials, private adapter, historical receipt and fresh grant passed'
