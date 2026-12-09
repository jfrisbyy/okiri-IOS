-- Session 11. Requires 0048 organization identity, 0049 class lifecycle and 0050 roster grants.
-- Class records are server-only and have no public feed or discovery projection.
begin;

create table if not exists school.discussion_settings (
  class_id uuid primary key references public.classrooms (id) on delete cascade,
  policy jsonb not null check (jsonb_typeof(policy) = 'object')
);

create table if not exists school.discussion_posts (
  id uuid primary key,
  class_id uuid not null references public.classrooms (id) on delete cascade,
  org_id uuid not null references school.orgs (id),
  author_id uuid not null references auth.users (id) on delete cascade,
  thread_id uuid not null,
  parent_id uuid,
  created_at timestamptz not null default statement_timestamp(),
  payload jsonb not null,
  unique (class_id, id),
  foreign key (class_id, thread_id) references school.discussion_posts (class_id, id) on delete cascade,
  foreign key (class_id, parent_id) references school.discussion_posts (class_id, id) on delete cascade,
  check ((parent_id is null and thread_id = id) or (parent_id = thread_id and id <> thread_id)),
  check (
    jsonb_typeof(payload) = 'object'
    and payload->>'id' is not distinct from id::text
    and payload->>'classId' is not distinct from class_id::text
    and payload->>'orgId' is not distinct from org_id::text
    and payload->>'authorId' is not distinct from author_id::text
    and payload->>'threadId' is not distinct from thread_id::text
    and payload->>'parentId' is not distinct from parent_id::text
    and coalesce(payload->>'state' in ('draft', 'held', 'published', 'rejected'), false)
  )
);

create index if not exists discussion_posts_list_idx
  on school.discussion_posts (class_id, (payload->>'state'), created_at desc, id desc);

create table if not exists school.discussion_reactions (
  class_id uuid not null,
  post_id uuid not null,
  author_id uuid not null references auth.users (id) on delete cascade,
  reaction text not null check (reaction in ('like', 'celebrate', 'thanks')),
  primary key (class_id, post_id, author_id),
  foreign key (class_id, post_id) references school.discussion_posts (class_id, id) on delete cascade
);

alter table school.discussion_settings enable row level security;
alter table school.discussion_posts enable row level security;
alter table school.discussion_reactions enable row level security;
revoke all on school.discussion_settings, school.discussion_posts, school.discussion_reactions
  from public, anon, authenticated;
grant select, insert, update, delete on school.discussion_settings, school.discussion_posts, school.discussion_reactions
  to service_role;

commit;
