-- S10 gradebook delegation. Apply after classrooms, school authority, and 0051.
-- School authority supplies roster_grants and fresh TOTP verification. Audits
-- use the append-only data_access_log contract and gradebook export reason.
begin;

create table if not exists school.classroom_gradebook_delegations (
  job_id uuid primary key,
  expires_at timestamptz not null,
  binding jsonb,
  grant_revision text,
  snapshot jsonb,
  check (binding is not null or (grant_revision is null and snapshot is null)),
  check (binding is null or grant_revision is not null)
);
create index if not exists classroom_gradebook_delegations_expiry_idx
  on school.classroom_gradebook_delegations(expires_at) where binding is not null;
alter table school.classroom_gradebook_delegations enable row level security;
revoke all on school.classroom_gradebook_delegations from public, anon, authenticated, service_role;

-- 0051 supplies the same scoped subjects and group revision as the signed-in
-- dashboard. The named original staff grant must independently still exist.
create or replace function school.gradebook_staff_scope(
  p_actor uuid, p_grant uuid, p_class uuid, p_student uuid, p_now timestamptz
) returns jsonb
language sql stable set search_path = ''
as $$
  select s.progress || jsonb_build_object('delegationRevision', jsonb_build_array(s.progress->>'revision', g.role)::text)
  from school.roster_grants(p_actor, true, p_now) g
  cross join lateral (
    select public.resolve_classroom_progress_grant(p_actor, p_class, p_student, true, true, true, p_now) as progress
  ) s
  where g.grant_id = p_grant and g.class_id = p_class and g.role in ('teacher', 'co_teacher')
    and s.progress->>'targetLanguage' = g.target_language
    and (p_student is null or (s.progress->'studentIds') ? p_student::text)
$$;

create or replace function school.lock_gradebook_scope(p_class uuid, p_actor uuid)
returns boolean
language plpgsql set search_path = ''
as $$
begin
  perform 1 from public.classrooms c where c.id = p_class for share;
  if not found then return false; end if;
  perform 1 from school.class_memberships m
    where m.class_id = p_class and (m.actor_id = p_actor or m.role = 'student')
    order by m.id for share;
  perform 1 from public.classroom_assignment_group_members g
    where g.class_id = p_class order by g.group_id, g.roster_grant_id for share;
  return true;
end;
$$;

revoke all on function school.gradebook_staff_scope(uuid, uuid, uuid, uuid, timestamptz),
  school.lock_gradebook_scope(uuid, uuid) from public, anon, authenticated, service_role;

-- Only a freshly reauthenticated signed-in staff member may reserve a job.
-- The database derives the permitted subjects and saves no session credentials.
create or replace function public.authorize_classroom_gradebook(
  p_job_id uuid, p_staff_grant_id uuid, p_class_id uuid, p_student_id uuid,
  p_from timestamptz, p_until timestamptz
) returns jsonb
language plpgsql security definer set search_path = ''
as $$
declare
  v_actor uuid := auth.uid();
  v_claims jsonb := auth.jwt();
  v_now timestamptz := clock_timestamp();
  v_preferences text := nullif(current_setting('request.headers', true), '')::jsonb->>'prefer';
  v_scope jsonb;
  v_binding jsonb;
  v_job school.classroom_gradebook_delegations;
  v_expiry timestamptz;
