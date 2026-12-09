-- Session 11. Requires the private class discussion records in 0052.
begin;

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

commit;
