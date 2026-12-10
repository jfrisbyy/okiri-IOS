-- 0071 — decision logging, server half (engine v3 backlog item 1; docs/engine-v3-design.md §6; owner decision D2
-- of 10 December 2026, docs/decisions/engine-v3-2026-12-10.md).
--
-- A learned ranker, a tuned weight and an honest A/B readout all need, for every card shown: what the engine
-- knew, what it chose among, how likely that choice was, and what happened. The device sends the decision
-- (`feed_decision`, events_v2.json) and the outcomes; this migration adds what only the server can keep.
--
--   1. events: an index on (event_name, properties ->> 'decisionId'), the join key of a decision and its outcomes.
--   2. feed_serve_log: what each v2 feed response contained (the `feed` function writes one row per response:
--      the hints as sent, planned and filled slots per source, the items in served order with source, score and
--      propensity, the config versions). No lemma ids, no search text. `user_id` only for a signed-in caller
--      (deleted with the account by delete_user_data's user_id sweep and by the foreign key); a guest's row holds
--      no identifier at all (its events carry the request id). Kept 180 days (`purge_feed_serve_log`).
--   3. item_feature_snapshot: Okiri-derived item features that must outlive the item's 30-day row (level, topics,
--      lexical band shares, a duration bucket, the content-derived prior). `snapshot_item_features` fills it from
--      the `enrich` job. No learner data.
--   4. feed_training_rows: one de-identified row per decision, joined with its outcomes, built nightly with a
--      lag (`build_feed_training_days`), kept 24 months (D2; `purge_feed_training_rows`).
--        • No user id, no install id, no session id, no request id, no event id, no exact time: a rotating
--          pseudonym, the UTC day and hour, and the order of sessions and cards within the pseudonym's day.
--        • Signed-in learner: the pseudonym changes every calendar month and comes from `feed_training_keys`
--          (user id → pseudonym, service role only). Deleting the account deletes the key (delete_user_data's
--          user_id sweep, or the foreign key on auth.users), and every training row of that key goes with it
--          (on delete cascade). delete_user_data itself is NOT redefined.
--        • Guest: the pseudonym is drawn inside the build and stored nowhere, so nothing links the row to an
--          install afterwards; it changes every day.
--        • The lag (3 days) means a learner who deletes their data in that time leaves no training row at all.
--        • Values are copied through an allow-list (`feed_training_map`, `feed_training_numbers`): numbers,
--          booleans and short tokens under known keys. No free text can reach a row, whatever an event held.
--        • Never Kids: Okiri Kids sends no events; an event whose platform or app version names a Kids build is
--          refused by the `events` function and skipped here as well.
--   5. Schedules (pg_cron, guarded as in 0008): the build nightly at 03:23 UTC, the purges daily at 05:13 UTC.
--
-- Numbers that mirror backend config (ENGINE_V3_CONFIG.logging in _shared/config.ts) are the SQL functions'
-- DEFAULT arguments: serve log 180 days, training rows 24 months, lag 3 days, 14 days per run, snapshot
-- version 1 (feed_serve_log_test checks them).
--
-- Additive: one index, four new tables and one state table, new functions, two cron jobs. Depends on 0002
-- (videos), 0004/0008 (events, measurement_num, measurement_bool) and 0009 (item_topics). It does not need 0072
-- (the snapshot reads `item_prior` only where that table exists) nor the undeployed Kids, school or HQ ranges.
--
-- Rollback: `select cron.unschedule('feed-training-build'); select cron.unschedule('feed-log-purge');` drop the
-- functions, the tables `feed_training_rows`, `feed_training_keys`, `feed_training_state`,
-- `item_feature_snapshot`, `feed_serve_log` and the index `events_decision_idx`.

begin;

-- ---------------------------------------------------------------------------
-- 1. The decision id as a join key.
create index if not exists events_decision_idx
  on public.events (event_name, (properties ->> 'decisionId'))
  where (properties ->> 'decisionId') is not null;

