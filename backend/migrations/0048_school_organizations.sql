-- School organization identity. Class lifecycle is supplied by migration 0049.
begin;

create schema if not exists school;
revoke all on schema school from public, anon, authenticated;
grant usage on schema school to service_role;

create table if not exists school.orgs (
  id uuid primary key default gen_random_uuid(),
  kind text not null check (kind in ('school', 'district')),
  district_id uuid,
  district_kind text generated always as ('district'::text) stored,
  unique (id, kind),
  foreign key (district_id, district_kind) references school.orgs (id, kind),
  check (kind = 'school' or district_id is null)
);

create table if not exists school.org_memberships (
  id uuid primary key default gen_random_uuid(),
  org_id uuid not null,
  actor_id uuid not null references auth.users (id) on delete cascade,
  role text not null check (role in ('school_admin', 'district_admin', 'teacher')),
  org_kind text generated always as (
    case when role = 'district_admin' then 'district' else 'school' end
  ) stored,
  valid_from timestamptz not null default statement_timestamp(),
  valid_until timestamptz,
  revoked_at timestamptz,
  foreign key (org_id, org_kind) references school.orgs (id, kind),
  check (isfinite(valid_from)),
  check (valid_until is null or (isfinite(valid_until) and valid_until > valid_from))
);
create index if not exists school_org_memberships_actor_idx on school.org_memberships (actor_id, org_id, role);

alter table school.orgs enable row level security;
alter table school.org_memberships enable row level security;
revoke all on school.orgs, school.org_memberships from public, anon, authenticated;
grant select, insert, update, delete on school.orgs, school.org_memberships to service_role;

-- Session 10 replaces this view with its class lifecycle projection. Before then,
-- no class grant can resolve. Map intermediate archival states to 'reconciling';
-- 'archived' means cleanup and class access reconciliation have completed.
do $$
begin
  if to_regclass('school.roster_class_lifecycle') is null then
    create view school.roster_class_lifecycle as
    select null::uuid as class_id, null::uuid as org_id, null::text as target_language,
           null::text as status, null::timestamptz as term_start, null::timestamptz as term_end,
           null::text as policy_revision
    where false;
  end if;
end;
$$;
revoke all on school.roster_class_lifecycle from public, anon, authenticated;
grant select on school.roster_class_lifecycle to service_role;

commit;
