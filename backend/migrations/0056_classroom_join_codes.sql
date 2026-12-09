-- Apply after classroom lifecycle and roster authority. The enrollment authority
-- may install school.enroll_classroom_join_student(uuid, uuid, uuid) -> uuid.
-- Its inputs are class, learner, and operation ID. It must enforce enrollment
-- eligibility and use the classroom lock already held by the calling transaction.
-- Return only a newly created grant for this operation. Existing enrollment
-- and ineligible requests return null. All enrollment writers and archive
-- must serialize on the same classroom row. This migration neither implements that
-- authority nor grants access to a classroom.
begin;

create table if not exists school.classroom_join_codes (
  code_hash bytea primary key check (octet_length(code_hash) = 32),
  class_id uuid not null references public.classrooms (id),
  issuer_id uuid not null references auth.users(id) on delete cascade,
  issuer_grant_id uuid not null,
  learner_id uuid not null references auth.users(id) on delete cascade,
  issued_at timestamptz not null,
  expires_at timestamptz not null check (expires_at > issued_at),
  revoked_at timestamptz,
  operation_id uuid,
  enrollment_grant_id uuid,
  check ((operation_id is null) = (enrollment_grant_id is null)),
  check (revoked_at is null or operation_id is null),
  unique (learner_id, operation_id)
);

alter table school.classroom_join_codes enable row level security;
revoke all on school.classroom_join_codes from public, anon, authenticated, service_role;

-- A reversing transaction cannot acknowledge a code, enrollment, or revocation.
create or replace function school.classroom_join_commits()
returns boolean language sql stable set search_path = ''
as $$
  select not coalesce(
    (nullif(current_setting('request.headers', true), '')::jsonb->>'prefer')
      ~* '(^|,)\s*tx\s*=\s*rollback\s*(,|$)', false
  )
$$;
revoke all on function school.classroom_join_commits() from public, anon, authenticated, service_role;

create or replace function school.classroom_join_issuer_until(
  p_actor_id uuid, p_class_id uuid, p_grant_id uuid, p_mfa boolean
) returns timestamptz
language plpgsql set search_path = ''
as $$
declare
  issuer_until timestamptz;
begin
  if p_mfa is not true then return null; end if;
  perform 1 from school.class_memberships m
    where m.id = p_grant_id and m.actor_id = p_actor_id and m.class_id = p_class_id
      and m.role in ('teacher', 'co_teacher') and m.revoked_at is null
    for share;
  if not found then return null; end if;

  select g.valid_until into issuer_until
  from school.roster_grants(p_actor_id, true, clock_timestamp()) g
  where g.grant_id = p_grant_id and g.class_id = p_class_id
    and g.role in ('teacher', 'co_teacher') and g.access = 'current';
  return issuer_until;
end;
$$;
revoke all on function school.classroom_join_issuer_until(uuid, uuid, uuid, boolean)
  from public, anon, authenticated, service_role;

create or replace function public.issue_classroom_join_code(
  p_class_id uuid, p_staff_grant_id uuid, p_intended_learner_id uuid, p_expires_at timestamptz
) returns jsonb
language plpgsql security definer set search_path = ''
as $$
declare
  v_actor uuid := auth.uid();
  class_row public.classrooms%rowtype;
  issuer_until timestamptz;
  issued_at timestamptz;
  join_code text;
begin
  if v_actor is null or auth.jwt()->>'is_anonymous' = 'true' or not school.classroom_join_commits() then
    return jsonb_build_object('outcome', 'forbidden');
  end if;
  select c.* into class_row from public.classrooms c where c.id = p_class_id for update;
  if not found or class_row.lifecycle_state <> 'active' then
    return jsonb_build_object('outcome', 'forbidden');
  end if;
  issuer_until := school.classroom_join_issuer_until(v_actor, p_class_id, p_staff_grant_id, auth.jwt()->>'aal' = 'aal2');
  if issuer_until is null then return jsonb_build_object('outcome', 'forbidden'); end if;

  issued_at := clock_timestamp();
  if p_expires_at is null or p_expires_at <= issued_at or
     p_expires_at > least(issuer_until, class_row.term_ends_at, issued_at + interval '7 days') or
     p_intended_learner_id is null or p_intended_learner_id = v_actor or
     not exists (select 1 from auth.users where id = p_intended_learner_id) then
    return jsonb_build_object('outcome', 'invalid_input');
  end if;

  join_code := replace(gen_random_uuid()::text || gen_random_uuid()::text, '-', '');
  insert into school.classroom_join_codes (
    code_hash, class_id, issuer_id, issuer_grant_id, learner_id, issued_at, expires_at
  ) values (
    sha256(convert_to(join_code, 'UTF8')), p_class_id, v_actor, p_staff_grant_id,
    p_intended_learner_id, issued_at, p_expires_at
  );
  return jsonb_build_object('outcome', 'issued', 'code', join_code, 'expiresAt', p_expires_at);
end;
$$;
revoke all on function public.issue_classroom_join_code(uuid, uuid, uuid, timestamptz)
  from public, anon, authenticated, service_role;
grant execute on function public.issue_classroom_join_code(uuid, uuid, uuid, timestamptz) to authenticated;

create or replace function public.redeem_classroom_join_code(p_class_id uuid, p_code text, p_operation_id uuid)
returns jsonb
language plpgsql security definer set search_path = ''
as $$
declare
  v_actor uuid := auth.uid();
  invalid constant jsonb := jsonb_build_object('outcome', 'invalid_code');
  class_row public.classrooms%rowtype;
  code_row school.classroom_join_codes%rowtype;
  enrollment_id uuid;
  checked_at timestamptz;
