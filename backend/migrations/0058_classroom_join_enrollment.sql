-- Connect the signed-in 0056 redemption transaction to the 0050 roster authority.
begin;

create or replace function school.enroll_classroom_join_student(
  p_class_id uuid, p_learner_id uuid, p_operation_id uuid
) returns uuid
language plpgsql set search_path = ''
as $$
declare
  learner uuid := auth.uid();
  class_row public.classrooms%rowtype;
  age_band text;
begin
  if learner is null or learner is distinct from p_learner_id or p_operation_id is null
     or auth.jwt()->>'is_anonymous' = 'true' then
    return null;
  end if;

  -- Redemption holds this physical row through code consumption. Archive and
  -- enroll_student serialize on it too. Class identity and language are immutable.
  select c.* into class_row from public.classrooms c where c.id = p_class_id for update;
  if not found then return null; end if;

  -- An unspent code needs a new operation. enroll_student can legally return
  -- a historical receipt even after archive or revocation. A spent code's own
  -- replay is checked separately by 0056 against its exact live grant.
  if exists (select from school.enrollment_receipts r
             where r.actor_id = learner and r.operation_id = p_operation_id) then
    return null;
  end if;

  -- The personal resolver derives the subject from the authenticated request
  -- and validates the trusted provider's cardinality, revision and age tier.
  age_band := public.school_resolve_scope(null, class_row.target_language, false)->>'ageTier';
  if age_band is null or age_band not in ('13_17', '18_plus') then return null; end if;

  return school.enroll_student(p_class_id, class_row.organization_id, class_row.target_language,
                              learner, p_operation_id, age_band);
exception
  -- Includes an operation conflict racing across two independently locked classes.
  when sqlstate 'OK400' or sqlstate 'OK403' or sqlstate 'OK409' then return null;
end;
$$;
revoke all on function school.enroll_classroom_join_student(uuid, uuid, uuid)
  from public, anon, authenticated, service_role;

commit;
