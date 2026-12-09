-- School-owned settings, catalogue approvals and grant-bound classroom controls.
begin;
create table if not exists school.discussion_school_policy (
  org_id uuid primary key references school.orgs on delete cascade,
  limits jsonb not null check (jsonb_typeof(limits) = 'object')
);
create table if not exists school.discussion_library_items (
  class_id uuid not null references public.classrooms on delete cascade,
  org_id uuid not null references school.orgs on delete cascade,
  item_id text not null check (item_id ~ '^[A-Za-z0-9_-]{1,128}$'),
  revision text not null check (revision ~ '^[A-Za-z0-9_-]{1,128}$'),
  title text not null check (length(btrim(title)) between 1 and 240),
  language text not null references public.languages(code),
  allowed_uses text[] not null check (allowed_uses <@ array['discussion','send']::text[]),
  withdrawn_at timestamptz,
  primary key (class_id, item_id)
);
create table if not exists school.discussion_identities (
  class_id uuid not null references public.classrooms on delete cascade,
  actor_id uuid not null references auth.users(id) on delete cascade,
  display_name text not null check (length(btrim(display_name)) between 1 and 80),
  primary key (class_id,actor_id)
);
create table if not exists school.discussion_mutes (
  class_id uuid not null references public.classrooms on delete cascade,
  grant_id uuid primary key references school.class_memberships on delete cascade,
  expires_at timestamptz not null
);
create unique index if not exists discussion_compose_replay_idx on school.discussion_posts
  (class_id, (payload->>'grantId'), (payload->>'operationId')) where payload->>'operationId' is not null;
create index if not exists discussion_visible_page_idx on school.discussion_posts
  (class_id, (coalesce(payload->>'pinned','false')) desc, created_at desc, id desc) where payload->>'state'='published';
alter table school.discussion_school_policy enable row level security;
alter table school.discussion_library_items enable row level security;
alter table school.discussion_identities enable row level security;
alter table school.discussion_mutes enable row level security;
revoke all on school.discussion_school_policy, school.discussion_library_items, school.discussion_identities,
  school.discussion_mutes from public, anon, authenticated;
grant select on school.discussion_school_policy, school.discussion_library_items, school.discussion_identities to service_role;
grant select,insert,update,delete on school.discussion_mutes to service_role;
commit;
