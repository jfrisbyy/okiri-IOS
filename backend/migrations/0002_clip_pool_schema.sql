-- 0002_clip_pool_schema.sql
--
-- FOR REVIEW ONLY — not applied by any automation. Apply manually after review
-- (docs/backend-clip-pool.md, "Deploy steps"). Requires nothing beyond stock
-- Postgres 17 on Supabase: pgvector, pg_cron and pg_net are NOT needed here.
--
-- Why: the shared clip pool (owner decisions, 7 December 2026): phones stop
-- calling YouTube for the feed; a scheduled ingest fills a pool every learner
-- reads; transcripts give each clip a window and a difficulty estimate;
-- learners' searches go pool-first, then live YouTube with a per-user cap and a
-- shared cache, and their results join the pool. YouTube's API terms require
-- stored data to be refreshed or deleted about monthly — `metadata_refreshed_at`
-- drives that (refresh function).
--
-- Tables
--   channels         curated allowlist + discovered channels awaiting review
--   videos           the pool (one row per admitted YouTube video)
--   rejected_videos  ids turned away (so they are not re-fetched), no metadata
--   query_bank       topic × level searches the ingest rotates through
--   chart_state      when each trending chart last ran
--   search_cache     normalised learner query → result video ids (shared, no user id)
--   search_usage     live searches per user per UTC day (the per-user cap)
--   quota_ledger     units / credits spent per day, provider and kind
--   ingest_runs      one row per scheduled run, with its stats
--   word_frequency   optional frequency list for the difficulty estimate (empty until the owner loads one)
-- Measurement (`events`) is in 0004; RLS and grants in 0003.

begin;

-- ---------------------------------------------------------------------------
-- Shared trigger: updated_at stamped server-side (same rule as 0001).
create or replace function public.clip_pool_set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at := now();
  return new;
end;
$$;

-- ---------------------------------------------------------------------------
-- channels: the curated allowlist. Discovery inserts 'pending'; only the owner
-- moves a channel to 'approved' or 'rejected' (docs: "Channel curation").
create table if not exists public.channels (
  id                   text primary key check (id ~ '^UC[A-Za-z0-9_-]{22}$'),
  title                text,
  description          text,
  custom_url           text,
  country              text,
  default_language     text,                                  -- as YouTube reports it
  language             text not null default 'fr',            -- the feed language this channel serves
  levels               text[] not null default '{}'           -- owner's CEFR tags, e.g. {A2,B1}
                       check (levels <@ array['A1','A2','B1','B2','C1','C2']),
  topics               text[] not null default '{}',          -- owner's topic tags (FeedTopic raw values)
  status               text not null default 'pending'
                       check (status in ('pending', 'approved', 'rejected')),
  discovered_via       text check (discovered_via in ('chart', 'channel', 'search_bank', 'user_search', 'owner')),
  subscriber_count     bigint,
  video_count          bigint,
  view_count           bigint,
  uploads_playlist_id  text,
  last_polled_at       timestamptz,
  newest_upload_at     timestamptz,
  metadata_refreshed_at timestamptz,
  reviewed_at          timestamptz,
  review_note          text,
  created_at           timestamptz not null default now(),
  updated_at           timestamptz not null default now()
);

create index if not exists channels_poll_idx
  on public.channels (last_polled_at nulls first)
  where status = 'approved';
create index if not exists channels_status_idx on public.channels (status);

drop trigger if exists channels_set_updated_at on public.channels;
create trigger channels_set_updated_at
before update on public.channels
for each row execute function public.clip_pool_set_updated_at();

