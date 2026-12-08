-- 0032_remote_config.sql — FE-19 remote config and kill switches, and the YouTube "store mode" switch
-- (wave 5; owner, 8 December 2026: "YouTube compliance stance"). FOR REVIEW: the lead applies it.
--
-- Additive and idempotent (re-applies cleanly). No learner or install data: one row per switch, written by the
-- owner (SQL editor or service role), so account deletion is unchanged.
--
--   • remote_config (key, value jsonb, description, updated_at): the server-held config the `remote-config` function
--     serves to every app at launch (signed in or not). The app caches the last answer and falls back to its typed
--     defaults (Tuning) when it has none. Keys the function does not know are ignored; a value of the wrong type is
--     ignored (the default stands): see _shared/remote_config.ts.
--   • remote_config_snapshot(): every row as one jsonb object plus a version (the newest updated_at, epoch seconds).
--   • store_mode_allows_captions(video_id): false while store mode is on, unless the video is an Okiri original the
--     app may caption (a live, in-app official item whose rights tier is original, licensed or public_domain). The
--     `captions` and `transcript-proxy` functions ask it before serving or fetching any YouTube caption text.
--
-- Flip a switch:   update public.remote_config set value = 'true' where key = 'store_mode';
-- Kill a feature:  update public.remote_config set value = 'false' where key = 'kiri_chat';
-- A new-feature flag: update public.remote_config set value = value || '{"my_flag": true}' where key = 'features';
-- Apps pick a change up at their next launch or foreground after the function's short cache (about a minute).

create table if not exists public.remote_config (
  key         text primary key check (key ~ '^[a-z][a-z0-9_]{0,63}$'),
  value       jsonb not null,
  description text check (description is null or length(description) <= 500),
  updated_at  timestamptz not null default now()
);

alter table public.remote_config enable row level security;
revoke all on public.remote_config from anon, authenticated;
grant select, insert, update, delete on public.remote_config to service_role;

create or replace function public.remote_config_touch() returns trigger
language plpgsql as $$
begin
  new.updated_at := now();
  return new;
end $$;

drop trigger if exists remote_config_touch on public.remote_config;
create trigger remote_config_touch before update on public.remote_config
  for each row execute function public.remote_config_touch();

-- The defaults (the app's own defaults are the same; a missing row means "the app's default").
-- Store mode is OFF for the beta (owner: keep the full experience while unreleased).
insert into public.remote_config (key, value, description) values
  ('kiri_chat',        'true'::jsonb,     'Kill switch: Kiri and AI chat (Converse, Talk and Text scenes). false hides them.'),
  ('speech',           'true'::jsonb,     'Kill switch: speech (Speak, Say it, speak prompts, Talk scenes). false hides them.'),
  ('smart_search',     'true'::jsonb,     'Kill switch: smart search (the search icon on For you). false hides it.'),
  ('news',             'true'::jsonb,     'Kill switch: tailored news cards in the feed (stories and discover stay).'),
  ('reverse_videos',   'true'::jsonb,     'Kill switch: reverse videos (native audio, AI target subtitles).'),
  ('captions_overlay', 'true'::jsonb,     'Kill switch: Okiri subtitles drawn over feed videos.'),
  ('store_mode',       'false'::jsonb,    'YouTube store mode (docs/youtube-quota-application.md): unobstructed player, YouTube captions, no Supadata captions for YouTube videos.'),
  ('player_identity',  '"honest"'::jsonb, 'YouTube player identity: "honest" (the app''s bundle-ID origin) or "legacy_origin" (rollback; ignored in store mode).'),
  ('features',         '{}'::jsonb,       'New-feature flags: {"flag_name": true|false}.')
on conflict (key) do nothing;

-- Every row as one object, and a version that grows with every change (newest updated_at, epoch seconds).
create or replace function public.remote_config_snapshot()
returns jsonb
language sql stable
set search_path = public
as $$
  select jsonb_build_object(
    'version', coalesce(floor(extract(epoch from max(updated_at)))::bigint, 0),
    'values', coalesce(jsonb_object_agg(key, value), '{}'::jsonb))
  from public.remote_config;
$$;

-- Whether a YouTube video's caption text may be served or fetched: always while store mode is off; while it is on,
-- only for Okiri's own originals (live, in-app official items with rights the app holds).
create or replace function public.store_mode_allows_captions(p_video_id text)
returns boolean
language plpgsql stable
set search_path = public
as $$
declare
  v_on boolean;
begin
  select coalesce((value = 'true'::jsonb), false) into v_on from public.remote_config where key = 'store_mode';
  if not coalesce(v_on, false) then
    return true;
  end if;
  return exists (
    select 1 from public.official_items o
    where o.video_id = p_video_id and o.status = 'live' and o.in_app
      and o.rights_tier in ('original', 'licensed', 'public_domain'));
end $$;

revoke execute on function public.remote_config_snapshot() from public, anon, authenticated;
revoke execute on function public.store_mode_allows_captions(text) from public, anon, authenticated;
revoke execute on function public.remote_config_touch() from public, anon, authenticated;
grant execute on function public.remote_config_snapshot() to service_role;
grant execute on function public.store_mode_allows_captions(text) to service_role;
