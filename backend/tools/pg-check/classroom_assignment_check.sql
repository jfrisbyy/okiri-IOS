-- Synthetic checks for the protected group preview and assignment write.
begin;

insert into school.orgs (id, kind) values ('10000000-0000-4000-8000-000000000010', 'school') on conflict do nothing;

insert into public.classrooms (
  id, organization_id, name, target_language, target_level, grade,
  term_starts_at, term_ends_at, lifecycle_state, lifecycle_effective_at
) values
  ('10000000-0000-4000-8000-0000000000a1', '10000000-0000-4000-8000-000000000010',
   'Synthetic French A', 'fr', 'A2', 'higher_ed', now() - interval '1 month', now() + interval '1 month',
   'active', now() - interval '1 month'),
  ('10000000-0000-4000-8000-0000000000b1', '10000000-0000-4000-8000-000000000010',
   'Synthetic French B', 'fr', 'A2', 'higher_ed', now() - interval '1 month', now() + interval '1 month',
   'active', now() - interval '1 month');

insert into auth.users (id) values
  ('10000000-0000-4000-8000-000000000001'),
  ('10000000-0000-4000-8000-000000000002'),
  ('10000000-0000-4000-8000-000000000003');

insert into school.class_memberships (id, class_id, actor_id, role, age_band, valid_from) values
  ('10000000-0000-4000-8000-000000000011', '10000000-0000-4000-8000-0000000000a1',
   '10000000-0000-4000-8000-000000000001', 'teacher', null, now() - interval '1 day'),
  ('10000000-0000-4000-8000-000000000012', '10000000-0000-4000-8000-0000000000a1',
   '10000000-0000-4000-8000-000000000002', 'student', '13_17', now() - interval '1 day'),
  ('10000000-0000-4000-8000-000000000013', '10000000-0000-4000-8000-0000000000b1',
   '10000000-0000-4000-8000-000000000003', 'student', '18_plus', now() - interval '1 day');

set local role service_role;
do $$
declare
  class_a constant uuid := '10000000-0000-4000-8000-0000000000a1';
  class_b constant uuid := '10000000-0000-4000-8000-0000000000b1';
  teacher constant uuid := '10000000-0000-4000-8000-000000000001';
  teacher_grant constant uuid := '10000000-0000-4000-8000-000000000011';
  learner constant uuid := '10000000-0000-4000-8000-000000000002';
  learner_grant constant uuid := '10000000-0000-4000-8000-000000000012';
  foreign_grant constant uuid := '10000000-0000-4000-8000-000000000013';
  group_a constant uuid := '10000000-0000-4000-8000-000000000021';
  assignment_id constant uuid := '10000000-0000-4000-8000-000000000031';
  foreign_learner constant uuid := '10000000-0000-4000-8000-000000000003';
  other_a_grant constant uuid := '10000000-0000-4000-8000-000000000014';
  focus_id constant uuid := '10000000-0000-4000-8000-000000000015';
  focus_payload jsonb;
  focused_snapshot jsonb;
  activity_id constant uuid := '10000000-0000-4000-8000-000000000016';
  evidence_id constant uuid := '10000000-0000-4000-8000-000000000017';
  credited jsonb;
  snapshot jsonb;
  resolved_staff_grant uuid;
  preview jsonb;
  payload jsonb;