-- ---------------------------------------------------------------------------
-- videos: the pool.
create table if not exists public.videos (
  id                     text primary key check (id ~ '^[A-Za-z0-9_-]{11}$'),
  channel_id             text,                                 -- not a FK: most channels are never curated
  channel_title          text,
  title                  text not null,
  description            text,
  language               text not null default 'fr',          -- feed language the video was admitted for
  default_language       text,                                 -- snippet.defaultLanguage
  default_audio_language text,                                 -- snippet.defaultAudioLanguage
  audio_match            text not null check (audio_match in ('target', 'other', 'unknown')),
  duration_seconds       integer not null check (duration_seconds > 0),
  is_short               boolean not null,
  kind                   text not null check (kind in ('short', 'clip')),
  category_id            text,
  topic                  text not null,                        -- FeedTopic raw value
  topic_categories       text[] not null default '{}',         -- topicDetails.topicCategories (Wikipedia URLs)
  thumbnail_url          text,
  published_at           timestamptz,
  view_count             bigint,

  -- Safety (re-checked by refresh; a video failing any of these is deleted).
  is_embeddable          boolean not null default true,
  privacy_status         text,
  is_age_restricted      boolean not null default false,
  made_for_kids          boolean,

  -- Provenance and the YouTube-terms clock.
  source                 text not null check (source in ('chart', 'channel', 'search_bank', 'user_search')),
  source_ref             text,                                 -- chart key, channel id or query_bank id
  fetched_at             timestamptz not null default now(),   -- first seen
  metadata_refreshed_at  timestamptz not null default now(),   -- last time YouTube confirmed it

  -- Pool state: 'candidate' until enrich has looked at it, then 'ready'.
  pool_status            text not null default 'candidate' check (pool_status in ('candidate', 'ready')),
  requires_target_transcript boolean not null default false,   -- audio not known to be French: needs French captions

  -- Transcript step (enrich).
  transcript_status      text not null default 'pending'
                         check (transcript_status in ('pending', 'native', 'none', 'skipped', 'retry', 'failed')),
  transcript_lang        text,
  transcript_attempts    smallint not null default 0,
  transcript_checked_at  timestamptz,
  next_transcript_attempt_at timestamptz,
  transcript_error       text,

  -- Clip window (ClipFinder port); null for Shorts (played whole).
  clip_start             double precision,
  clip_end               double precision,
  clip_method            text check (clip_method in ('sentences', 'captionLines', 'fallback')),
  check (clip_start is null or (clip_end is not null and clip_end > clip_start and clip_start >= 0)),

  -- Difficulty (v1 heuristic, UNCALIBRATED — an estimate, never a certified level).
  difficulty_version     smallint,
  transcript_words       integer,
  words_per_second       real,
  mean_sentence_words    real,
  rare_word_share        real,
  rarity_proxy           text check (rarity_proxy in ('frequency_list', 'long_words')),
  difficulty_score       real check (difficulty_score is null or difficulty_score between 0 and 1),
  estimated_band         text check (estimated_band in ('A1', 'A2', 'B1', 'B2', 'C1', 'C2')),
  band_rank              smallint check (band_rank between 1 and 6),

  -- Full-text search over the pool (search function), French stemming.
  search_tsv             tsvector generated always as (
                           setweight(to_tsvector('french'::regconfig, coalesce(title, '')), 'A') ||
                           setweight(to_tsvector('french'::regconfig, coalesce(channel_title, '')), 'B') ||
                           setweight(to_tsvector('french'::regconfig, left(coalesce(description, ''), 1000)), 'C')
                         ) stored,

  created_at             timestamptz not null default now(),
  updated_at             timestamptz not null default now()
);

-- Feed: ready videos by kind and band, freshest first.
create index if not exists videos_feed_idx
  on public.videos (language, kind, band_rank, published_at desc)
  where pool_status = 'ready';
-- Enrich queue.
create index if not exists videos_enrich_idx
  on public.videos (next_transcript_attempt_at nulls first)
  where pool_status = 'candidate';
-- Refresh: oldest metadata first.
create index if not exists videos_refresh_idx on public.videos (metadata_refreshed_at);
create index if not exists videos_channel_idx on public.videos (channel_id);
create index if not exists videos_search_idx on public.videos using gin (search_tsv);

drop trigger if exists videos_set_updated_at on public.videos;
create trigger videos_set_updated_at
before update on public.videos
for each row execute function public.clip_pool_set_updated_at();

