-- Class grants and read-only workspace discovery. Session 10 owns class lifecycle
-- and joins. The canonical order is 0048 organizations, 0049 classrooms, then 0050
-- grants. Without 0049, the lifecycle projection stays empty for independent checks.
begin;

create table if not exists school.class_memberships (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null,
  actor_id uuid not null references auth.users (id) on delete cascade,
  role text not null check (role in ('student', 'teacher', 'co_teacher', 'substitute')),
  age_band text check (age_band in ('under_13', '13_17', '18_plus')),
  valid_from timestamptz not null default statement_timestamp(),
  valid_until timestamptz,
  revoked_at timestamptz,
  check (role = 'student' or age_band is null),
  check (isfinite(valid_from)),
  check (valid_until is null or (isfinite(valid_until) and valid_until > valid_from)),
  check (role <> 'substitute' or valid_until is not null)
);
create index if not exists school_class_memberships_actor_idx on school.class_memberships (actor_id, class_id, role);
create index if not exists school_class_memberships_subject_idx on school.class_memberships (class_id, actor_id)
  where role = 'student';

create table if not exists school.support_class_grants (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null,
  org_id uuid not null references school.orgs (id),
  actor_id uuid not null references auth.users (id) on delete cascade,
  reason text not null check (length(btrim(reason)) between 1 and 500),
  valid_from timestamptz not null default statement_timestamp(),
  valid_until timestamptz not null,
  revoked_at timestamptz,
  check (isfinite(valid_from) and isfinite(valid_until) and valid_until > valid_from)
);
create index if not exists school_support_class_grants_actor_idx on school.support_class_grants (actor_id, class_id, org_id);

-- Preserve the empty 0048 projection on a roster-only branch. In the combined
-- chain, admit adult-app classes from the S10 table and exclude in-progress archives.
do $$
begin
  if to_regclass('public.classrooms') is not null then
    create or replace view school.roster_class_lifecycle as
    select c.id as class_id, c.organization_id as org_id, c.target_language,
           case when c.lifecycle_state in ('active', 'archived') then c.lifecycle_state else 'reconciling' end as status,
           case when c.lifecycle_state = 'active' then greatest(c.term_starts_at, c.lifecycle_effective_at)
                else c.term_starts_at end as term_start,
           c.term_ends_at as term_end, c.policy_revision::text as policy_revision
    from public.classrooms c
    join school.orgs o on o.id = c.organization_id and o.kind = 'school'
    where c.grade in ('higher_ed', 'adult_programme')
      and c.lifecycle_effective_at <= statement_timestamp();

    if not exists (select 1 from pg_constraint where conrelid = 'school.class_memberships'::regclass
                   and conname = 'school_class_memberships_class_fk') then
      alter table school.class_memberships
        add constraint school_class_memberships_class_fk foreign key (class_id) references public.classrooms (id);
    end if;
    if not exists (select 1 from pg_constraint where conrelid = 'school.support_class_grants'::regclass
                   and conname = 'school_support_class_grants_class_fk') then
      alter table school.support_class_grants
        add constraint school_support_class_grants_class_fk foreign key (class_id) references public.classrooms (id);
    end if;
  end if;
end;
$$;

alter table school.class_memberships enable row level security;
alter table school.support_class_grants enable row level security;
revoke all on school.class_memberships, school.support_class_grants from public, anon, authenticated;
grant select, insert, update, delete on school.class_memberships, school.support_class_grants to service_role;

-- Revoking an enrollment or staff grant is permanent for its identifier.
-- Re-enrollment or reappointment must issue a new ID, including through join codes.
create or replace function school.keep_roster_grant_identity() returns trigger
language plpgsql set search_path = '' as $$
begin
  if (new.id, new.class_id, new.actor_id, new.role, new.valid_from)
       is distinct from (old.id, old.class_id, old.actor_id, old.role, old.valid_from)
     or (old.revoked_at is not null and new.revoked_at is distinct from old.revoked_at) then
    raise exception 'issue a new roster grant';
  end if;
  if new.revoked_at is null and old.valid_until <= statement_timestamp()
     and new.valid_until is distinct from old.valid_until then
    raise exception 'issue a new roster grant';
  end if;
  return new;
end;
$$;
revoke all on function school.keep_roster_grant_identity() from public, anon, authenticated;
drop trigger if exists keep_roster_grant_identity on school.class_memberships;
create trigger keep_roster_grant_identity before update on school.class_memberships
for each row execute function school.keep_roster_grant_identity();