begin
  -- Use the same signed-in S08 RPC the request service uses to select a grant.
  set local role authenticated;
  perform set_config('request.jwt.claim.sub', teacher::text, true);
  perform set_config('request.jwt.claims', '{"aal":"aal1","is_anonymous":false}', true);
  if exists (select from public.school_workspace_grants() where class_id = class_a) then
    raise exception 'Unverified MFA returned a teacher grant';
  end if;
  perform set_config('request.jwt.claims', '{"aal":"aal2","is_anonymous":false}', true);
  select grant_id into resolved_staff_grant from public.school_workspace_grants()
    where class_id = class_a and role = 'teacher';
  if resolved_staff_grant is distinct from teacher_grant then
    raise exception 'Signed-in teacher did not resolve the current class grant';
  end if;
  set local role service_role;

  if has_function_privilege('authenticated', 'public.classroom_assignment_preview(uuid,uuid,boolean,uuid,text,uuid)', 'EXECUTE')
    or has_function_privilege('authenticated', 'public.create_classroom_assignment(uuid,uuid,boolean,jsonb,jsonb)', 'EXECUTE')
    or has_function_privilege('authenticated', 'public.classroom_steering_snapshot(uuid,uuid,uuid)', 'EXECUTE')
    or has_function_privilege('authenticated', 'public.create_classroom_focus(uuid,uuid,boolean,jsonb,jsonb)', 'EXECUTE')
    or has_function_privilege('authenticated', 'public.remove_classroom_assignment(uuid,uuid,boolean,uuid,uuid)', 'EXECUTE')
    or has_column_privilege('service_role', 'public.classroom_assignments', 'removed_at', 'UPDATE')
    or has_table_privilege('service_role', 'public.classroom_focus_plans', 'INSERT')
    or has_table_privilege('service_role', 'public.classroom_assignments', 'INSERT') then
    raise exception 'Assignment privilege boundary can be bypassed';
  end if;

  begin
    insert into public.classroom_assignment_group_members values (class_a, group_a, foreign_grant);
    raise exception 'Cross-class group member was accepted';
  exception when check_violation then null;
  end;
  insert into public.classroom_assignment_group_members values (class_a, group_a, learner_grant);

  if public.classroom_assignment_preview(teacher, teacher_grant, false, class_a, 'group', group_a) is not null
    or public.classroom_assignment_preview(teacher, teacher_grant, true, class_b, 'group', group_a) is not null
    or public.classroom_assignment_preview(learner, learner_grant, true, class_a, 'group', group_a) is not null then
    raise exception 'Unscoped or non-MFA staff preview was allowed';
  end if;

  preview := public.classroom_assignment_preview(teacher, teacher_grant, true, class_a, 'group', group_a);
  if jsonb_array_length(preview -> 'recipients') is distinct from 1
    or preview #>> '{recipients,0,grantId}' is distinct from learner_grant::text
    or preview #>> '{recipients,0,ageBand}' is distinct from '13_17' then
    raise exception 'Group preview did not resolve the exact enrolled learner';
  end if;

  payload := jsonb_build_object(
    'id', assignment_id, 'class_id', class_a, 'target_kind', 'group', 'target_id', group_a,
    'subject_kind', 'concept', 'subject_id', 'synthetic-fr-present',
    'starts_at', now(), 'due_at', now() + interval '1 day', 'expires_at', now() + interval '2 days',
    'pacing', 'spread', 'allow_late', true
  );
  update public.classrooms set news_enabled = true where id = class_a;
  if public.create_classroom_assignment(teacher, resolved_staff_grant, true, payload, preview) then
    raise exception 'Policy change did not invalidate assignment preview';
  end if;

  preview := public.classroom_assignment_preview(teacher, teacher_grant, true, class_a, 'group', group_a);
  delete from public.classroom_assignment_group_members where class_id = class_a and group_id = group_a;
  if public.create_classroom_assignment(teacher, resolved_staff_grant, true, payload, preview) then
    raise exception 'Group change did not invalidate assignment preview';
  end if;

  insert into public.classroom_assignment_group_members values (class_a, group_a, learner_grant);
  preview := public.classroom_assignment_preview(teacher, teacher_grant, true, class_a, 'group', group_a);
  if public.create_classroom_assignment(teacher, resolved_staff_grant, false, payload, preview)
    or not public.create_classroom_assignment(teacher, resolved_staff_grant, true, payload, preview)
    or public.create_classroom_assignment(teacher, resolved_staff_grant, true, payload, preview) then
    raise exception 'Presentation of current authority did not result in exactly one assignment';
  end if;

  snapshot := public.classroom_steering_snapshot(learner, class_a, learner_grant);
  focus_payload := jsonb_build_object(
    'id', focus_id, 'class_id', class_a, 'target_kind', 'group', 'target_id', group_a,
    'concept_ids', array['synthetic-fr-present'], 'strength', 3, 'starts_at', now(), 'ends_at', now() + interval '1 day'
  );
  if public.create_classroom_focus(teacher, resolved_staff_grant, false, focus_payload, preview)
    or not public.create_classroom_focus(teacher, resolved_staff_grant, true, focus_payload, preview) then
    raise exception 'Scoped teacher focus write did not verify current staff MFA';
  end if;

  focused_snapshot := public.classroom_steering_snapshot(learner, class_a, learner_grant);
  if focused_snapshot #>> '{focus,0,concepts,0}' is distinct from 'synthetic-fr-present'
    or focused_snapshot #>> '{focus,0,source}' is distinct from 'teacher'
    or focused_snapshot #>> '{scope,steeringRevision}' is not distinct from snapshot #>> '{scope,steeringRevision}' then
    raise exception 'Persisted class focus did not change the group learner plan';
  end if;
  if public.remove_classroom_focus(teacher, resolved_staff_grant, true, class_b, focus_id)
    or not public.remove_classroom_focus(teacher, resolved_staff_grant, true, class_a, focus_id) then
    raise exception 'Focus removal did not honor the origin class';
  end if;
  if public.classroom_steering_snapshot(learner, class_a, learner_grant) -> 'focus' is distinct from '[]'::jsonb then
    raise exception 'The new steering snapshot kept the removed focus';
  end if;

  if snapshot #>> '{assignments,0,id}' is distinct from assignment_id::text
    or snapshot #>> '{scope,groupIds,0}' is distinct from group_a::text
    or snapshot #>> '{policy,ageBand}' is distinct from '13_17'
    or snapshot -> 'completedIds' is distinct from '[]'::jsonb
    or public.classroom_steering_snapshot(foreign_learner, class_a, learner_grant) is not null
    or public.classroom_steering_snapshot(learner, class_b, learner_grant) is not null
    or public.classroom_steering_snapshot(teacher, class_a, teacher_grant) is not null then
    raise exception 'Steering did not use exact current learner, class and group scope';
  end if;

  insert into school.class_memberships (id, class_id, actor_id, role, age_band, valid_from)
    values (other_a_grant, class_a, foreign_learner, 'student', '18_plus', now() - interval '1 minute');
  if public.classroom_steering_snapshot(foreign_learner, class_a, other_a_grant) -> 'assignments'
    is distinct from '[]'::jsonb then
    raise exception 'Student outside group received its assignment';
  end if;

  delete from public.classroom_assignment_group_members where class_id = class_a and group_id = group_a;
  if public.classroom_steering_snapshot(learner, class_a, learner_grant) -> 'assignments' is distinct from '[]'::jsonb
    or public.classroom_steering_snapshot(learner, class_a, learner_grant) #>> '{scope,steeringRevision}'
      is not distinct from snapshot #>> '{scope,steeringRevision}' then
    raise exception 'Group removal did not invalidate steering';
  end if;

  insert into public.classroom_assignment_group_members values (class_a, group_a, learner_grant);
  credited := public.persist_classroom_activity(
    class_a, learner, learner_grant, '13_17', activity_id, evidence_id, assignment_id, 'fr', 'synthetic-practice',
    'interpretive', true, true, 0, false, 20, now(), (select policy_revision from public.classrooms where id = class_a)
  );
  if credited ->> 'status' is distinct from 'credited' then
    raise exception 'Fixture did not create an earned completion before removal';
  end if;

  if public.remove_classroom_assignment(teacher, resolved_staff_grant, false, class_a, assignment_id)
    or public.remove_classroom_assignment(teacher, resolved_staff_grant, true, class_b, assignment_id)
    or not public.remove_classroom_assignment(teacher, resolved_staff_grant, true, class_a, assignment_id) then
    raise exception 'Assignment removal did not honor current teacher and exact class';
  end if;
  if public.classroom_steering_snapshot(learner, class_a, learner_grant) -> 'assignments' is distinct from '[]'::jsonb
    or not exists (
      select from public.classroom_activity_ledger
      where class_id = class_a and student_id = learner and operation_id = activity_id and completed and accuracy = 0
    ) then
    raise exception 'Assignment removal failed to suppress steering or preserve earned credit';
  end if;
  if public.persist_classroom_activity(
    class_a, learner, learner_grant, '13_17', gen_random_uuid(), gen_random_uuid(), assignment_id, 'fr', 'synthetic-practice',
    'interpretive', true, true, 1, false, 20, now(), (select policy_revision from public.classrooms where id = class_a)
  ) ->> 'status' is distinct from 'denied' then
    raise exception 'Removed assignment accepted a new credit';
  end if;

  update school.class_memberships set revoked_at = now() where id = learner_grant;
  if public.classroom_steering_snapshot(learner, class_a, learner_grant) is not null then
    raise exception 'Revoked student obtained a steering snapshot';
  end if;
  if public.create_classroom_assignment(teacher, resolved_staff_grant, true, payload || jsonb_build_object(
    'id', '10000000-0000-4000-8000-000000000032'
  ), preview) then
    raise exception 'Revoked enrollment did not invalidate assignment preview';
  end if;
end;
$$;
rollback;
