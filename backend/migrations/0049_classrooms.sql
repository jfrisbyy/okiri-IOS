-- For review. Apply after 0048 organization identity. The organization FK is
-- deferred until that interface is pinned. Do not seed classroom fixtures here.
begin;

create table if not exists public.classrooms (
  id uuid primary key,
  organization_id uuid not null,
  name text not null check (length(btrim(name)) between 1 and 160),
  target_language text not null references public.languages(code),
  target_level text not null check (target_level in ('A1', 'A2', 'B1', 'B2', 'C1', 'C2')),
  grade text not null check (grade in (
    'K', '1', '2', '3', '4', '5', '6', '7', '8', '9', '10', '11', '12', 'higher_ed', 'adult_programme'
  )),
  term_starts_at timestamptz not null,
  term_ends_at timestamptz not null,
  lifecycle_state text not null default 'provisioning'
    check (lifecycle_state in ('provisioning', 'active', 'archiving', 'archived')),
  lifecycle_effective_at timestamptz not null default statement_timestamp(),
  news_enabled boolean not null default false,
  policy_revision bigint not null default 1 check (policy_revision between 1 and 9007199254740991),
  maturity_ceiling smallint not null default 0 check (maturity_ceiling in (0, 7, 10, 13, 16)),
  blocked_flags text[] not null default '{}',
  check (term_starts_at < term_ends_at),
  check (
    maturity_ceiling <= case
      when grade in ('K', '1') then 0
      when grade in ('2', '3') then 7
      when grade in ('4', '5', '6', '7', '8') then 10
      when grade in ('9', '10', '11', '12') then 13
      else 16
    end
  )
);

create index if not exists classrooms_organization_idx on public.classrooms (organization_id, id);
alter table public.classrooms enable row level security;
revoke all on public.classrooms from public, anon, authenticated, service_role;
grant select, insert, update on public.classrooms to service_role;

create or replace function public.guard_classroom_update()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if (new.id, new.organization_id, new.target_language)
       is distinct from (old.id, old.organization_id, old.target_language) then
    raise exception 'Classroom identity is immutable' using errcode = '23514';
  end if;

  if new.lifecycle_state <> old.lifecycle_state then
    if (old.lifecycle_state, new.lifecycle_state) not in (
      ('provisioning', 'active'), ('provisioning', 'archiving'),
      ('active', 'archiving'), ('archiving', 'archived')
    ) then
      raise exception 'Invalid classroom lifecycle transition' using errcode = '23514';
    end if;
    new.lifecycle_effective_at := clock_timestamp();
  else
    new.lifecycle_effective_at := old.lifecycle_effective_at;
  end if;

  if (new.grade, new.target_level, new.term_starts_at, new.term_ends_at,
      new.news_enabled, new.maturity_ceiling, new.blocked_flags, new.lifecycle_state)
       is distinct from
     (old.grade, old.target_level, old.term_starts_at, old.term_ends_at,
      old.news_enabled, old.maturity_ceiling, old.blocked_flags, old.lifecycle_state) then
    new.policy_revision := old.policy_revision + 1;
  else
    new.policy_revision := old.policy_revision;
  end if;

  return new;
end;
$$;

revoke all on function public.guard_classroom_update() from public, anon, authenticated;
create or replace trigger classrooms_update_guard
  before update on public.classrooms
  for each row execute function public.guard_classroom_update();

-- Replace 0048's empty lifecycle feed so current roster grants resolve against
-- the exact class and version. For active classes, grant windows may begin no
-- earlier than activation, including when activation was delayed into term.
-- 0050 owns the stricter roster projection after its class membership table
-- exists. Replaying 0049 alone must preserve that projection.
do $$
begin
  if to_regclass('school.class_memberships') is null then
    create or replace view school.roster_class_lifecycle as
    select id as class_id,
           organization_id as org_id,
           target_language,
           case lifecycle_state
             when 'active' then 'active'
             when 'archived' then 'archived'
             else 'reconciling'
           end as status,
           case when lifecycle_state = 'active'
             then greatest(term_starts_at, lifecycle_effective_at)
             else term_starts_at
           end as term_start,
           term_ends_at as term_end,
           policy_revision::text
    from public.classrooms;
  end if;
end;
$$;

revoke all on school.roster_class_lifecycle from public, anon, authenticated;
grant select on school.roster_class_lifecycle to service_role;

commit;
