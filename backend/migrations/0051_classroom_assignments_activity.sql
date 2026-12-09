-- Session 10 classroom assignments and origin-scoped credited activity.
-- Apply after 0049 (classrooms) and 0050 (current grants).
begin;

create table public.classroom_assignments (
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

create index classroom_assignments_schedule_idx
  on public.classroom_assignments (class_id, starts_at, due_at);

create table public.classroom_activity_ledger (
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

create index classroom_activity_by_date_idx
  on public.classroom_activity_ledger (class_id, occurred_at, student_id);

create index classroom_activity_assignment_attempt_idx
  on public.classroom_activity_ledger (class_id, student_id, assignment_id, activity_index)
  where attempted and assignment_id is not null;

alter table public.classroom_assignments enable row level security;
alter table public.classroom_activity_ledger enable row level security;
revoke all on public.classroom_assignments, public.classroom_activity_ledger from public, anon, authenticated, service_role;
grant select, insert, update (removed_at) on public.classroom_assignments to service_role;
grant select on public.classroom_activity_ledger to service_role;

-- First accepted attempt (including an ungraded attempt) is stable across
-- concurrent identical submissions and later retries or improved attempts.
create view public.classroom_assignment_first_attempts
with (security_invoker = true)
as
select distinct on (class_id, student_id, assignment_id)
  class_id, student_id, assignment_id, occurred_at, accuracy
from public.classroom_activity_ledger
where attempted and assignment_id is not null
order by class_id, student_id, assignment_id, activity_index;

revoke all on public.classroom_assignment_first_attempts from public, anon, authenticated;
grant select on public.classroom_assignment_first_attempts to service_role;

-- Call after the actor, assignment target, eligibility and item evidence
-- checks. The locked class and grant bind the resulting credit to the original
-- enrollment and current policy even if a revoke races the request.
create function public.persist_classroom_activity(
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

commit;