-- Keep the receipt when a grant is revoked. An old operation can return its
-- original ID without creating an enrollment or making that ID authoritative.
create table if not exists school.enrollment_receipts (
  actor_id uuid not null references auth.users (id) on delete cascade,
  operation_id uuid not null,
  class_id uuid not null,
  school_id uuid not null,
  target_language text not null,
  age_band text not null,
  grant_id uuid not null,
  primary key (actor_id, operation_id)
);
alter table school.enrollment_receipts enable row level security;
revoke all on school.enrollment_receipts from public, anon, authenticated, service_role;

-- The verified redemption service derives the actor, accepted code scope and
-- eligible age band. Call this within the same transaction as code redemption.
create or replace function school.enroll_student(
  p_class uuid, p_school uuid, p_target text, p_actor uuid, p_operation uuid, p_age_band text
) returns uuid
language plpgsql security definer set search_path = '' as $$
declare
  v_receipt school.enrollment_receipts%rowtype;
  v_class record;
  v_now timestamptz;
  v_grant uuid;
  v_age_band text;
begin
  if p_class is null or p_school is null or p_actor is null or p_operation is null
      or p_target is null or p_target !~ '^[a-z]{2,3}$' then
    raise exception using errcode = 'OK400', message = 'invalid_enrollment';
  end if;
  if p_age_band is null or p_age_band not in ('13_17', '18_plus') then
    raise exception using errcode = 'OK403', message = 'enrollment_denied';
  end if;
  if to_regclass('public.classrooms') is null then
    raise exception using errcode = 'OK503', message = 'enrollment_unavailable';
  end if;

  -- Archive updates this physical row. Read lifecycle and time after the lock
  -- is acquired, including when the transaction began before archive.
  select c.organization_id, c.target_language, c.grade, c.lifecycle_state,
         c.lifecycle_effective_at, c.term_starts_at, c.term_ends_at
    into v_class
    from public.classrooms c where c.id = p_class for update;
  if not found then
    raise exception using errcode = 'OK403', message = 'enrollment_denied';
  end if;

  select * into v_receipt from school.enrollment_receipts r
    where r.actor_id = p_actor and r.operation_id = p_operation;
  if found then
    if (v_receipt.class_id, v_receipt.school_id, v_receipt.target_language, v_receipt.age_band)
        is distinct from (p_class, p_school, p_target, p_age_band) then
      raise exception using errcode = 'OK409', message = 'enrollment_operation_conflict';
    end if;
    return v_receipt.grant_id;
  end if;

  v_now := clock_timestamp();
  if not coalesce(
      v_class.organization_id = p_school and v_class.target_language = p_target
      and v_class.grade in ('higher_ed', 'adult_programme') and v_class.lifecycle_state = 'active'
      and isfinite(v_class.term_starts_at) and isfinite(v_class.term_ends_at)
      and v_class.term_starts_at <= v_now and v_class.lifecycle_effective_at <= v_now
      and v_now < v_class.term_ends_at, false) then
    raise exception using errcode = 'OK403', message = 'enrollment_denied';
  end if;

  perform 1 from school.orgs o where o.id = p_school and o.kind = 'school' for share;
  if not found then
    raise exception using errcode = 'OK403', message = 'enrollment_denied';
  end if;
  perform 1 from auth.users u where u.id = p_actor for key share;
  if not found then
    raise exception using errcode = 'OK403', message = 'enrollment_denied';
  end if;

  select m.id, m.age_band into v_grant, v_age_band from school.class_memberships m
    where m.actor_id = p_actor and m.class_id = p_class and m.role = 'student'
      and m.revoked_at is null and m.valid_from <= v_now
      and (m.valid_until is null or v_now < m.valid_until)
    order by m.id limit 1 for update;
  if found then
    if v_age_band is distinct from p_age_band then
      raise exception using errcode = 'OK403', message = 'enrollment_denied';
    end if;
  else
    insert into school.class_memberships (class_id, actor_id, role, age_band, valid_from)
      values (p_class, p_actor, 'student', p_age_band, v_now) returning id into v_grant;
  end if;

  insert into school.enrollment_receipts (actor_id, operation_id, class_id, school_id, target_language, age_band, grant_id)
    values (p_actor, p_operation, p_class, p_school, p_target, p_age_band, v_grant)
    on conflict (actor_id, operation_id) do nothing;
  if not found then
    -- A mismatched same-actor operation raced under another class lock.
    -- Raising rolls back any new grant made by this call.
    raise exception using errcode = 'OK409', message = 'enrollment_operation_conflict';
  end if;
  return v_grant;
