-- Session 11. Private classroom discussion, media, moderation and export.
-- Requires 0048 organization identity, 0049 class lifecycle, 0050 roster grants,
-- and 0051 progress. Class records have no public feed or discovery projection.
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

create table if not exists school.class_media_reservations (
  id uuid primary key,
  class_id uuid not null,
  org_id uuid not null,
  thread_id uuid not null,
  account_id uuid not null,
  grant_id uuid not null,
  expires_at timestamptz not null,
  revoked_at timestamptz,
  approved_by uuid,
  approved_grant_id uuid,
  approved_source_sha256 text,
  payload jsonb not null,
  check (num_nonnulls(approved_by, approved_grant_id, approved_source_sha256) in (0, 3)),
  check (approved_source_sha256 is null or approved_source_sha256 ~ '^[a-f0-9]{64}$'),
  check (
    jsonb_typeof(payload) = 'object'
    and payload->>'mediaId' is not distinct from id::text
    and payload->>'classId' is not distinct from class_id::text
    and payload->>'orgId' is not distinct from org_id::text
    and payload->>'threadId' is not distinct from thread_id::text
    and payload->>'accountId' is not distinct from account_id::text
    and payload->>'grantId' is not distinct from grant_id::text
    and coalesce(payload->>'state' in ('reserved', 'ready', 'rejected'), false)
    and coalesce(payload->>'kind' in ('photo', 'video'), false)
  )
);

-- Keep rows after account/thread removal so the private objects can still be purged by their opaque IDs.
create index if not exists class_media_cleanup_idx on school.class_media_reservations (expires_at, id)
  where revoked_at is not null or payload->>'state' <> 'ready' or payload->>'originalRemoved' is distinct from 'true';

-- A media ID belongs to a single contribution, including drafts and held posts.
create unique index if not exists discussion_post_media_once_idx
  on school.discussion_posts (class_id, (payload->'media'->>'id')) where payload->'media'->>'id' is not null;

alter table school.class_media_reservations enable row level security;
revoke all on school.class_media_reservations from public, anon, authenticated;
grant select, insert, update, delete on school.class_media_reservations to service_role;

-- A reservation deliberately outlives linked deletions so its private object keys can be purged.
-- Revoked/deleted grants, deleted threads/classes, and the end of the class retention window all qualify.
create or replace function school.class_media_disposal_due(
  p_media uuid, p_grant uuid, p_class uuid, p_org uuid, p_thread uuid, p_account uuid, p_expires_at timestamptz, p_now timestamptz
) returns boolean language sql stable set search_path = '' as $$
  select not exists (
    select 1 from school.class_memberships g
    join public.classrooms c on c.id = g.class_id and c.organization_id = p_org
    join school.discussion_posts t on t.id = p_thread and t.class_id = c.id and t.org_id = p_org
      and t.thread_id = t.id and t.parent_id is null
    where g.id = p_grant and g.class_id = p_class and g.actor_id = p_account and g.revoked_at is null
      and p_now < c.term_ends_at + interval '30 days'
  ) or (p_expires_at <= p_now and not exists (
    select 1 from school.discussion_posts p
    where p.class_id = p_class and p.org_id = p_org and p.thread_id = p_thread and p.author_id = p_account
      and p.payload->>'grantId' = p_grant::text and p.payload->'media'->>'id' = p_media::text
      and p.payload->>'state' in ('draft', 'held', 'published')
  ))
$$;

revoke all on function school.class_media_disposal_due(uuid, uuid, uuid, uuid, uuid, uuid, timestamptz, timestamptz) from public, anon, authenticated;
grant execute on function school.class_media_disposal_due(uuid, uuid, uuid, uuid, uuid, uuid, timestamptz, timestamptz) to service_role;

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('class-media-private', 'class-media-private', false, 12582912, array['image/png', 'video/mp4', 'text/vtt'])
on conflict (id) do update set public = excluded.public, file_size_limit = excluded.file_size_limit,
  allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists class_media_blocks_client_objects on storage.objects;