-- Room for embeddings without requiring pgvector now: a separate table is
-- created by the OPTIONAL migration 0006 (video_embeddings, vector column),
-- keyed by videos.id, so nothing here changes when it lands.

-- ---------------------------------------------------------------------------
-- rejected_videos: ids the rules turned away. Only the id and the reason are
-- kept (no YouTube metadata), and only for refresh.rejectedRetentionDays.
create table if not exists public.rejected_videos (
  id           text primary key check (id ~ '^[A-Za-z0-9_-]{11}$'),
  reason       text not null,
  source       text,
  rejected_at  timestamptz not null default now()
);
create index if not exists rejected_videos_age_idx on public.rejected_videos (rejected_at);

-- ---------------------------------------------------------------------------
-- query_bank: the searches ingest rotates through (100 units each).
create table if not exists public.query_bank (
  id              bigint generated always as identity primary key,
  query           text not null check (length(btrim(query)) between 2 and 100),
  topic           text,                                   -- FeedTopic raw value; also the fallback topic of its results
  level           text check (level in ('A1', 'A2', 'B1', 'B2', 'C1', 'C2')),
  language        text not null default 'fr',
  video_duration  text not null default 'any' check (video_duration in ('any', 'short', 'medium', 'long')),
  priority        smallint not null default 0,            -- higher runs first among due queries
  refresh_days    smallint check (refresh_days is null or refresh_days > 0),
  status          text not null default 'active' check (status in ('active', 'paused', 'proposed', 'retired')),
  source          text not null default 'owner' check (source in ('owner', 'app_catalog', 'learner_searches')),
  last_run_at     timestamptz,
  last_result_count integer,
  last_admitted_count integer,
  run_count       integer not null default 0,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  unique (language, query, video_duration)
);
create index if not exists query_bank_due_idx on public.query_bank (language, status, last_run_at nulls first);

drop trigger if exists query_bank_set_updated_at on public.query_bank;
create trigger query_bank_set_updated_at
before update on public.query_bank
for each row execute function public.clip_pool_set_updated_at();

-- Seed: the app's existing suggested searches (WatchCatalog.suggestedSearches),
-- copied verbatim — no French is authored here (workplan: "Do not invent French").
-- The 1,000+ topic × level bank goes through the French authoring pipeline.
insert into public.query_bank (query, topic, level, source, priority) values
  ('apprendre le français',      'education', null, 'app_catalog', 1),
  ('film français complet',      'film',      null, 'app_catalog', 0),
  ('podcast français facile',    'education', null, 'app_catalog', 1),
  ('actualités france',          'news',      null, 'app_catalog', 0),
  ('cuisine française recette',  'lifestyle', null, 'app_catalog', 0),
  ('musique française 2025',     'music',     null, 'app_catalog', 0)
on conflict (language, query, video_duration) do nothing;

-- ---------------------------------------------------------------------------
-- chart_state: when each trending chart (category × region) last ran.
create table if not exists public.chart_state (
  chart_key     text primary key,                 -- category id, or 'all' for the general chart
  region_code   text not null default 'FR',
  last_run_at   timestamptz,
  last_count    integer
);

-- ---------------------------------------------------------------------------
-- search_cache: a learner query's live YouTube answer, shared by everyone.
-- Holds the normalised query only — never a user id (search history stays on the device).
create table if not exists public.search_cache (
  cache_key     text not null,                     -- normalised, diacritics folded
  language      text not null default 'fr',
  query         text not null,                     -- normalised, accents kept (what was sent)
  video_ids     text[] not null default '{}',
  created_at    timestamptz not null default now(),
  expires_at    timestamptz not null,
  hit_count     integer not null default 0,
  primary key (cache_key, language)
);
create index if not exists search_cache_expiry_idx on public.search_cache (expires_at);