end;
$$;
revoke all on function school.enroll_student(uuid, uuid, text, uuid, uuid, text)
  from public, anon, authenticated;
grant execute on function school.enroll_student(uuid, uuid, text, uuid, uuid, text) to service_role;

-- Only trusted roster writers issue substitute grants. The selector and action
-- checks independently clip the grant to the live class term.
create or replace function school.issue_substitute_grant(
  p_class uuid, p_actor uuid, p_start timestamptz default statement_timestamp(),
  p_end timestamptz default null
) returns uuid language sql set search_path = '' as $$
  insert into school.class_memberships (class_id, actor_id, role, valid_from, valid_until)
  select c.class_id, p_actor, 'substitute', p_start, coalesce(p_end, p_start + interval '72 hours')
  from school.roster_class_lifecycle c
  where c.class_id = p_class and c.status = 'active'
    and c.term_start <= p_start and p_start < c.term_end
  returning id
$$;
revoke all on function school.issue_substitute_grant(uuid, uuid, timestamptz, timestamptz)
  from public, anon, authenticated;
grant execute on function school.issue_substitute_grant(uuid, uuid, timestamptz, timestamptz) to service_role;

-- The dashboard spec permits teacher/co-teacher class-record access for 30 days
-- after term. Explicit grant expiry or revocation takes precedence. The view
-- excludes inactive and reconciling classes from all record decisions.
create or replace function school.roster_record_classes(p_now timestamptz)
returns setof school.roster_class_lifecycle language sql stable set search_path = '' as $$
  select c.*
  from school.roster_class_lifecycle c
  where c.status in ('active', 'archived')
    and c.target_language ~ '^[a-z]{2,3}$' and length(btrim(c.policy_revision)) > 0
    and isfinite(c.term_start) and isfinite(c.term_end) and c.term_start < c.term_end
    and c.term_start <= p_now and p_now < c.term_end + interval '720 hours'
    and (c.status = 'active' or c.term_end <= p_now)
$$;
revoke all on function school.roster_record_classes(timestamptz) from public, anon, authenticated;
grant execute on function school.roster_record_classes(timestamptz) to service_role;

create or replace function school.roster_grants(p_actor uuid, p_mfa boolean, p_now timestamptz)
returns table (
  grant_id uuid, class_id uuid, org_id uuid, target_language text, role text, age_band text,
  valid_from timestamptz, valid_until timestamptz, access text, policy_revision text
)
language sql stable set search_path = '' as $$
  with candidates as (
    select m.id, c.class_id, c.org_id, c.target_language, m.role, m.age_band, c.policy_revision,
           greatest(c.term_start, m.valid_from) as effective_start,
           least(c.term_end, m.valid_until) as current_end,
           least(c.term_end + interval '720 hours', m.valid_until) as historical_end,
           c.status = 'active' and p_now < c.term_end as is_current
    from school.class_memberships m
    join school.roster_record_classes(p_now) c on c.class_id = m.class_id
    where m.actor_id = p_actor and m.revoked_at is null
      and m.valid_from <= p_now and m.valid_from < c.term_end
      and (m.valid_until is null or p_now < m.valid_until)
      and (
        (m.role = 'student' and m.age_band in ('13_17', '18_plus'))
        or (p_mfa and m.role in ('teacher', 'co_teacher', 'substitute'))
      )
  )
  select id, candidates.class_id, candidates.org_id, candidates.target_language,
         candidates.role, candidates.age_band, effective_start,
         case when is_current then current_end else historical_end end,
         case when is_current then 'current' else 'historical' end, candidates.policy_revision
  from candidates
  where is_current or candidates.role in ('teacher', 'co_teacher')
$$;
revoke all on function school.roster_grants(uuid, boolean, timestamptz) from public, anon, authenticated;
grant execute on function school.roster_grants(uuid, boolean, timestamptz) to service_role;

