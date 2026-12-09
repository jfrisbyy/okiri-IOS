-- School-provisioned feature limits are separate from teacher-adjustable settings.
begin;
create table if not exists school.social_policy (
  class_id uuid primary key references public.classrooms,
  messaging_allowed boolean not null default false,
  shares_allowed boolean not null default false,
  polls_allowed boolean not null default false,
  teen_social_allowed boolean not null default false,
  parent_copies_allowed boolean not null default false,
  item_attachments_allowed boolean not null default false,
  records_hold boolean not null default false
);
create table if not exists school.social_settings (
  class_id uuid primary key references public.classrooms,
  messaging_enabled boolean not null default false,
  shares_mode text not null default 'off' check (shares_mode in ('off','staff','class'))
);
-- The school sets the learner's IANA time zone and verifies individual family links.
create table if not exists school.social_delivery_profiles (
  grant_id uuid primary key references school.class_memberships on delete cascade,
  time_zone text not null
);
create table if not exists school.social_parent_links (
  grant_id uuid not null references school.class_memberships on delete cascade,
  parent_id uuid not null references auth.users(id) on delete cascade,
  valid_until timestamptz not null,
  primary key (grant_id,parent_id)
);
-- School records retain their original grant identifiers through account deletion and legal hold.
-- The reader resolves those identifiers against the live roster on every disclosure.
create table if not exists school.social_polls (
  class_id uuid not null references public.classrooms,
  id uuid not null,
  author_grant uuid not null,
  question text not null check (length(trim(question)) between 1 and 500),
  options jsonb not null check (jsonb_typeof(options)='array' and jsonb_array_length(options) between 2 and 4),
  closes_at timestamptz not null,
  state text not null check (state in ('held','published','declined')),
  created_at timestamptz not null default clock_timestamp(),
  primary key (class_id,id)
);
create table if not exists school.social_ballots (
  class_id uuid not null,
  poll_id uuid not null,
  learner_id uuid not null references auth.users(id) on delete cascade,
  grant_id uuid not null references school.class_memberships on delete cascade,
  option_id uuid not null,
  primary key (class_id,poll_id,learner_id),
  foreign key (class_id,poll_id) references school.social_polls on delete cascade
);
create table if not exists school.social_threads (
  class_id uuid not null references public.classrooms,
  id uuid not null,
  student_id uuid not null,
  student_grant uuid not null,
  teacher_grant uuid not null,
  primary key (class_id,id)
);
-- Resolve continuing authority of the original teacher and the exact student enrollment.
create or replace view school.social_current_threads as
select t.*, g.age_band from school.social_threads t
join school.class_memberships teacher on teacher.id=t.teacher_grant and teacher.class_id=t.class_id
join lateral school.roster_grants(teacher.actor_id,true,clock_timestamp()) staff
  on staff.grant_id=t.teacher_grant and staff.access='current' and staff.role in ('teacher','co_teacher')
join lateral school.roster_grants(t.student_id,false,clock_timestamp()) g
  on g.grant_id=t.student_grant and g.class_id=t.class_id and g.access='current' and g.role='student'
join school.social_policy p on p.class_id=t.class_id and p.messaging_allowed
where g.age_band='18_plus' or (g.age_band='13_17' and p.teen_social_allowed);
revoke all on school.social_current_threads from public,anon,authenticated;
grant select on school.social_current_threads to service_role;
create table if not exists school.social_messages (
  class_id uuid not null,
  id uuid not null,
  thread_id uuid not null,
  author_grant uuid not null,
  text text not null check (length(trim(text)) between 1 and 2000),
  from_staff boolean not null,
  state text not null check (state in ('held','published','declined')),
  deliver_at timestamptz not null,
  created_at timestamptz not null default clock_timestamp(),
  item_id text,
  revision text,
  check ((item_id is null) = (revision is null)),
  primary key (class_id,id),
  foreign key (class_id,thread_id) references school.social_threads on delete cascade
);
create table if not exists school.social_message_reports (
  class_id uuid not null,
  message_id uuid not null,
  reporter_grant uuid not null,
  created_at timestamptz not null default clock_timestamp(),
  primary key (class_id,message_id,reporter_grant),
  foreign key (class_id,message_id) references school.social_messages on delete cascade
);
create table if not exists school.social_share_preferences (
  grant_id uuid primary key references school.class_memberships on delete cascade,
  receiving boolean not null
);
create table if not exists school.social_sends (
  class_id uuid not null references public.classrooms,
  id uuid not null,
  sender_grant uuid not null,
  recipient_grant uuid not null,
  item_id text not null,
  revision text not null,
  created_at timestamptz not null default clock_timestamp(),
  primary key(class_id,id)
);
create table if not exists school.social_audit (
  actor_id uuid not null,
  class_id uuid not null references public.classrooms,
  grant_id uuid not null,
  action text not null,
  object_id uuid,
  created_at timestamptz not null default clock_timestamp()
);
create index if not exists social_messages_thread on school.social_messages(class_id,thread_id,created_at);
create index if not exists social_sends_recipient on school.social_sends(class_id,recipient_grant,created_at);
drop trigger if exists social_lock_policy on school.social_policy;
create trigger social_lock_policy before insert or update or delete on school.social_policy
for each row execute function school.discussion_lock_retention_configuration();

-- No social table is addressable through the public Data API.
do $$
declare relation text;
begin
  foreach relation in array array['social_policy','social_settings','social_delivery_profiles',
    'social_parent_links','social_polls','social_ballots','social_threads','social_messages',
    'social_message_reports','social_share_preferences','social_sends','social_audit'] loop
    execute format('alter table school.%I enable row level security', relation);
    execute format('revoke all on school.%I from public,anon,authenticated,service_role',relation);
    execute format('grant select on school.%I to service_role',relation);
  end loop;
end $$;
grant insert,update on school.social_settings,school.social_share_preferences,school.social_messages to service_role;
grant update(state) on school.social_polls to service_role;
grant insert on school.social_polls,school.social_ballots,school.social_threads,school.social_sends,
  school.social_message_reports,school.social_audit to service_role;
-- Called by the service retention worker. Class record holds override term-end cleanup.
create or replace function school.purge_class_social(p_class uuid) returns integer
language plpgsql security definer set search_path='' as $$
declare total integer := 0; changed integer;
begin
  perform 1 from public.classrooms c where c.id=p_class for no key update;
  if not exists(select 1 from public.classrooms c
    left join school.discussion_retention_settings r on r.class_id=c.id
    left join school.social_policy p on p.class_id=c.id
    where c.id=p_class and not coalesce(p.records_hold,false)
    and c.term_ends_at + make_interval(days=>coalesce(r.feed_days_after_term,30)) <= clock_timestamp())
  then return 0; end if;
  delete from school.social_polls where class_id=p_class;
  get diagnostics total=row_count;
  delete from school.social_threads where class_id=p_class;
  get diagnostics changed=row_count; total:=total+changed;
  delete from school.social_sends where class_id=p_class;
  get diagnostics changed=row_count; total:=total+changed;
  delete from school.social_audit where class_id=p_class and created_at < clock_timestamp()-interval '1 year';
  return total;
end $$;
revoke all on function school.purge_class_social(uuid) from public,anon,authenticated;
grant execute on function school.purge_class_social(uuid) to service_role;
commit;
