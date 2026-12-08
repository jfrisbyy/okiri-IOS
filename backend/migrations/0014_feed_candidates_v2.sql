-- 0014_feed_candidates_v2.sql
--
-- FOR REVIEW ONLY — not applied by any automation. Apply after 0013, before 0015,
-- and only once the Edge Functions that use it (feed v2, news_ingest from search,
-- level_versions, rewrite, originals) are ready to deploy.
--
-- FE-7 (docs/feed-engine-build-plan.md §2.2, FE-7; pass-3 notes, 8 December 2026):
--
--  1. Multi-source candidate generation v2. `feed_candidates_v2(p jsonb)` nominates
--     pool videos from one CTE per source (follows, starter, interest, adjacent,
--     trending, fresh, explore, search, vocab), each ranked WITHIN its source and
--     cut to the rows the caller asks for (quota × over-fetch). The shared
--     eligibility rules are `feed_v2_eligible(p)`. The server never re-scores
--     across sources (D2); `_shared/feed_v2_select.ts` fills the quotas.
--     `news_candidates_v2(p jsonb)` nominates stories for the news buckets
--     (country, interests, intl; the learner's outlets first) with their shared
--     level version when one exists.
--  2. videos.starter_band, learner_friendly, variety; `user_feed_profile`.
--  3. News and discover from Perplexity search (owner decision): no outlet
--     catalogue, no extraction gating. `news_outlets` goes; an outlet is the
--     domain a search result cites (`news_sources`), and `originals.outlet_id`
--     holds that domain. `originals.topic_ids` carries FE-4 tree nodes.
--  4. Free and guest learners get SHARED LEVEL VERSIONS: one cached version per
--     original per (target language, level), `original_level_versions`, queued by
--     feed requests and written by the `level_versions` job. Per-learner rewrites
--     are for paid accounts only (`user_entitlements`, written by the purchase
--     flow, never by the app). The anonymous rewrite allowance goes.
--  5. `judge_verdicts`: every faithfulness verdict, kept as training data and to
--     decide when to switch to sampled audits (`judge_pass_rate`).
--  6. `news_demand`: anonymous per-day counters of the countries, outlets and
--     domains feed requests ask news for (no user id), read by the search planner.
--
-- Access: candidates, level versions, demand, sources and verdicts are service
-- role only (the Edge Functions). `user_feed_profile` and `user_entitlements`
-- give a signed-in learner their own row to read (and, for the profile, write).
--
-- Rollback (nothing depends on it outside FE-7): drop the functions and tables
-- created here; drop the three videos columns and originals.topic_ids; re-create
-- news_outlets from 0011 if wanted.

begin;

-- ---------------------------------------------------------------------------
-- 1. videos: the starter set, learner-friendly flag and the language variety.
alter table public.videos
  add column if not exists starter_band     text check (starter_band in ('A1', 'A2', 'B1', 'B2', 'C1', 'C2')),
  add column if not exists learner_friendly boolean not null default false,
  add column if not exists variety          text check (variety is null or variety ~ '^[a-z0-9][a-z0-9-]{0,40}$');

create index if not exists videos_starter_idx on public.videos (language, starter_band) where starter_band is not null and pool_status = 'ready';
create index if not exists videos_fresh_v2_idx on public.videos (language, published_at desc) where pool_status = 'ready';
create index if not exists item_topics_item_idx on public.item_topics (item_id);
create index if not exists item_stats_hourly_band_idx on public.item_stats_hourly (language, level_band, hour desc);

-- ---------------------------------------------------------------------------
-- 2. user_feed_profile (§2.12): the device's taste working copy, mirrored for
-- cross-device continuity. Own row only; "Reset what it learned" deletes it.
create table if not exists public.user_feed_profile (
  user_id    uuid not null references auth.users (id) on delete cascade,
  language   text not null references public.languages (code),
  profile    jsonb not null check (jsonb_typeof(profile) = 'object' and pg_column_size(profile) <= 65536),
  version    integer not null default 1,
  updated_at timestamptz not null default now(),
  primary key (user_id, language)
);
alter table public.user_feed_profile enable row level security;
drop policy if exists user_feed_profile_own_read on public.user_feed_profile;
create policy user_feed_profile_own_read on public.user_feed_profile for select to authenticated using (user_id = auth.uid());
drop policy if exists user_feed_profile_own_delete on public.user_feed_profile;
create policy user_feed_profile_own_delete on public.user_feed_profile for delete to authenticated using (user_id = auth.uid());
revoke all on public.user_feed_profile from anon, authenticated;
grant select, delete on public.user_feed_profile to authenticated;

-- The device writes its own row through this (keyed by the caller, never a passed id).
create or replace function public.upsert_user_feed_profile(p_language text, p_profile jsonb, p_version integer)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  if auth.uid() is null then
    raise exception 'upsert_user_feed_profile: sign in first';
  end if;
  insert into public.user_feed_profile as f (user_id, language, profile, version, updated_at)
  values (auth.uid(), p_language, p_profile, coalesce(p_version, 1), now())
  on conflict (user_id, language) do update
    set profile = excluded.profile, version = excluded.version, updated_at = now()
    where f.version <= excluded.version;
end;
$$;
revoke execute on function public.upsert_user_feed_profile(text, jsonb, integer) from public, anon;
grant execute on function public.upsert_user_feed_profile(text, jsonb, integer) to authenticated;

-- ---------------------------------------------------------------------------
-- 3. Eligibility (§2.2), shared by every pool source. `p` is the request plan
-- built by feed_v2_select.ts `planRequest` (CandidateParams).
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
    and (p ->> 'userId' is null or not exists (
      select 1 from public.user_seen s
      where s.user_id = (p ->> 'userId')::uuid
        and s.language = v.language
        and s.item_id = 'yt:' || v.id
        and (s.completed or s.last_seen > now() - make_interval(days => coalesce((p ->> 'seenDays')::int, 30)))
    ));
$$;

-- A seeded, reproducible pseudo-random number in [0, 1) per (id, seed).
create or replace function public.feed_v2_hash01(p_id text, p_seed bigint)
returns double precision
language sql
immutable
set search_path = public
as $$
  select ('x' || substr(md5(p_id || ':' || p_seed::text), 1, 8))::bit(32)::bigint / 4294967296.0;
$$;

-- ---------------------------------------------------------------------------
-- 4. feed_candidates_v2: one CTE per source, each ranked within itself and cut
-- to `p.limits[source]` rows. A row may appear under several sources; the
-- caller keeps the first source in quota order that has room for it.
create or replace function public.feed_candidates_v2(p jsonb)
returns table (
  source text, source_score double precision,
  id text, kind text, topic text, title text, channel_id text, channel_title text,
  duration_seconds integer, thumbnail_url text, published_at timestamptz, audio_match text,
  requires_target_transcript boolean, clip_start double precision, clip_end double precision,
  estimated_band text, difficulty_score real, words_per_second real,
  lemma_ids integer[], lemma_counts smallint[], lemma_bands smallint[], form_map jsonb,
  syllables_per_second real, lex_stats jsonb, starter_band text, learner_friendly boolean,
  topics jsonb, item_counts jsonb, channel_counts jsonb
)
language sql
stable
set search_path = public
as $$
  with
  prm as (
    select
      p ->> 'band'                                                   as band,
      coalesce((p ->> 'k')::float8, 20)                              as k,
      coalesce((p ->> 'halfLifeHours')::float8, 168)                 as half_life,
      coalesce((p ->> 'undatedFreshness')::float8, 0.25)             as undated,
      coalesce((p ->> 'seed')::bigint, 0)                            as seed,
      coalesce((p ->> 'trialImpressions')::int, 50)                  as trial,
      coalesce((p ->> 'freshHours')::int, 72)                        as fresh_hours,
      coalesce((p ->> 'trendingHours')::int, 48)                     as trending_hours,
      coalesce((p ->> 'starter')::boolean, false)                    as starter,
      array(select jsonb_array_elements_text(coalesce(p -> 'followChannels', '[]'::jsonb)))        as follow_channels,
      array(select (jsonb_array_elements_text(coalesce(p -> 'followTopics', '[]'::jsonb)))::int)  as follow_topics,
      array(select (jsonb_array_elements_text(coalesce(p -> 'adjacent', '[]'::jsonb)))::int)      as adjacent,
      array(select (jsonb_array_elements_text(coalesce(p -> 'explore', '[]'::jsonb)))::int)       as explore,
      array(select (jsonb_array_elements_text(coalesce(p -> 'search', '[]'::jsonb)))::int)        as search,
      array(select (jsonb_array_elements_text(coalesce(p -> 'learningLemmaIds', '[]'::jsonb)))::int) as lemmas
  ),
  lim as (
    select
      coalesce((p -> 'limits' ->> 'follows')::int, 0)  as follows,
      coalesce((p -> 'limits' ->> 'starter')::int, 0)  as starter,
      coalesce((p -> 'limits' ->> 'interest')::int, 0) as interest,
      coalesce((p -> 'limits' ->> 'adjacent')::int, 0) as adjacent,
      coalesce((p -> 'limits' ->> 'trending')::int, 0) as trending,
      coalesce((p -> 'limits' ->> 'fresh')::int, 0)    as fresh,
      coalesce((p -> 'limits' ->> 'explore')::int, 0)  as explore,
      coalesce((p -> 'limits' ->> 'search')::int, 0)   as search,
      coalesce((p -> 'limits' ->> 'vocab')::int, 0)    as vocab
  ),
  interest_nodes as (
    select (e ->> 'id')::int as topic_id, (e ->> 'a')::float8 as a
    from jsonb_array_elements(coalesce(p -> 'interest', '[]'::jsonb)) e
  ),
  el as materialized (
    select * from public.feed_v2_eligible(p)
  ),
  sc as materialized (
    select e.id, e.kind, e.channel_id, e.published_at, e.starter_band, e.lemma_ids,
           coalesce(st.impressions, 0) as n_imp,
           (coalesce(st.completions, 0) + prm.k * coalesce((p -> 'priorComplete' ->> e.kind)::float8, 0.35))
             / (coalesce(st.impressions, 0) + prm.k)                                  as completion,
           case when e.published_at is null then prm.undated
                else greatest(prm.undated * 0.5,
                              exp(-ln(2) * extract(epoch from (now() - e.published_at)) / 3600.0 / prm.half_life)) end as fresh
    from el e
    cross join prm
    left join public.item_stats st
      on st.item_id = 'yt:' || e.id and st.language = e.language and st.level_band = prm.band
  ),
  tagged as materialized (
    select it.item_id, it.topic_id, it.weight from public.item_topics it where it.item_id in (select sc.id from sc)
  ),
  followed as (
    select distinct t.item_id from tagged t cross join prm where t.topic_id = any (prm.follow_topics)
  ),
  item_topic_json as (
    select t.item_id, jsonb_agg(jsonb_build_object('id', t.topic_id, 'w', t.weight) order by t.weight desc) as topics
    from tagged t group by t.item_id
  ),
  s_follows as (
    select 'follows'::text as source, sc.id, sc.fresh as score
    from sc cross join prm
    where sc.channel_id = any (prm.follow_channels)
       or sc.id in (select f.item_id from followed f)
    order by sc.published_at desc nulls last, sc.completion desc, sc.id
    limit (select follows from lim)
  ),
  s_starter as (
    select 'starter'::text, sc.id, sc.completion
    from sc, prm
    where prm.starter and sc.starter_band = prm.band
    order by sc.completion desc, public.feed_v2_hash01(sc.id, prm.seed)
    limit (select starter from lim)
  ),
  s_interest as (
    select 'interest'::text, sc.id, max(t.weight * i.a) * sc.completion * (0.5 + 0.5 * sc.fresh) as score
    from sc
    join tagged t on t.item_id = sc.id
    join interest_nodes i on i.topic_id = t.topic_id
    group by sc.id, sc.completion, sc.fresh
    order by score desc, sc.id
    limit (select interest from lim)
  ),
  s_adjacent as (
    select 'adjacent'::text, sc.id, max(t.weight) * sc.completion as score
    from sc
    join tagged t on t.item_id = sc.id
    cross join prm
    where t.topic_id = any (prm.adjacent)
    group by sc.id, sc.completion
    order by score desc, sc.id
    limit (select adjacent from lim)
  ),
  window_stats as (
    select h.item_id,
           sum(h.impressions) as n, sum(h.completions) as c, sum(h.shares) as sh, sum(h.saves) as sv
    from public.item_stats_hourly h, prm
    where h.language = p ->> 'language'
      and h.level_band = prm.band
      and h.hour >= now() - make_interval(hours => prm.trending_hours)
    group by h.item_id
  ),
  s_trending as (
    select 'trending'::text, sc.id,
           (w.c + prm.k * coalesce((p -> 'priorComplete' ->> sc.kind)::float8, 0.35)) / (w.n + prm.k)
           + 2.0 * (w.sh + prm.k * 0.01) / (w.n + prm.k)
           + 1.5 * (w.sv + prm.k * 0.02) / (w.n + prm.k) as score
    from sc
    cross join prm
    join window_stats w on w.item_id = 'yt:' || sc.id
    where w.n > 0
    order by score desc, sc.id
    limit (select trending from lim)
  ),
  s_fresh as (
    select 'fresh'::text, sc.id, sc.fresh
    from sc
    cross join prm
    join public.channels c on c.id = sc.channel_id and c.status = 'approved'
    where sc.published_at > now() - make_interval(hours => prm.fresh_hours)
    order by sc.published_at desc, sc.id
    limit (select fresh from lim)
  ),
  explore_items as (
    select distinct sc.id, sc.n_imp, sc.completion
    from sc
    join tagged t on t.item_id = sc.id
    cross join prm
    where t.topic_id = any (prm.explore)
  ),
  explore_median as (
    select coalesce(percentile_cont(0.5) within group (order by completion), 0) as m from explore_items
  ),
  s_explore as (
    select 'explore'::text, x.id,
           case when x.n_imp < prm.trial then public.feed_v2_hash01(x.id, prm.seed) else x.completion end as score
    from explore_items x, prm, explore_median em
    where x.n_imp < prm.trial or x.completion >= em.m
    order by (x.n_imp < prm.trial) desc, score desc, x.id
    limit (select explore from lim)
  ),
  s_search as (
    select 'search'::text, sc.id, max(t.weight) * sc.completion as score
    from sc
    join tagged t on t.item_id = sc.id
    cross join prm
    where t.topic_id = any (prm.search)
    group by sc.id, sc.completion
    order by score desc, sc.id
    limit (select search from lim)
  ),
  s_vocab as (
    select 'vocab'::text, sc.id,
           (select count(*) from unnest(sc.lemma_ids) x where x = any (prm.lemmas))::float8 as score
    from sc, prm
    where cardinality(prm.lemmas) > 0 and sc.lemma_ids && prm.lemmas
    order by score desc, sc.completion desc, sc.id
    limit (select vocab from lim)
  ),
  nominated as (
    select * from s_follows
    union all select * from s_starter
    union all select * from s_interest
    union all select * from s_adjacent
    union all select * from s_trending
    union all select * from s_fresh
    union all select * from s_explore
    union all select * from s_search
    union all select * from s_vocab
  )
  select n.source, n.score,
         v.id, v.kind, v.topic, v.title, v.channel_id, v.channel_title, v.duration_seconds, v.thumbnail_url,
         v.published_at, v.audio_match, v.requires_target_transcript, v.clip_start, v.clip_end,
         v.estimated_band, v.difficulty_score, v.words_per_second,
         v.lemma_ids, v.lemma_counts, v.lemma_bands, v.form_map, v.syllables_per_second, v.lex_stats,
         v.starter_band, v.learner_friendly,
         coalesce(tj.topics, '[]'::jsonb),
         (select jsonb_build_object('impressions', st.impressions, 'completions', st.completions, 'fastSkips', st.fast_skips,
                                    'likes', st.likes, 'saves', st.saves, 'shares', st.shares, 'notInterested', st.not_interested)
            from public.item_stats st
            where st.item_id = 'yt:' || v.id and st.language = v.language and st.level_band = p ->> 'band'),
         (select jsonb_build_object('impressions', cs.impressions, 'completions', cs.completions, 'fastSkips', cs.fast_skips,
                                    'likes', cs.likes, 'saves', cs.saves, 'shares', cs.shares, 'notInterested', cs.not_interested)
            from public.channel_stats cs
            where cs.channel_id = v.channel_id and cs.language = v.language and cs.level_band = p ->> 'band')
  from nominated n
  join el v on v.id = n.id
  left join item_topic_json tj on tj.item_id = v.id;
$$;

-- ---------------------------------------------------------------------------
-- 5. News from search: outlets are the domains search results cite.
alter table public.originals drop constraint if exists originals_outlet_id_fkey;
drop function if exists public.news_outlets_due(integer, integer);
drop table if exists public.news_outlets;

alter table public.originals add column if not exists topic_ids integer[] not null default '{}';
create index if not exists originals_topic_ids_idx on public.originals using gin (topic_ids);
alter table public.originals drop constraint if exists originals_outlet_id_check;
alter table public.originals add constraint originals_outlet_id_check
  check (outlet_id is null or outlet_id ~ '^[a-z0-9][a-z0-9.-]{0,98}[a-z0-9]$');

-- The outlets Okiri has seen cited (what learners follow). Never a curated list.
create table if not exists public.news_sources (
  id         text primary key check (id ~ '^[a-z0-9][a-z0-9.-]{0,98}[a-z0-9]$'),   -- the domain, "cnn.com"
  name       text not null check (length(name) between 1 and 80),                 -- as results name it, "CNN"
  stories    integer not null default 0,
  first_seen timestamptz not null default now(),
  last_seen  timestamptz not null default now()
);
create index if not exists news_sources_name_idx on public.news_sources (lower(name));

create or replace function public.record_news_source(p_id text, p_name text)
returns void
language sql
set search_path = public
as $$
  insert into public.news_sources as s (id, name, stories, first_seen, last_seen)
  values (p_id, p_name, 1, now(), now())
  on conflict (id) do update set stories = s.stories + 1, last_seen = now(),
    name = case when s.name = s.id then excluded.name else s.name end;
$$;

-- Anonymous demand: what feed requests ask news for, counted per day. No user id.
create table if not exists public.news_demand (
  day      date not null,
  language text not null,
  kind     text not null check (kind in ('country', 'outlet', 'topic')),
  ref      text not null check (length(ref) between 1 and 100),
  hits     integer not null default 0,
  primary key (day, language, kind, ref)
);

create or replace function public.record_news_demand(p_language text, p_country text, p_outlets text[], p_topics integer[])
returns void
language sql
set search_path = public
as $$
  insert into public.news_demand as d (day, language, kind, ref, hits)
  select current_date, p_language, x.kind, x.ref, 1
  from (
    select 'country'::text as kind, p_country as ref where p_country ~ '^[A-Z]{2}$'
    union select 'outlet', o from unnest(coalesce(p_outlets, '{}')) o where o ~ '^[a-z0-9][a-z0-9.-]{0,98}[a-z0-9]$'
    union select 'topic', t::text from unnest(coalesce(p_topics, '{}')) t where t > 0
  ) x
  on conflict (day, language, kind, ref) do update set hits = d.hits + 1;
$$;

create or replace function public.news_demand_top(p_since_days integer, p_kind text, p_limit integer)
returns table (ref text, hits bigint)
language sql
stable
set search_path = public
as $$
  select d.ref, sum(d.hits)::bigint
  from public.news_demand d
  where d.kind = p_kind and d.day >= current_date - p_since_days
  group by d.ref
  order by 2 desc, 1
  limit p_limit;
$$;

-- ---------------------------------------------------------------------------
-- 6. Shared level versions: one per original per (target language, level).
create table if not exists public.original_level_versions (
  original_id     uuid not null references public.originals (id) on delete cascade,
  language        text not null check (language ~ '^[a-z]{2,3}$'),
  level           text not null check (level in ('A1', 'A2', 'B1', 'B2', 'C1', 'C2')),
  status          text not null default 'queued' check (status in ('queued', 'ready', 'failed')),
  headline        text check (headline is null or length(headline) <= 300),
  paragraphs      jsonb check (paragraphs is null or (jsonb_typeof(paragraphs) = 'array' and pg_column_size(paragraphs) <= 32768)),
  lex             jsonb check (lex is null or pg_column_size(lex) <= 65536),   -- the wire lex (ids, counts, bands, forms); never ranks
  lexicon_version smallint,
  model           text,
  prompt_version  smallint,
  judged          boolean,
  checks          jsonb,
  requested       integer not null default 1,
  attempts        smallint not null default 0,
  last_error      text,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  primary key (original_id, language, level),
  check (status <> 'ready' or (headline is not null and paragraphs is not null))
);
create index if not exists original_level_versions_queue_idx
  on public.original_level_versions (requested desc, created_at) where status = 'queued';

-- Queues the missing versions a request wanted (or counts one more request for a queued one).
create or replace function public.queue_level_versions(p_language text, p_level text, p_original_ids uuid[])
returns integer
language plpgsql
set search_path = public
as $$
declare
  v_count integer;
begin
  insert into public.original_level_versions as l (original_id, language, level)
  select o.id, p_language, p_level
  from public.originals o
  where o.id = any (coalesce(p_original_ids, '{}'))
  on conflict (original_id, language, level) do update
    set requested = l.requested + 1, updated_at = now()
    where l.status = 'queued';
  get diagnostics v_count = row_count;
  return v_count;
end;
$$;

create or replace function public.level_version_queue(p_limit integer, p_max_attempts integer)
returns table (original_id uuid, language text, level text)
language sql
stable
set search_path = public
as $$
  select l.original_id, l.language, l.level
  from public.original_level_versions l
  join public.originals o on o.id = l.original_id
  where l.status = 'queued' and l.attempts < p_max_attempts and (o.expires_at is null or o.expires_at > now())
  order by l.requested desc, l.created_at
  limit p_limit;
$$;

-- News candidates for one request: three buckets, learner outlets first, freshest first.
create or replace function public.news_candidates_v2(p jsonb)
returns table (
  bucket text, source_score double precision, original_id text, source_language text, source_headline text,
  published_at timestamptz, countries text[], topic_ids integer[], outlet_id text, outlet_name text, url text,
  images jsonb, version_headline text, version_paragraphs jsonb, version_lex jsonb
)
language sql
stable
set search_path = public
as $$
  with
  prm as (
    select
      p ->> 'language' as language,
      p ->> 'level'    as level,
      p ->> 'countryCode' as country,
      array(select jsonb_array_elements_text(coalesce(p -> 'outlets', '[]'::jsonb)))                    as outlets,
      array(select (jsonb_array_elements_text(coalesce(p -> 'interestTopics', '[]'::jsonb)))::int)      as interest,
      array(select (jsonb_array_elements_text(coalesce(p -> 'blockedTopics', '[]'::jsonb)))::int)       as blocked_topics,
      array(select jsonb_array_elements_text(coalesce(p -> 'blockedOutlets', '[]'::jsonb)))             as blocked_outlets,
      array(select jsonb_array_elements_text(coalesce(p -> 'exclude', '[]'::jsonb)))                    as exclude
  ),
  base as materialized (
    select o.id::text as original_id, o.language as source_language, o.headline as source_headline, o.published_at,
           o.countries, o.topic_ids, o.outlet_id, o.provenance ->> 'outletName' as outlet_name, o.provenance ->> 'url' as url,
           o.images, v.headline as version_headline, v.paragraphs as version_paragraphs, v.lex as version_lex,
           (o.outlet_id = any (prm.outlets)) as learner_outlet,
           case when o.published_at is null then 0.25
                else exp(-ln(2) * extract(epoch from (now() - o.published_at)) / 3600.0 / 36.0) end as fresh
    from public.originals o
    cross join prm
    left join public.original_level_versions v
      on v.original_id = o.id and v.language = prm.language and v.level = prm.level and v.status = 'ready'
    where o.kind = 'news'
      and (o.expires_at is null or o.expires_at > now())
      and not (o.id::text = any (prm.exclude))
      and not (coalesce(o.outlet_id, '') = any (prm.blocked_outlets))
      and not (o.topic_ids && prm.blocked_topics)
      and (p ->> 'userId' is null or not exists (
        select 1 from public.user_seen s
        where s.user_id = (p ->> 'userId')::uuid
          and s.language = prm.language
          and s.item_id = 'news:' || o.id::text || ':' || prm.language || ':' || prm.level
          and (s.completed or s.last_seen > now() - make_interval(days => coalesce((p ->> 'seenDays')::int, 30)))
      ))
  ),
  b_country as (
    select 'country'::text as bucket, b.*
    from base b, prm
    where prm.country is not null and b.countries @> array[prm.country]
    order by b.learner_outlet desc, (b.version_headline is not null) desc, b.fresh desc, b.original_id
    limit coalesce((p -> 'limits' ->> 'country')::int, 0)
  ),
  b_interests as (
    select 'interests'::text, b.*
    from base b, prm
    where b.topic_ids && prm.interest
    order by b.learner_outlet desc, (b.version_headline is not null) desc, b.fresh desc, b.original_id
    limit coalesce((p -> 'limits' ->> 'interests')::int, 0)
  ),
  b_intl as (
    select 'intl'::text, b.*
    from base b
    where cardinality(b.countries) <> 1
    order by b.learner_outlet desc, (b.version_headline is not null) desc, b.fresh desc, b.original_id
    limit coalesce((p -> 'limits' ->> 'intl')::int, 0)
  ),
  picked as (
    select * from b_country union all select * from b_interests union all select * from b_intl
  )
  select x.bucket, x.fresh + case when x.learner_outlet then 1 else 0 end, x.original_id, x.source_language, x.source_headline,
         x.published_at, x.countries, x.topic_ids, x.outlet_id, x.outlet_name, x.url, x.images,
         x.version_headline, x.version_paragraphs, x.version_lex
  from picked x;
$$;

-- ---------------------------------------------------------------------------
-- 7. Entitlements: written by the purchase flow (service role), never by the app.
create table if not exists public.user_entitlements (
  user_id    uuid primary key references auth.users (id) on delete cascade,
  tier       text not null check (tier in ('free', 'paid')),
  source     text not null default 'store' check (source in ('store', 'owner', 'promo')),
  expires_at timestamptz,
  updated_at timestamptz not null default now()
);
alter table public.user_entitlements enable row level security;
drop policy if exists user_entitlements_own_read on public.user_entitlements;
create policy user_entitlements_own_read on public.user_entitlements for select to authenticated using (user_id = auth.uid());
revoke all on public.user_entitlements from anon, authenticated;
grant select on public.user_entitlements to authenticated;

-- The tier the server believes, for a user (null user: guest).
create or replace function public.entitlement_tier(p_user_id uuid)
returns text
language sql
stable
set search_path = public
as $$
  select case
    when p_user_id is null then 'guest'
    else coalesce((select e.tier from public.user_entitlements e
                   where e.user_id = p_user_id and (e.expires_at is null or e.expires_at > now())), 'free')
  end;
$$;

-- No more anonymous rewrites: the per-learner allowance is for signed-in (paid) learners only.
delete from public.rewrite_usage where subject !~ '^u:';
alter table public.rewrite_usage drop constraint if exists rewrite_usage_subject_check;
alter table public.rewrite_usage add constraint rewrite_usage_subject_check check (subject ~ '^u:[0-9a-f-]{36}$');

-- ---------------------------------------------------------------------------
-- 8. Faithfulness verdicts: training data for the rewriter and a smaller judge,
-- and the pass rate that decides the switch to sampled audits. No user id: a
-- personal rewrite is recorded with its tailoring hash only.
create table if not exists public.judge_verdicts (
  id              bigint generated always as identity primary key,
  created_at      timestamptz not null default now(),
  task            text not null check (task in ('level_version', 'personal_rewrite', 'discover_piece')),
  original_id     uuid,                                            -- no FK: verdicts outlive 7-day news
  target_language text check (target_language is null or target_language ~ '^[a-z]{2,3}$'),
  level           text check (level is null or level in ('A1', 'A2', 'B1', 'B2', 'C1', 'C2')),
  source_language text,
  writer_model    text,
  judge_model     text,
  prompt_version  smallint,
  supported       boolean not null,
  issues          jsonb not null default '[]'::jsonb check (jsonb_typeof(issues) = 'array' and pg_column_size(issues) <= 16384),
  sampled         boolean not null default false,                  -- true once judging is a sampled audit
  source_text     text check (source_text is null or length(source_text) <= 12000),
  candidate_text  text check (candidate_text is null or length(candidate_text) <= 12000),
  tailoring_hash  text check (tailoring_hash is null or tailoring_hash ~ '^[0-9a-f]{64}$')
);
create index if not exists judge_verdicts_time_idx on public.judge_verdicts (created_at desc);

create or replace view public.judge_pass_rate as
  select date_trunc('day', created_at)::date as day, task, target_language,
         count(*) as verdicts, avg(case when supported then 1.0 else 0.0 end) as pass_rate
  from public.judge_verdicts
  group by 1, 2, 3;

-- ---------------------------------------------------------------------------
-- 9. The run log learns the level-version job.
alter table public.ingest_runs drop constraint if exists ingest_runs_job_check;
alter table public.ingest_runs add constraint ingest_runs_job_check
  check (job in ('ingest', 'enrich', 'refresh', 'news_ingest', 'discover_agent', 'level_versions'));

-- ---------------------------------------------------------------------------
-- 10. RLS and grants: service role only for everything else.
alter table public.news_sources            enable row level security;
alter table public.news_demand             enable row level security;
alter table public.original_level_versions enable row level security;
alter table public.judge_verdicts          enable row level security;
revoke all on public.news_sources, public.news_demand, public.original_level_versions, public.judge_verdicts
  from anon, authenticated;
revoke all on public.judge_pass_rate from anon, authenticated;

revoke execute on function public.feed_v2_eligible(jsonb) from public, anon, authenticated;
revoke execute on function public.feed_v2_hash01(text, bigint) from public, anon, authenticated;
revoke execute on function public.feed_candidates_v2(jsonb) from public, anon, authenticated;
revoke execute on function public.news_candidates_v2(jsonb) from public, anon, authenticated;
revoke execute on function public.record_news_source(text, text) from public, anon, authenticated;
revoke execute on function public.record_news_demand(text, text, text[], integer[]) from public, anon, authenticated;
revoke execute on function public.news_demand_top(integer, text, integer) from public, anon, authenticated;
revoke execute on function public.queue_level_versions(text, text, uuid[]) from public, anon, authenticated;
revoke execute on function public.level_version_queue(integer, integer) from public, anon, authenticated;
revoke execute on function public.entitlement_tier(uuid) from public, anon, authenticated;

grant execute on function public.feed_v2_eligible(jsonb) to service_role;
grant execute on function public.feed_v2_hash01(text, bigint) to service_role;
grant execute on function public.feed_candidates_v2(jsonb) to service_role;
grant execute on function public.news_candidates_v2(jsonb) to service_role;
grant execute on function public.record_news_source(text, text) to service_role;
grant execute on function public.record_news_demand(text, text, text[], integer[]) to service_role;
grant execute on function public.news_demand_top(integer, text, integer) to service_role;
grant execute on function public.queue_level_versions(text, text, uuid[]) to service_role;
grant execute on function public.level_version_queue(integer, integer) to service_role;
grant execute on function public.entitlement_tier(uuid) to service_role;

commit;