-- These role-specific helpers supply authority only. The record consumer must
-- check the exact class-tagged subject and commit an audit row before disclosure.
create or replace function school.roster_record_grant(
  p_actor uuid, p_mfa boolean, p_now timestamptz, p_role text, p_class uuid, p_org uuid
) returns uuid language sql stable set search_path = '' as $$
  select grant_id from (
    select g.grant_id
    from school.roster_grants(p_actor, p_mfa, p_now) g
    where p_role in ('teacher', 'co_teacher') and g.role = p_role
      and g.class_id = p_class and g.org_id is not distinct from p_org

    union all

    select m.id
    from school.org_memberships m
    join school.roster_record_classes(p_now) c on c.org_id = m.org_id
    where p_role = 'school_admin' and p_mfa and m.actor_id = p_actor and m.role = p_role
      and m.org_id = p_org and c.class_id = p_class and m.revoked_at is null
      and m.valid_from <= p_now and (m.valid_until is null or p_now < m.valid_until)

    union all

    select g.id
    from school.support_class_grants g
    join school.roster_record_classes(p_now) c on c.class_id = g.class_id and c.org_id = g.org_id
    where p_role = 'support' and p_mfa and g.actor_id = p_actor and g.class_id = p_class
      and g.org_id = p_org and g.revoked_at is null and g.valid_from <= p_now and p_now < g.valid_until
  ) grants
  order by grant_id limit 1
$$;
revoke all on function school.roster_record_grant(uuid, boolean, timestamptz, text, uuid, uuid)
  from public, anon, authenticated;
grant execute on function school.roster_record_grant(uuid, boolean, timestamptz, text, uuid, uuid) to service_role;

create or replace function school.roster_aggregate_grant(
  p_actor uuid, p_mfa boolean, p_now timestamptz, p_role text, p_org uuid
) returns uuid language sql stable set search_path = '' as $$
  select m.id from school.org_memberships m
  where p_mfa and m.actor_id = p_actor and m.org_id = p_org
    and p_role in ('school_admin', 'district_admin') and m.role = p_role
    and m.revoked_at is null and m.valid_from <= p_now and (m.valid_until is null or p_now < m.valid_until)
  order by m.id limit 1
$$;
revoke all on function school.roster_aggregate_grant(uuid, boolean, timestamptz, text, uuid)
  from public, anon, authenticated;
grant execute on function school.roster_aggregate_grant(uuid, boolean, timestamptz, text, uuid) to service_role;

-- JWT claims are supplied by PostgREST after signature validation. No caller
-- may supply actor ID, time, or assurance level to the public functions.
create or replace function public.school_workspace_grants()
returns table (
  grant_id uuid, class_id uuid, org_id uuid, target_language text, role text, age_band text,
  valid_from timestamptz, valid_until timestamptz, policy_revision text
)
language sql stable security definer set search_path = '' as $$
  select g.grant_id, g.class_id, g.org_id, g.target_language, g.role, g.age_band, g.valid_from, g.valid_until, g.policy_revision
  from school.roster_grants(auth.uid(), auth.jwt()->>'aal' = 'aal2', statement_timestamp()) g
  where g.access = 'current' and auth.jwt()->>'is_anonymous' is distinct from 'true'
  order by g.class_id, g.role, g.grant_id
$$;
revoke all on function public.school_workspace_grants() from public, anon, authenticated;
grant execute on function public.school_workspace_grants() to authenticated;

-- A grant ID from a refresh or an offline queue is only a selector. Every
-- operation resolves it against the actor, explicit role, class, and language.
-- Data mutation/reads should use the same decision inside their transaction.
create or replace function public.school_class_grant(
  p_grant uuid, p_class uuid, p_target text, p_role text, p_action text
) returns boolean language sql stable security definer set search_path = '' as $$
  select exists (
    select 1 from public.school_workspace_grants() g
    where g.grant_id = p_grant and g.class_id = p_class and g.target_language = p_target and g.role = p_role
      and case p_action
        when 'use_workspace' then g.role = 'student'
        when 'read_class' then g.role in ('student', 'teacher', 'co_teacher', 'substitute')
        when 'post_announcement' then g.role in ('teacher', 'co_teacher', 'substitute')
        when 'manage_class' then g.role in ('teacher', 'co_teacher')
        else false
      end
  )
$$;
revoke all on function public.school_class_grant(uuid, uuid, text, text, text) from public, anon, authenticated;
grant execute on function public.school_class_grant(uuid, uuid, text, text, text) to authenticated;

