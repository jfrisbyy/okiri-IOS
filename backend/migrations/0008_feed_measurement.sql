-- 0008_feed_measurement.sql
--
-- FOR REVIEW ONLY — not applied by any automation. Apply manually after review,
-- after 0002–0007 (it needs 0004's `events`, and 0007's `languages` table and
-- `events.target_language` column). FE-3 (events v2, item stats and dashboard),
-- build plan §3 FE-3 and §4.
--
-- Why: the device now sends v2 events (FE-2): every one names its target
-- language, carries a client `eventId` and, on impressions, the request,
-- source, propensity, value terms and coverage the ranker used. This file turns
-- that stream into what the engine and the owner read:
--   1. `events.event_id` — the client's idempotency key. The `events` function
--      inserts ON CONFLICT (event_id) DO NOTHING, so a batch the app retries
--      after a lost answer is stored once. v1 events have none (NULLs never
--      conflict).
--   2. `user_seen` (user, language, item) — "seen" moves to the server (build
--      plan D8): written by the `events` function, for signed-in learners only,
--      from the impressions and exits the database actually inserted
--      (`record_user_seen`). Own-row RLS: a learner may read and delete their
--      own rows ("Reset what it learned"), never write them.
--   3. `item_stats`, `item_stats_hourly`, `channel_stats` — engagement counts per
--      (item or channel, target language, LEARNER band), across learners only,
--      never per user. Rolled up incrementally from `events` by
--      `rollup_item_stats()` (hourly, pg_cron). The feed's `priors` and the
--      trending source read them through `_shared/smoothing.ts` (FE-7).
--   4. The dashboard views of §4.2 (security_invoker, service only, like 0004's),
--      each split by target language and learner band (`learnerBand`, a common
--      optional property every v2 event may carry), and by arm or app version
--      where the plan asks. 0004's four views are untouched.
--   5. Retention: `purge_events()` deletes raw events older than the retention
--      (owner decision 12, 180 days pending) once they are rolled up;
--      `purge_feed_measurement()` trims hourly stats and stale, uncompleted
--      `user_seen` rows.
--   6. Schedules (pg_cron, guarded: skipped with a notice where the extension is
--      not available): the rollup hourly at :17, the purges daily at 04:53 UTC.
--
-- Numbers that mirror backend config (CONFIG.stats in _shared/config.ts) are the
-- SQL functions' DEFAULT arguments, named there: completion threshold 0.8, raw
-- event retention 180 days, hourly stats 14 days, user_seen (uncompleted) 30 days.
--
-- Days are UTC days of the CLIENT timestamp, as in 0004. Every value read from
-- `properties` goes through `measurement_num` / `measurement_bool`, because the
-- REST insert path (0004's RLS) can store events the function never validated:
-- a mistyped value must become NULL, never abort the rollup or a view.
--
-- Verified on a local Postgres 17 over 0002–0004 and 0007 (auth stubs), applied
-- twice, with the fixture events and a synthetic dataset:
-- backend/tools/pg-check/run_measurement_check.sh.
--
-- Rollback: drop the views, the functions, the tables `user_seen`, `item_stats`,
-- `item_stats_hourly`, `channel_stats`, `stats_rollup_state`, the index
-- `events_event_id_key` and the column `events.event_id`, and unschedule the
-- two cron jobs.

begin;

-- ---------------------------------------------------------------------------
-- 0. Typed reads of jsonb properties (NULL when the type is wrong).
create or replace function public.measurement_num(p jsonb)
returns double precision
language sql immutable parallel safe
set search_path = ''
as $$ select case when jsonb_typeof(p) = 'number' then (p #>> '{}')::double precision end $$;

create or replace function public.measurement_bool(p jsonb)
returns boolean
language sql immutable parallel safe
set search_path = ''
as $$ select case when jsonb_typeof(p) = 'boolean' then (p #>> '{}')::boolean end $$;

-- A CEFR band, or 'unknown' for anything else (the learner's band on an event).
create or replace function public.measurement_band(p text)
returns text
language sql immutable parallel safe
set search_path = ''
as $$ select case when p in ('A1', 'A2', 'B1', 'B2', 'C1', 'C2') then p else 'unknown' end $$;

-- ---------------------------------------------------------------------------
-- 1. events: the idempotency key.
alter table public.events add column if not exists event_id uuid;
-- Not partial: ON CONFLICT (event_id) needs a plain unique index; NULLs (v1) never conflict.
create unique index if not exists events_event_id_key on public.events (event_id);

-- ---------------------------------------------------------------------------
-- 2. user_seen
create table if not exists public.user_seen (
  user_id    uuid not null references auth.users (id) on delete cascade,
  language   text not null references public.languages (code),
  item_id    text not null check (item_id ~ '^[A-Za-z0-9:._-]{1,128}$'),
  first_seen timestamptz not null,
  last_seen  timestamptz not null,
  times      integer not null default 0 check (times >= 0),
  completed  boolean not null default false,
  primary key (user_id, language, item_id)
);
-- The candidate query's "not seen in 30 days" path (FE-7) and the purge.
create index if not exists user_seen_recent_idx on public.user_seen (user_id, language, last_seen desc);

alter table public.user_seen enable row level security;
revoke all on public.user_seen from anon, authenticated;
grant select, delete on public.user_seen to authenticated;

drop policy if exists "Learners read their own seen items" on public.user_seen;
create policy "Learners read their own seen items"
  on public.user_seen for select to authenticated
  using (user_id = (select auth.uid()));

drop policy if exists "Learners clear their own seen items" on public.user_seen;
create policy "Learners clear their own seen items"
  on public.user_seen for delete to authenticated
  using (user_id = (select auth.uid()));

-- Applies one batch's updates (user_seen.ts `SeenUpdate[]`): adds the views, widens
-- the first/last-seen window, latches `completed`. Rows for a language the server
-- does not know, or with a malformed item id, are skipped (never an error).
create or replace function public.record_user_seen(p_user_id uuid, p_items jsonb)
returns integer
language plpgsql
set search_path = ''
as $$
declare
  v_count integer;
begin
  if p_user_id is null or jsonb_typeof(p_items) is distinct from 'array' then
    return 0;
  end if;
  with x as (
    select r.language, r.item_id,
           sum(greatest(coalesce(r.views, 0), 0))::integer as views,
           bool_or(coalesce(r.completed, false))           as completed,
           min(coalesce(r.first_seen, r.last_seen))        as first_seen,
           max(coalesce(r.last_seen, r.first_seen))        as last_seen
    from jsonb_to_recordset(p_items)
           as r(language text, item_id text, views integer, completed boolean,
                first_seen timestamptz, last_seen timestamptz)
    where r.language is not null
      and r.item_id ~ '^[A-Za-z0-9:._-]{1,128}$'
      and coalesce(r.first_seen, r.last_seen) is not null
      and exists (select 1 from public.languages l where l.code = r.language)
    group by r.language, r.item_id
  )
  insert into public.user_seen as s (user_id, language, item_id, first_seen, last_seen, times, completed)
  select p_user_id, x.language, x.item_id, x.first_seen, x.last_seen, x.views, x.completed
  from x
  on conflict (user_id, language, item_id) do update
    set first_seen = least(s.first_seen, excluded.first_seen),
        last_seen  = greatest(s.last_seen, excluded.last_seen),
        times      = s.times + excluded.times,
        completed  = s.completed or excluded.completed;
  get diagnostics v_count = row_count;
  return v_count;
end;
$$;

-- ---------------------------------------------------------------------------
-- 3. Item and channel stats (service role only: aggregates feed the server).
create table if not exists public.item_stats (
  item_id        text not null,
  language       text not null references public.languages (code),
  level_band     text not null check (level_band in ('A1', 'A2', 'B1', 'B2', 'C1', 'C2', 'unknown')),
  kind           text,                                  -- as the impressions reported it (short, clip, news, …)
  impressions    bigint not null default 0,
  exits          bigint not null default 0,
  completions    bigint not null default 0,              -- exits at or above the completion threshold
  fast_skips     bigint not null default 0,
  likes          bigint not null default 0,
  saves          bigint not null default 0,
  shares         bigint not null default 0,
  not_interested bigint not null default 0,
  word_taps      bigint not null default 0,
  completion_sum double precision not null default 0,   -- sum of exit completion (mean = completion_sum / exits)
  updated_at     timestamptz not null default now(),
  primary key (item_id, language, level_band)
);

-- The same counts per UTC hour: the trending source's window (CONFIG.stats.trendingWindowHours).
create table if not exists public.item_stats_hourly (
  item_id        text not null,
  language       text not null references public.languages (code),
  level_band     text not null check (level_band in ('A1', 'A2', 'B1', 'B2', 'C1', 'C2', 'unknown')),
  hour           timestamptz not null,
  kind           text,
  impressions    bigint not null default 0,
  exits          bigint not null default 0,
  completions    bigint not null default 0,
  fast_skips     bigint not null default 0,
  likes          bigint not null default 0,
  saves          bigint not null default 0,
  shares         bigint not null default 0,
  not_interested bigint not null default 0,
  word_taps      bigint not null default 0,
  completion_sum double precision not null default 0,
  primary key (item_id, language, level_band, hour)
);
create index if not exists item_stats_hourly_window_idx on public.item_stats_hourly (language, level_band, hour desc);

-- Per channel (pool videos: item `yt:<id>` → videos.channel_id): the prior an item is smoothed toward.
create table if not exists public.channel_stats (
  channel_id     text not null,
  language       text not null references public.languages (code),
  level_band     text not null check (level_band in ('A1', 'A2', 'B1', 'B2', 'C1', 'C2', 'unknown')),
  impressions    bigint not null default 0,
  exits          bigint not null default 0,
  completions    bigint not null default 0,
  fast_skips     bigint not null default 0,
  likes          bigint not null default 0,
  saves          bigint not null default 0,
  shares         bigint not null default 0,
  not_interested bigint not null default 0,
  word_taps      bigint not null default 0,
  completion_sum double precision not null default 0,
  updated_at     timestamptz not null default now(),
  primary key (channel_id, language, level_band)
);

-- How far the rollup has read `events` (by id).
create table if not exists public.stats_rollup_state (
  name            text primary key,
  last_event_id   bigint not null default 0,
  last_run_at     timestamptz,
  last_run_events bigint
);

alter table public.item_stats         enable row level security;
alter table public.item_stats_hourly  enable row level security;
alter table public.channel_stats      enable row level security;
alter table public.stats_rollup_state enable row level security;
revoke all on public.item_stats, public.item_stats_hourly, public.channel_stats, public.stats_rollup_state
  from anon, authenticated;

-- Adds every event after the watermark to the three stats tables, in ONE statement,
-- and moves the watermark. Events are read once they have settled
-- (`p_settle_minutes` after receipt), so a batch still committing when the rollup
-- runs is picked up by the next run rather than skipped past. At most
-- `p_max_events` per run; the next run continues. Counted: impressions
-- (feed_card_view), exits, completions (exit completion ≥ p_completion_threshold,
-- CONFIG.stats.completionThreshold), fast skips, like/save/share/not-interested
-- actions, word taps. Only v2 events count (a target language the server knows,
-- a well-formed item id); the learner's band is `properties.learnerBand`, else 'unknown'.
-- Returns the number of events read.
create or replace function public.rollup_item_stats(
  p_completion_threshold double precision default 0.8,
  p_settle_minutes integer default 2,
  p_max_events integer default 500000
)
returns bigint
language plpgsql
set search_path = ''
as $$
declare
  v_from  bigint;
  v_to    bigint;
  v_count bigint;
begin
  -- One rollup at a time (cron overlap, a manual run).
  perform pg_advisory_xact_lock(hashtext('public.rollup_item_stats'));
  insert into public.stats_rollup_state (name) values ('item_stats') on conflict (name) do nothing;
  select last_event_id into v_from from public.stats_rollup_state where name = 'item_stats' for update;

  select max(s.id) into v_to
  from (
    select e.id from public.events e
    where e.id > v_from and e.received_at < now() - make_interval(mins => greatest(p_settle_minutes, 0))
    order by e.id
    limit greatest(p_max_events, 1)
  ) s;

  if v_to is null then
    update public.stats_rollup_state set last_run_at = now(), last_run_events = 0 where name = 'item_stats';
    return 0;
  end if;

  with ev as (
    select e.event_name,
           e.target_language                                as language,
           public.measurement_band(e.properties ->> 'learnerBand') as level_band,
           e.properties ->> 'itemId'                        as item_id,
           date_trunc('hour', e.client_ts)                  as hour,
           case when e.event_name = 'feed_card_view' then e.properties ->> 'kind' end as kind,
           case when e.event_name = 'feed_card_action' then e.properties ->> 'action' end as action,
           case when e.event_name = 'feed_card_exit'
                then least(1, greatest(0, public.measurement_num(e.properties -> 'completion'))) end as completion,
           case when e.event_name = 'feed_card_exit'
                then coalesce(public.measurement_bool(e.properties -> 'fastSkip'), false) end as fast_skip
    from public.events e
    where e.id > v_from and e.id <= v_to
      and e.event_name in ('feed_card_view', 'feed_card_exit', 'feed_card_action', 'word_tap')
      and e.properties ->> 'itemId' ~ '^[A-Za-z0-9:._-]{1,128}$'
      and exists (select 1 from public.languages l where l.code = e.target_language)
  ),
  deltas as (
    select item_id, language, level_band, hour,
           max(kind)                                                         as kind,
           count(*) filter (where event_name = 'feed_card_view')             as impressions,
           count(*) filter (where event_name = 'feed_card_exit')             as exits,
           count(*) filter (where completion >= p_completion_threshold)      as completions,
           count(*) filter (where fast_skip)                                 as fast_skips,
           count(*) filter (where action = 'like')                           as likes,
           count(*) filter (where action = 'save')                           as saves,
           count(*) filter (where action = 'share')                          as shares,
           count(*) filter (where action = 'not_interested')                 as not_interested,
           count(*) filter (where event_name = 'word_tap')                   as word_taps,
           coalesce(sum(completion), 0)                                      as completion_sum
    from ev
    group by item_id, language, level_band, hour
  ),
  hourly as (
    insert into public.item_stats_hourly as h
      (item_id, language, level_band, hour, kind, impressions, exits, completions, fast_skips,
       likes, saves, shares, not_interested, word_taps, completion_sum)
    select item_id, language, level_band, hour, kind, impressions, exits, completions, fast_skips,
           likes, saves, shares, not_interested, word_taps, completion_sum
    from deltas
    on conflict (item_id, language, level_band, hour) do update
      set kind           = coalesce(excluded.kind, h.kind),
          impressions    = h.impressions + excluded.impressions,
          exits          = h.exits + excluded.exits,
          completions    = h.completions + excluded.completions,
          fast_skips     = h.fast_skips + excluded.fast_skips,
          likes          = h.likes + excluded.likes,
          saves          = h.saves + excluded.saves,
          shares         = h.shares + excluded.shares,
          not_interested = h.not_interested + excluded.not_interested,
          word_taps      = h.word_taps + excluded.word_taps,
          completion_sum = h.completion_sum + excluded.completion_sum
    returning 1
  ),
  per_item as (
    select item_id, language, level_band, max(kind) as kind,
           sum(impressions) as impressions, sum(exits) as exits, sum(completions) as completions,
           sum(fast_skips) as fast_skips, sum(likes) as likes, sum(saves) as saves, sum(shares) as shares,
           sum(not_interested) as not_interested, sum(word_taps) as word_taps, sum(completion_sum) as completion_sum
    from deltas
    group by item_id, language, level_band
  ),
  items as (
    insert into public.item_stats as i
      (item_id, language, level_band, kind, impressions, exits, completions, fast_skips,
       likes, saves, shares, not_interested, word_taps, completion_sum, updated_at)
    select item_id, language, level_band, kind, impressions, exits, completions, fast_skips,
           likes, saves, shares, not_interested, word_taps, completion_sum, now()
    from per_item
    on conflict (item_id, language, level_band) do update
      set kind           = coalesce(excluded.kind, i.kind),
          impressions    = i.impressions + excluded.impressions,
          exits          = i.exits + excluded.exits,
          completions    = i.completions + excluded.completions,
          fast_skips     = i.fast_skips + excluded.fast_skips,
          likes          = i.likes + excluded.likes,
          saves          = i.saves + excluded.saves,
          shares         = i.shares + excluded.shares,
          not_interested = i.not_interested + excluded.not_interested,
          word_taps      = i.word_taps + excluded.word_taps,
          completion_sum = i.completion_sum + excluded.completion_sum,
          updated_at     = now()
    returning 1
  ),
  per_channel as (
    select v.channel_id, p.language, p.level_band,
           sum(p.impressions) as impressions, sum(p.exits) as exits, sum(p.completions) as completions,
           sum(p.fast_skips) as fast_skips, sum(p.likes) as likes, sum(p.saves) as saves, sum(p.shares) as shares,
           sum(p.not_interested) as not_interested, sum(p.word_taps) as word_taps,
           sum(p.completion_sum) as completion_sum
    from per_item p
    join public.videos v on p.item_id like 'yt:%' and v.id = substr(p.item_id, 4)
    where v.channel_id is not null
    group by v.channel_id, p.language, p.level_band
  ),
  channels as (
    insert into public.channel_stats as c
      (channel_id, language, level_band, impressions, exits, completions, fast_skips,
       likes, saves, shares, not_interested, word_taps, completion_sum, updated_at)
    select channel_id, language, level_band, impressions, exits, completions, fast_skips,
           likes, saves, shares, not_interested, word_taps, completion_sum, now()
    from per_channel
    on conflict (channel_id, language, level_band) do update
      set impressions    = c.impressions + excluded.impressions,
          exits          = c.exits + excluded.exits,
          completions    = c.completions + excluded.completions,
          fast_skips     = c.fast_skips + excluded.fast_skips,
          likes          = c.likes + excluded.likes,
          saves          = c.saves + excluded.saves,
          shares         = c.shares + excluded.shares,
          not_interested = c.not_interested + excluded.not_interested,
          word_taps      = c.word_taps + excluded.word_taps,
          completion_sum = c.completion_sum + excluded.completion_sum,
          updated_at     = now()
    returning 1
  )
  select (select count(*) from ev) into v_count;

  update public.stats_rollup_state
    set last_event_id = v_to, last_run_at = now(), last_run_events = v_count
    where name = 'item_stats';
  return v_count;
end;
$$;

-- ---------------------------------------------------------------------------
-- 5. Retention.
-- Raw events older than the retention, but only those the rollup has read.
create or replace function public.purge_events(p_retention_days integer default 180)
returns bigint
language plpgsql
set search_path = ''
as $$
declare
  v_watermark bigint;
  v_count     bigint;
begin
  select coalesce(max(last_event_id), 0) into v_watermark from public.stats_rollup_state where name = 'item_stats';
  delete from public.events
  where client_ts < now() - make_interval(days => greatest(p_retention_days, 1))
    and id <= v_watermark;
  get diagnostics v_count = row_count;
  return v_count;
end;
$$;

-- Hourly stats past the trending window's slack, and seen rows that no longer
-- matter: uncompleted and not seen within the eligibility window (a completed
-- item is never shown again, so its row stays).
create or replace function public.purge_feed_measurement(
  p_hourly_days integer default 14,
  p_seen_days integer default 30
)
returns jsonb
language plpgsql
set search_path = ''
as $$
declare
  v_hourly bigint;
  v_seen   bigint;
begin
  delete from public.item_stats_hourly where hour < now() - make_interval(days => greatest(p_hourly_days, 1));
  get diagnostics v_hourly = row_count;
  delete from public.user_seen where not completed and last_seen < now() - make_interval(days => greatest(p_seen_days, 1));
  get diagnostics v_seen = row_count;
  return jsonb_build_object('item_stats_hourly', v_hourly, 'user_seen', v_seen);
end;
$$;

revoke execute on function public.record_user_seen(uuid, jsonb) from public, anon, authenticated;
revoke execute on function public.rollup_item_stats(double precision, integer, integer) from public, anon, authenticated;
revoke execute on function public.purge_events(integer) from public, anon, authenticated;
revoke execute on function public.purge_feed_measurement(integer, integer) from public, anon, authenticated;
-- The events function calls record_user_seen with the service role (0003's pattern).
grant execute on function public.record_user_seen(uuid, jsonb) to service_role;
grant execute on function public.rollup_item_stats(double precision, integer, integer) to service_role;
grant execute on function public.purge_events(integer) to service_role;
grant execute on function public.purge_feed_measurement(integer, integer) to service_role;

-- ---------------------------------------------------------------------------
-- 4. Dashboard views (§4.2). security_invoker, readable by the service role only.

-- One row per impression (the first feed_card_view of an item in a session),
-- with what happened to it in that session: its exit, actions, word taps,
-- difficulty answers and subtitle toggles. The base of the engine-health views.
create or replace view public.measurement_feed_impressions
with (security_invoker = true) as
with views as (
  select distinct on (e.install_id, e.session_id, e.properties ->> 'itemId')
         e.install_id, e.session_id, e.user_id, e.client_ts,
         (e.client_ts at time zone 'UTC')::date                       as day,
         e.target_language                                            as language,
         public.measurement_band(e.properties ->> 'learnerBand')      as level_band,
         coalesce(e.app_version, 'unknown')                           as app_version,
         coalesce(e.properties -> 'arms', '{}'::jsonb)                as arms,
         e.properties ->> 'requestId'                                 as request_id,
         e.properties ->> 'itemId'                                    as item_id,
         coalesce(e.properties ->> 'kind', 'unknown')                 as kind,
         public.measurement_num(e.properties -> 'position')           as position,
         coalesce(e.properties ->> 'source', 'unknown')               as source,
         public.measurement_num(e.properties -> 'propensity')         as propensity,
         public.measurement_num(e.properties -> 'value')              as value,
         public.measurement_num(e.properties -> 'coverage')           as coverage,
         coalesce(e.properties ->> 'coverageClass', 'unknown')        as coverage_class,
         coalesce(public.measurement_bool(e.properties -> 'explore'), false) as explore,
         coalesce(e.properties ->> 'slotType',
                  case when e.properties ->> 'kind' in ('short', 'clip', 'news') then 'content' else 'other' end) as slot_type,
         e.properties ->> 'topicL1'                                   as topic_l1,
         public.measurement_num(e.properties -> 'topicL2')            as topic_l2,
         e.properties ->> 'support'                                   as support
  from public.events e
  where e.event_name = 'feed_card_view' and e.target_language is not null and e.properties ? 'itemId'
  order by e.install_id, e.session_id, e.properties ->> 'itemId', e.client_ts
),
other as (
  select e.install_id, e.session_id, e.properties ->> 'itemId' as item_id,
         count(*) filter (where e.event_name = 'feed_card_exit')                            as exits,
         max(public.measurement_num(e.properties -> 'completion'))
           filter (where e.event_name = 'feed_card_exit')                                   as completion,
         sum(public.measurement_num(e.properties -> 'watchedMs'))
           filter (where e.event_name = 'feed_card_exit')                                   as watched_ms,
         sum(public.measurement_num(e.properties -> 'dwellMs'))
           filter (where e.event_name = 'feed_card_exit')                                   as dwell_ms,
         coalesce(bool_or(public.measurement_bool(e.properties -> 'fastSkip'))
           filter (where e.event_name = 'feed_card_exit'), false)                          as fast_skip,
         bool_or(e.properties ->> 'action' = 'like')           filter (where e.event_name = 'feed_card_action') as liked,
         bool_or(e.properties ->> 'action' = 'save')           filter (where e.event_name = 'feed_card_action') as saved,
         bool_or(e.properties ->> 'action' = 'share')          filter (where e.event_name = 'feed_card_action') as shared,
         bool_or(e.properties ->> 'action' = 'not_interested') filter (where e.event_name = 'feed_card_action') as not_interested,
         count(*) filter (where e.event_name = 'word_tap')                                  as word_taps,
         bool_or(e.properties ->> 'answer' in ('too_hard', 'easier'))
           filter (where e.event_name = 'feed_difficulty')                                  as too_hard,
         count(*) filter (where e.event_name = 'subtitle_toggle')                           as subtitle_toggles
  from public.events e
  where e.event_name in ('feed_card_exit', 'feed_card_action', 'word_tap', 'feed_difficulty', 'subtitle_toggle')
    and e.target_language is not null and e.properties ? 'itemId'
  group by e.install_id, e.session_id, e.properties ->> 'itemId'
)
select v.*,
       coalesce(o.exits, 0)                         as exits,
       o.completion,
       coalesce(o.completion, 0) >= 0.8             as completed,   -- CONFIG.stats.completionThreshold
       coalesce(o.watched_ms, 0)                    as watched_ms,
       coalesce(o.dwell_ms, 0)                      as dwell_ms,
       coalesce(o.fast_skip, false)                 as fast_skip,
       coalesce(o.liked, false)                     as liked,
       coalesce(o.saved, false)                     as saved,
       coalesce(o.shared, false)                    as shared,
       coalesce(o.not_interested, false)            as not_interested,
       coalesce(o.word_taps, 0)                     as word_taps,
       coalesce(o.too_hard, false)                  as too_hard,
       coalesce(o.subtitle_toggles, 0)              as subtitle_toggles
from views v
left join other o using (install_id, session_id, item_id);

-- Engine health: media share and learning share per session, and the news share of content.
create or replace view public.measurement_media_share
with (security_invoker = true) as
with per_session as (
  select day, language, level_band, app_version, session_id,
         count(*)                                                 as cards,
         count(*) filter (where kind in ('short', 'clip', 'news')) as content_cards,
         count(*) filter (where slot_type = 'learning')           as learning_cards,
         count(*) filter (where kind = 'news')                    as news_cards
  from public.measurement_feed_impressions
  group by day, language, level_band, app_version, session_id
)
select day, language, level_band, app_version,
       count(*)                                                                   as sessions,
       round(avg(content_cards::numeric / nullif(cards, 0)), 3)                   as media_share,
       round(avg(learning_cards::numeric / nullif(cards, 0)), 3)                  as learning_share,
       round(avg(news_cards::numeric / nullif(content_cards, 0)), 3)              as news_share_of_content
from per_session
group by day, language, level_band, app_version
order by day desc, language, level_band;

-- Engine health: quality of what is shown, by source and kind.
create or replace view public.measurement_feed_quality
with (security_invoker = true) as
select day, language, level_band, source, kind,
       count(*)                                                                          as impressions,
       round(count(*) filter (where completed)::numeric / nullif(count(*), 0), 3)        as completion_rate,
       round(count(*) filter (where fast_skip)::numeric / nullif(count(*), 0), 3)        as fast_skip_rate,
       round(100.0 * count(*) filter (where liked) / nullif(count(*), 0), 2)             as likes_per_100,
       round(100.0 * count(*) filter (where saved) / nullif(count(*), 0), 2)             as saves_per_100,
       round(100.0 * count(*) filter (where shared) / nullif(count(*), 0), 2)            as shares_per_100,
       round(1000.0 * count(*) filter (where not_interested) / nullif(count(*), 0), 2)   as not_interested_per_1000
from public.measurement_feed_impressions
where kind in ('short', 'clip', 'news')
group by day, language, level_band, source, kind
order by day desc, language, level_band, source, kind;

-- Engine health: each candidate source's yield, with an inverse-propensity estimate
-- of its completion rate (impressions weighted by 1/propensity, design §8).
create or replace view public.measurement_source_performance
with (security_invoker = true) as
select day, language, level_band, source,
       count(*)                                                                     as impressions,
       round(count(*) filter (where completed)::numeric / nullif(count(*), 0), 3)   as completion_rate,
       count(*) filter (where liked)                                                as likes,
       round(avg(propensity)::numeric, 3)                                           as mean_propensity,
       round((sum(case when completed then 1 / propensity else 0 end) filter (where propensity > 0)
              / nullif(sum(1 / propensity) filter (where propensity > 0), 0))::numeric, 3) as ipw_completion_rate
from public.measurement_feed_impressions
where kind in ('short', 'clip', 'news')
group by day, language, level_band, source
order by day desc, language, level_band, source;

-- Engine health: exploration slots vs the rest. A "hit" is a completion, like or save.
create or replace view public.measurement_exploration
with (security_invoker = true) as
select day, language, level_band, explore,
       count(*)                                                                          as impressions,
       round(count(*) filter (where completed)::numeric / nullif(count(*), 0), 3)        as completion_rate,
       round(count(*) filter (where completed or liked or saved)::numeric / nullif(count(*), 0), 3) as hit_rate
from public.measurement_feed_impressions
where kind in ('short', 'clip', 'news')
group by day, language, level_band, explore
order by day desc, language, level_band, explore;

-- Comprehensibility: minutes watched in the comfort or easy coverage class, per active learner-day.
create or replace view public.measurement_comprehensible_minutes
with (security_invoker = true) as
select day, language, level_band,
       count(distinct install_id)                                                          as learners,
       round((sum(watched_ms) filter (where coverage_class in ('comfort', 'easy')) / 60000.0)::numeric, 1)
                                                                                           as comprehensible_minutes,
       round((sum(watched_ms) / 60000.0)::numeric, 1)                                      as watched_minutes,
       round((sum(watched_ms) filter (where coverage_class in ('comfort', 'easy')) / 60000.0
              / nullif(count(distinct install_id), 0))::numeric, 2)                        as comprehensible_minutes_per_learner
from public.measurement_feed_impressions
group by day, language, level_band
order by day desc, language, level_band;

-- Comprehensibility: difficulty signals by coverage class.
create or replace view public.measurement_difficulty
with (security_invoker = true) as
select day, language, level_band, coverage_class,
       count(*)                                                                            as impressions,
       round(count(*) filter (where too_hard)::numeric / nullif(count(*), 0), 3)           as too_hard_rate,
       round(count(*) filter (where fast_skip)::numeric / nullif(count(*), 0), 3)          as fast_skip_rate,
       round((sum(word_taps) / nullif(sum(watched_ms) / 60000.0, 0))::numeric, 2)          as word_taps_per_minute,
       round(100.0 * sum(subtitle_toggles) / nullif(count(*), 0), 2)                       as subtitle_toggles_per_100
from public.measurement_feed_impressions
where kind in ('short', 'clip', 'news')
group by day, language, level_band, coverage_class
order by day desc, language, level_band, coverage_class;

-- Mastery: learning cards shown, answered and skipped, by kind (extends 0004's view).
create or replace view public.measurement_learning_engagement
with (security_invoker = true) as
select (client_ts at time zone 'UTC')::date                                   as day,
       target_language                                                         as language,
       public.measurement_band(properties ->> 'learnerBand')                   as level_band,
       coalesce(properties ->> 'kind', 'unknown')                              as card_kind,
       count(*) filter (where event_name = 'learning_card_view')               as views,
       count(*) filter (where event_name = 'learning_card_answer')             as answers,
       count(*) filter (where event_name = 'learning_card_answer'
                          and public.measurement_bool(properties -> 'correct')) as correct,
       count(*) filter (where event_name = 'learning_card_skip')               as skips,
       round(count(*) filter (where event_name = 'learning_card_answer')::numeric
             / nullif(count(*) filter (where event_name = 'learning_card_view'), 0), 3) as answers_per_view,
       round(count(*) filter (where event_name = 'learning_card_skip')::numeric
             / nullif(count(*) filter (where event_name = 'learning_card_view'), 0), 3) as skip_rate
from public.events
where event_name in ('learning_card_view', 'learning_card_answer', 'learning_card_skip')
  and target_language is not null
group by 1, 2, 3, 4
order by 1 desc, 2, 3, 4;

-- Mastery: graded evidence by kind per active learner-day, and level-ups by path.
create or replace view public.measurement_evidence_progress
with (security_invoker = true) as
with active as (
  select (client_ts at time zone 'UTC')::date as day, target_language as language,
         count(distinct install_id) as learners
  from public.events
  where target_language is not null
  group by 1, 2
),
evidence as (
  select (client_ts at time zone 'UTC')::date as day, target_language as language,
         count(*) filter (where properties ->> 'evidenceKind' = 'recognition') as recognition,
         count(*) filter (where properties ->> 'evidenceKind' = 'recall')      as recall,
         count(*) filter (where properties ->> 'evidenceKind' = 'production')  as production
  from public.events
  where event_name = 'learning_card_answer' and target_language is not null
  group by 1, 2
),
levels as (
  select (client_ts at time zone 'UTC')::date as day, target_language as language,
         count(*) filter (where properties ->> 'path' = 'lessons') as level_ups_lessons,
         count(*) filter (where properties ->> 'path' = 'feed')    as level_ups_feed,
         count(*) filter (where properties ->> 'path' = 'mixed')   as level_ups_mixed
  from public.events
  where event_name = 'level_up' and target_language is not null
  group by 1, 2
)
select a.day, a.language, a.learners,
       round(coalesce(e.recognition, 0)::numeric / nullif(a.learners, 0), 2) as recognition_per_learner_day,
       round(coalesce(e.recall, 0)::numeric / nullif(a.learners, 0), 2)      as recall_per_learner_day,
       round(coalesce(e.production, 0)::numeric / nullif(a.learners, 0), 2)  as production_per_learner_day,
       coalesce(l.level_ups_lessons, 0) as level_ups_lessons,
       coalesce(l.level_ups_feed, 0)    as level_ups_feed,
       coalesce(l.level_ups_mixed, 0)   as level_ups_mixed
from active a
left join evidence e using (day, language)
left join levels l using (day, language)
order by a.day desc, a.language;

-- Vocabulary: pack answers and the share of learners with a reliable estimate (decision 6 gates the latter).
create or replace view public.measurement_core_words
with (security_invoker = true) as
select (client_ts at time zone 'UTC')::date                                         as day,
       target_language                                                               as language,
       public.measurement_band(properties ->> 'learnerBand')                         as level_band,
       count(*) filter (where event_name = 'pack_answer')                            as pack_answers,
       round(count(*) filter (where event_name = 'pack_answer'
                                and public.measurement_bool(properties -> 'correct'))::numeric
             / nullif(count(*) filter (where event_name = 'pack_answer'), 0), 3)     as pack_correct_rate,
       count(distinct install_id::text || ':' || (properties ->> 'packId'))
         filter (where event_name = 'pack_answer')                                   as packs_practised,
       count(distinct install_id) filter (where event_name = 'vocab_estimate')       as learners_with_estimate,
       count(distinct install_id) filter (where event_name = 'vocab_estimate'
                                            and public.measurement_bool(properties -> 'reliable')) as learners_reliable
from public.events
where event_name in ('pack_answer', 'vocab_estimate') and target_language is not null
group by 1, 2, 3
order by 1 desc, 2, 3;

-- Taste and diversity: distinct level-2 nodes per 20 cards and the longest run of
-- one level-1 domain, per session. (Creator Gini needs a creator on impressions:
-- not in the v2 contract yet.)
create or replace view public.measurement_diversity
with (security_invoker = true) as
with content as (
  select day, language, level_band, session_id, client_ts, topic_l1, topic_l2,
         row_number() over (partition by session_id order by client_ts)
           - row_number() over (partition by session_id, topic_l1 order by client_ts) as run_key
  from public.measurement_feed_impressions
  where kind in ('short', 'clip', 'news')
),
longest as (
  select session_id, max(run_length) as longest_domain_run
  from (select session_id, topic_l1, run_key, count(*) as run_length
        from content where topic_l1 is not null
        group by session_id, topic_l1, run_key) runs
  group by session_id
),
per_session as (
  select c.day, c.language, c.level_band, c.session_id,
         count(*)                                   as cards,
         count(distinct c.topic_l2)                 as distinct_l2,
         coalesce(max(l.longest_domain_run), 0)     as longest_domain_run
  from content c
  left join longest l on l.session_id = c.session_id
  group by c.day, c.language, c.level_band, c.session_id
)
select day, language, level_band,
       count(*)                                                                as sessions,
       round(avg(20.0 * distinct_l2 / nullif(cards, 0)), 2)                    as distinct_l2_per_20_cards,
       round(avg(longest_domain_run), 2)                                       as mean_longest_domain_run,
       max(longest_domain_run)                                                 as max_longest_domain_run
from per_session
group by day, language, level_band
order by day desc, language, level_band;

-- Proof that the engine works: completion and day-7 return, personalised vs the holdout
-- (`arms.holdout` on the install's feed requests; installs never in the holdout are personalised).
create or replace view public.measurement_personalisation_lift
with (security_invoker = true) as
with arm as (
  select install_id, target_language as language,
         bool_or(public.measurement_bool(properties -> 'arms' -> 'holdout')) as holdout
  from public.events
  where event_name = 'feed_request' and target_language is not null
  group by install_id, target_language
),
quality as (
  select install_id, language,
         count(*) as impressions, count(*) filter (where completed) as completions
  from public.measurement_feed_impressions
  where kind in ('short', 'clip', 'news')
  group by install_id, language
),
returned as (
  select c.install_id,
         exists (select 1 from public.measurement_install_days d
                 where d.install_id = c.install_id and d.day = c.cohort_day + 7) as returned_d7,
         c.cohort_day + 7 <= (now() at time zone 'UTC')::date                   as d7_due
  from public.measurement_install_cohorts c
)
select a.language, coalesce(a.holdout, false) as holdout,
       count(*)                                                                              as installs,
       round(sum(q.completions)::numeric / nullif(sum(q.impressions), 0), 3)                as completion_rate,
       round(count(*) filter (where r.d7_due and r.returned_d7)::numeric
             / nullif(count(*) filter (where r.d7_due), 0), 3)                               as d7_rate
from arm a
left join quality q using (install_id, language)
left join returned r using (install_id)
group by a.language, coalesce(a.holdout, false)
order by a.language, holdout;

-- News: Okiri summaries opened, read time and original-open rate, by bucket and summary level.
create or replace view public.measurement_news
with (security_invoker = true) as
select (client_ts at time zone 'UTC')::date                                    as day,
       target_language                                                          as language,
       public.measurement_band(properties ->> 'learnerBand')                    as level_band,
       coalesce(properties ->> 'bucket', 'unknown')                             as bucket,
       coalesce(properties ->> 'summaryLevel', 'unknown')                       as summary_level,
       count(*)                                                                 as opens,
       round((avg(public.measurement_num(properties -> 'readMs')) / 1000.0)::numeric, 1) as mean_read_seconds,
       round(count(*) filter (where public.measurement_bool(properties -> 'openedOriginal'))::numeric
             / nullif(count(*), 0), 3)                                          as original_open_rate
from public.events
where event_name = 'news_open' and target_language is not null
group by 1, 2, 3, 4, 5
order by 1 desc, 2, 3, 4, 5;

-- Follows: follow changes, the delivered follow share and followed vs other completion.
create or replace view public.measurement_follows
with (security_invoker = true) as
with changes as (
  select (client_ts at time zone 'UTC')::date as day, target_language as language,
         count(*) filter (where event_name = 'follow')                          as follows,
         count(*) filter (where event_name = 'unfollow')                        as unfollows,
         count(distinct install_id) filter (where event_name = 'follow')        as installs_following
  from public.events
  where event_name in ('follow', 'unfollow') and target_language is not null
  group by 1, 2
),
delivery as (
  select day, language,
         count(*)                                                               as content_impressions,
         count(*) filter (where source = 'follows')                             as follow_impressions,
         round(count(*) filter (where source = 'follows' and completed)::numeric
               / nullif(count(*) filter (where source = 'follows'), 0), 3)      as followed_completion_rate,
         round(count(*) filter (where source <> 'follows' and completed)::numeric
               / nullif(count(*) filter (where source <> 'follows'), 0), 3)     as other_completion_rate
  from public.measurement_feed_impressions
  where kind in ('short', 'clip', 'news')
  group by day, language
)
select coalesce(d.day, c.day) as day, coalesce(d.language, c.language) as language,
       coalesce(c.follows, 0) as follows, coalesce(c.unfollows, 0) as unfollows,
       coalesce(c.installs_following, 0) as installs_following,
       round(coalesce(d.follow_impressions, 0)::numeric / nullif(d.content_impressions, 0), 3) as delivered_follow_share,
       d.followed_completion_rate, d.other_completion_rate
from delivery d
full join changes c on c.day = d.day and c.language = d.language
order by 1 desc, 2;

-- Tailoring: the phased asks, shown, answered and skipped by ask and day of the first week.
create or replace view public.measurement_profiling
with (security_invoker = true) as
select target_language                                                          as language,
       properties ->> 'askId'                                                    as ask_id,
       public.measurement_num(properties -> 'dayIndex')                          as day_index,
       count(*) filter (where event_name = 'profile_ask_shown')                  as shown,
       count(*) filter (where event_name = 'profile_ask_answered')               as answered,
       count(*) filter (where event_name = 'profile_ask_skipped')                as skipped,
       round(count(*) filter (where event_name = 'profile_ask_answered')::numeric
             / nullif(count(*) filter (where event_name = 'profile_ask_shown'), 0), 3) as answer_rate
from public.events
where event_name in ('profile_ask_shown', 'profile_ask_answered', 'profile_ask_skipped')
  and target_language is not null
group by 1, 2, 3
order by 1, 2, 3;

-- Pool: ready items by band and domain, the share shown in the last 7 days, metadata
-- refresh lag, and the median hours a new item takes to reach 50 impressions.
create or replace view public.measurement_pool_health
with (security_invoker = true) as
with ready as (
  select v.id, v.language, coalesce(v.estimated_band, 'unknown') as band, v.topic, v.fetched_at,
         v.metadata_refreshed_at
  from public.videos v
  where v.pool_status = 'ready'
),
shown as (
  select distinct h.item_id, h.language
  from public.item_stats_hourly h
  where h.hour >= now() - interval '7 days' and h.impressions > 0
),
cumulative as (
  select h.item_id, h.language, h.hour,
         sum(h.impressions) over (partition by h.item_id, h.language order by h.hour) as running
  from (select item_id, language, hour, sum(impressions) as impressions
        from public.item_stats_hourly group by item_id, language, hour) h
),
reached as (
  select item_id, language, min(hour) as hour_reached
  from cumulative where running >= 50
  group by item_id, language
)
select r.language, r.band, r.topic,
       count(*)                                                                         as ready_items,
       round(count(s.item_id)::numeric / nullif(count(*), 0), 3)                         as shown_7d_share,
       round(avg(extract(epoch from now() - r.metadata_refreshed_at) / 86400.0)::numeric, 1) as mean_refresh_age_days,
       percentile_cont(0.5) within group (
         order by extract(epoch from x.hour_reached - r.fetched_at) / 3600.0)            as median_hours_to_50_impressions
from ready r
left join shown s on s.item_id = 'yt:' || r.id and s.language = r.language
left join reached x on x.item_id = 'yt:' || r.id and x.language = r.language
group by r.language, r.band, r.topic
order by r.language, r.band, r.topic;

revoke all on public.measurement_feed_impressions, public.measurement_media_share,
              public.measurement_feed_quality, public.measurement_source_performance,
              public.measurement_exploration, public.measurement_comprehensible_minutes,
              public.measurement_difficulty, public.measurement_learning_engagement,
              public.measurement_evidence_progress, public.measurement_core_words,
              public.measurement_diversity, public.measurement_personalisation_lift,
              public.measurement_news, public.measurement_follows, public.measurement_profiling,
              public.measurement_pool_health
  from anon, authenticated;

commit;

-- ---------------------------------------------------------------------------
-- 6. Schedules. Outside the transaction and guarded: pg_cron exists on Supabase;
-- elsewhere (a plain local Postgres) the block notices and does nothing.
do $$
begin
  if not exists (select 1 from pg_available_extensions where name = 'pg_cron') then
    raise notice '0008: pg_cron is not available here; the rollup and purge jobs were not scheduled';
    return;
  end if;
  create extension if not exists pg_cron;
  perform cron.unschedule(jobname) from cron.job where jobname in ('feed-stats-rollup', 'feed-measurement-purge');
  -- Hourly at :17 (the clip-pool jobs run at :07 and every 10 minutes).
  perform cron.schedule('feed-stats-rollup', '17 * * * *', 'select public.rollup_item_stats();');
  -- Daily at 04:53 UTC, after the clip-pool housekeeping (04:41).
  perform cron.schedule('feed-measurement-purge', '53 4 * * *',
    'select public.purge_events(); select public.purge_feed_measurement();');
end
$$;

-- Verification (run manually):
--   select public.rollup_item_stats();                    -- events read
--   select * from public.stats_rollup_state;
--   select * from public.item_stats order by impressions desc limit 20;
--   set role authenticated; select * from public.item_stats;  -- ERROR: permission denied
--   select jobname, schedule, active from cron.job where jobname like 'feed-%';
