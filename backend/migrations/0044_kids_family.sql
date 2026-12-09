-- 0044_kids_family.sql — Okiri Kids v1 backend: families, child profiles, parent controls, device pairing,
-- consent records, daily progress aggregates (counts only) and the weekly offline pack manifests.
--
-- FOR REVIEW: applied only by the lead / owner (wave-8 reserved range 0044–0047; the integrator may renumber).
-- Additive and re-runnable: a new schema `kids` with its own tables, new `public.kids_*` functions, and one
-- redefinition: delete_user_data (the LIVE 0035 version, unchanged, plus a guarded Kids block before the sweep).
-- Apply after 0035. Owner decision K1 (docs/okiri-kids-v1-build.md §5): a Kids-only schema in the main project for
-- v1; nothing here references a main-app table except auth.users, so the schema can move to its own project.
--
-- Data rules (docs/okiri-kids-spec.md §2.3):
--   • the parent account owns everything: kids.families.user_id is the signed-in adult (auth.users);
--   • a child profile is a nickname (≤ 24 chars), an avatar from our fixed set, an age band and a language:
--     no child email, password, photo or birthdate;
--   • identifiers are random UUIDs used only for internal operations (sync, pairing);
--   • progress is counts only (words proven, songs learned, stories finished, minutes), one row per profile per
--     day, kept KIDS_CONFIG.progress.retentionDays (90) days, then folded into per-profile totals;
--   • pairing codes and device tokens are stored only as hashes;
--   • deleting the parent account (delete_user_data) or the family deletes all of it.
--
-- Access: RLS is on for every kids table with no policy, and every privilege is revoked from public, anon and
-- authenticated: only the service role (the `kids` Edge Function) reaches this data, through the security-definer
-- `public.kids_*` functions below (search_path = '', execute granted to service_role only). The `kids` schema is not
-- exposed to the Data API. The values the CHECKs use must equal KIDS_CONFIG (config.ts); kids_family_test checks it.

begin;

create schema if not exists kids;
revoke all on schema kids from public, anon, authenticated;
grant usage on schema kids to service_role;

-- ---------------------------------------------------------------------------
-- 1. Tables

-- One family per parent account in v1. `members` is s08's Main family record (adult ids, invites, child seats
-- with their pending/active/removing/removed state); `revision` is its compare-and-set version.
create table if not exists kids.families (
  id               uuid primary key default gen_random_uuid(),
  user_id          uuid not null unique references auth.users (id) on delete cascade,
  revision         bigint not null default 0 check (revision >= 0),
  adult_seat_limit integer not null default 1 check (adult_seat_limit between 1 and 10),
  child_seat_limit integer not null default 5 check (child_seat_limit between 1 and 10),
  members          jsonb not null default '{"adultUserIds": [], "invites": [], "children": []}'::jsonb
                     check (jsonb_typeof(members) = 'object'),
  time_zone        text not null default 'UTC' check (char_length(time_zone) between 1 and 64),
  created_at       timestamptz not null default now(),
  updated_at       timestamptz not null default now()
);