-- The empty adapters fail closed until the owning surfaces supply trusted data.
do $$
begin
  if to_regclass('school.personal_age_scope') is null then
    create view school.personal_age_scope as
    select null::uuid as actor_id, null::text as age_tier, null::text as revision where false;
  end if;
  if to_regclass('school.class_record_rollups') is null then
    create view school.class_record_rollups as
    select null::uuid as origin_class_id, null::uuid as subject_id,
           null::text as target_language, null::jsonb as summary where false;
  end if;
  if to_regprocedure('school.class_record_rollups_ready()') is null then
    create function school.class_record_rollups_ready() returns boolean
    language sql stable set search_path = '' as 'select false';
  end if;
end;
$$;
revoke all on function school.class_record_rollups_ready() from public, anon, authenticated, service_role;

create table if not exists school.data_access_log (
  id uuid primary key default gen_random_uuid(),
  actor_id uuid not null,
  subject_id uuid not null,
  school_id uuid,
  class_id uuid not null,
  target_language text not null check (target_language ~ '^[a-z]{2,3}$'),
  action text not null,
  reason text not null,
  accessed_at timestamptz not null default clock_timestamp(),
  check (
    (action = 'read' and reason in ('self_progress', 'instruction', 'educational_review', 'support_case'))
    or (action = 'export' and reason = 'gradebook')
  )
);
create index if not exists data_access_log_scope_time_idx on school.data_access_log (school_id, class_id, accessed_at);

alter table school.data_access_log enable row level security;
revoke all on school.personal_age_scope, school.class_record_rollups, school.data_access_log
  from public, anon, authenticated, service_role;

create or replace function school.prevent_access_log_change() returns trigger
language plpgsql set search_path = '' as $$
begin
  raise exception 'school access log is append-only';
end;
$$;
revoke all on function school.prevent_access_log_change() from public, anon, authenticated, service_role;
drop trigger if exists prevent_access_log_change on school.data_access_log;
create trigger prevent_access_log_change before update or delete or truncate on school.data_access_log
for each statement execute function school.prevent_access_log_change();

-- PostgREST supplies signed JWT claims. A refresh does not update the AMR timestamp.
-- Only a fresh TOTP step at AAL2 qualifies for this export implementation.
create or replace function school.has_recent_record_reauthentication(p_claims jsonb, p_now timestamptz)
returns boolean language sql stable set search_path = '' as $$
  select p_claims->>'aal' = 'aal2' and exists (
    select 1 from jsonb_array_elements(case when jsonb_typeof(p_claims->'amr') = 'array'
      then p_claims->'amr' else '[]'::jsonb end) step
    where step->>'method' = 'totp'
      and case when jsonb_typeof(step->'timestamp') = 'number' then
        (step->>'timestamp')::numeric between extract(epoch from p_now - interval '5 minutes') and extract(epoch from p_now)
        else false end
  )
$$;
revoke all on function school.has_recent_record_reauthentication(jsonb, timestamptz) from public, anon, authenticated, service_role;

create or replace function public.school_resolve_scope(p_workspace uuid, p_target_language text, p_require_adult boolean default false)
returns jsonb language plpgsql stable security definer set search_path = '' as $$
declare
  v_actor uuid := auth.uid();
  v_claims jsonb := auth.jwt();
  v_now timestamptz := statement_timestamp();
  v_age text;
  v_policy text;
  v_grant record;
  v_revision text;
