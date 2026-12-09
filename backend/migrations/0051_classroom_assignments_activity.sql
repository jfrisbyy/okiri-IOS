-- Session 10 classroom assignments and origin-scoped credited activity.
-- Apply after 0049 (classrooms) and 0050 (current grants).
-- Reapplying this migration keeps existing assignments, grants, and activity.
begin;

create table if not exists public.classroom_assignments (
  id uuid primary key,
  class_id uuid not null references public.classrooms (id) on delete restrict,
  target_kind text not null check (target_kind in ('class', 'group', 'student')),
  target_id uuid,
  subject_kind text not null check (subject_kind in ('concept', 'item')),
  subject_id text not null check (length(subject_id) between 1 and 256),
  starts_at timestamptz not null,
  due_at timestamptz not null,
  expires_at timestamptz not null,
  pacing text not null check (pacing in ('all_at_once', 'spread')),
  allow_late boolean not null,
  removed_at timestamptz,
  unique (class_id, id),
  check ((target_kind = 'class') = (target_id is null)),
  check (starts_at < due_at and due_at <= expires_at),
  check (allow_late or expires_at = due_at)
);

create index if not exists classroom_assignments_schedule_idx
  on public.classroom_assignments (class_id, starts_at, due_at);

create table if not exists public.classroom_activity_ledger (
  activity_index bigint generated always as identity,
  class_id uuid not null references public.classrooms (id) on delete restrict,
  student_id uuid not null,
  -- Retain the origin ID if the roster grant is later deleted.
  grant_id uuid not null,
  operation_id uuid not null,
  evidence_id uuid not null,
  assignment_id uuid,
  target_language text not null,
  item_id text not null check (length(item_id) between 1 and 256),
  activity_mode text not null check (activity_mode in ('interpretive', 'interpersonal', 'presentational', 'review')),
  attempted boolean not null,
  completed boolean not null,
  accuracy numeric check (accuracy between 0 and 1 and attempted),
  mastered boolean not null,
  active_seconds integer not null check (active_seconds >= 0),
  occurred_at timestamptz not null,
  accepted_at timestamptz not null default statement_timestamp(),
  primary key (class_id, student_id, operation_id),
  unique (student_id, evidence_id),
  foreign key (class_id, assignment_id) references public.classroom_assignments (class_id, id) on delete restrict,
  check (attempted or completed or mastered or active_seconds > 0),
  check (occurred_at <= accepted_at)
);

create index if not exists classroom_activity_by_date_idx
  on public.classroom_activity_ledger (class_id, occurred_at, student_id);

create index if not exists classroom_activity_assignment_attempt_idx
  on public.classroom_activity_ledger (class_id, student_id, assignment_id, activity_index)
  where attempted and assignment_id is not null;

alter table public.classroom_assignments enable row level security;
alter table public.classroom_activity_ledger enable row level security;
revoke all on public.classroom_assignments, public.classroom_activity_ledger from public, anon, authenticated, service_role;
grant select, insert on public.classroom_assignments to service_role;
grant select on public.classroom_activity_ledger to service_role;

-- First accepted attempt (including an ungraded attempt) is stable across
-- concurrent identical submissions and later retries or improved attempts.
create or replace view public.classroom_assignment_first_attempts
with (security_invoker = true)
as
select distinct on (class_id, student_id, assignment_id)
  class_id, student_id, assignment_id, occurred_at, accuracy
from public.classroom_activity_ledger
where attempted and assignment_id is not null
order by class_id, student_id, assignment_id, activity_index;

revoke all on public.classroom_assignment_first_attempts from public, anon, authenticated;
grant select on public.classroom_assignment_first_attempts to service_role;

-- Groups bind to the original roster grant so re-enrollment does not restore group access.
create table if not exists public.classroom_assignment_group_members (
  class_id uuid not null references public.classrooms (id) on delete restrict,
  group_id uuid not null,
  roster_grant_id uuid not null references school.class_memberships (id) on delete cascade,
  primary key (class_id, group_id, roster_grant_id)
);

alter table public.classroom_assignment_group_members enable row level security;
revoke all on public.classroom_assignment_group_members from public, anon, authenticated, service_role;
grant select, insert, delete on public.classroom_assignment_group_members to service_role;

create or replace function public.guard_classroom_group_membership()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if not exists (
    select 1 from school.class_memberships m
    cross join lateral school.roster_grants(m.actor_id, false, statement_timestamp()) g
    where m.id = new.roster_grant_id and g.grant_id = m.id
      and g.class_id = new.class_id and g.role = 'student' and g.access = 'current'
  ) then
    raise exception 'Group assignment requires a current student grant for the same class' using errcode = '23514';
  end if;
  return new;