create policy class_media_blocks_client_objects on storage.objects as restrictive for all to anon, authenticated
  using (bucket_id <> 'class-media-private') with check (bucket_id <> 'class-media-private');

drop policy if exists class_media_blocks_client_bucket on storage.buckets;
create policy class_media_blocks_client_bucket on storage.buckets as restrictive for all to anon, authenticated
  using (id <> 'class-media-private') with check (id <> 'class-media-private');

create table if not exists school.discussion_reports (
  class_id uuid not null references public.classrooms (id) on delete cascade,
  post_id uuid not null,
  reporter_id uuid not null references auth.users (id) on delete cascade,
  reason text not null check (reason in ('bullying', 'unsafe', 'privacy', 'other')),
  created_at timestamptz not null,
  reviewed_at timestamptz,
  primary key (class_id, post_id, reporter_id)
);
-- Reports retain their own DPA lifetime after the corresponding content is purged.
create index if not exists discussion_reports_retention_idx on school.discussion_reports (class_id, created_at);

create table if not exists school.discussion_blocks (
  class_id uuid not null references public.classrooms (id) on delete cascade,
  blocker_id uuid not null references auth.users (id) on delete cascade,
  blocked_id uuid not null references auth.users (id) on delete cascade,
  created_at timestamptz not null default statement_timestamp(),
  primary key (class_id, blocker_id, blocked_id),
  check (blocker_id <> blocked_id)
);

create table if not exists school.discussion_moderation_audit (
  id bigint generated always as identity primary key,
  class_id uuid not null references public.classrooms (id) on delete cascade,
  post_id uuid not null,
  actor_id uuid references auth.users (id) on delete set null,
  action text not null check (action in ('approve', 'remove', 'report', 'delete')),
  reason text not null,
  created_at timestamptz not null
);
create index if not exists discussion_moderation_audit_retention_idx on school.discussion_moderation_audit (class_id, created_at);

create table if not exists school.discussion_moderation_holds (
  class_id uuid not null,
  post_id uuid not null,
  reason text not null check (length(btrim(reason)) > 0),
  hold_until timestamptz,
  primary key (class_id, post_id),
  foreign key (class_id, post_id) references school.discussion_posts (class_id, id) on delete cascade
);

create table if not exists school.discussion_retention_settings (
  class_id uuid primary key references public.classrooms (id) on delete cascade,
  feed_days_after_term integer not null default 30 check (feed_days_after_term between 0 and 30),
  moderation_days integer not null default 365 check (moderation_days >= 0)
);

alter table school.discussion_reports enable row level security;
alter table school.discussion_blocks enable row level security;
alter table school.discussion_moderation_audit enable row level security;
alter table school.discussion_moderation_holds enable row level security;
alter table school.discussion_retention_settings enable row level security;
revoke all on school.discussion_reports, school.discussion_blocks, school.discussion_moderation_audit,
  school.discussion_moderation_holds, school.discussion_retention_settings from public, anon, authenticated;
grant select, insert, update, delete on school.discussion_reports, school.discussion_blocks to service_role;
grant select, insert, delete on school.discussion_moderation_audit to service_role;
grant select on school.discussion_moderation_holds, school.discussion_retention_settings to service_role;

create index if not exists discussion_posts_media_retention_idx
  on school.discussion_posts (class_id, org_id, (payload->'media'->>'id'))
  where payload->'media'->>'id' is not null;

-- Physical media cleanup calls this again inside the class lock before deleting any object.
create or replace function school.discussion_media_retained(p_class uuid, p_org uuid, p_media uuid, p_now timestamptz)
returns boolean language sql stable set search_path = '' as $$
  select exists (
    select 1 from school.discussion_posts p
    left join school.discussion_moderation_holds h on h.class_id = p.class_id and h.post_id = p.id
    where p.class_id = p_class and p.org_id = p_org and p.payload->'media'->>'id' = p_media::text
      and ((h.post_id is not null and (h.hold_until is null or h.hold_until > p_now))
        or (p.payload->>'retainReportedUntil')::timestamptz > p_now)
  )