begin
  if v_actor is null or v_claims->>'is_anonymous' = 'true' then
    raise exception using errcode = 'OK401', message = 'authentication_required';
  end if;
  if p_target_language is null or p_target_language !~ '^[a-z]{2,3}$' or p_require_adult is null then
    raise exception using errcode = 'OK400', message = 'invalid_request';
  end if;

  if p_workspace is null then
    -- A trusted provider must return one versioned age decision. Conflicting or
    -- missing profile data cannot grant an adult route.
    select min(a.age_tier), min(a.revision) into v_age, v_policy
    from school.personal_age_scope a where a.actor_id = v_actor
    having count(*) = 1;
    if v_policy is null or btrim(v_policy) = '' or v_age not in ('under_13', '13_17', '18_plus') then
      v_age := null;
    end if;
    if p_require_adult and v_age is distinct from '18_plus' then
      raise exception using errcode = 'OK463', message = 'adult_required';
    end if;
    v_revision := encode(sha256(convert_to(jsonb_build_array('personal', v_actor, p_target_language, v_age, v_policy)::text, 'UTF8')), 'hex');
    return jsonb_build_object('v', 1, 'actorId', v_actor, 'workspaceId', 'personal', 'targetLanguage', p_target_language,
      'schoolId', null, 'classId', null, 'grantId', null, 'effectiveRole', 'learner', 'ageTier', coalesce(v_age, 'unknown'),
      'validFrom', null, 'validUntil', null, 'revision', v_revision);
  end if;

  select g.* into v_grant
  from school.roster_grants(v_actor, v_claims->>'aal' = 'aal2', v_now) g
  where g.class_id = p_workspace and g.target_language = p_target_language and g.access = 'current'
    and nullif(btrim(g.policy_revision), '') is not null
  -- A dual-role account keeps its learner policy where it has a learner seat.
  -- Read/export independently evaluates the exact resource and action.
  order by case g.role when 'student' then 0 when 'teacher' then 1 when 'co_teacher' then 2 else 3 end, g.grant_id
  limit 1;
  if not found then
    raise exception using errcode = 'OK403', message = 'scope_denied';
  end if;
  if p_require_adult and v_grant.age_band is distinct from '18_plus' then
    raise exception using errcode = 'OK463', message = 'adult_required';
  end if;
  v_revision := encode(sha256(convert_to(jsonb_build_array(
    v_grant.grant_id, v_grant.class_id, v_grant.org_id, v_grant.target_language, v_grant.role, v_grant.age_band,
    extract(epoch from v_grant.valid_from), extract(epoch from v_grant.valid_until), v_grant.policy_revision
  )::text, 'UTF8')), 'hex');
  return jsonb_build_object('v', 1, 'actorId', v_actor, 'workspaceId', v_grant.class_id, 'targetLanguage', v_grant.target_language,
    'schoolId', v_grant.org_id, 'classId', v_grant.class_id, 'grantId', v_grant.grant_id, 'effectiveRole', v_grant.role,
    'ageTier', coalesce(v_grant.age_band, 'unknown'), 'validFrom', v_grant.valid_from, 'validUntil', v_grant.valid_until,
    'revision', v_revision);
end;
$$;
revoke all on function public.school_resolve_scope(uuid, text, boolean) from public, anon, authenticated, service_role;
grant execute on function public.school_resolve_scope(uuid, text, boolean) to authenticated;

-- One call checks authority, writes the audit and reads one class-tagged record.
-- Retained enrollment establishes the subject independently of an active staff grant.
create or replace function public.school_student_record(p_class uuid, p_target_language text, p_subject uuid, p_action text, p_reason text)
returns jsonb language plpgsql security definer set search_path = '' as $$
declare
  v_actor uuid := auth.uid();
  v_claims jsonb := auth.jwt();
  v_mfa boolean := v_claims->>'aal' = 'aal2';
  v_now timestamptz := statement_timestamp();
  v_class school.roster_class_lifecycle%rowtype;
  v_grant uuid;
  v_role text;
  v_summaries jsonb;
  v_preferences text := nullif(current_setting('request.headers', true), '')::jsonb->>'prefer';
