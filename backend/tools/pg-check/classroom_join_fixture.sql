-- Test-only enrollment authority for the disposable classroom join-code check.
-- Install explicitly after testing that production redemption has no enrollment adapter.
create function school.enroll_classroom_join_student(p_class_id uuid, p_learner_id uuid, p_operation_id uuid)
returns uuid language plpgsql set search_path = ''
as $$
declare
  new_grant uuid;
begin
  perform 1 from public.classrooms c
    where c.id = p_class_id and c.lifecycle_state = 'active'
      and clock_timestamp() >= greatest(c.term_starts_at, c.lifecycle_effective_at)
      and clock_timestamp() < c.term_ends_at for update;
  if not found or exists (
    select 1 from school.roster_grants(p_learner_id, false, clock_timestamp()) g
    where g.class_id = p_class_id and g.role = 'student' and g.access = 'current'
  ) then return null; end if;

  insert into school.class_memberships (class_id, actor_id, role, age_band)
    values (p_class_id, p_learner_id, 'student', '18_plus') returning id into new_grant;
  if current_setting('fixture.join_bad_result', true) = 'true' then
    return null; -- Exercises rollback of accidental writes before a denial.
  end if;
  return new_grant;
end;
$$;
revoke all on function school.enroll_classroom_join_student(uuid, uuid, uuid)
  from public, anon, authenticated, service_role;