-- ---------------------------------------------------------------------------
-- search_usage: live searches per signed-in user per UTC day (no query text).
create table if not exists public.search_usage (
  user_id        uuid not null references auth.users (id) on delete cascade,
  day            date not null,
  live_searches  integer not null default 0,
  primary key (user_id, day)
);

-- ---------------------------------------------------------------------------
-- quota_ledger: what each provider's quota paid for, per day.
--   provider 'youtube': units; day = Pacific date (YouTube resets at midnight PT)
--   provider 'supadata': credits; day = UTC date
create table if not exists public.quota_ledger (
  day        date not null,
  provider   text not null check (provider in ('youtube', 'supadata')),
  kind       text not null,
  units      integer not null default 0 check (units >= 0),
  calls      integer not null default 0 check (calls >= 0),
  updated_at timestamptz not null default now(),
  primary key (day, provider, kind)
);

-- ---------------------------------------------------------------------------
-- ingest_runs: one row per scheduled run (ingest, enrich, refresh).
create table if not exists public.ingest_runs (
  id          bigint generated always as identity primary key,
  job         text not null check (job in ('ingest', 'enrich', 'refresh')),
  started_at  timestamptz not null default now(),
  finished_at timestamptz,
  status      text check (status in ('ok', 'partial', 'error')),
  stats       jsonb not null default '{}'::jsonb
);
create index if not exists ingest_runs_job_idx on public.ingest_runs (job, started_at desc);

-- ---------------------------------------------------------------------------
-- word_frequency: OPTIONAL licensed frequency list (e.g. Lexique 3, CC BY-SA)
-- loaded by the owner; when present, enrich uses it for the rarity feature.
create table if not exists public.word_frequency (
  language  text not null default 'fr',
  word      text not null,
  rank      integer not null check (rank > 0),
  primary key (language, word)
);

-- ---------------------------------------------------------------------------
-- Functions used by the Edge Functions (service role only; see 0003 grants).

-- Atomic ledger increment.
create or replace function public.record_quota_usage(
  p_day date, p_provider text, p_kind text, p_units integer, p_calls integer default 0
) returns void
language sql
set search_path = public
as $$
  insert into public.quota_ledger as q (day, provider, kind, units, calls)
  values (p_day, p_provider, p_kind, greatest(p_units, 0), greatest(p_calls, 0))
  on conflict (day, provider, kind) do update
    set units = q.units + excluded.units,
        calls = q.calls + excluded.calls,
        updated_at = now();
$$;

-- Atomically reserves YouTube units for one consumer kind: books them only when
-- both the kind's cap and the day's ceiling still allow it. Used by the search
-- function, which runs concurrently for many learners.
create or replace function public.try_reserve_youtube_units(
  p_day date, p_kind text, p_units integer, p_kind_cap integer, p_day_ceiling integer
) returns boolean
language plpgsql
set search_path = public
as $$
declare
  v_kind_used integer;
  v_day_used integer;
begin
  -- Serialise reservations for the day (cheap: one advisory lock per call).
  perform pg_advisory_xact_lock(hashtext('youtube-quota:' || p_day::text));
  select coalesce(sum(units), 0) into v_day_used
    from public.quota_ledger where day = p_day and provider = 'youtube';
  select coalesce(sum(units), 0) into v_kind_used
    from public.quota_ledger where day = p_day and provider = 'youtube' and kind = p_kind;
  if v_kind_used + p_units > p_kind_cap or v_day_used + p_units > p_day_ceiling then
    return false;
  end if;
  perform public.record_quota_usage(p_day, 'youtube', p_kind, p_units, 1);
  return true;
end;
$$;

-- Atomically counts one live search for a user, refusing past the cap.
create or replace function public.consume_search_allowance(
  p_user_id uuid, p_day date, p_cap integer
) returns boolean
language plpgsql
set search_path = public
as $$
declare
  v_count integer;
begin
  insert into public.search_usage as s (user_id, day, live_searches)
  values (p_user_id, p_day, 1)
  on conflict (user_id, day) do update
    set live_searches = s.live_searches + 1
    where s.live_searches < p_cap
  returning live_searches into v_count;
  return v_count is not null;