begin
  if v_actor is null or v_claims->>'is_anonymous' = 'true' then
    raise exception using errcode = 'OK401', message = 'authentication_required';
  end if;
  -- The authenticated RPC is also reachable through PostgREST. Refuse a
  -- caller-controlled rollback preference before an audit or a record read.
  if v_preferences ~* '(^|,)\s*tx\s*=\s*rollback\s*(,|$)' then
    raise exception using errcode = 'OK400', message = 'invalid_request';
  end if;
  if p_class is null or p_subject is null or p_target_language is null or p_target_language !~ '^[a-z]{2,3}$'
    or not coalesce(
      (p_action = 'read' and p_reason in ('self_progress', 'instruction', 'educational_review', 'support_case'))
      or (p_action = 'export' and p_reason = 'gradebook'), false) then
    raise exception using errcode = 'OK400', message = 'invalid_request';
  end if;
  -- Serialize class transitions with disclosure when the classroom table is
  -- installed. Then read lifecycle again under that lock.
  if to_regclass('public.classrooms') is not null then
    perform 1 from public.classrooms c where c.id = p_class for share;
    if not found then
      raise exception using errcode = 'OK403', message = 'scope_denied';
    end if;
  end if;
  select c.* into v_class from school.roster_record_classes(v_now) c
  where c.class_id = p_class and c.target_language = p_target_language and nullif(btrim(c.policy_revision), '') is not null;
  if not found then
    raise exception using errcode = 'OK403', message = 'scope_denied';
  end if;

  if p_reason = 'self_progress' then
    select g.grant_id, g.role into v_grant, v_role from school.roster_grants(v_actor, v_mfa, v_now) g
    where p_subject = v_actor and g.class_id = p_class and g.role = 'student' and g.access = 'current'
    order by g.grant_id limit 1;
  elsif p_reason in ('instruction', 'gradebook') then
    v_role := 'teacher';
    v_grant := school.roster_record_grant(v_actor, v_mfa, v_now, v_role, p_class, v_class.org_id);
    if v_grant is null then
      v_role := 'co_teacher';
      v_grant := school.roster_record_grant(v_actor, v_mfa, v_now, v_role, p_class, v_class.org_id);
    end if;
  else
    v_role := case p_reason when 'educational_review' then 'school_admin' when 'support_case' then 'support' end;
    v_grant := school.roster_record_grant(v_actor, v_mfa, v_now, v_role, p_class, v_class.org_id);
  end if;
  if v_grant is null then
    raise exception using errcode = 'OK403', message = 'scope_denied';
  end if;
  if p_action = 'export' and school.has_recent_record_reauthentication(v_claims, v_now) is distinct from true then
    raise exception using errcode = 'OK428', message = 'reauthentication_required';
  end if;

  -- Serialize membership revocation with an in-flight access. The locked row
  -- must still be valid after any concurrent update while waiting for the lock.
  if v_role = 'school_admin' then
    perform 1 from school.org_memberships m where m.id = v_grant and m.actor_id = v_actor and m.role = v_role
      and m.org_id = v_class.org_id and m.revoked_at is null and m.valid_from <= v_now
      and (m.valid_until is null or v_now < m.valid_until) for share;
  elsif v_role = 'support' then
    perform 1 from school.support_class_grants g where g.id = v_grant and g.actor_id = v_actor
      and g.class_id = p_class and g.org_id = v_class.org_id and g.revoked_at is null
      and g.valid_from <= v_now and v_now < g.valid_until for share;
  else
    perform 1 from school.class_memberships m where m.id = v_grant and m.actor_id = v_actor and m.role = v_role
      and m.class_id = p_class and m.revoked_at is null and m.valid_from <= v_now
      and (m.valid_until is null or v_now < m.valid_until)
      and (m.role <> 'student' or m.age_band in ('13_17', '18_plus')) for share;
  end if;
  if not found then
    raise exception using errcode = 'OK403', message = 'scope_denied';
  end if;
  if not exists (
    select 1 from school.class_memberships m
    where m.class_id = p_class and m.actor_id = p_subject and m.role = 'student'
      and m.valid_from <= v_now and m.valid_from < v_class.term_end
      and (m.valid_until is null or m.valid_until > v_class.term_start)
      and (m.revoked_at is null or m.revoked_at > greatest(v_class.term_start, m.valid_from))
  ) then
    raise exception using errcode = 'OK403', message = 'scope_denied';
  end if;

  begin
    insert into school.data_access_log(actor_id, subject_id, school_id, class_id, target_language, action, reason)
    values (v_actor, p_subject, v_class.org_id, p_class, p_target_language, p_action, p_reason);
    if not found then
      raise exception 'access audit did not insert a row';
    end if;
  exception when others then
    raise exception using errcode = 'OK550', message = 'audit_unavailable';
  end;

  -- Default is unavailable. The owning migration installs a reader and sets
  -- readiness together. Keeping the check here rolls back an audit on failure.
  if school.class_record_rollups_ready() is distinct from true then
    raise exception using errcode = 'OK551', message = 'records_unavailable';
  end if;
  select coalesce(jsonb_agg(r.summary order by r.summary), '[]'::jsonb) into v_summaries
  from school.class_record_rollups r
  where r.origin_class_id = p_class and r.target_language = p_target_language and r.subject_id = p_subject;
  return jsonb_build_object('v', 1, 'action', p_action, 'workspaceId', p_class, 'classId', p_class,
    'schoolId', v_class.org_id, 'targetLanguage', p_target_language, 'subjectId', p_subject,
    'effectiveRole', v_role, 'summaries', v_summaries);
end;
$$;
revoke all on function public.school_student_record(uuid, text, uuid, text, text) from public, anon, authenticated, service_role;
grant execute on function public.school_student_record(uuid, text, uuid, text, text) to authenticated;

commit;