$$;
revoke all on function school.discussion_media_retained(uuid, uuid, uuid, timestamptz) from public, anon, authenticated;
grant execute on function school.discussion_media_retained(uuid, uuid, uuid, timestamptz) to service_role;

-- A retention pass locks the owning classroom before resolving the hold. Lock policy writes on
-- the same row so an authorized hold cannot race the deletion decision.
create or replace function school.discussion_lock_retention_configuration() returns trigger
language plpgsql set search_path = '' as $$
begin
  if tg_op = 'UPDATE' and new.class_id <> old.class_id then
    raise exception 'class scope is immutable';
  end if;
  perform 1 from public.classrooms c
    where c.id = case when tg_op = 'DELETE' then old.class_id else new.class_id end for no key update;
  if tg_op = 'DELETE' then return old; end if;
  return new;
end;
$$;
revoke all on function school.discussion_lock_retention_configuration() from public, anon, authenticated;
drop trigger if exists discussion_moderation_serial_hold on school.discussion_moderation_holds;
create trigger discussion_moderation_serial_hold before insert or update or delete on school.discussion_moderation_holds
  for each row execute function school.discussion_lock_retention_configuration();
drop trigger if exists discussion_moderation_serial_retention_policy on school.discussion_retention_settings;
create trigger discussion_moderation_serial_retention_policy before insert or update or delete on school.discussion_retention_settings
  for each row execute function school.discussion_lock_retention_configuration();

create table if not exists school.class_export_jobs (
  id uuid primary key,
  account_id uuid not null,
  request_id text not null check (request_id ~ '^[a-zA-Z0-9_-]{1,128}$'),
  state text not null check (state in ('queued', 'running', 'ready', 'revoked', 'failed', 'expiring', 'expired', 'deleting', 'deleted')),
  revision integer not null default 0 check (revision >= 0),
  expires_at timestamptz not null,
  payload jsonb not null,
  unique (account_id, request_id),
  check (
    jsonb_typeof(payload) = 'object'
    and payload->>'id' is not distinct from id::text
    and payload->'binding'->>'accountId' is not distinct from account_id::text
    and payload->>'requestId' is not distinct from request_id
    and payload->>'state' is not distinct from state
    and (payload->>'revision')::integer is not distinct from revision
    and (payload->>'expiresAt')::timestamptz is not distinct from expires_at
  )
);

create index if not exists class_export_jobs_expiry_idx on school.class_export_jobs (expires_at, id)
  where state not in ('expired', 'deleted');

create table if not exists school.class_export_snapshots (
  id uuid not null unique,
  job_id uuid primary key references school.class_export_jobs (id) on delete cascade
);
alter table school.class_export_snapshots add column if not exists confirmation_id text;

create table if not exists school.class_export_rows (
  job_id uuid not null references school.class_export_snapshots (job_id) on delete cascade,
  ordinal bigint not null,
  row jsonb not null,
  primary key (job_id, ordinal)
);

-- An incident contains an explicit list of classroom records. Its export grant
-- independently names that incident and the actor. Media requires a separate grant.
create table if not exists school.class_export_incident_posts (
  class_id uuid not null,
  incident_id uuid not null,
  post_id uuid not null,
  primary key (class_id, incident_id, post_id),
  foreign key (class_id, post_id) references school.discussion_posts (class_id, id) on delete cascade
);

create table if not exists school.class_export_extra_grants (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null references public.classrooms (id) on delete cascade,
  account_id uuid not null references auth.users (id) on delete cascade,
  kind text not null check (kind in ('media', 'incident')),
  resource_id uuid,
  valid_from timestamptz not null default statement_timestamp(),
  valid_until timestamptz not null,
  revoked_at timestamptz,
  check (kind <> 'incident' or resource_id is not null),
  check (isfinite(valid_from) and isfinite(valid_until) and valid_until > valid_from)
);