end;
$$;

revoke all on function public.guard_classroom_group_membership() from public, anon, authenticated;
create or replace trigger classroom_assignment_group_members_guard
  before insert on public.classroom_assignment_group_members
  for each row execute function public.guard_classroom_group_membership();

-- Only service-role callers may supply verified actor and MFA claims.
-- A protected preview returns the roster snapshot the caller used for eligibility checks.
create or replace function public.classroom_assignment_preview(
  p_actor_id uuid, p_staff_grant_id uuid, p_mfa boolean, p_class_id uuid,
  p_target_kind text, p_target_id uuid
) returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select jsonb_build_object(
    'classId', c.id, 'policyRevision', c.policy_revision, 'language', c.target_language,
    'newsEnabled', c.news_enabled,
    'recipients', coalesce((
      select jsonb_agg(jsonb_build_object(
        'grantId', g.grant_id, 'learnerId', m.actor_id, 'ageBand', g.age_band,
        'validFrom', g.valid_from, 'validUntil', g.valid_until
      ) order by g.grant_id)
      from school.class_memberships m
      cross join lateral school.roster_grants(m.actor_id, false, statement_timestamp()) g
      where m.class_id = c.id and m.role = 'student'
        and g.grant_id = m.id and g.access = 'current'
        and case p_target_kind
          when 'class' then true
          when 'student' then m.actor_id = p_target_id
          when 'group' then exists (
            select 1 from public.classroom_assignment_group_members gm
            where gm.class_id = c.id and gm.group_id = p_target_id and gm.roster_grant_id = g.grant_id
          )
        end
    ), '[]'::jsonb)
  )
  from public.classrooms c
  join school.roster_grants(p_actor_id, p_mfa, statement_timestamp()) staff on staff.class_id = c.id
  where c.id = p_class_id and c.lifecycle_state = 'active'
    and staff.grant_id = p_staff_grant_id and staff.role in ('teacher', 'co_teacher')
    and staff.access = 'current' and p_mfa is true
    and (
      (p_target_kind = 'class' and p_target_id is null)
      or (p_target_kind in ('student', 'group') and p_target_id is not null)
    )
$$;

revoke all on function public.classroom_assignment_preview(uuid, uuid, boolean, uuid, text, uuid)
  from public, anon, authenticated;
grant execute on function public.classroom_assignment_preview(uuid, uuid, boolean, uuid, text, uuid)
  to service_role;

-- Assignment and focus writes both lock class → roster → groups.
create or replace function public.lock_classroom_target_roster(
  p_class_id uuid, p_target_kind text, p_target_id uuid, p_staff_grant_id uuid, p_preview jsonb
) returns void
language plpgsql
set search_path = ''
as $$
begin
  -- Lock rows previously inspected by the preview, independent of requested
  -- order. The final statement also checks for newly active recipients.
  perform m.id from school.class_memberships m
    where m.class_id = p_class_id and (
      m.id = p_staff_grant_id or exists (
        select 1 from jsonb_array_elements(p_preview -> 'recipients') pr
        where pr ->> 'grantId' = m.id::text
      )
    )
    order by m.id for share;

  if p_target_kind = 'group' then
    perform gm.roster_grant_id from public.classroom_assignment_group_members gm
      where gm.class_id = p_class_id and gm.group_id = p_target_id
      order by gm.roster_grant_id for share;
  end if;

end;
$$;

revoke all on function public.lock_classroom_target_roster(uuid, text, uuid, uuid, jsonb)
  from public, anon, authenticated, service_role;

-- A trusted adapter submits the exact preview after checking eligible content
-- for each recipient. The database rechecks roster and class policy at write time.
create or replace function public.create_classroom_assignment(
  p_actor_id uuid, p_staff_grant_id uuid, p_mfa boolean, p_assignment jsonb, p_preview jsonb
) returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  assignment public.classroom_assignments;
  inserted boolean;
begin
  assignment := jsonb_populate_record(null::public.classroom_assignments, p_assignment);
  if assignment.removed_at is not null or p_mfa is not true or p_preview is null
    or jsonb_typeof(p_preview -> 'recipients') is distinct from 'array'
    or p_preview -> 'recipients' = '[]'::jsonb then
    return false;
  end if;

  perform 1 from public.classrooms c
    where c.id = assignment.class_id and c.lifecycle_state = 'active'
      and assignment.starts_at >= greatest(c.term_starts_at, c.lifecycle_effective_at)
      and assignment.expires_at <= c.term_ends_at and assignment.expires_at > statement_timestamp()
    for share;
  if not found then
    return false;
  end if;

  perform public.lock_classroom_target_roster(
    assignment.class_id, assignment.target_kind, assignment.target_id, p_staff_grant_id, p_preview
  );

  insert into public.classroom_assignments
    select assignment.*
    where p_preview = public.classroom_assignment_preview(
      p_actor_id, p_staff_grant_id, p_mfa, assignment.class_id, assignment.target_kind, assignment.target_id
    )
    on conflict (id) do nothing
    returning true into inserted;
  return coalesce(inserted, false);