begin
  if v_actor is null or v_claims->>'is_anonymous' = 'true' or p_job_id is null
    or v_preferences ~* '(^|,)\s*tx\s*=\s*rollback\s*(,|$)'
    or school.has_recent_record_reauthentication(v_claims, v_now) is distinct from true
    or not coalesce(isfinite(p_from) and p_from < p_until and p_until <= v_now
      and date_trunc('milliseconds', p_from) = p_from and date_trunc('milliseconds', p_until) = p_until, false)
  then return null; end if;

  v_scope := school.gradebook_staff_scope(v_actor, p_staff_grant_id, p_class_id, p_student_id, v_now);
  if v_scope is null or not school.lock_gradebook_scope(p_class_id, v_actor) then return null; end if;

  v_now := clock_timestamp();
  if school.has_recent_record_reauthentication(v_claims, v_now) is distinct from true then return null; end if;
  v_scope := school.gradebook_staff_scope(v_actor, p_staff_grant_id, p_class_id, p_student_id, v_now);
  if v_scope is null or p_from < (v_scope->>'termStartsAt')::timestamptz
    or p_until > (v_scope->>'termEndsAt')::timestamptz then return null; end if;

  v_expiry := date_trunc('milliseconds', v_now + interval '15 minutes');
  v_binding := jsonb_build_object(
    'jobId', p_job_id, 'actorId', v_actor, 'grantId', p_staff_grant_id, 'classId', p_class_id,
    'studentId', p_student_id, 'subjectIds', v_scope->'studentIds', 'targetLanguage', v_scope->>'targetLanguage',
    'from', to_char(p_from at time zone 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'),
    'until', to_char(p_until at time zone 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'),
    'expiresAt', to_char(v_expiry at time zone 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"')
  );
  insert into school.classroom_gradebook_delegations(job_id, expires_at, binding, grant_revision)
    values (p_job_id, v_expiry, v_binding, v_scope->>'delegationRevision')
    on conflict (job_id) do nothing
    returning * into v_job;
  if found then return v_job.binding; end if;

  select * into v_job from school.classroom_gradebook_delegations d where d.job_id = p_job_id;
  if v_job.expires_at <= clock_timestamp() or v_job.binding is null
    or (v_job.binding - 'expiresAt') is distinct from (v_binding - 'expiresAt')
    or v_job.grant_revision is distinct from v_scope->>'delegationRevision' then return null; end if;
  return v_job.binding;
end;
$$;

-- Lock order follows 0051: class, roster, groups, then the worker replay row.
-- Current authority is resolved after the locks, using the original grant and
-- original scope revision even when the actor has since acquired another role.
create or replace function school.lock_current_gradebook(p_binding jsonb, p_for_generation boolean)
returns school.classroom_gradebook_delegations
language plpgsql set search_path = ''
as $$
declare
  v_job school.classroom_gradebook_delegations;
  v_job_id uuid;
  v_scope jsonb;
begin
  if jsonb_typeof(p_binding) is distinct from 'object'
    or not coalesce(p_binding->>'jobId' ~ '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$', false)
  then return null; end if;
  v_job_id := (p_binding->>'jobId')::uuid;
  select * into v_job from school.classroom_gradebook_delegations d where d.job_id = v_job_id;
  if not found or v_job.binding is distinct from p_binding or v_job.expires_at <= clock_timestamp()
    or not school.lock_gradebook_scope((v_job.binding->>'classId')::uuid, (v_job.binding->>'actorId')::uuid)
  then return null; end if;

  if p_for_generation then
    select * into v_job from school.classroom_gradebook_delegations d where d.job_id = v_job_id for update;
  else
    select * into v_job from school.classroom_gradebook_delegations d where d.job_id = v_job_id for share;
  end if;
  if v_job.binding is distinct from p_binding or v_job.expires_at <= clock_timestamp()
    or school.class_record_rollups_ready() is distinct from true then return null; end if;
  v_scope := school.gradebook_staff_scope(
    (v_job.binding->>'actorId')::uuid, (v_job.binding->>'grantId')::uuid,
    (v_job.binding->>'classId')::uuid, (v_job.binding->>'studentId')::uuid, clock_timestamp()
  );
  if v_scope->>'delegationRevision' is distinct from v_job.grant_revision
    or v_scope->'studentIds' is distinct from v_job.binding->'subjectIds'
    or v_scope->>'targetLanguage' is distinct from v_job.binding->>'targetLanguage' then return null; end if;
  return v_job;
end;
$$;

revoke all on function school.lock_current_gradebook(jsonb, boolean) from public, anon, authenticated, service_role;

-- A worker can only consume the exact signed authorization. Per-subject audit
-- inserts and the replay snapshot commit together, without a user bearer token.
create or replace function public.generate_classroom_gradebook(p_binding jsonb)
returns jsonb
language plpgsql security definer set search_path = ''
as $$
declare
  v_preferences text := nullif(current_setting('request.headers', true), '')::jsonb->>'prefer';
  v_job school.classroom_gradebook_delegations;
  v_class public.classrooms;
  v_subjects uuid[];
  v_scope jsonb;
  v_inserted bigint;
begin
  if v_preferences ~* '(^|,)\s*tx\s*=\s*rollback\s*(,|$)' then return null; end if;
  v_job := school.lock_current_gradebook(p_binding, true);
  if v_job.job_id is null then return null; end if;
  if v_job.snapshot is not null then
    return jsonb_build_object('binding', v_job.binding, 'snapshot', v_job.snapshot);
  end if;

  select * into strict v_class from public.classrooms c where c.id = (v_job.binding->>'classId')::uuid;
  select array(select subject::uuid from jsonb_array_elements_text(v_job.binding->'subjectIds') s(subject)) into v_subjects;
  v_scope := school.gradebook_staff_scope(
    (v_job.binding->>'actorId')::uuid, (v_job.binding->>'grantId')::uuid,
    v_class.id, (v_job.binding->>'studentId')::uuid, clock_timestamp()
  );
  if v_scope->>'delegationRevision' is distinct from v_job.grant_revision then return null; end if;
  v_job.snapshot := public.read_classroom_progress_snapshot(
    v_class.id, v_class.target_language, v_subjects, v_scope->'groupsByStudent',
    (v_job.binding->>'from')::timestamptz, (v_job.binding->>'until')::timestamptz, clock_timestamp()
  );
  if v_job.snapshot is null then return null; end if;

  begin
    insert into school.data_access_log(actor_id, subject_id, school_id, class_id, target_language, action, reason)
      select (v_job.binding->>'actorId')::uuid, subject, v_class.organization_id, v_class.id, v_class.target_language, 'export', 'gradebook'
      from unnest(v_subjects) as s(subject);
    get diagnostics v_inserted = row_count;
    if v_inserted <> cardinality(v_subjects) then raise exception 'gradebook audit did not insert every subject'; end if;
  exception when others then
    raise exception using errcode = 'OK550', message = 'audit_unavailable';
  end;
  update school.classroom_gradebook_delegations set snapshot = v_job.snapshot where job_id = v_job.job_id;
  return jsonb_build_object('binding', v_job.binding, 'snapshot', v_job.snapshot);
end;
$$;

create or replace function public.check_classroom_gradebook_delivery(p_binding jsonb)
returns boolean
language plpgsql security definer set search_path = ''
as $$
declare
  v_job school.classroom_gradebook_delegations := school.lock_current_gradebook(p_binding, false);
begin
  return v_job.snapshot is not null;
end;
$$;

-- Expiry always denies delivery. Scheduled cleanup can remove private data
-- while preserving a job-ID tombstone so an expired job cannot be rebound.
create or replace function public.clear_expired_classroom_gradebooks()
returns void
language sql security definer set search_path = ''
as $$
  update school.classroom_gradebook_delegations
  set binding = null, grant_revision = null, snapshot = null
  where expires_at <= statement_timestamp() and binding is not null
$$;

revoke all on function public.authorize_classroom_gradebook(uuid, uuid, uuid, uuid, timestamptz, timestamptz),
  public.generate_classroom_gradebook(jsonb), public.check_classroom_gradebook_delivery(jsonb),
  public.clear_expired_classroom_gradebooks() from public, anon, authenticated, service_role;
grant execute on function public.authorize_classroom_gradebook(uuid, uuid, uuid, uuid, timestamptz, timestamptz)
  to authenticated;
grant execute on function public.generate_classroom_gradebook(jsonb), public.check_classroom_gradebook_delivery(jsonb),
  public.clear_expired_classroom_gradebooks() to service_role;

commit;