-- ---------------------------------------------------------------------------
-- 2. What each response contained.
create table if not exists public.feed_serve_log (
  request_id       uuid primary key,
  served_at        timestamptz not null default now(),
  -- Signed-in callers only. A guest's row has no identifier: its events carry the request id.
  user_id          uuid references auth.users (id) on delete cascade,
  language         text not null check (language ~ '^[a-z]{2,3}$'),
  level            text not null check (level in ('A1', 'A2', 'B1', 'B2', 'C1', 'C2')),
  first_open_stage smallint check (first_open_stage is null or first_open_stage between 0 and 9),
  -- Counts, and the topic node ids with their affinities as sent. Never lemma ids, never search text.
  hints            jsonb not null check (jsonb_typeof(hints) = 'object' and pg_column_size(hints) <= 8192),
  -- { planned: {source: slots}, filled: {source: items} }
  source_counts    jsonb not null check (jsonb_typeof(source_counts) = 'object'),
  -- [{ id, source, score, propensity }] in served order.
  items            jsonb not null check (jsonb_typeof(items) = 'array' and pg_column_size(items) <= 65536),
  config_version   integer not null,
  -- Versions on everything: { contract, priorVersion, priorN, lexiconVersion }.
  policy           jsonb not null default '{}'::jsonb check (jsonb_typeof(policy) = 'object'),
  arm              text check (arm is null or length(arm) <= 200)
);
create index if not exists feed_serve_log_served_brin on public.feed_serve_log using brin (served_at);
create index if not exists feed_serve_log_user_idx on public.feed_serve_log (user_id) where user_id is not null;
alter table public.feed_serve_log enable row level security;   -- no policy: service role only
revoke all on public.feed_serve_log from public, anon, authenticated;
grant select, insert, update, delete on public.feed_serve_log to service_role;

-- p_retention_days defaults to ENGINE_V3_CONFIG.logging.serveLogRetentionDays (180, the raw events' retention).
create or replace function public.purge_feed_serve_log(p_retention_days integer default 180)
returns bigint
language sql
set search_path = ''
as $$
  with d as (
    delete from public.feed_serve_log
     where served_at < now() - make_interval(days => greatest(p_retention_days, 1))
    returning 1
  )
  select count(*) from d;
$$;

-- ---------------------------------------------------------------------------
-- 3. Item features that outlive the item row.
create table if not exists public.item_feature_snapshot (
  item_id           text not null check (item_id ~ '^[a-z]{2,12}:[A-Za-z0-9:._-]{1,120}$'),
  feature_version   integer not null check (feature_version > 0),
  language          text not null check (language ~ '^[a-z]{2,3}$'),
  kind              text not null check (kind ~ '^[a-z_]{1,24}$'),
  level             text check (level is null or level in ('A1', 'A2', 'B1', 'B2', 'C1', 'C2')),
  level_is_estimate boolean,
  topics            jsonb,                 -- [{ node, w, source }]
  band_shares       real[] check (band_shares is null or cardinality(band_shares) = 8),
  duration_bucket   smallint check (duration_bucket is null or duration_bucket between 0 and 5),
  embed_model       text check (embed_model is null or length(embed_model) <= 64),
  quality_prior     real check (quality_prior is null or (quality_prior > 0 and quality_prior < 1)),
  created_at        timestamptz not null default now(),
  primary key (item_id, feature_version)
);
alter table public.item_feature_snapshot enable row level security;   -- no policy: service role only
revoke all on public.item_feature_snapshot from public, anon, authenticated;
grant select, insert, update, delete on public.item_feature_snapshot to service_role;

-- p = { language, version, limit, requirePrior }. Snapshots the ready pool videos of one language that have none
-- at this version yet; with `requirePrior` (and `item_prior` present) only those whose prior has been computed,
-- so a snapshot is not taken a few minutes too early. Band shares are the token shares of the item's lexical profile in bands 1…8 (null without a
-- profile). Duration buckets (seconds of the window the learner plays, else the video): ≤15, ≤30, ≤60, ≤120,
-- ≤300, longer → 0…5. The prior is read only where `item_prior` exists (0072). Returns the rows written.
create or replace function public.snapshot_item_features(p jsonb)
returns integer
language plpgsql
set search_path = ''
as $$
declare
  v_language text := p ->> 'language';
  v_version  integer := greatest(1, coalesce((p ->> 'version')::int, 1));
  v_limit    integer := least(2000, greatest(0, coalesce((p ->> 'limit')::int, 200)));
  v_has_prior boolean := to_regclass('public.item_prior') is not null;
  v_require  boolean := coalesce((p ->> 'requirePrior')::boolean, false);
  v_n        integer;
