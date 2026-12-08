-- 0026_video_availability.sql
--
-- FOR REVIEW ONLY — not applied by any automation. Apply after 0018 (it redefines
-- `feed_v2_eligible`, last defined there) and 0002 (it redefines `upsert_pool_videos`
-- and `apply_video_refresh`). Independent of 0020–0025. Deploy order and checks:
-- docs/unavailable-videos.md.
--
-- Owner bug (8 December 2026): the beta feed showed YouTube's "Cette vidéo n'est pas
-- disponible" on several cards. Rule: Okiri never displays an unavailable video.
-- Causes: region blocks (French broadcasters geo-block outside France; the owner is in
-- the US), videos deleted or made private since ingest, embedding turned off. The pool
-- stored embeddable / privacy / age / made-for-kids, but not YouTube's region lists.
--
--  1. `videos.region_allowed` / `videos.region_blocked` (text[] of ISO 3166-1 alpha-2,
--     null when YouTube sets no list): `contentDetails.regionRestriction`, written by
--     `ingest` (upsert_pool_videos) and `refresh` (apply_video_refresh). Existing rows
--     are filled by the one-off `refresh?backfill=regions` run (~14 units for ~700 videos).
--  2. `unplayable_reports`: one row per (video, install, country, code) with a count and
--     the last time, written by the `events` function from `playback_unavailable` events
--     (record_unplayable_reports). Install ids are the events table's own pseudonymous ids.
--  3. `feed_v2_eligible` (0018's, byte-identical up to the new clauses at its end): drops a
--     video blocked in the learner's country (`p.country`), one with an empty allow-list,
--     and one reported unplayable by enough distinct installs (`p.unplayable*`, from
--     CONFIG.availability). Without `p.country` nothing is region-filtered, so an old
--     `feed` function (which sends none of the new keys) behaves as before, apart from the
--     global report rule at its SQL defaults.
--
-- Additive and idempotent: columns and table `if not exists`, functions `create or replace`.
-- Not changed: the v1 `feed_candidates` and `search_pool` (the beta app reads v2).
--
-- Rollback: re-apply 0018's `feed_v2_eligible` and 0002's `upsert_pool_videos` and
-- `apply_video_refresh`; drop `record_unplayable_reports`, `unplayable_reports` and the two
-- columns.

begin;

-- ---------------------------------------------------------------------------
-- 1. Region lists.
alter table public.videos add column if not exists region_allowed text[];
alter table public.videos add column if not exists region_blocked text[];

comment on column public.videos.region_allowed is
  '0026: contentDetails.regionRestriction.allowed: the only countries the video plays in (null = no allow-list; empty = nowhere).';
comment on column public.videos.region_blocked is
  '0026: contentDetails.regionRestriction.blocked: countries where YouTube blocks the video (null = none).';

-- ---------------------------------------------------------------------------
-- 2. Learners' "this video would not play" reports.
create table if not exists public.unplayable_reports (
  video_id    text        not null check (video_id ~ '^[A-Za-z0-9_-]{11}$'),
  install_id  uuid        not null,
  country     text        not null default '' check (country = '' or country ~ '^[A-Z]{2}$'),   -- '' = unknown
  code        integer     not null check (code between 0 and 999),
  count       integer     not null default 1 check (count >= 1),
  first_at    timestamptz not null default now(),
  last_at     timestamptz not null default now(),
  primary key (video_id, install_id, country, code)
);
create index if not exists unplayable_reports_video_idx on public.unplayable_reports (video_id, last_at);

alter table public.unplayable_reports enable row level security;
revoke all on public.unplayable_reports from anon, authenticated;

-- The `events` function's write: one row per report; a repeat bumps the count and the time.
create or replace function public.record_unplayable_reports(p_rows jsonb)
returns integer
language sql
set search_path = public
as $$
  with input as (
    select distinct on (video_id, install_id, country, code) video_id, install_id, country, code
    from (
      select r.video_id, r.install_id, coalesce(r.country, '') as country, r.code
      from jsonb_to_recordset(coalesce(p_rows, '[]'::jsonb)) as r(video_id text, install_id uuid, country text, code integer)
    ) x
    where video_id ~ '^[A-Za-z0-9_-]{11}$'
      and install_id is not null
      and code between 0 and 999
      and country ~ '^([A-Z]{2})?$'
  ),
  upserted as (
    insert into public.unplayable_reports as u (video_id, install_id, country, code)
    select video_id, install_id, country, code from input
    on conflict (video_id, install_id, country, code) do update
      set count = u.count + 1,
          last_at = now()
    returning 1
  )
  select count(*)::integer from upserted;
$$;

-- ---------------------------------------------------------------------------
-- 1b. Ingest writes the region lists (0002's upsert_pool_videos, plus the two columns).
create or replace function public.upsert_pool_videos(p_rows jsonb)
returns integer
language sql
set search_path = public
as $$
  with input as (
    select * from jsonb_to_recordset(p_rows) as r(
      id text, channel_id text, channel_title text, title text, description text, language text,
      default_language text, default_audio_language text, audio_match text, duration_seconds integer,
      is_short boolean, kind text, category_id text, topic text, topic_categories text[],
      thumbnail_url text, published_at timestamptz, view_count bigint, is_embeddable boolean,
      privacy_status text, is_age_restricted boolean, made_for_kids boolean, source text,
      source_ref text, metadata_refreshed_at timestamptz, requires_target_transcript boolean,
      region_allowed text[], region_blocked text[]
    )
  ),
  upserted as (
    insert into public.videos as v (
      id, channel_id, channel_title, title, description, language, default_language,
      default_audio_language, audio_match, duration_seconds, is_short, kind, category_id, topic,
      topic_categories, thumbnail_url, published_at, view_count, is_embeddable, privacy_status,
      is_age_restricted, made_for_kids, source, source_ref, metadata_refreshed_at,
      requires_target_transcript, region_allowed, region_blocked
    )
    select
      id, channel_id, channel_title, title, description, coalesce(language, 'fr'), default_language,
      default_audio_language, audio_match, duration_seconds, is_short, kind, category_id, topic,
      coalesce(topic_categories, '{}'), thumbnail_url, published_at, view_count,
      coalesce(is_embeddable, true), privacy_status, coalesce(is_age_restricted, false), made_for_kids,
      source, source_ref, coalesce(metadata_refreshed_at, now()), coalesce(requires_target_transcript, false),
      region_allowed, region_blocked
    from input
    where id not in (select id from public.rejected_videos)
    on conflict (id) do update set
      channel_title = excluded.channel_title,
      title = excluded.title,
      description = excluded.description,
      default_language = excluded.default_language,
      default_audio_language = excluded.default_audio_language,
      category_id = excluded.category_id,
      topic_categories = excluded.topic_categories,
      thumbnail_url = excluded.thumbnail_url,
      view_count = excluded.view_count,
      is_embeddable = excluded.is_embeddable,
      privacy_status = excluded.privacy_status,
      is_age_restricted = excluded.is_age_restricted,
      made_for_kids = excluded.made_for_kids,
      region_allowed = excluded.region_allowed,
      region_blocked = excluded.region_blocked,
      metadata_refreshed_at = excluded.metadata_refreshed_at
    returning (xmax = 0) as inserted
  )
  select count(*) filter (where inserted)::integer from upserted;
$$;

-- 1c. Refresh rewrites them (0002's apply_video_refresh, plus the two columns).
create or replace function public.apply_video_refresh(p_rows jsonb)
returns integer
language sql
set search_path = public
as $$
  with input as (
    select * from jsonb_to_recordset(p_rows) as r(
      id text, channel_title text, title text, description text, thumbnail_url text, view_count bigint,
      is_embeddable boolean, privacy_status text, made_for_kids boolean, metadata_refreshed_at timestamptz,
      region_allowed text[], region_blocked text[]
    )
  ),
  updated as (
    update public.videos v
       set channel_title = i.channel_title,
           title = i.title,
           description = i.description,
           thumbnail_url = coalesce(i.thumbnail_url, v.thumbnail_url),
           view_count = i.view_count,
           is_embeddable = i.is_embeddable,
           privacy_status = i.privacy_status,
           made_for_kids = i.made_for_kids,
           region_allowed = i.region_allowed,
           region_blocked = i.region_blocked,
           metadata_refreshed_at = i.metadata_refreshed_at
      from input i
     where v.id = i.id
    returning 1
  )
  select count(*)::integer from updated;
$$;

-- ---------------------------------------------------------------------------
-- 3. Eligibility (0018's, plus the region and report clauses at its end).
create or replace function public.feed_v2_eligible(p jsonb)
returns setof public.videos
language sql
stable
set search_path = public
as $$
  select v.*
  from public.videos v
  where v.pool_status = 'ready'
    and v.language = p ->> 'language'
    and v.kind = any (array(select jsonb_array_elements_text(coalesce(p -> 'kinds', '[]'::jsonb))))
    and v.metadata_refreshed_at > now() - make_interval(days => coalesce((p ->> 'metadataDays')::int, 30))
    and v.is_embeddable
    and not v.is_age_restricted
    and (v.audio_match = 'target' or v.transcript_status = 'native')
    and (v.band_rank is null or v.band_rank between (p ->> 'bandLo')::int and (p ->> 'bandHi')::int)
    and (v.variety is null
         or v.variety = any (array(select jsonb_array_elements_text(coalesce(p -> 'allowedVarieties', '[]'::jsonb)))))
    and not (v.id = any (array(select jsonb_array_elements_text(coalesce(p -> 'exclude', '[]'::jsonb)))))
    and not (coalesce(v.channel_id, '') = any (array(select jsonb_array_elements_text(coalesce(p -> 'blockedCreators', '[]'::jsonb)))))
    and not exists (
      select 1 from public.item_topics it
      where it.item_id = v.id
        and it.topic_id = any (array(select (jsonb_array_elements_text(coalesce(p -> 'blockedTopics', '[]'::jsonb)))::int))
    )
    -- FE-22: an item admitted only because a learner follows its channel (a channel
    -- outside the approved pool) is served to that channel's followers only.
    and (v.visibility = 'all'
         or coalesce(v.channel_id, '') = any (array(select jsonb_array_elements_text(coalesce(p -> 'followChannels', '[]'::jsonb)))))
    and (p ->> 'userId' is null or not exists (
      select 1 from public.user_seen s
      where s.user_id = (p ->> 'userId')::uuid
        and s.language = v.language
        and s.item_id = 'yt:' || v.id
        and (s.completed or s.last_seen > now() - make_interval(days => coalesce((p ->> 'seenDays')::int, 30)))
    ))
    -- 0026: never a video YouTube will not play for this learner. An empty allow-list plays
    -- nowhere; otherwise, with a known country, the blocked list must not name it and an
    -- allow-list must. No country (old apps, no header) = no region filtering.
    and not (v.region_allowed is not null and cardinality(v.region_allowed) = 0)
    and (p ->> 'country' is null
         or ((v.region_blocked is null or not ((p ->> 'country') = any (v.region_blocked)))
             and (v.region_allowed is null or (p ->> 'country') = any (v.region_allowed))))
    -- 0026: nor a video learners reported unplayable: `unplayableMinInstalls` distinct installs
    -- within `unplayableDays` with a global code (any country), or with a country code from
    -- this learner's country (CONFIG.availability; defaults 2, 30, {100,101,150}, {2,100,101,150}).
    and not exists (
      select 1
      from public.unplayable_reports r
      where r.video_id = v.id
        and r.last_at > now() - make_interval(days => coalesce((p ->> 'unplayableDays')::int, 30))
      having count(distinct r.install_id) filter (
               where r.code = any (array(select (jsonb_array_elements_text(coalesce(p -> 'unplayableGlobalCodes', '[100,101,150]'::jsonb)))::int))
             ) >= coalesce((p ->> 'unplayableMinInstalls')::int, 2)
          or count(distinct r.install_id) filter (
               where p ->> 'country' is not null
                 and r.country = p ->> 'country'
                 and r.code = any (array(select (jsonb_array_elements_text(coalesce(p -> 'unplayableCountryCodes', '[2,100,101,150]'::jsonb)))::int))
             ) >= coalesce((p ->> 'unplayableMinInstalls')::int, 2)
    );
$$;

-- ---------------------------------------------------------------------------
-- Grants: service role only (the Edge Functions).
revoke execute on function public.record_unplayable_reports(jsonb) from public, anon, authenticated;
revoke execute on function public.upsert_pool_videos(jsonb) from public, anon, authenticated;
revoke execute on function public.apply_video_refresh(jsonb) from public, anon, authenticated;
revoke execute on function public.feed_v2_eligible(jsonb) from public, anon, authenticated;
grant execute on function public.record_unplayable_reports(jsonb) to service_role;
grant execute on function public.upsert_pool_videos(jsonb) to service_role;
grant execute on function public.apply_video_refresh(jsonb) to service_role;
grant execute on function public.feed_v2_eligible(jsonb) to service_role;
grant select, insert, update, delete on public.unplayable_reports to service_role;

commit;

-- Verification (run manually after applying; the SQL editor runs as postgres):
--
--   -- the columns and the table exist
--   select column_name, data_type from information_schema.columns
--    where table_schema = 'public' and table_name = 'videos' and column_name in ('region_allowed', 'region_blocked');
--   select count(*) from public.unplayable_reports;
--
--   -- after `refresh?backfill=regions`: pool videos with a region list, and those that would
--   -- not play in the US / in France
--   select count(*) filter (where region_allowed is not null or region_blocked is not null) as restricted,
--          count(*) filter (where 'US' = any (region_blocked) or (region_allowed is not null and not 'US' = any (region_allowed))) as not_in_us,
--          count(*) filter (where 'FR' = any (region_blocked) or (region_allowed is not null and not 'FR' = any (region_allowed))) as not_in_fr,
--          count(*) as pool
--     from public.videos where pool_status = 'ready';
--
--   -- eligibility without and with a country (the US count is at most the unfiltered one)
--   select count(*) from public.feed_v2_eligible('{"language":"fr","kinds":["short","clip"],"bandLo":1,"bandHi":6}'::jsonb);
--   select count(*) from public.feed_v2_eligible('{"language":"fr","kinds":["short","clip"],"bandLo":1,"bandHi":6,"country":"US"}'::jsonb);
--
--   -- what the app reported, by video, code and country
--   select video_id, code, country, count(distinct install_id) as installs, sum(count) as reports, max(last_at) as last
--     from public.unplayable_reports group by 1, 2, 3 order by installs desc, last desc limit 50;
--
--   -- access: clients can neither read reports nor call the functions
--   set role anon;
--   select * from public.unplayable_reports;                     -- ERROR: permission denied
--   select public.record_unplayable_reports('[]');               -- ERROR: permission denied
--   reset role;
