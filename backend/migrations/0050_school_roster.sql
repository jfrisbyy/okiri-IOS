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
           case when c.lifecycle_state = 'archiving' then 'reconciling' else c.lifecycle_state end as status,
           c.term_starts_at as term_start, c.term_ends_at as term_end, c.policy_revision::text as policy_revision
    from public.classrooms c
    join school.orgs o on o.id = c.organization_id and o.kind = 'school'
    where c.grade in ('higher_ed', 'adult_programme')
      and c.lifecycle_effective_at <= statement_timestamp();

    alter table school.class_memberships
      add constraint school_class_memberships_class_fk foreign key (class_id) references public.classrooms (id);
    alter table school.support_class_grants
      add constraint school_support_class_grants_class_fk foreign key (class_id) references public.classrooms (id);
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

commit;