begin
  if v_actor is null or auth.jwt()->>'is_anonymous' = 'true' or not school.classroom_join_commits() or p_operation_id is null or
     p_code is null or p_code !~ '^[0-9a-f]{64}$' then
    return invalid;
  end if;

  -- A guessed code or wrong learner cannot lock a classroom.
  select j.* into code_row from school.classroom_join_codes j
    where j.code_hash = sha256(convert_to(p_code, 'UTF8')) and j.class_id = p_class_id and j.learner_id = v_actor;
  if not found then return invalid; end if;
  select c.* into class_row from public.classrooms c where c.id = p_class_id for update;
  if not found or class_row.lifecycle_state <> 'active' then return invalid; end if;

  -- Re-read after taking the class lock so competing claims see the winner.
  select j.* into code_row from school.classroom_join_codes j where j.code_hash = code_row.code_hash for update;
  checked_at := clock_timestamp();
  if not found or checked_at < greatest(class_row.lifecycle_effective_at, class_row.term_starts_at)
     or checked_at >= class_row.term_ends_at or code_row.revoked_at is not null then return invalid; end if;

  if code_row.operation_id is not null then
    if code_row.operation_id <> p_operation_id then return invalid; end if;
    perform 1 from school.class_memberships m
      where m.id = code_row.enrollment_grant_id and m.class_id = p_class_id and m.actor_id = v_actor
        and m.role = 'student' and m.revoked_at is null for share;
    if not found or not exists (
      select 1 from school.roster_grants(v_actor, false, clock_timestamp()) g
      where g.grant_id = code_row.enrollment_grant_id and g.class_id = p_class_id
        and g.role = 'student' and g.access = 'current'
    ) then return invalid; end if;
    return jsonb_build_object('outcome', 'replayed', 'classId', p_class_id, 'grantId', code_row.enrollment_grant_id);
  end if;

  if code_row.expires_at <= checked_at or
     school.classroom_join_issuer_until(code_row.issuer_id, p_class_id, code_row.issuer_grant_id, true) is null or
     code_row.expires_at <= clock_timestamp() or exists (
       select 1 from school.roster_grants(v_actor, false, clock_timestamp()) g
       where g.class_id = p_class_id and g.role = 'student' and g.access = 'current'
     ) or exists (
       select 1 from school.classroom_join_codes j where j.learner_id = v_actor and j.operation_id = p_operation_id
     ) then return invalid; end if;

  if to_regprocedure('school.enroll_classroom_join_student(uuid,uuid,uuid)') is null then
    return jsonb_build_object('outcome', 'authority_unavailable');
  end if;

  begin
    execute 'select school.enroll_classroom_join_student($1, $2, $3)'
      into enrollment_id using p_class_id, v_actor, p_operation_id;
    if enrollment_id is null or not exists (
      select 1 from school.roster_grants(v_actor, false, clock_timestamp()) g
      where g.grant_id = enrollment_id and g.class_id = p_class_id and g.role = 'student' and g.access = 'current'
    ) then
      -- Roll back collaborator writes on a null, mismatched or unusable grant.
      raise exception using errcode = 'OJ401', message = 'join enrollment denied';
    end if;
    update school.classroom_join_codes j
      set operation_id = p_operation_id, enrollment_grant_id = enrollment_id where j.code_hash = code_row.code_hash;
  exception
    when sqlstate 'OJ401' or unique_violation then return invalid;
  end;

  return jsonb_build_object('outcome', 'enrolled', 'classId', p_class_id, 'grantId', enrollment_id);
end;
$$;
revoke all on function public.redeem_classroom_join_code(uuid, text, uuid) from public, anon, authenticated, service_role;
grant execute on function public.redeem_classroom_join_code(uuid, text, uuid) to authenticated;

create or replace function public.revoke_classroom_join_code(p_class_id uuid, p_staff_grant_id uuid, p_code text)
returns jsonb
language plpgsql security definer set search_path = ''
as $$
declare
  v_actor uuid := auth.uid();
begin
  if v_actor is null or auth.jwt()->>'is_anonymous' = 'true' or not school.classroom_join_commits() then
    return jsonb_build_object('outcome', 'forbidden');
  end if;
  if p_code is null or p_code !~ '^[0-9a-f]{64}$' then return jsonb_build_object('outcome', 'invalid_code'); end if;
  perform 1 from public.classrooms c where c.id = p_class_id and c.lifecycle_state = 'active' for update;
  if not found or school.classroom_join_issuer_until(v_actor, p_class_id, p_staff_grant_id, auth.jwt()->>'aal' = 'aal2') is null then
    return jsonb_build_object('outcome', 'forbidden');
  end if;
  update school.classroom_join_codes j set revoked_at = coalesce(j.revoked_at, clock_timestamp())
    where j.code_hash = sha256(convert_to(p_code, 'UTF8')) and j.class_id = p_class_id
      and j.issuer_id = v_actor and j.issuer_grant_id = p_staff_grant_id and j.operation_id is null;
  return jsonb_build_object('outcome', case when found then 'revoked' else 'invalid_code' end);
end;
$$;
revoke all on function public.revoke_classroom_join_code(uuid, uuid, text) from public, anon, authenticated, service_role;
grant execute on function public.revoke_classroom_join_code(uuid, uuid, text) to authenticated;

commit;
