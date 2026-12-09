insert into public.languages (code, display_name_en, enabled, tokenizer_id)
values ('es', 'Spanish', true, 'es-v1');

insert into auth.users (id) values
  ('10000000-0000-4000-8000-000000000001'),
  ('10000000-0000-4000-8000-000000000002'),
  ('10000000-0000-4000-8000-000000000003');
insert into school.orgs (id, kind) values ('20000000-0000-4000-8000-000000000001', 'school');
insert into public.classrooms (id, organization_id, name, target_language, target_level, grade,
  term_starts_at, term_ends_at, lifecycle_state)
select id, '20000000-0000-4000-8000-000000000001', name, target, 'A1', 'higher_ed',
       now() - interval '1 day', now() + interval '30 days', 'active'
from (values
  ('30000000-0000-4000-8000-000000000001'::uuid, 'Studio', 'fr'),
  ('30000000-0000-4000-8000-000000000002'::uuid, 'Reading Circle', 'es'),
  ('30000000-0000-4000-8000-000000000003'::uuid, 'Animation', 'fr')
) fixtures(id, name, target);

insert into school.class_memberships (id, class_id, actor_id, role, age_band)
values
  ('40000000-0000-4000-8000-000000000001', '30000000-0000-4000-8000-000000000001',
   '10000000-0000-4000-8000-000000000001', 'student', '18_plus'),
  ('40000000-0000-4000-8000-000000000002', '30000000-0000-4000-8000-000000000002',
   '10000000-0000-4000-8000-000000000001', 'student', '18_plus'),
  ('40000000-0000-4000-8000-000000000003', '30000000-0000-4000-8000-000000000003',
   '10000000-0000-4000-8000-000000000001', 'teacher', null),
  ('40000000-0000-4000-8000-000000000004', '30000000-0000-4000-8000-000000000002',
   '10000000-0000-4000-8000-000000000002', 'student', '13_17'),
  ('40000000-0000-4000-8000-000000000005', '30000000-0000-4000-8000-000000000003',
   '10000000-0000-4000-8000-000000000003', 'student', 'under_13');

do $$
begin
  if has_function_privilege('anon', 'public.school_learner_workspace_directory()', 'EXECUTE')
    or has_function_privilege('service_role', 'public.school_learner_workspace_directory()', 'EXECUTE')
    or has_table_privilege('authenticated', 'public.classrooms', 'SELECT') then
    raise exception 'directory must use the signed-in grant boundary';
  end if;
end $$;

set role authenticated;
set request.jwt.claim.sub = '10000000-0000-4000-8000-000000000001';
set request.jwt.claims = '{"aal":"aal2","is_anonymous":false}';
do $$
begin
  if (select array_agg(class_name || ':' || target_language order by class_name)
      from public.school_learner_workspace_directory()) is distinct from array['Reading Circle:es', 'Studio:fr'] then
    raise exception 'learner should see both own classes and no teacher-only classroom';
  end if;
end $$;

set request.jwt.claim.sub = '10000000-0000-4000-8000-000000000002';
do $$
begin
  if (select array_agg(class_name) from public.school_learner_workspace_directory())
      is distinct from array['Reading Circle'] then
    raise exception 'teen should see their enrolled classroom only';
  end if;
end $$;
set request.jwt.claims = '{"aal":"aal1","is_anonymous":true}';
do $$
begin
  if exists (select from public.school_learner_workspace_directory()) then
    raise exception 'anonymous sessions cannot list a classroom';
  end if;
end $$;
set request.jwt.claims = '{"aal":"aal1","is_anonymous":false}';
set request.jwt.claim.sub = '10000000-0000-4000-8000-000000000003';
do $$
begin
  if exists (select from public.school_learner_workspace_directory()) then
    raise exception 'underage enrollment cannot enter adult/teen school app';
  end if;
end $$;
reset role;

update public.classrooms set lifecycle_state = 'archiving'
where id = '30000000-0000-4000-8000-000000000001';
set role authenticated;
set request.jwt.claim.sub = '10000000-0000-4000-8000-000000000001';
do $$
begin
  if (select array_agg(class_name) from public.school_learner_workspace_directory())
       is distinct from array['Reading Circle'] then
    raise exception 'archived class must disappear without affecting current enrollment';
  end if;
end $$;

reset role;
update school.class_memberships set revoked_at = statement_timestamp()
where id = '40000000-0000-4000-8000-000000000002';
insert into school.class_memberships (id, class_id, actor_id, role, age_band)
values ('40000000-0000-4000-8000-000000000006', '30000000-0000-4000-8000-000000000002',
        '10000000-0000-4000-8000-000000000001', 'student', '18_plus');

set role authenticated;
do $$
begin
  if (select array_agg(grant_id) from public.school_learner_workspace_directory())
       is distinct from array['40000000-0000-4000-8000-000000000006'::uuid]
    or public.school_resolve_scope('30000000-0000-4000-8000-000000000002', 'es', false)->>'grantId'
       is distinct from '40000000-0000-4000-8000-000000000006' then
    raise exception 'new enrollment must not reuse the withdrawn grant';
  end if;
end $$;