end;
$$;

revoke all on function public.create_classroom_assignment(uuid, uuid, boolean, jsonb, jsonb)
  from public, anon, authenticated;
grant execute on function public.create_classroom_assignment(uuid, uuid, boolean, jsonb, jsonb)
  to service_role;

-- Require this compare-and-set path for assignment creation.
revoke insert on public.classroom_assignments from service_role;

-- Call after the actor, assignment target, eligibility and item evidence
-- checks. The locked class and grant bind the resulting credit to the original
-- enrollment and current policy even if a revoke races the request.
create or replace function public.persist_classroom_activity(
  p_class_id uuid, p_student_id uuid, p_grant_id uuid, p_age_band text, p_operation_id uuid, p_evidence_id uuid,
  p_assignment_id uuid, p_target_language text, p_item_id text, p_activity_mode text,
  p_attempted boolean, p_completed boolean, p_accuracy numeric, p_mastered boolean,
  p_active_seconds integer, p_occurred_at timestamptz, p_policy_revision bigint
) returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  existing public.classroom_activity_ledger%rowtype;
  outcome text;
  assignment public.classroom_assignments%rowtype;
begin
  perform 1 from public.classrooms c
    where c.id = p_class_id and c.target_language = p_target_language
      and c.lifecycle_state = 'active' and c.policy_revision = p_policy_revision
      and p_occurred_at >= greatest(c.term_starts_at, c.lifecycle_effective_at)
      and p_occurred_at < c.term_ends_at
      and statement_timestamp() >= c.term_starts_at and statement_timestamp() < c.term_ends_at
    for share;
  if not found then
    return jsonb_build_object('status', 'denied');
  end if;

  perform 1 from school.class_memberships m
    where m.id = p_grant_id and m.class_id = p_class_id and m.actor_id = p_student_id
      and m.role = 'student' and m.revoked_at is null and m.age_band = p_age_band
    for share;
  if not found or not exists (
    select 1 from school.roster_grants(p_student_id, false, statement_timestamp()) g
    where g.grant_id = p_grant_id and g.class_id = p_class_id and g.role = 'student'
      and g.target_language = p_target_language and g.policy_revision = p_policy_revision::text
      and g.access = 'current' and p_occurred_at >= g.valid_from and p_occurred_at < g.valid_until
  ) then
    return jsonb_build_object('status', 'denied');
  end if;

  if p_assignment_id is not null then
    select a.* into assignment from public.classroom_assignments a
      where a.class_id = p_class_id and a.id = p_assignment_id and a.removed_at is null
        and p_occurred_at >= a.starts_at and p_occurred_at < a.expires_at
        and statement_timestamp() < a.expires_at
        and (a.subject_kind = 'concept' or a.subject_id = p_item_id)
        and (a.target_kind <> 'student' or a.target_id = p_student_id)
      for share;
    if not found then
      return jsonb_build_object('status', 'denied');
    end if;
    if assignment.target_kind = 'group' then
      perform 1 from public.classroom_assignment_group_members g
        where g.class_id = p_class_id and g.group_id = assignment.target_id and g.roster_grant_id = p_grant_id
        for share;
      if not found then
        return jsonb_build_object('status', 'denied');
      end if;
    end if;
  end if;

  select a.* into existing from public.classroom_activity_ledger a
    where a.class_id = p_class_id and a.student_id = p_student_id and a.operation_id = p_operation_id;
  if found then
    outcome := 'duplicate';
  else
    insert into public.classroom_activity_ledger (
      class_id, student_id, grant_id, operation_id, evidence_id, assignment_id, target_language, item_id, activity_mode,
      attempted, completed, accuracy, mastered, active_seconds, occurred_at
    ) values (
      p_class_id, p_student_id, p_grant_id, p_operation_id, p_evidence_id, p_assignment_id, p_target_language, p_item_id, p_activity_mode,
      p_attempted, p_completed, p_accuracy, p_mastered, p_active_seconds, p_occurred_at
    ) on conflict do nothing returning * into existing;

    if found then
      outcome := 'credited';
    else
      -- A concurrent winner may have recorded the same operation, or reused
      -- evidence may already be credited to another operation. Only the
      -- exact same origin and evidence are eligible for an idempotent result.
      select a.* into existing from public.classroom_activity_ledger a
        where a.class_id = p_class_id and a.student_id = p_student_id and a.operation_id = p_operation_id;
      if not found then
        return jsonb_build_object('status', 'conflict');
      end if;
      outcome := 'duplicate';
    end if;
  end if;

  if existing.evidence_id is distinct from p_evidence_id or existing.assignment_id is distinct from p_assignment_id
    or existing.target_language is distinct from p_target_language or existing.item_id is distinct from p_item_id
    or existing.grant_id is distinct from p_grant_id then
    return jsonb_build_object('status', 'conflict');
  end if;
  return jsonb_build_object('status', outcome, 'activity', to_jsonb(existing));