begin
  if v_language is null then
    raise exception 'snapshot_item_features: no language';
  end if;
  execute format($q$
    with due as (
      select v.id, v.kind, v.language, v.estimated_band, v.duration_seconds, v.clip_start, v.clip_end, v.lemma_bands, v.lemma_counts
      from public.videos v
      where v.language = $1 and v.pool_status = 'ready'
        and not exists (select 1 from public.item_feature_snapshot s where s.item_id = 'yt:' || v.id and s.feature_version = $2)
        %s
      order by v.id
      limit $3
    ),
    w as (
      insert into public.item_feature_snapshot
        (item_id, feature_version, language, kind, level, level_is_estimate, topics, band_shares, duration_bucket, embed_model, quality_prior)
      select 'yt:' || d.id, $2, d.language, d.kind, d.estimated_band, d.estimated_band is not null,
             (select jsonb_agg(jsonb_build_object('node', t.topic_id, 'w', t.weight, 'source', t.source) order by t.weight desc, t.topic_id)
                from public.item_topics t where t.item_id = d.id),
             case when d.lemma_bands is not null and d.lemma_counts is not null
                       and cardinality(d.lemma_bands) = cardinality(d.lemma_counts) and cardinality(d.lemma_bands) > 0
                  then (select array_agg(coalesce(x.share, 0)::real order by b.band)
                          from generate_series(1, 8) as b(band)
                          left join (select u.band, sum(u.n)::float8 / nullif(sum(sum(u.n)) over (), 0) as share
                                       from unnest(d.lemma_bands, d.lemma_counts) as u(band, n)
                                      where u.band between 1 and 8 and u.n > 0
                                      group by u.band) x on x.band = b.band)
             end,
             case when secs <= 15 then 0 when secs <= 30 then 1 when secs <= 60 then 2 when secs <= 120 then 3 when secs <= 300 then 4 else 5 end,
             null,
             %s
      from due d
      cross join lateral (select case when d.clip_start is not null and d.clip_end is not null and d.clip_end > d.clip_start
                                      then d.clip_end - d.clip_start else d.duration_seconds end as secs) s
      on conflict (item_id, feature_version) do nothing
      returning 1
    )
    select count(*)::int from w
  $q$,
    case when v_has_prior and v_require then 'and exists (select 1 from public.item_prior ip where ip.item_id = ''yt:'' || v.id)' else '' end,
    case when v_has_prior then '(select ip.prior_complete from public.item_prior ip where ip.item_id = ''yt:'' || d.id)' else 'null::real' end)
  into v_n using v_language, v_version, v_limit;
  return v_n;
end;
$$;

-- ---------------------------------------------------------------------------
-- 4. De-identified training rows.

-- Signed-in learners only: the pseudonym of one learner for one rotation period (a calendar month).
create table if not exists public.feed_training_keys (
  pseudonym  uuid primary key default gen_random_uuid(),
  user_id    uuid not null references auth.users (id) on delete cascade,
  period     date not null,
  created_at timestamptz not null default now(),
  unique (user_id, period)
);
alter table public.feed_training_keys enable row level security;   -- no policy: service role only
revoke all on public.feed_training_keys from public, anon, authenticated;
grant select, insert, update, delete on public.feed_training_keys to service_role;

create table if not exists public.feed_training_rows (
  id                bigint generated always as identity primary key,
  day               date not null,                       -- UTC day of the decision
  pseudonym         uuid not null,                       -- rotating; resolves to nobody outside feed_training_keys
  -- The signed-in learner's key (null for a guest): the row is deleted when the key is.
  key               uuid references public.feed_training_keys (pseudonym) on delete cascade,
  language          text not null,
  session_seq       integer not null,                    -- the session's order within the pseudonym's day
  card_seq          integer not null,                    -- the card's order within the pseudonym's day
  hour_utc          smallint not null check (hour_utc between 0 and 23),
  item_id           text not null,
  kind              text not null,
  slot_type         text not null,
  position          integer,
  propensity        real not null check (propensity > 0 and propensity <= 1),
  candidates        integer,
  -- The decision through the allow-list: policy, item, topics, band shares, value, terms, pred, taste,
  -- comprehension, learner, alternatives, reason.
  decision          jsonb not null check (jsonb_typeof(decision) = 'object'),
  -- Outcomes (null where no such event arrived).
  exited            boolean not null default false,
  dwell_ms          integer,
  watched_ms        integer,
  completion        real,
  fast_skip         boolean,
  max_progress      real,
  loops             integer,
  pauses            integer,
  deliberate_replay boolean,
  background_ms     integer,
  liked             boolean not null default false,
  saved             boolean not null default false,
  shared            boolean not null default false,
  opened_full       boolean not null default false,
  not_interested    boolean not null default false,
  word_taps         integer not null default 0,
  difficulty        text check (difficulty is null or difficulty in ('too_hard', 'too_easy', 'easier', 'fine')),
  subtitle_toggles  integer not null default 0,
  built_at          timestamptz not null default now()
);
create index if not exists feed_training_rows_day_idx on public.feed_training_rows (day);
create index if not exists feed_training_rows_key_idx on public.feed_training_rows (key) where key is not null;
alter table public.feed_training_rows enable row level security;   -- no policy: service role only
revoke all on public.feed_training_rows from public, anon, authenticated;
grant select, insert, update, delete on public.feed_training_rows to service_role;