create table if not exists kids.child_profiles (
  id         uuid primary key,
  family_id  uuid not null references kids.families (id) on delete cascade,
  nickname   text not null check (char_length(btrim(nickname)) between 1 and 24 and nickname = btrim(nickname)),
  avatar     text not null check (avatar in ('fox', 'owl', 'bear', 'rabbit', 'cat', 'dog', 'panda', 'frog', 'penguin',
                                             'lion', 'turtle', 'hedgehog')),
  band       text not null check (band in ('4-6', '7-9', '10-12')),
  language   text not null check (language ~ '^[a-z]{2,3}$'),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists child_profiles_family_idx on kids.child_profiles (family_id);

-- s09's versioned parent controls (KidsParentControlsSnapshot). A missing row is version 0 (the defaults).
create table if not exists kids.parent_controls (
  profile_id    uuid primary key references kids.child_profiles (id) on delete cascade,
  version       bigint not null check (version >= 1),
  effective_at  timestamptz not null,
  daily_minutes integer check (daily_minutes between 0 and 1440),
  quiet_start   integer check (quiet_start between 0 and 1439),
  quiet_end     integer check (quiet_end between 0 and 1439),
  extra_play    boolean not null default false,
  bedtime       boolean not null default false,
  news          boolean not null default false,
  guided_talk   boolean not null default false,
  microphone    boolean not null default false,
  blocked_items text[],
  updated_at    timestamptz not null default now(),
  check ((quiet_start is null) = (quiet_end is null) and (quiet_start is null or quiet_start <> quiet_end)),
  check (blocked_items is null or cardinality(blocked_items) <= 500)
);

-- s08's versioned consent receipts. v1 (owner decision K3) records the signed-in parent's acceptance of the
-- children's notice ('parent_account'); 'email_plus' / 'text_plus' are s08's verifiable methods, kept for later.
create table if not exists kids.consent_records (
  id             uuid primary key default gen_random_uuid(),
  family_id      uuid not null references kids.families (id) on delete cascade,
  profile_id     uuid not null,
  user_id        uuid not null,
  purpose        text not null check (purpose in ('parental_consent')),
  notice_version integer not null check (notice_version >= 1),
  method         text not null check (method in ('parent_account', 'email_plus', 'text_plus')),
  delivery       text check (delivery in ('verified', 'synthetic')),
  granted_at     timestamptz not null default now(),
  withdrawn_at   timestamptz
);
create index if not exists consent_records_profile_idx on kids.consent_records (profile_id);
create unique index if not exists consent_records_current_idx
  on kids.consent_records (profile_id, purpose, user_id) where withdrawn_at is null;

-- A paired device: only the hash of its random token. A device belongs to a family and serves its profiles.
create table if not exists kids.devices (
  id           uuid primary key default gen_random_uuid(),
  family_id    uuid not null references kids.families (id) on delete cascade,
  token_hash   text not null unique check (token_hash ~ '^[0-9a-f]{64}$'),
  created_at   timestamptz not null default now(),
  last_seen_on date
);
create index if not exists devices_family_idx on kids.devices (family_id);

-- A short-lived pairing code, stored as a keyed hash. One open code per family.
create table if not exists kids.pairing_codes (
  id          uuid primary key default gen_random_uuid(),
  family_id   uuid not null references kids.families (id) on delete cascade,
  code_hash   text not null unique check (code_hash ~ '^[0-9a-f]{64}$'),
  expires_at  timestamptz not null,
  consumed_at timestamptz,
  created_at  timestamptz not null default now()
);
create index if not exists pairing_codes_family_idx on kids.pairing_codes (family_id);

-- Daily aggregates: counts only, one row per profile per local day (KIDS_CONFIG.progress.maxPerDay).
create table if not exists kids.daily_progress (
  profile_id       uuid not null references kids.child_profiles (id) on delete cascade,
  day              date not null,
  minutes          integer not null default 0 check (minutes between 0 and 1440),
  words_proven     integer not null default 0 check (words_proven between 0 and 200),
  songs_learned    integer not null default 0 check (songs_learned between 0 and 50),
  stories_finished integer not null default 0 check (stories_finished between 0 and 50),
  updated_at       timestamptz not null default now(),
  primary key (profile_id, day)
);

-- Lifetime counts of the daily rows past retention (folded in by kids_prune_progress).
create table if not exists kids.progress_totals (
  profile_id       uuid primary key references kids.child_profiles (id) on delete cascade,
  minutes          bigint not null default 0 check (minutes >= 0),
  words_proven     bigint not null default 0 check (words_proven >= 0),
  songs_learned    bigint not null default 0 check (songs_learned >= 0),
  stories_finished bigint not null default 0 check (stories_finished >= 0),
  through_day      date
);

-- s09's Kids catalogue manifests (the weekly offline packs): immutable staged versions plus one active pointer.
create table if not exists kids.pack_manifests (
  version      bigint primary key check (version > 0),
  published_at timestamptz not null,
  valid_until  timestamptz not null check (valid_until > published_at),
  manifest     jsonb not null check (jsonb_typeof(manifest) = 'object'),
  staged_at    timestamptz not null default now()
);

create table if not exists kids.pack_pointer (
  id             boolean primary key default true check (id),
  active_version bigint not null references kids.pack_manifests (version),
  updated_at     timestamptz not null default now()
);

do $$
declare
  t text;
begin
  foreach t in array array['families', 'child_profiles', 'parent_controls', 'consent_records', 'devices',
                           'pairing_codes', 'daily_progress', 'progress_totals', 'pack_manifests', 'pack_pointer']
  loop
    execute format('alter table kids.%I enable row level security', t);
    execute format('revoke all on table kids.%I from public, anon, authenticated', t);
    execute format('grant select, insert, update, delete on table kids.%I to service_role', t);
  end loop;
end
$$;

-- ---------------------------------------------------------------------------
-- 2. Families (s08 MainFamilyStore)

-- The parent's family, created on first use (p_create). Returns null when absent and not created.
create or replace function public.kids_family_for_user(p_user uuid, p_create boolean, p_child_seats integer default 5)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  f kids.families;
begin
  select * into f from kids.families where user_id = p_user;
  if f.id is null and p_create then
    insert into kids.families (user_id, child_seat_limit, members)
    values (p_user, p_child_seats, jsonb_build_object('adultUserIds', jsonb_build_array(p_user::text),
                                                      'invites', '[]'::jsonb, 'children', '[]'::jsonb))
    on conflict (user_id) do nothing;
    select * into f from kids.families where user_id = p_user;
  end if;
  if f.id is null then
    return null;
  end if;
  return jsonb_build_object('id', f.id, 'timeZone', f.time_zone);
end;
$$;

create or replace function public.kids_family_read(p_family uuid)
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select jsonb_build_object('id', f.id, 'revision', f.revision, 'ownerUserId', f.user_id,
                            'adultSeatLimit', f.adult_seat_limit, 'childSeatLimit', f.child_seat_limit,
                            'adultUserIds', coalesce(f.members -> 'adultUserIds', '[]'::jsonb),
                            'invites', coalesce(f.members -> 'invites', '[]'::jsonb),
                            'children', coalesce(f.members -> 'children', '[]'::jsonb),
                            'timeZone', f.time_zone)
    from kids.families f where f.id = p_family;
$$;

create or replace function public.kids_family_create(p_doc jsonb)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_n integer;
begin
  insert into kids.families (id, user_id, revision, adult_seat_limit, child_seat_limit, members)
  values ((p_doc ->> 'id')::uuid, (p_doc ->> 'ownerUserId')::uuid, (p_doc ->> 'revision')::bigint,
          (p_doc ->> 'adultSeatLimit')::integer, (p_doc ->> 'childSeatLimit')::integer,
          jsonb_build_object('adultUserIds', p_doc -> 'adultUserIds', 'invites', p_doc -> 'invites',
                             'children', p_doc -> 'children'))
  on conflict do nothing;
  get diagnostics v_n = row_count;
  return v_n = 1;
end;
$$;

-- Atomic replace only if the stored revision is p_expected (s08's compareAndSet). The owner never changes here.
create or replace function public.kids_family_cas(p_doc jsonb, p_expected bigint)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_n integer;
begin
  update kids.families
     set revision = (p_doc ->> 'revision')::bigint,
         adult_seat_limit = (p_doc ->> 'adultSeatLimit')::integer,
         child_seat_limit = (p_doc ->> 'childSeatLimit')::integer,
         members = jsonb_build_object('adultUserIds', p_doc -> 'adultUserIds', 'invites', p_doc -> 'invites',
                                      'children', p_doc -> 'children'),
         updated_at = now()
   where id = (p_doc ->> 'id')::uuid and revision = p_expected
     and user_id = (p_doc ->> 'ownerUserId')::uuid;
  get diagnostics v_n = row_count;
  return v_n = 1;
end;
$$;

create or replace function public.kids_family_set_time_zone(p_family uuid, p_time_zone text)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_n integer;
begin
  update kids.families set time_zone = p_time_zone, updated_at = now() where id = p_family;
  get diagnostics v_n = row_count;
  return v_n = 1;
end;
$$;

-- Deletes the family and everything in it (profiles, controls, consent, devices, codes, progress cascade).
create or replace function public.kids_family_delete(p_family uuid)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_profiles bigint;
  v_n bigint;
begin
  select count(*) into v_profiles from kids.child_profiles where family_id = p_family;
  delete from kids.families where id = p_family;
  get diagnostics v_n = row_count;
  return jsonb_build_object('kids.families', v_n, 'kids.child_profiles', v_profiles);
end;
$$;

-- delete_user_data's Kids block: the parent account's family goes with the account.
create or replace function public.kids_delete_user_family(p_user uuid)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_family uuid;
begin
  select id into v_family from kids.families where user_id = p_user;
  if v_family is null then
    return jsonb_build_object('kids.families', 0);
  end if;
  return public.kids_family_delete(v_family);
end;
$$;

-- ---------------------------------------------------------------------------
-- 3. Child profiles and consent (s08 KidsFamilyStore)

create or replace function public.kids_profiles_list(p_family uuid)
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce(jsonb_agg(jsonb_build_object('id', p.id, 'nickname', p.nickname, 'avatar', p.avatar,
                                               'band', p.band, 'language', p.language) order by p.created_at, p.id),
                  '[]'::jsonb)
    from kids.child_profiles p where p.family_id = p_family;
$$;

-- Record (or keep) the current consent receipt for this profile, parent and notice version.
create or replace function public.kids_consent_record(p_family uuid, p_profile uuid, p_user uuid, p_notice integer,
                                                     p_method text)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  r kids.consent_records;
begin
  if not exists (select 1 from kids.families where id = p_family and user_id = p_user) then
    return null;
  end if;
  select * into r from kids.consent_records
   where profile_id = p_profile and purpose = 'parental_consent' and user_id = p_user and withdrawn_at is null
   for update;
  if r.id is not null and r.notice_version = p_notice and r.family_id = p_family then
    return jsonb_build_object('id', r.id, 'grantedAt', r.granted_at);
  end if;
  update kids.consent_records set withdrawn_at = now()
   where profile_id = p_profile and purpose = 'parental_consent' and withdrawn_at is null;
  insert into kids.consent_records (family_id, profile_id, user_id, purpose, notice_version, method)
  values (p_family, p_profile, p_user, 'parental_consent', p_notice, p_method)
  returning * into r;
  return jsonb_build_object('id', r.id, 'grantedAt', r.granted_at);
end;
$$;

create or replace function public.kids_consent_current(p_family uuid, p_profile uuid, p_user uuid, p_notice integer)
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select jsonb_build_object('id', c.id, 'grantedAt', c.granted_at)
    from kids.consent_records c
    join kids.families f on f.id = c.family_id and f.user_id = c.user_id
   where c.family_id = p_family and c.profile_id = p_profile and c.user_id = p_user
     and c.purpose = 'parental_consent' and c.notice_version = p_notice and c.withdrawn_at is null
   limit 1;
$$;

-- Insert the profile once, only under current consent. True when it exists in this family afterwards.
create or replace function public.kids_profile_insert(p_family uuid, p_profile uuid, p_user uuid, p_notice integer,
                                                     p_nickname text, p_avatar text, p_band text, p_language text)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
begin
  if public.kids_consent_current(p_family, p_profile, p_user, p_notice) is null then
    return false;
  end if;
  insert into kids.child_profiles (id, family_id, nickname, avatar, band, language)
  values (p_profile, p_family, p_nickname, p_avatar, p_band, p_language)
  on conflict (id) do nothing;
  return exists (select 1 from kids.child_profiles where id = p_profile and family_id = p_family);
end;
$$;

create or replace function public.kids_profile_update(p_family uuid, p_profile uuid, p_nickname text, p_avatar text,
                                                     p_band text, p_language text)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_n integer;
begin
  update kids.child_profiles
     set nickname = coalesce(p_nickname, nickname), avatar = coalesce(p_avatar, avatar),
         band = coalesce(p_band, band), language = coalesce(p_language, language), updated_at = now()
   where id = p_profile and family_id = p_family;
  get diagnostics v_n = row_count;
  return v_n = 1;
end;
$$;

-- s08's purgeRevokedChild: erase the profile (controls and progress cascade) and its consent receipts.
-- Repeatable: a purged profile purges again as a no-op.
create or replace function public.kids_profile_purge(p_family uuid, p_profile uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  delete from kids.consent_records where family_id = p_family and profile_id = p_profile;
  delete from kids.child_profiles where family_id = p_family and id = p_profile;
end;
$$;

-- ---------------------------------------------------------------------------
-- 4. Parent controls (s09 KidsParentControlsStore)

create or replace function public.kids_controls_read(p_profile uuid)
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select jsonb_build_object('version', c.version, 'effectiveAt', c.effective_at, 'dailyMinutes', c.daily_minutes,
                            'quietStart', c.quiet_start, 'quietEnd', c.quiet_end, 'extraPlay', c.extra_play,
                            'bedtime', c.bedtime, 'news', c.news, 'guidedTalk', c.guided_talk,
                            'microphone', c.microphone, 'blockedItems', to_jsonb(c.blocked_items))
    from kids.parent_controls c where c.profile_id = p_profile;
$$;

-- Atomic per profile: write only if the stored version (0 when absent) is p_expected.
create or replace function public.kids_controls_cas(p_profile uuid, p_expected bigint, p_next jsonb)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_n integer;
  v_blocked text[] := case when p_next ? 'blockedItems' and jsonb_typeof(p_next -> 'blockedItems') = 'array'
                           then array(select jsonb_array_elements_text(p_next -> 'blockedItems')) end;
begin
  if p_expected = 0 then
    insert into kids.parent_controls (profile_id, version, effective_at, daily_minutes, quiet_start, quiet_end,
                                      extra_play, bedtime, news, guided_talk, microphone, blocked_items)
    select p_profile, (p_next ->> 'version')::bigint, (p_next ->> 'effectiveAt')::timestamptz,
           (p_next ->> 'dailyMinutes')::integer, (p_next ->> 'quietStart')::integer, (p_next ->> 'quietEnd')::integer,
           (p_next ->> 'extraPlay')::boolean, (p_next ->> 'bedtime')::boolean, (p_next ->> 'news')::boolean,
           (p_next ->> 'guidedTalk')::boolean, (p_next ->> 'microphone')::boolean, v_blocked
     where exists (select 1 from kids.child_profiles where id = p_profile)
    on conflict (profile_id) do nothing;
  else
    update kids.parent_controls
       set version = (p_next ->> 'version')::bigint, effective_at = (p_next ->> 'effectiveAt')::timestamptz,
           daily_minutes = (p_next ->> 'dailyMinutes')::integer, quiet_start = (p_next ->> 'quietStart')::integer,
           quiet_end = (p_next ->> 'quietEnd')::integer, extra_play = (p_next ->> 'extraPlay')::boolean,
           bedtime = (p_next ->> 'bedtime')::boolean, news = (p_next ->> 'news')::boolean,
           guided_talk = (p_next ->> 'guidedTalk')::boolean, microphone = (p_next ->> 'microphone')::boolean,
           blocked_items = v_blocked, updated_at = now()
     where profile_id = p_profile and version = p_expected;
  end if;
  get diagnostics v_n = row_count;
  return v_n = 1;
end;
$$;

-- ---------------------------------------------------------------------------
-- 5. Device pairing

-- A new code replaces the family's open ones.
create or replace function public.kids_pairing_create(p_family uuid, p_code_hash text, p_ttl_minutes integer)
returns timestamptz
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_expires timestamptz := now() + make_interval(mins => greatest(1, least(p_ttl_minutes, 60)));
begin
  delete from kids.pairing_codes where family_id = p_family and consumed_at is null;
  insert into kids.pairing_codes (family_id, code_hash, expires_at) values (p_family, p_code_hash, v_expires);
  return v_expires;
end;
$$;

-- Consume an unexpired, unused code once and register the device's token hash. Null when the code is wrong,
-- used or expired, or the family already has p_max_devices devices.
create or replace function public.kids_pairing_claim(p_code_hash text, p_token_hash text, p_max_devices integer)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_family uuid;
  v_device uuid;
begin
  update kids.pairing_codes set consumed_at = now()
   where code_hash = p_code_hash and consumed_at is null and expires_at > now()
  returning family_id into v_family;
  if v_family is null then
    return null;
  end if;
  perform 1 from kids.families where id = v_family for update;
  if (select count(*) from kids.devices where family_id = v_family) >= p_max_devices then
    return null;
  end if;
  insert into kids.devices (family_id, token_hash, last_seen_on) values (v_family, p_token_hash, current_date)
  returning id into v_device;
  return jsonb_build_object('familyId', v_family, 'deviceId', v_device);
end;
$$;

create or replace function public.kids_device_resolve(p_token_hash text)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  d kids.devices;
  v_tz text;
begin
  select * into d from kids.devices where token_hash = p_token_hash;
  if d.id is null then
    return null;
  end if;
  if d.last_seen_on is distinct from current_date then
    update kids.devices set last_seen_on = current_date where id = d.id;
  end if;
  select time_zone into v_tz from kids.families where id = d.family_id;
  return jsonb_build_object('deviceId', d.id, 'familyId', d.family_id, 'timeZone', v_tz);
end;
$$;

create or replace function public.kids_devices_list(p_family uuid)
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce(jsonb_agg(jsonb_build_object('id', d.id, 'createdAt', d.created_at, 'lastSeenOn', d.last_seen_on)
                            order by d.created_at, d.id), '[]'::jsonb)
    from kids.devices d where d.family_id = p_family;
$$;

create or replace function public.kids_device_revoke(p_family uuid, p_device uuid)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_n integer;
begin
  delete from kids.devices where family_id = p_family and id = p_device;
  get diagnostics v_n = row_count;
  return v_n = 1;
end;
$$;

-- ---------------------------------------------------------------------------
-- 6. Daily progress (counts only)

-- p_rows: [{day, minutes, wordsProven, songsLearned, storiesFinished}], already validated by the function.
-- A day's totals only grow (a resent or reordered post is idempotent).
create or replace function public.kids_progress_upsert(p_profile uuid, p_rows jsonb)
returns integer
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_n integer;
begin
  insert into kids.daily_progress as d (profile_id, day, minutes, words_proven, songs_learned, stories_finished)
  select p_profile, (r ->> 'day')::date, (r ->> 'minutes')::integer, (r ->> 'wordsProven')::integer,
         (r ->> 'songsLearned')::integer, (r ->> 'storiesFinished')::integer
    from jsonb_array_elements(p_rows) as r
   where exists (select 1 from kids.child_profiles where id = p_profile)
  on conflict (profile_id, day) do update
    set minutes = greatest(d.minutes, excluded.minutes),
        words_proven = greatest(d.words_proven, excluded.words_proven),
        songs_learned = greatest(d.songs_learned, excluded.songs_learned),
        stories_finished = greatest(d.stories_finished, excluded.stories_finished),
        updated_at = now();
  get diagnostics v_n = row_count;
  return v_n;
end;
$$;

create or replace function public.kids_progress_read(p_profile uuid)
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select jsonb_build_object(
    'totals', (select jsonb_build_object('minutes', t.minutes, 'wordsProven', t.words_proven,
                                         'songsLearned', t.songs_learned, 'storiesFinished', t.stories_finished)
                 from kids.progress_totals t where t.profile_id = p_profile),
    'days', (select coalesce(jsonb_agg(jsonb_build_object('day', d.day, 'minutes', d.minutes,
                                                          'wordsProven', d.words_proven,
                                                          'songsLearned', d.songs_learned,
                                                          'storiesFinished', d.stories_finished) order by d.day),
                             '[]'::jsonb)
               from kids.daily_progress d where d.profile_id = p_profile));
$$;

-- Retention (KIDS_CONFIG.progress.retentionDays = 90): per-day rows older than the window are folded into the
-- profile's totals and deleted; expired or used pairing codes are deleted. Returns the per-day rows removed.
create or replace function public.kids_prune_progress(p_days integer default 90)
returns integer
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_cutoff date := current_date - greatest(p_days, 30);
  v_n integer;
begin
  insert into kids.progress_totals as t (profile_id, minutes, words_proven, songs_learned, stories_finished, through_day)
  select profile_id, sum(minutes), sum(words_proven), sum(songs_learned), sum(stories_finished), max(day)
    from kids.daily_progress where day < v_cutoff group by profile_id
  on conflict (profile_id) do update
    set minutes = t.minutes + excluded.minutes, words_proven = t.words_proven + excluded.words_proven,
        songs_learned = t.songs_learned + excluded.songs_learned,
        stories_finished = t.stories_finished + excluded.stories_finished,
        through_day = greatest(t.through_day, excluded.through_day);
  delete from kids.daily_progress where day < v_cutoff;
  get diagnostics v_n = row_count;
  delete from kids.pairing_codes where expires_at < now() - interval '1 day' or consumed_at is not null;
  return v_n;
end;
$$;

-- ---------------------------------------------------------------------------
-- 7. Pack manifests (s09 KidsCatalogueStore)

-- 'staged', 'exists' (the same manifest again), 'conflict' (a different one under this version) or 'stale'.
create or replace function public.kids_pack_stage(p_version bigint, p_published_at timestamptz,
                                                 p_valid_until timestamptz, p_manifest jsonb)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  m kids.pack_manifests;
begin
  lock table kids.pack_manifests in share row exclusive mode;
  select * into m from kids.pack_manifests where version = p_version;
  if m.version is not null then
    return case when m.manifest = p_manifest then 'exists' else 'conflict' end;
  end if;
  select * into m from kids.pack_manifests order by version desc limit 1;
  if m.version is not null and (m.version > p_version or m.published_at > p_published_at) then
    return 'stale';
  end if;
  insert into kids.pack_manifests (version, published_at, valid_until, manifest)
  values (p_version, p_published_at, p_valid_until, p_manifest);
  return 'staged';
end;
$$;

-- Move the pointer: forward only to the latest staged version, or back (p_rollback) to an older one.
create or replace function public.kids_pack_activate(p_version bigint, p_rollback boolean)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_latest bigint;
  v_active bigint;
begin
  lock table kids.pack_pointer in exclusive mode;
  select max(version) into v_latest from kids.pack_manifests;
  select active_version into v_active from kids.pack_pointer;
  if not exists (select 1 from kids.pack_manifests where version = p_version) then
    return false;
  end if;
  if p_rollback then
    if v_active is null or p_version > v_active then
      return false;
    end if;
  elsif p_version <> v_latest then
    return false;
  end if;
  insert into kids.pack_pointer (id, active_version) values (true, p_version)
  on conflict (id) do update set active_version = excluded.active_version, updated_at = now();
  return true;
end;
$$;

create or replace function public.kids_pack_read()
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select jsonb_build_object(
    'active', (select m.manifest from kids.pack_pointer p join kids.pack_manifests m on m.version = p.active_version),
    'latest', (select m.manifest from kids.pack_manifests m order by m.version desc limit 1));
$$;

-- ---------------------------------------------------------------------------
-- 8. Grants: the kids_* functions are for the service role only.

do $$
declare
  f text;
begin
  foreach f in array array[
    'public.kids_family_for_user(uuid, boolean, integer)', 'public.kids_family_read(uuid)',
    'public.kids_family_create(jsonb)', 'public.kids_family_cas(jsonb, bigint)',
    'public.kids_family_set_time_zone(uuid, text)', 'public.kids_family_delete(uuid)',
    'public.kids_delete_user_family(uuid)', 'public.kids_profiles_list(uuid)',
    'public.kids_consent_record(uuid, uuid, uuid, integer, text)', 'public.kids_consent_current(uuid, uuid, uuid, integer)',
    'public.kids_profile_insert(uuid, uuid, uuid, integer, text, text, text, text)',
    'public.kids_profile_update(uuid, uuid, text, text, text, text)', 'public.kids_profile_purge(uuid, uuid)',
    'public.kids_controls_read(uuid)', 'public.kids_controls_cas(uuid, bigint, jsonb)',
    'public.kids_pairing_create(uuid, text, integer)', 'public.kids_pairing_claim(text, text, integer)',
    'public.kids_device_resolve(text)', 'public.kids_devices_list(uuid)', 'public.kids_device_revoke(uuid, uuid)',
    'public.kids_progress_upsert(uuid, jsonb)', 'public.kids_progress_read(uuid)', 'public.kids_prune_progress(integer)',
    'public.kids_pack_stage(bigint, timestamptz, timestamptz, jsonb)', 'public.kids_pack_activate(bigint, boolean)',
    'public.kids_pack_read()']
  loop
    execute format('revoke execute on function %s from public, anon, authenticated', f);
    execute format('grant execute on function %s to service_role', f);
  end loop;
end
$$;

-- ---------------------------------------------------------------------------
-- 9. delete_user_data: the 0035 function, unchanged, plus the Kids block before the sweep

create or replace function public.delete_user_data(p_user uuid)
returns jsonb
language plpgsql
security definer
set search_path = public
as $$
declare
  v_installs uuid[];
  v_subjects text[];
  v jsonb := '{}'::jsonb;
  v_n bigint;
  v_objects jsonb := '[]'::jsonb;
  r record;
begin
  if p_user is null then
    raise exception 'delete_user_data: no user';
  end if;

  -- Events: the user's rows, plus the anonymous pre-sign-in rows of the installs the user signed in on.
  -- Another account's rows on the same phone keep their user_id (kit §5.3 note).
  select coalesce(array_agg(distinct install_id), '{}'::uuid[]) into v_installs
    from public.events where user_id = p_user;
  delete from public.events
   where user_id = p_user or (user_id is null and install_id = any(v_installs));
  get diagnostics v_n = row_count;
  v := v || jsonb_build_object('public.events', v_n, 'installs', coalesce(array_length(v_installs, 1), 0));

  -- rewrite_usage has no FK: the user's subject and the installs' subjects.
  v_subjects := array['u:' || p_user::text] || array(select 'i:' || i::text from unnest(v_installs) as i);
  delete from public.rewrite_usage where subject = any(v_subjects);
  get diagnostics v_n = row_count;
  v := v || jsonb_build_object('public.rewrite_usage', v_n);

  -- Wave 5 integration: per-learner daily counters carry the user id in their kind (`tts_chars:<uuid>`,
  -- `tts_standard_chars:<uuid>`, `tts_premium_chars:<uuid>`, `lesson_user:<uuid>`, `news_demand:<uuid>`).
  -- They hold no content, only a count, but they name the account, so they go with it.
  delete from public.daily_counters where kind like '%:' || p_user::text;
  get diagnostics v_n = row_count;
  v := v || jsonb_build_object('public.daily_counters', v_n);

  -- Tables a later migration adds (0026 unplayable_reports, 0027 anon_usage), keyed by the same installs.
  if to_regclass('public.unplayable_reports') is not null then
    execute 'delete from public.unplayable_reports where install_id = any($1)' using v_installs;
    get diagnostics v_n = row_count;
    v := v || jsonb_build_object('public.unplayable_reports', v_n);
  end if;
  if to_regclass('public.anon_usage') is not null then
    execute 'delete from public.anon_usage where subject = any($1)' using v_subjects;
    get diagnostics v_n = row_count;
    v := v || jsonb_build_object('public.anon_usage', v_n);
  end if;

  -- The progress snapshot table predates the migrations (its FK, and even the column's type, are unknown here),
  -- so it compares as text.
  if to_regclass('public.ios_progress_snapshots') is not null then
    execute 'delete from public.ios_progress_snapshots where user_id::text = $1::text' using p_user;
    get diagnostics v_n = row_count;
    v := v || jsonb_build_object('public.ios_progress_snapshots', v_n);
  end if;

  -- The legacy conversation table also predates the migrations: its user_id is text with no FK.
  if to_regclass('public.conversation_sessions') is not null then
    execute 'delete from public.conversation_sessions where user_id::text = $1::text' using p_user;
    get diagnostics v_n = row_count;
    v := v || jsonb_build_object('public.conversation_sessions', v_n);
  end if;

  -- Kept recordings: the storage object names go back to the Edge Function, which removes them
  -- from the speech-audio bucket; the rows go here (they are `on delete set null`, which would orphan them).
  if to_regclass('speech.clips') is not null then
    execute $q$select coalesce(jsonb_agg(audio_sha256 || '.' || audio_format), '[]'::jsonb)
                 from speech.clips where user_id = $1$q$ into v_objects using p_user;
    execute 'delete from speech.clips where user_id = $1' using p_user;
    get diagnostics v_n = row_count;
    v := v || jsonb_build_object('speech.clips', v_n);
  end if;

  -- 0044: Okiri Kids. The parent account owns the family (spec §2.3): its family, child profiles, controls,
  -- consent records, devices, pairing codes and progress go with it (kids.families.user_id cascades the rest).
  if to_regprocedure('public.kids_delete_user_family(uuid)') is not null then
    v := v || public.kids_delete_user_family(p_user);
  end if;

  -- 0035: financial records are kept for tax and accounting, no longer linked to the account (monetization spec
  -- §10.2; privacy policy §8). Unlinked BEFORE the sweep, which skips both tables.
  if to_regclass('public.revenue_events') is not null then
    execute 'update public.revenue_events set user_id = null where user_id = $1' using p_user;
    get diagnostics v_n = row_count;
    v := v || jsonb_build_object('unlinked:public.revenue_events', v_n);
  end if;
  if to_regclass('public.store_subscriptions') is not null then
    execute 'update public.store_subscriptions set user_id = null, app_account_token = null
              where user_id = $1 or app_account_token = $1' using p_user;
    get diagnostics v_n = row_count;
    v := v || jsonb_build_object('unlinked:public.store_subscriptions', v_n);
  end if;

  -- The sweep: every base table in public and speech with a uuid user_id column (user_consents,
  -- ai_reports, user_seen, user_feed_profile, user_follows, search_usage, proxy_usage,
  -- speak_transcribe_sessions and chunks, user_entitlements, lesson_outcome_votes, and any table
  -- added later), except the two financial tables unlinked above. Belt and braces for the cascading ones:
  -- a live FK may differ from its migration.
  for r in
    select c.table_schema as s, c.table_name as t
      from information_schema.columns c
      join information_schema.tables tb
        on tb.table_schema = c.table_schema and tb.table_name = c.table_name
     where c.table_schema in ('public', 'speech')
       and c.column_name = 'user_id'
       and c.data_type = 'uuid'
       and tb.table_type = 'BASE TABLE'
       and not (c.table_schema = 'public' and c.table_name in ('revenue_events', 'store_subscriptions'))
     order by c.table_schema, c.table_name
  loop
    execute format('delete from %I.%I where user_id = $1', r.s, r.t) using p_user;
    get diagnostics v_n = row_count;
    if v_n > 0 then
      v := v || jsonb_build_object(r.s || '.' || r.t, coalesce((v ->> (r.s || '.' || r.t))::bigint, 0) + v_n);
    end if;
  end loop;

  return v || jsonb_build_object('clip_objects', v_objects);
end;
$$;

revoke execute on function public.delete_user_data(uuid) from public, anon, authenticated;
grant execute on function public.delete_user_data(uuid) to service_role;

-- ---------------------------------------------------------------------------
-- 10. The daily retention job (KIDS_CONFIG.progress.retentionDays = 90). Guarded like 0035.

do $$
begin
  if to_regprocedure('cron.schedule(text,text,text)') is null then
    raise notice '0044: pg_cron is not available here; the Kids prune job was not scheduled';
    return;
  end if;
  perform cron.unschedule(jobname) from cron.job where jobname = 'okiri-kids-prune-progress';
  perform cron.schedule('okiri-kids-prune-progress', '11 4 * * *', $c$select public.kids_prune_progress(90)$c$);
end
$$;

commit;

-- Checks after apply (as the owner, in the SQL editor):
--   select relname, relrowsecurity from pg_class where relnamespace = 'kids'::regnamespace and relkind = 'r';  -- all true
--   select has_table_privilege('anon', 'kids.child_profiles', 'select');                                       -- false
--   select jobname, schedule from cron.job where jobname = 'okiri-kids-prune-progress';                        -- one row