end;
$$;

-- Upserts admitted videos. New rows start as candidates; an existing row gets
-- fresh metadata (and a fresh YouTube-terms clock) but keeps its provenance and
-- everything enrich computed.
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
      source_ref text, metadata_refreshed_at timestamptz, requires_target_transcript boolean
    )
  ),
  upserted as (
    insert into public.videos as v (
      id, channel_id, channel_title, title, description, language, default_language,
      default_audio_language, audio_match, duration_seconds, is_short, kind, category_id, topic,
      topic_categories, thumbnail_url, published_at, view_count, is_embeddable, privacy_status,
      is_age_restricted, made_for_kids, source, source_ref, metadata_refreshed_at,
      requires_target_transcript
    )
    select
      id, channel_id, channel_title, title, description, coalesce(language, 'fr'), default_language,
      default_audio_language, audio_match, duration_seconds, is_short, kind, category_id, topic,
      coalesce(topic_categories, '{}'), thumbnail_url, published_at, view_count,
      coalesce(is_embeddable, true), privacy_status, coalesce(is_age_restricted, false), made_for_kids,
      source, source_ref, coalesce(metadata_refreshed_at, now()), coalesce(requires_target_transcript, false)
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
      metadata_refreshed_at = excluded.metadata_refreshed_at
    returning (xmax = 0) as inserted
  )
  select count(*) filter (where inserted)::integer from upserted;
$$;