end;
$$;

revoke all on function public.persist_classroom_activity(
  uuid, uuid, uuid, text, uuid, uuid, uuid, text, text, text, boolean, boolean, numeric, boolean, integer, timestamptz, bigint
) from public, anon, authenticated;
grant execute on function public.persist_classroom_activity(
  uuid, uuid, uuid, text, uuid, uuid, uuid, text, text, text, boolean, boolean, numeric, boolean, integer, timestamptz, bigint
) to service_role;

-- One snapshot for dashboard and dataset. The service supplies a current
-- authorized roster and group membership, then reauthorizes and audits.
create or replace function public.read_classroom_progress_snapshot(
  p_class_id uuid, p_target_language text, p_student_ids uuid[],
  p_groups_by_student jsonb, p_from timestamptz, p_until timestamptz, p_viewed_at timestamptz
) returns jsonb
language sql
stable
security invoker
set search_path = ''
as $$
  with classroom as (
    select c.id, c.target_language, c.term_starts_at
    from public.classrooms c
    where c.id = p_class_id
      and c.target_language = p_target_language
      and (
        c.lifecycle_state = 'active' or
        (c.lifecycle_state = 'archived' and c.term_ends_at <= c.lifecycle_effective_at and c.term_ends_at <= p_viewed_at)
      )
      and c.term_starts_at <= p_from and p_from < p_until and p_until <= c.term_ends_at
  ), students as (
    select distinct id from unnest(p_student_ids) ids(id) where id is not null
  ), targeted as (
    select a.*, s.id as student_id
    from classroom c
    join public.classroom_assignments a on a.class_id = c.id
    cross join students s
    where a.starts_at < p_until and a.expires_at >= p_from
      and (a.removed_at is null or a.removed_at >= p_from)
      and (
        a.target_kind = 'class' or
        (a.target_kind = 'student' and a.target_id = s.id) or
        (a.target_kind = 'group' and (p_groups_by_student -> s.id::text) ? a.target_id::text)
      )
  ), activity as (
    select l.*
    from classroom c
    join public.classroom_activity_ledger l on l.class_id = c.id and l.target_language = c.target_language
    join students s on s.id = l.student_id
    where l.occurred_at >= c.term_starts_at and l.occurred_at < p_until
  ), by_assignment as (
    select
      a.student_id, a.id,
      coalesce(bool_or(l.attempted), false) as attempted,
      count(*) filter (where l.attempted and l.occurred_at >= p_from) as attempts,
      (array_agg(l.occurred_at order by l.activity_index) filter (where l.completed))[1] as completed_at,
      coalesce(bool_or(l.mastered), false) as mastered,
      coalesce(sum(l.active_seconds) filter (where l.occurred_at >= p_from), 0) as active_seconds
    from targeted a
    left join activity l on l.assignment_id = a.id and l.student_id = a.student_id
    group by a.student_id, a.id
  ), by_student as (
    select
      s.id,
      count(*) filter (where l.attempted) as attempts,
      count(*) filter (where l.completed) as completions,
      coalesce(sum(l.active_seconds), 0) as active_seconds
    from students s
    left join activity l on l.student_id = s.id and l.occurred_at >= p_from
    group by s.id
  )
  select jsonb_build_object(
    'classId', c.id,
    'targetLanguage', c.target_language,
    'assignments', coalesce((
      select jsonb_agg(jsonb_build_object(
        'studentId', t.student_id,
        'assignmentId', t.id,
        'startsAt', to_char(t.starts_at at time zone 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'),
        'dueAt', to_char(t.due_at at time zone 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'),
        'expiresAt', to_char(t.expires_at at time zone 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'),
        'removedAt', to_char(t.removed_at at time zone 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'),
        'attempted', a.attempted,
        'attempts', a.attempts,
        'completedAt', to_char(a.completed_at at time zone 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'),
        'firstAttemptAccuracy', f.accuracy,
        'mastered', a.mastered,
        'activeSeconds', a.active_seconds
      ) order by t.student_id, t.id)
      from targeted t
      join by_assignment a on a.student_id = t.student_id and a.id = t.id
      left join public.classroom_assignment_first_attempts f on
        f.class_id = c.id and f.student_id = t.student_id and f.assignment_id = t.id
        and f.occurred_at >= c.term_starts_at and f.occurred_at < p_until
    ), '[]'::jsonb),
    'activity', coalesce((
      select jsonb_agg(jsonb_build_object(
        'studentId', b.id,
        'attempts', b.attempts,
        'completions', b.completions,
        'activeSeconds', b.active_seconds
      ) order by b.id)
      from by_student b
    ), '[]'::jsonb)
  )
  from classroom c;
$$;

revoke all on function public.read_classroom_progress_snapshot(uuid, text, uuid[], jsonb, timestamptz, timestamptz, timestamptz)
  from public, anon, authenticated;
grant execute on function public.read_classroom_progress_snapshot(uuid, text, uuid[], jsonb, timestamptz, timestamptz, timestamptz)
  to service_role;

-- Resolve consumer authority through S08, including grant-bound assignment
-- groups. Parents require a separate school-authorized authority adapter.
create or replace function public.resolve_classroom_progress_grant(
  p_actor_id uuid, p_class_id uuid, p_student_id uuid, p_staff_mfa boolean,
  p_export_reauthenticated boolean, p_for_export boolean, p_now timestamptz
) returns jsonb
language sql
stable
security invoker
set search_path = ''
as $$
  with actor_grant as (
    select g.*
    from school.roster_grants(p_actor_id, p_staff_mfa, p_now) g
    where g.class_id = p_class_id
      and case
        when g.role in ('teacher', 'co_teacher') then
          p_staff_mfa and (not p_for_export or p_export_reauthenticated)
        when g.role = 'student' then
          not p_for_export and g.access = 'current' and (p_student_id is null or p_student_id = p_actor_id)
        else false
      end
    order by case when g.role = 'student' then 1 else 0 end, g.grant_id
    limit 1
  ), classroom as (
    select c.*, g.grant_id, g.role
    from public.classrooms c
    join actor_grant g on g.class_id = c.id and g.target_language = c.target_language
    where c.lifecycle_state = 'active'
      or (c.lifecycle_state = 'archived' and c.term_ends_at <= c.lifecycle_effective_at and c.term_ends_at <= p_now)
  ), roster as (
    select distinct m.actor_id, m.id
    from classroom c
    join school.class_memberships m on m.class_id = c.id
    where m.role = 'student'
      and m.age_band in ('13_17', '18_plus')
      and m.revoked_at is null
      and m.valid_from <= least(p_now, c.term_ends_at - interval '1 microsecond')
      and (m.valid_until is null or least(p_now, c.term_ends_at - interval '1 microsecond') < m.valid_until)
      and (p_student_id is null or m.actor_id = p_student_id)
      and (c.role <> 'student' or m.actor_id = p_actor_id)
  ), group_roster as (
    select r.actor_id, jsonb_agg(distinct gm.group_id order by gm.group_id) as group_ids
    from classroom c
    join public.classroom_assignment_group_members gm on gm.class_id = c.id
    join roster r on r.id = gm.roster_grant_id
    group by r.actor_id
  ), groups_by_student as (
    select coalesce(jsonb_object_agg(actor_id, group_ids), '{}'::jsonb) as groups
    from group_roster
  )
  select jsonb_build_object(
    'classId', c.id,
    'targetLanguage', c.target_language,
    'termStartsAt', to_char(c.term_starts_at at time zone 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'),
    'termEndsAt', to_char(c.term_ends_at at time zone 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'),
    'active', true,
    'role', c.role,
    'revision', jsonb_build_array(
      c.policy_revision, c.grant_id, coalesce((select jsonb_agg(r.id order by r.id) from roster r), '[]'::jsonb), g.groups
    )::text,
    'staffMfa', p_staff_mfa,
    'exportReauthenticated', p_export_reauthenticated,
    'schoolAuthorizedParent', false,
    'studentIds', coalesce((select jsonb_agg(distinct r.actor_id order by r.actor_id) from roster r), '[]'::jsonb),
    'groupsByStudent', g.groups
  )
  from classroom c cross join groups_by_student g;
$$;

revoke all on function public.resolve_classroom_progress_grant(uuid, uuid, uuid, boolean, boolean, boolean, timestamptz)
  from public, anon, authenticated;
grant execute on function public.resolve_classroom_progress_grant(uuid, uuid, uuid, boolean, boolean, boolean, timestamptz)
  to service_role;

-- S08 school_student_record owns the exact subject check and append-only
-- audit transaction. This restricted view supplies the same class snapshots
-- for its full-term reads, including retained school enrollment records.
create or replace view school.class_record_rollups as
select c.id as origin_class_id, s.actor_id as subject_id, c.target_language, snap.summary
from public.classrooms c
cross join lateral (
  select distinct m.actor_id
  from school.class_memberships m
  where m.class_id = c.id and m.role = 'student'
    and m.valid_from < c.term_ends_at
    and (m.valid_until is null or c.term_starts_at < m.valid_until)
    and (m.revoked_at is null or greatest(c.term_starts_at, m.valid_from) < m.revoked_at)
) s
cross join lateral (
  select coalesce(jsonb_agg(distinct gm.group_id), '[]'::jsonb) as ids
  from public.classroom_assignment_group_members gm
  join school.class_memberships m on m.id = gm.roster_grant_id and m.class_id = gm.class_id
  where gm.class_id = c.id and m.actor_id = s.actor_id
) g
cross join lateral (
  select public.read_classroom_progress_snapshot(
    c.id, c.target_language, array[s.actor_id], jsonb_build_object(s.actor_id, g.ids),
    c.term_starts_at, least(c.term_ends_at, statement_timestamp()), statement_timestamp()
  ) as summary
) snap
where snap.summary is not null;

revoke all on school.class_record_rollups from public, anon, authenticated, service_role;

create or replace function school.class_record_rollups_ready() returns boolean
language sql stable set search_path = ''
as $$ select true $$;
revoke all on function school.class_record_rollups_ready() from public, anon, authenticated, service_role;

-- Confirm delivery of an already scoped, date-filtered snapshot. The actor and
-- assurance come from the signed session. S08 owns each record audit; its
-- full-term summaries stay inside this transaction.
create or replace function public.confirm_classroom_progress_read(
  p_class_id uuid, p_student_id uuid, p_target_language text, p_from timestamptz,
  p_until timestamptz, p_for_export boolean, p_revision text
) returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_actor uuid := auth.uid();
  v_claims jsonb := auth.jwt();
  v_now timestamptz := statement_timestamp();
  v_mfa boolean := v_claims->>'aal' = 'aal2';
  v_reauth boolean := school.has_recent_record_reauthentication(v_claims, v_now);
  v_preferences text := nullif(current_setting('request.headers', true), '')::jsonb->>'prefer';
  v_grant jsonb;
  v_subject uuid;
  v_action text;
  v_reason text;
begin
  if v_actor is null or v_claims->>'is_anonymous' = 'true' or p_for_export is null or p_revision is null
    or v_preferences ~* '(^|,)\s*tx\s*=\s*rollback\s*(,|$)'
    or not coalesce(p_from < p_until and p_until <= v_now, false) then
    return false;
  end if;

  v_grant := public.resolve_classroom_progress_grant(
    v_actor, p_class_id, p_student_id, v_mfa, v_reauth, p_for_export, v_now
  );
  if v_grant ->> 'revision' is distinct from p_revision
    or v_grant ->> 'targetLanguage' is distinct from p_target_language
    or p_from < (v_grant->>'termStartsAt')::timestamptz
    or p_until > (v_grant->>'termEndsAt')::timestamptz then
    return false;
  end if;

  -- Follow the class → roster → groups lock order used by classroom writes.
  -- Recheck the same decision after waiting for any archive or revocation.
  perform 1 from public.classrooms c where c.id = p_class_id for share;
  if not found then return false; end if;

  perform 1 from school.class_memberships m
    where m.class_id = p_class_id and (m.actor_id = v_actor or m.role = 'student')
    order by m.id for share;
  perform 1 from public.classroom_assignment_group_members g
    where g.class_id = p_class_id order by g.group_id, g.roster_grant_id for share;

  v_grant := public.resolve_classroom_progress_grant(
    v_actor, p_class_id, p_student_id, v_mfa, v_reauth, p_for_export, v_now
  );
  if v_grant ->> 'revision' is distinct from p_revision then return false; end if;

  v_action := case when p_for_export then 'export' else 'read' end;
  v_reason := case
    when p_for_export then 'gradebook'
    when v_grant->>'role' = 'student' then 'self_progress'
    else 'instruction'
  end;
  for v_subject in select subject::uuid from jsonb_array_elements_text(v_grant->'studentIds') s(subject) loop
    perform public.school_student_record(p_class_id, p_target_language, v_subject, v_action, v_reason);
  end loop;
  return true;
end;
$$;

revoke all on function public.confirm_classroom_progress_read(uuid, uuid, text, timestamptz, timestamptz, boolean, text)
  from public, anon, authenticated, service_role;
grant execute on function public.confirm_classroom_progress_read(uuid, uuid, text, timestamptz, timestamptz, boolean, text)
  to authenticated;

-- Teacher class focus uses the same current target preview as assignments.
create table if not exists public.classroom_focus_plans (
  id uuid primary key,
  class_id uuid not null references public.classrooms (id) on delete restrict,
  target_kind text not null check (target_kind in ('class', 'group', 'student')),
  target_id uuid,
  concept_ids text[] not null,
  strength smallint not null check (strength between 1 and 3),
  starts_at timestamptz not null,
  ends_at timestamptz not null,
  removed_at timestamptz,
  check ((target_kind = 'class') = (target_id is null)),
  check (cardinality(concept_ids) > 0 and array_position(concept_ids, null) is null),
  check (starts_at < ends_at and ends_at - starts_at <= interval '1008 hours')
);

create index if not exists classroom_focus_schedule_idx on public.classroom_focus_plans (class_id, starts_at, ends_at);
alter table public.classroom_focus_plans enable row level security;
revoke all on public.classroom_focus_plans from public, anon, authenticated, service_role;

create or replace function public.create_classroom_focus(
  p_actor_id uuid, p_staff_grant_id uuid, p_mfa boolean, p_focus jsonb, p_preview jsonb
) returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  focus public.classroom_focus_plans;
  inserted boolean;
begin
  focus := jsonb_populate_record(null::public.classroom_focus_plans, p_focus);
  if focus.removed_at is not null or p_mfa is not true or p_preview is null
    or jsonb_typeof(p_preview -> 'recipients') is distinct from 'array'
    or p_preview -> 'recipients' = '[]'::jsonb then
    return false;
  end if;

  perform 1 from public.classrooms c
    where c.id = focus.class_id and c.lifecycle_state = 'active'
      and focus.starts_at >= greatest(c.term_starts_at, c.lifecycle_effective_at)
      and focus.ends_at <= c.term_ends_at and focus.ends_at > statement_timestamp()
    for share;
  if not found then return false; end if;

  perform public.lock_classroom_target_roster(focus.class_id, focus.target_kind, focus.target_id, p_staff_grant_id, p_preview);

  insert into public.classroom_focus_plans
    select focus.*
    where p_preview = public.classroom_assignment_preview(
      p_actor_id, p_staff_grant_id, p_mfa, focus.class_id, focus.target_kind, focus.target_id
    )
    on conflict (id) do nothing returning true into inserted;
  return coalesce(inserted, false);
end;
$$;

-- A soft removal must serialize with archive and staff revocation, and only
-- touches its origin record. Existing attendance and credit rows are retained.
create or replace function public.lock_current_classroom_staff(
  p_actor_id uuid, p_staff_grant_id uuid, p_mfa boolean, p_class_id uuid
) returns boolean
language plpgsql
set search_path = ''
as $$
begin
  if p_mfa is not true then return false; end if;

  perform 1 from public.classrooms where id = p_class_id and lifecycle_state = 'active' for share;
  if not found then return false; end if;

  perform 1 from school.class_memberships m
    where m.id = p_staff_grant_id and m.class_id = p_class_id and m.actor_id = p_actor_id
    for share;
  if not found then return false; end if;

  return exists (
    select 1 from school.roster_grants(p_actor_id, p_mfa, statement_timestamp()) g
    where g.class_id = p_class_id and g.grant_id = p_staff_grant_id
      and g.role in ('teacher', 'co_teacher') and g.access = 'current'
  );
end;
$$;

revoke all on function public.lock_current_classroom_staff(uuid, uuid, boolean, uuid)
  from public, anon, authenticated, service_role;

create or replace function public.remove_classroom_focus(
  p_actor_id uuid, p_staff_grant_id uuid, p_mfa boolean, p_class_id uuid, p_focus_id uuid
) returns boolean
language plpgsql
security definer
set search_path = ''
as $$
begin
  if not public.lock_current_classroom_staff(p_actor_id, p_staff_grant_id, p_mfa, p_class_id) then return false; end if;

  update public.classroom_focus_plans f
  set removed_at = coalesce(f.removed_at, statement_timestamp())
  where f.class_id = p_class_id and f.id = p_focus_id;
  return found;
end;
$$;

create or replace function public.remove_classroom_assignment(
  p_actor_id uuid, p_staff_grant_id uuid, p_mfa boolean, p_class_id uuid, p_assignment_id uuid
) returns boolean
language plpgsql
security definer
set search_path = ''
as $$
begin
  if not public.lock_current_classroom_staff(p_actor_id, p_staff_grant_id, p_mfa, p_class_id) then return false; end if;

  update public.classroom_assignments a
  set removed_at = coalesce(a.removed_at, statement_timestamp())
  where a.class_id = p_class_id and a.id = p_assignment_id;
  return found;
end;
$$;

revoke update (removed_at) on public.classroom_assignments from service_role;
revoke all on function public.remove_classroom_assignment(uuid, uuid, boolean, uuid, uuid) from public, anon, authenticated;
grant execute on function public.remove_classroom_assignment(uuid, uuid, boolean, uuid, uuid) to service_role;

revoke all on function public.create_classroom_focus(uuid, uuid, boolean, jsonb, jsonb) from public, anon, authenticated;
revoke all on function public.remove_classroom_focus(uuid, uuid, boolean, uuid, uuid) from public, anon, authenticated;
grant execute on function public.create_classroom_focus(uuid, uuid, boolean, jsonb, jsonb) to service_role;
grant execute on function public.remove_classroom_focus(uuid, uuid, boolean, uuid, uuid) to service_role;

-- Recheck the signed-in learner's selected grant in the same snapshot as its
-- assignment targets and completions. Keep raw references behind the service
-- role until the caller applies the current learner and content policies.
create or replace function public.classroom_steering_snapshot(p_actor_id uuid, p_class_id uuid, p_roster_grant_id uuid)
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  with learner_grant as (
    select g.*
      from school.roster_grants(p_actor_id, false, statement_timestamp()) g
     where g.class_id = p_class_id and g.grant_id = p_roster_grant_id
       and g.role = 'student' and g.access = 'current'
  ), group_scope as (
    select gm.group_id from public.classroom_assignment_group_members gm
    join learner_grant g on g.class_id = gm.class_id and g.grant_id = gm.roster_grant_id
  ), targeted as (
    select a.* from public.classroom_assignments a
    join learner_grant g on g.class_id = a.class_id
    where a.removed_at is null and statement_timestamp() < a.expires_at and (
      a.target_kind = 'class'
      or (a.target_kind = 'student' and a.target_id = p_actor_id)
      or (a.target_kind = 'group' and a.target_id in (select group_id from group_scope))
    )
  ), targeted_focus as (
    select f.* from public.classroom_focus_plans f
    join learner_grant g on g.class_id = f.class_id
    where f.removed_at is null and statement_timestamp() < f.ends_at and (
      f.target_kind = 'class'
      or (f.target_kind = 'student' and f.target_id = p_actor_id)
      or (f.target_kind = 'group' and f.target_id in (select group_id from group_scope))
    )
  ), completed as (
    select distinct l.assignment_id from public.classroom_activity_ledger l
    join targeted a on a.class_id = l.class_id and a.id = l.assignment_id
    where l.student_id = p_actor_id and l.completed
  ), snapshot as (
    select
      coalesce((select jsonb_agg(group_id order by group_id) from group_scope), '[]'::jsonb) as groups,
      coalesce((select jsonb_agg(to_jsonb(a) order by a.id) from targeted a), '[]'::jsonb) as assignments,
      coalesce((select jsonb_agg(jsonb_build_object(
        'id', f.id, 'classId', f.class_id, 'target_kind', f.target_kind, 'target_id', f.target_id,
        'source', 'teacher', 'concepts', f.concept_ids, 'strength', f.strength,
        'startsAt', f.starts_at, 'endsAt', f.ends_at
      ) order by f.id) from targeted_focus f), '[]'::jsonb) as focus,
      coalesce((select jsonb_agg(assignment_id order by assignment_id) from completed), '[]'::jsonb) as completed_ids
  )
  select jsonb_build_object(
    'scope', jsonb_build_object(
      'classId', c.id, 'learnerId', p_actor_id, 'language', c.target_language,
      'groupIds', s.groups, 'policyRevision', c.policy_revision::text,
      'grantRevision', g.grant_id, 'accessEndsAt', g.valid_until, 'newsEnabled', c.news_enabled,
      'steeringRevision', encode(sha256(convert_to(jsonb_build_array(
        c.policy_revision, g.grant_id, g.age_band, g.valid_from, g.valid_until, s.groups, s.assignments, s.focus, s.completed_ids
      )::text, 'UTF8')), 'hex')
    ),
    'policy', jsonb_build_object(
      'ageBand', g.age_band, 'grade', c.grade, 'targetLevel', c.target_level,
      'maturityCeiling', c.maturity_ceiling, 'blockedFlags', c.blocked_flags
    ),
    'assignments', s.assignments,
    'focus', s.focus,
    'completedIds', s.completed_ids
  )
  from snapshot s
  join learner_grant g on true
  join public.classrooms c on c.id = g.class_id
  where c.lifecycle_state = 'active';
$$;

revoke all on function public.classroom_steering_snapshot(uuid, uuid, uuid) from public, anon, authenticated, service_role;
grant execute on function public.classroom_steering_snapshot(uuid, uuid, uuid) to service_role;

commit;