-- Days already built (a day is built once, after the lag).
create table if not exists public.feed_training_state (
  day      date primary key,
  built_at timestamptz not null default now(),
  row_count integer not null default 0
);
alter table public.feed_training_state enable row level security;   -- no policy: service role only
revoke all on public.feed_training_state from public, anon, authenticated;
grant select, insert, update, delete on public.feed_training_state to service_role;

-- The allow-list. A map keeps only the named keys whose value is a number, a boolean or a short token.
create or replace function public.feed_training_map(p jsonb, p_keys text[])
returns jsonb
language sql immutable parallel safe
set search_path = ''
as $$
  select case when jsonb_typeof(p) = 'object' then
    (select jsonb_object_agg(e.key, e.value)
       from jsonb_each(p) e
      where e.key = any (p_keys)
        and (jsonb_typeof(e.value) in ('number', 'boolean')
             or (jsonb_typeof(e.value) = 'string' and (e.value #>> '{}') ~ '^[A-Za-z0-9][A-Za-z0-9:._-]{0,63}$')))
  end
$$;

-- A list keeps its numbers (at most p_max); anything else in it drops the whole list.
create or replace function public.feed_training_numbers(p jsonb, p_max integer)
returns jsonb
language sql immutable parallel safe
set search_path = ''
as $$
  select case when jsonb_typeof(p) = 'array' and jsonb_array_length(p) between 1 and p_max
                   and not exists (select 1 from jsonb_array_elements(p) x where jsonb_typeof(x) <> 'number')
              then p end
$$;

-- A list of item ids (at most p_max), each a plain id.
create or replace function public.feed_training_ids(p jsonb, p_max integer)
returns jsonb
language sql immutable parallel safe
set search_path = ''
as $$
  select case when jsonb_typeof(p) = 'array' and jsonb_array_length(p) between 1 and p_max
                   and not exists (select 1 from jsonb_array_elements(p) x
                                    where jsonb_typeof(x) <> 'string' or (x #>> '{}') !~ '^[A-Za-z0-9:._-]{1,128}$')
              then p end
$$;

-- Builds one UTC day's rows from the raw events (decision ⋈ exit ⋈ actions ⋈ taps on decisionId). Rebuilding a
-- day replaces it. p_kids_marker: events whose platform or app version contains it are never read.
create or replace function public.build_feed_training_rows(p_day date, p_kids_marker text default 'kids')
returns integer
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_period date := date_trunc('month', p_day)::date;
  v_from   timestamptz := (p_day::timestamp at time zone 'UTC');
  v_to     timestamptz := ((p_day + 1)::timestamp at time zone 'UTC');
  v_marker text := nullif(lower(coalesce(p_kids_marker, '')), '');
  v_n      integer;
begin
  if p_day is null then
    raise exception 'build_feed_training_rows: no day';
  end if;
  delete from public.feed_training_rows where day = p_day;

  -- Keys for the day's signed-in learners.
  insert into public.feed_training_keys (user_id, period)
  select distinct e.user_id, v_period
    from public.events e
   where e.event_name = 'feed_decision' and e.client_ts >= v_from and e.client_ts < v_to and e.user_id is not null
     and (v_marker is null or (position(v_marker in lower(coalesce(e.platform, ''))) = 0 and position(v_marker in lower(coalesce(e.app_version, ''))) = 0))
  on conflict (user_id, period) do nothing;

  with d as (   -- the day's decisions, one per decision id (the first copy)
    select distinct on (e.properties ->> 'decisionId')
           e.properties ->> 'decisionId' as decision_id, e.user_id, e.install_id, e.session_id, e.client_ts, e.id, e.properties as p
      from public.events e
     where e.event_name = 'feed_decision' and e.client_ts >= v_from and e.client_ts < v_to
       and (e.properties ->> 'decisionId') ~ '^[0-9a-fA-F-]{36}$'
       and (e.properties ->> 'itemId') ~ '^[A-Za-z0-9:._-]{1,128}$'
       and (e.properties ->> 'targetLanguage') ~ '^[a-z]{2,3}$'
       and public.measurement_num(e.properties -> 'propensity') > 0 and public.measurement_num(e.properties -> 'propensity') <= 1
       and (v_marker is null or (position(v_marker in lower(coalesce(e.platform, ''))) = 0 and position(v_marker in lower(coalesce(e.app_version, ''))) = 0))
     order by e.properties ->> 'decisionId', e.id
  ),
  guest as (    -- a guest's pseudonym lives only inside this statement
    select g.install_id, gen_random_uuid() as pseudonym
      from (select distinct install_id from d where user_id is null) g
  ),
  s0 as (
    select d.*, coalesce(k.pseudonym, g.pseudonym) as pseudonym, k.pseudonym as key
      from d
      left join public.feed_training_keys k on k.user_id = d.user_id and k.period = v_period
      left join guest g on d.user_id is null and g.install_id = d.install_id
  ),
  s as (
    select s0.*, min(s0.client_ts) over (partition by s0.pseudonym, s0.session_id) as session_start
      from s0
  ),
  o as (        -- outcomes of those decisions (the same day or the next: a card seen before midnight, left after)
    select e.properties ->> 'decisionId' as decision_id,
           bool_or(e.event_name = 'feed_card_exit') as exited,
           max(public.measurement_num(e.properties -> 'dwellMs')) filter (where e.event_name = 'feed_card_exit') as dwell_ms,
           max(public.measurement_num(e.properties -> 'watchedMs')) filter (where e.event_name = 'feed_card_exit') as watched_ms,
           max(public.measurement_num(e.properties -> 'completion')) filter (where e.event_name = 'feed_card_exit') as completion,
           bool_or(public.measurement_bool(e.properties -> 'fastSkip')) filter (where e.event_name = 'feed_card_exit') as fast_skip,
           max(public.measurement_num(e.properties -> 'maxProgress')) filter (where e.event_name = 'feed_card_exit') as max_progress,
           max(public.measurement_num(e.properties -> 'loops')) filter (where e.event_name = 'feed_card_exit') as loops,
           max(public.measurement_num(e.properties -> 'pauses')) filter (where e.event_name = 'feed_card_exit') as pauses,
           bool_or(public.measurement_bool(e.properties -> 'deliberateReplay')) filter (where e.event_name = 'feed_card_exit') as deliberate_replay,
           max(public.measurement_num(e.properties -> 'backgroundMs')) filter (where e.event_name = 'feed_card_exit') as background_ms,
           coalesce(sum(case e.properties ->> 'action' when 'like' then 1 when 'unlike' then -1 else 0 end) filter (where e.event_name = 'feed_card_action'), 0) > 0 as liked,
           coalesce(sum(case e.properties ->> 'action' when 'save' then 1 when 'unsave' then -1 else 0 end) filter (where e.event_name = 'feed_card_action'), 0) > 0 as saved,
           coalesce(bool_or(e.properties ->> 'action' = 'share') filter (where e.event_name = 'feed_card_action'), false) as shared,
           coalesce(bool_or(e.properties ->> 'action' = 'open_full') filter (where e.event_name = 'feed_card_action'), false) as opened_full,
           coalesce(bool_or(e.properties ->> 'action' = 'not_interested') filter (where e.event_name = 'feed_card_action'), false) as not_interested,
           count(*) filter (where e.event_name = 'word_tap') as word_taps,
           (array_agg(e.properties ->> 'answer' order by e.client_ts desc) filter (where e.event_name = 'feed_difficulty'))[1] as difficulty,
           count(*) filter (where e.event_name = 'subtitle_toggle') as subtitle_toggles
      from public.events e
     where e.event_name in ('feed_card_exit', 'feed_card_action', 'word_tap', 'feed_difficulty', 'subtitle_toggle')
       and e.client_ts >= v_from and e.client_ts < v_to + interval '1 day'
       and (e.properties ->> 'decisionId') in (select decision_id from d)
     group by e.properties ->> 'decisionId'
  ),
  w as (
    insert into public.feed_training_rows
      (day, pseudonym, key, language, session_seq, card_seq, hour_utc, item_id, kind, slot_type, position, propensity, candidates,
       decision, exited, dwell_ms, watched_ms, completion, fast_skip, max_progress, loops, pauses, deliberate_replay, background_ms,
       liked, saved, shared, opened_full, not_interested, word_taps, difficulty, subtitle_toggles)
    select p_day, s.pseudonym, s.key, s.p ->> 'targetLanguage',
           dense_rank() over (partition by s.pseudonym order by s.session_start, s.session_id)::int,
           row_number() over (partition by s.pseudonym order by s.client_ts, s.id)::int,
           extract(hour from s.client_ts at time zone 'UTC')::smallint,
           s.p ->> 'itemId',
           case when (s.p ->> 'kind') ~ '^[A-Za-z][A-Za-z0-9_]{0,31}$' then s.p ->> 'kind' else 'unknown' end,
           case when (s.p ->> 'slotType') in ('content', 'explore', 'follow', 'learning', 'script') then s.p ->> 'slotType' else 'unknown' end,
           public.measurement_num(s.p -> 'position')::int,
           public.measurement_num(s.p -> 'propensity')::real,
           public.measurement_num(s.p -> 'candidates')::int,
           jsonb_strip_nulls(jsonb_build_object(
             'policy', public.feed_training_map(s.p -> 'policy', array['build', 'rankerConfigVersion', 'arm', 'embedModel', 'taggerVersion', 'lexiconVersion', 'priorVersion']),
             'item', public.feed_training_map(s.p -> 'item', array['kind', 'level', 'levelIsEstimate', 'windowSec', 'ageDays', 'creatorKey', 'source', 'sourceScore', 'sourcePropensity', 'hasLex', 'tokens', 'difficultyScore', 'wps']),
             'topicNodes', public.feed_training_numbers(s.p -> 'topicNodes', 3),
             'topicWeights', public.feed_training_numbers(s.p -> 'topicWeights', 3),
             'bandShares', public.feed_training_numbers(s.p -> 'bandShares', 8),
             'value', to_jsonb(public.measurement_num(s.p -> 'value')),
             'terms', public.feed_training_map(s.p -> 'terms', array['engagement', 'taste', 'learning', 'freshness', 'load', 'exploration']),
             'pred', public.feed_training_map(s.p -> 'pred', array['complete', 'like', 'save', 'share', 'fastSkip', 'notInterested', 'hard']),
             'taste', public.feed_training_map(s.p -> 'taste', array['combined', 'longTerm', 'session', 'creator', 'format', 'evidence', 'nearBlocked']),
             'comprehension', public.feed_training_map(s.p -> 'comprehension', array['coverage', 'fit', 'class', 'zone', 'unknownTypes', 'newWords']),
             'learner', public.feed_training_map(s.p -> 'learner', array['band', 'tolerance', 'flowSuccess', 'loadBudget', 'easing', 'daysSinceInstall', 'tasteImpressions']),
             'alternativesSampled', to_jsonb(public.measurement_bool(s.p -> 'alternativesSampled')),
             'altItemIds', public.feed_training_ids(s.p -> 'altItemIds', 5),
             'altValues', public.feed_training_numbers(s.p -> 'altValues', 5),
             'altPropensities', public.feed_training_numbers(s.p -> 'altPropensities', 5),
             'sessionCardIndex', to_jsonb(public.measurement_num(s.p -> 'sessionCardIndex')),
             'reason', case when (s.p ->> 'reason') ~ '^[A-Za-z][A-Za-z0-9_]{0,31}$' then s.p -> 'reason' end
           )),
           coalesce(o.exited, false), o.dwell_ms::int, o.watched_ms::int, o.completion::real, o.fast_skip, o.max_progress::real,
           o.loops::int, o.pauses::int, o.deliberate_replay, o.background_ms::int,
           coalesce(o.liked, false), coalesce(o.saved, false), coalesce(o.shared, false), coalesce(o.opened_full, false),
           coalesce(o.not_interested, false), coalesce(o.word_taps, 0)::int,
           case when o.difficulty in ('too_hard', 'too_easy', 'easier', 'fine') then o.difficulty end,
           coalesce(o.subtitle_toggles, 0)::int
      from s
      left join o on o.decision_id = s.decision_id
    returning 1
  )
  select count(*)::int into v_n from w;

  insert into public.feed_training_state (day, built_at, row_count) values (p_day, now(), v_n)
  on conflict (day) do update set built_at = excluded.built_at, row_count = excluded.row_count;
  return v_n;
end;
$$;

-- The nightly job: every day not built yet between (today − lag − max days) and (today − lag).
-- Defaults: ENGINE_V3_CONFIG.logging.trainingLagDays (3) and trainingMaxDaysPerRun (14).
create or replace function public.build_feed_training_days(p_lag_days integer default 3, p_max_days integer default 14)
returns integer
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_last date := (now() at time zone 'UTC')::date - greatest(p_lag_days, 1);
  v_day  date;
  v_n    integer := 0;
begin
  for v_day in
    select g::date from generate_series(v_last - (greatest(p_max_days, 1) - 1), v_last, interval '1 day') g
     where not exists (select 1 from public.feed_training_state st where st.day = g::date)
     order by 1
  loop
    v_n := v_n + public.build_feed_training_rows(v_day);
  end loop;
  return v_n;
end;
$$;

-- p_retention_months defaults to ENGINE_V3_CONFIG.logging.trainingRetentionMonths (24; owner decision D2).
-- Rows first, then the keys and state rows no row can need any more.
create or replace function public.purge_feed_training_rows(p_retention_months integer default 24)
returns bigint
language plpgsql
set search_path = ''
as $$
declare
  v_before date := ((now() at time zone 'UTC')::date - make_interval(months => greatest(p_retention_months, 1)))::date;
  v_n bigint;
begin
  delete from public.feed_training_rows where day < v_before;
  get diagnostics v_n = row_count;
  delete from public.feed_training_keys where period < (date_trunc('month', v_before) - interval '1 month')::date;
  delete from public.feed_training_state where day < v_before;
  return v_n;
end;
$$;

-- ---------------------------------------------------------------------------
-- Grants: service role only.
revoke execute on function public.purge_feed_serve_log(integer) from public, anon, authenticated;
revoke execute on function public.snapshot_item_features(jsonb) from public, anon, authenticated;
revoke execute on function public.feed_training_map(jsonb, text[]) from public, anon, authenticated;
revoke execute on function public.feed_training_numbers(jsonb, integer) from public, anon, authenticated;
revoke execute on function public.feed_training_ids(jsonb, integer) from public, anon, authenticated;
revoke execute on function public.build_feed_training_rows(date, text) from public, anon, authenticated;
revoke execute on function public.build_feed_training_days(integer, integer) from public, anon, authenticated;
revoke execute on function public.purge_feed_training_rows(integer) from public, anon, authenticated;
grant execute on function public.purge_feed_serve_log(integer) to service_role;
grant execute on function public.snapshot_item_features(jsonb) to service_role;
grant execute on function public.feed_training_map(jsonb, text[]) to service_role;
grant execute on function public.feed_training_numbers(jsonb, integer) to service_role;
grant execute on function public.feed_training_ids(jsonb, integer) to service_role;
grant execute on function public.build_feed_training_rows(date, text) to service_role;
grant execute on function public.build_feed_training_days(integer, integer) to service_role;
grant execute on function public.purge_feed_training_rows(integer) to service_role;

-- ---------------------------------------------------------------------------
-- 5. Schedules (pg_cron), guarded as in 0008.
do $$
begin
  if not exists (select 1 from pg_available_extensions where name = 'pg_cron') then
    raise notice '0071: pg_cron is not available here; the training build and the log purges were not scheduled';
    return;
  end if;
  create extension if not exists pg_cron;
  perform cron.unschedule(jobname) from cron.job where jobname in ('feed-training-build', 'feed-log-purge');
  -- Nightly at 03:23 UTC, before the purges.
  perform cron.schedule('feed-training-build', '23 3 * * *', 'select public.build_feed_training_days();');
  -- Daily at 05:13 UTC, after the raw events' purge (04:53).
  perform cron.schedule('feed-log-purge', '13 5 * * *',
    'select public.purge_feed_serve_log(); select public.purge_feed_training_rows();');
end
$$;

commit;