create index if not exists class_export_extra_grants_scope_idx
  on school.class_export_extra_grants (class_id, account_id, kind, resource_id);

create or replace function school.keep_class_export_grant_identity() returns trigger
language plpgsql set search_path = '' as $$
begin
  if (new.id, new.class_id, new.account_id, new.kind, new.resource_id, new.valid_from, new.valid_until)
    is distinct from (old.id, old.class_id, old.account_id, old.kind, old.resource_id, old.valid_from, old.valid_until)
    or (old.revoked_at is not null and new.revoked_at is distinct from old.revoked_at) then
    raise exception 'issue a new export grant';
  end if;
  return new;
end;
$$;
revoke all on function school.keep_class_export_grant_identity() from public, anon, authenticated, service_role;
drop trigger if exists keep_class_export_grant_identity on school.class_export_extra_grants;
create trigger keep_class_export_grant_identity before update on school.class_export_extra_grants
for each row execute function school.keep_class_export_grant_identity();

create table if not exists school.class_export_audit (
  id bigint generated always as identity primary key,
  actor_id uuid not null,
  job_id uuid,
  class_id uuid not null,
  action text not null,
  mode text not null,
  scope jsonb not null,
  outcome text not null check (outcome in ('allowed', 'denied')),
  accessed_at timestamptz not null default clock_timestamp()
);

create index if not exists class_export_audit_retention_idx on school.class_export_audit (accessed_at, id);
drop trigger if exists keep_class_export_audit on school.class_export_audit;
create trigger keep_class_export_audit before update or truncate on school.class_export_audit
for each statement execute function school.prevent_access_log_change();

alter table school.class_export_jobs enable row level security;
alter table school.class_export_snapshots enable row level security;
alter table school.class_export_rows enable row level security;
alter table school.class_export_incident_posts enable row level security;
alter table school.class_export_extra_grants enable row level security;
alter table school.class_export_audit enable row level security;

revoke all on school.class_export_jobs, school.class_export_snapshots, school.class_export_rows,
  school.class_export_incident_posts, school.class_export_extra_grants, school.class_export_audit
  from public, anon, authenticated, service_role;
grant select, insert, update, delete on school.class_export_jobs, school.class_export_snapshots, school.class_export_rows,
  school.class_export_incident_posts, school.class_export_extra_grants to service_role;
grant select, insert on school.class_export_audit to service_role;

insert into storage.buckets (id, name, public)
values ('class-export-private', 'class-export-private', false)
on conflict (id) do update set public = false;

-- Broader Storage policies cannot open this school bucket.
drop policy if exists class_export_private_objects on storage.objects;
create policy class_export_private_objects on storage.objects as restrictive for all
  to anon, authenticated using (bucket_id <> 'class-export-private')
  with check (bucket_id <> 'class-export-private');

drop policy if exists class_export_private_bucket on storage.buckets;
create policy class_export_private_bucket on storage.buckets as restrictive for all
  to anon, authenticated using (id <> 'class-export-private')
  with check (id <> 'class-export-private');

-- Runtime writers append records. The cleanup worker removes expired audit
-- events in bounded batches, using the school export audit's one-year window.
create or replace function school.purge_class_export_audit() returns integer
language sql security definer set search_path = '' as $$
  with expired as (
    select id from school.class_export_audit
    where accessed_at <= clock_timestamp() - interval '1 year'
    order by accessed_at, id limit 250
    for update skip locked
  ), removed as (
    delete from school.class_export_audit where id in (select id from expired) returning id
  )
  select count(*)::integer from removed
$$;
revoke all on function school.purge_class_export_audit() from public, anon, authenticated, service_role;
grant execute on function school.purge_class_export_audit() to service_role;

commit;