-- Refresh: rewrites the metadata of videos YouTube still serves and restarts
-- their YouTube-terms clock. Enrichment is untouched.
create or replace function public.apply_video_refresh(p_rows jsonb)
returns integer
language sql
set search_path = public
as $$
  with input as (
    select * from jsonb_to_recordset(p_rows) as r(
      id text, channel_title text, title text, description text, thumbnail_url text, view_count bigint,
      is_embeddable boolean, privacy_status text, made_for_kids boolean, metadata_refreshed_at timestamptz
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
           metadata_refreshed_at = i.metadata_refreshed_at
      from input i
     where v.id = i.id
    returning 1
  )
  select count(*)::integer from updated;
$$;

-- The next videos for enrich: due candidates, curated channels first, then
-- French audio, then the most recent.
create or replace function public.enrich_queue(p_limit integer, p_include_shorts boolean)
returns setof public.videos
language sql
stable
set search_path = public
as $$
  select v.*
  from public.videos v
  left join public.channels c on c.id = v.channel_id
  where v.pool_status = 'candidate'
    and v.transcript_status in ('pending', 'retry')
    and (v.next_transcript_attempt_at is null or v.next_transcript_attempt_at <= now())
    and (p_include_shorts or v.kind = 'clip')
  order by (c.status = 'approved') desc nulls last,
           (v.audio_match = 'target') desc,
           (v.source = 'user_search') desc,
           v.published_at desc nulls last
  limit greatest(p_limit, 0);
$$;

-- Feed candidates: ready videos in the band window (or with no estimate), not
-- excluded, not muted. Ordered half by freshness and half at random, so the
-- TypeScript scorer sees both fresh and evergreen videos.
create or replace function public.feed_candidates(
  p_language text, p_kinds text[], p_band_lo smallint, p_band_hi smallint,
  p_exclude text[], p_muted_topics text[], p_limit integer
) returns table (
  id text, kind text, topic text, title text, channel_id text, channel_title text,
  duration_seconds integer, thumbnail_url text, published_at timestamptz, audio_match text,
  requires_target_transcript boolean, clip_start double precision, clip_end double precision,
  clip_method text, estimated_band text, band_rank smallint, difficulty_score real,
  words_per_second real
)
language sql
volatile -- random() sampling
set search_path = public
as $$
  with eligible as (
    select v.*
    from public.videos v
    where v.pool_status = 'ready'
      and v.language = p_language
      and v.kind = any (p_kinds)
      and (v.band_rank is null or v.band_rank between p_band_lo and p_band_hi)
      and not (v.id = any (coalesce(p_exclude, '{}')))
      and not (v.topic = any (coalesce(p_muted_topics, '{}')))
  ),
  fresh as (
    select * from eligible order by published_at desc nulls last limit greatest(p_limit / 2, 1)
  ),
  sampled as (
    select * from eligible e
    where e.id not in (select f.id from fresh f)
    order by random()
    limit greatest(p_limit - (select count(*) from fresh), 0)
  ),
  chosen as (select * from fresh union all select * from sampled)
  select c.id, c.kind, c.topic, c.title, c.channel_id, c.channel_title, c.duration_seconds,
         c.thumbnail_url, c.published_at, c.audio_match, c.requires_target_transcript,
         c.clip_start, c.clip_end, c.clip_method, c.estimated_band, c.band_rank,
         c.difficulty_score, c.words_per_second
  from chosen c;
$$;

-- Pool search: ready videos matching a learner's query (French stemming).
create or replace function public.search_pool(p_language text, p_query text, p_limit integer)
returns table (
  id text, kind text, topic text, title text, channel_id text, channel_title text,
  duration_seconds integer, thumbnail_url text, published_at timestamptz, audio_match text,
  requires_target_transcript boolean, clip_start double precision, clip_end double precision,
  clip_method text, estimated_band text, band_rank smallint, difficulty_score real,
  words_per_second real
)
language sql
stable
set search_path = public
as $$
  select v.id, v.kind, v.topic, v.title, v.channel_id, v.channel_title, v.duration_seconds,
         v.thumbnail_url, v.published_at, v.audio_match, v.requires_target_transcript,
         v.clip_start, v.clip_end, v.clip_method, v.estimated_band, v.band_rank,
         v.difficulty_score, v.words_per_second
  from public.videos v
  where v.pool_status = 'ready'
    and v.language = p_language
    and v.search_tsv @@ websearch_to_tsquery('french'::regconfig, p_query)
  order by ts_rank(v.search_tsv, websearch_to_tsquery('french'::regconfig, p_query)) desc,
           v.published_at desc nulls last
  limit greatest(least(p_limit, 50), 0);
$$;

-- A cache hit: count it (popular_learner_queries reads the count).
create or replace function public.touch_search_cache(p_cache_key text, p_language text)
returns void
language sql
set search_path = public
as $$
  update public.search_cache
     set hit_count = hit_count + 1
   where cache_key = p_cache_key and language = p_language;
$$;

-- Owner review: discovered channels with what the pool has seen from them.
create or replace view public.channel_review_queue
with (security_invoker = true) as
select c.id,
       c.title,
       c.custom_url,
       'https://www.youtube.com/channel/' || c.id as url,
       c.country,
       c.default_language,
       c.subscriber_count,
       c.video_count,
       c.discovered_via,
       c.created_at,
       count(v.id) as pool_videos,
       count(v.id) filter (where v.audio_match = 'target') as pool_videos_french_audio,
       mode() within group (order by v.estimated_band) as typical_band,
       array_agg(distinct v.topic) filter (where v.topic is not null) as pool_topics
from public.channels c
left join public.videos v on v.channel_id = c.id
where c.status = 'pending'
group by c.id
order by count(v.id) desc, c.subscriber_count desc nulls last;

-- Learner searches worth adding to the query bank (owner-reviewed; no user ids exist here).
create or replace view public.popular_learner_queries
with (security_invoker = true) as
select query, language, hit_count, created_at, cardinality(video_ids) as results
from public.search_cache
where hit_count >= 3
order by hit_count desc;

commit;

-- Verification (run manually after applying):
--   select count(*) from public.query_bank;                         -- 6 seeded queries
--   select public.consume_search_allowance('<a real auth.users id>', current_date, 2); -- true, true, then false
--   select public.record_quota_usage(current_date, 'youtube', 'chart', 1, 1);
--   select * from public.quota_ledger;                              -- one row, units 1
