-- Disposable test schema. Apply after 0048 and before 0050. Migration 0050 owns
-- the real lifecycle projection, roster checks, and record audit enforcement.
create table public.classrooms (
  id uuid primary key,
  organization_id uuid not null,
  name text not null,
  target_language text not null references public.languages (code),
  target_level text not null,
  grade text not null,
  term_starts_at timestamptz not null,
  term_ends_at timestamptz not null,
  lifecycle_state text not null default 'provisioning'
    check (lifecycle_state in ('provisioning', 'active', 'archiving', 'archived')),
  lifecycle_effective_at timestamptz not null default statement_timestamp(),
  policy_revision bigint not null default 1 check (policy_revision > 0),
  check (term_starts_at < term_ends_at)
);
alter table public.classrooms enable row level security;
revoke all on public.classrooms from public, anon, authenticated, service_role;
grant select, insert, update on public.classrooms to service_role;

-- Synthetic rollups carry their exact stored class origin. The local fixture
-- separately seeds a Personal event in public.events to test that isolation.
create table school.local_test_class_rollups (
  origin_class_id uuid not null references public.classrooms (id),
  subject_id uuid not null references auth.users (id),
  target_language text not null,
  active_seconds integer not null check (active_seconds >= 0),
  primary key (origin_class_id, subject_id, target_language)
);
alter table school.local_test_class_rollups enable row level security;
revoke all on school.local_test_class_rollups from public, anon, authenticated, service_role;

create view school.class_record_rollups as
select origin_class_id, subject_id, target_language,
       jsonb_build_object('activity', jsonb_build_array(jsonb_build_object('activeSeconds', active_seconds))) as summary
from school.local_test_class_rollups;
revoke all on school.class_record_rollups from public, anon, authenticated, service_role;

create function school.class_record_rollups_ready() returns boolean
language sql stable set search_path = '' as $$ select true $$;
revoke all on function school.class_record_rollups_ready() from public, anon, authenticated, service_role;
