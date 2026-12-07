-- 0011_originals_store.sql
--
-- FOR REVIEW ONLY — not applied by any automation. Apply after 0010, before 0012,
-- and only once the Edge Functions that use it (news_ingest, discover_agent,
-- rewrite, originals) are ready to deploy. NUMBERING: written on its own branch
-- (claude/discover-agent) as 0007; renumbered 0011 when merged after feed-engine
-- wave 1, which owns 0007_languages, 0008_feed_measurement, 0009_topics and
-- 0010_lexicon. Keep 0011 before 0012.
--
-- Why (pass-3 notes, "Shared originals on the server, personal versions at
-- delivery"): source material is stored and cached ONCE and shared by every
-- learner — news article text and images pulled from any outlet, discover
-- research, and Okiri's own generated pieces and stories. The per-learner
-- rewrite is made when it reaches the learner and is NOT stored as shared
-- content; only a short-lived, user-free cache keyed by (original, tailoring
-- hash) stops a retry or a re-open being paid for twice.
--
-- Tables
--   news_outlets        the catalogue (feeds, language, scope, countries; per-outlet
--                       extraction / image permission, set by the owner after reading terms)
--   originals           shared source items: kind news | discover | story
--   stock_cache         stock-photo search results (Unsplash / Pexels), reused for days
--   interest_aggregates aggregated interest buckets for the discover agent (no user ids)
--   rewrite_cache       finished rewrites for a few hours, keyed original + tailoring hash
--   rewrite_usage       per-subject per-day rewrite counter (the per-learner cap)
--   daily_counters      global per-day counters (rewrite_global, discover_piece, research, classifier)
--   llm_ledger          estimated LLM spend per day and task
-- Functions: consume_rewrite_allowance, refund_rewrite_allowance, consume_daily_counter,
--            record_llm_usage, llm_spent_micro_usd.
--
-- Access: clients get NOTHING directly (article text is third-party content and
-- is never exposed raw). The `originals` Edge Function returns body-free
-- metadata; the `rewrite` function returns the learner's own version. Only the
-- service role (the Edge Functions) reads and writes these tables.

begin;

-- ---------------------------------------------------------------------------
-- news_outlets
create table if not exists public.news_outlets (
  id                   text primary key check (id ~ '^[a-z0-9][a-z0-9_-]{1,63}$'),
  name                 text not null check (length(name) between 1 and 120),
  home_url             text not null check (home_url ~ '^https://'),
  feed_urls            text[] not null check (cardinality(feed_urls) between 1 and 8),
  language             text not null check (language ~ '^[a-z]{2,3}$'),
  scope                text not null check (scope in ('international', 'country', 'topical')),
  countries            text[] not null default '{}',               -- ISO 3166-1 alpha-2
  topics               text[] not null default '{}',               -- provisional topic ids (topical outlets)
  -- Owner decisions, per outlet, after reading its terms. Both default to false:
  -- until the owner flips them, only the feed's headline + excerpt are stored and
  -- stock photos lead the card.
  extraction_allowed   boolean not null default false,
  images_allowed       boolean not null default false,
  terms_note           text,                                       -- what the owner read, and when
  enabled              boolean not null default false,
  last_polled_at       timestamptz,
  consecutive_failures integer not null default 0,
  created_at           timestamptz not null default now(),
  updated_at           timestamptz not null default now()
);

create index if not exists news_outlets_due_idx on public.news_outlets (last_polled_at nulls first) where enabled;

drop trigger if exists news_outlets_updated_at on public.news_outlets;
create trigger news_outlets_updated_at
  before update on public.news_outlets
  for each row execute function public.clip_pool_set_updated_at();

-- ---------------------------------------------------------------------------
-- originals: ONE shared row per source item.
create table if not exists public.originals (
  id            uuid primary key default gen_random_uuid(),
  kind          text not null check (kind in ('news', 'discover', 'story')),
  language      text not null check (language ~ '^[a-z]{2,3}$'),        -- language of `body`
  headline      text not null check (length(headline) between 1 and 300),
  excerpt       text check (excerpt is null or length(excerpt) <= 600),
  body          text not null default '' check (length(body) <= 60000),  -- empty when extraction is not allowed
  full_text     boolean not null default false,
  -- [{ url, lead, afterParagraph, credit, creditUrl, alt, width, height, origin, license }]
  images        jsonb not null default '[]'::jsonb
                check (jsonb_typeof(images) = 'array' and jsonb_array_length(images) <= 12 and pg_column_size(images) <= 32768),
  topics        text[] not null default '{}' check (cardinality(topics) <= 4),
  countries     text[] not null default '{}',
  genre         text,
  -- { origin, outletId, outletName, url, sources: [{ url, title, host, shareAlike }], model, params }
  provenance    jsonb not null check (jsonb_typeof(provenance) = 'object' and pg_column_size(provenance) <= 16384),
  outlet_id     text references public.news_outlets (id) on delete set null,
  canonical_url text,
  published_at  timestamptz,
  fetched_at    timestamptz not null default now(),
  expires_at    timestamptz,                                              -- news: 7 days; discover/story: a year
  created_at    timestamptz not null default now()
);

create unique index if not exists originals_canonical_url_uidx on public.originals (canonical_url) where canonical_url is not null;
create index if not exists originals_kind_published_idx on public.originals (kind, published_at desc nulls last);
create index if not exists originals_topics_idx    on public.originals using gin (topics);
create index if not exists originals_countries_idx on public.originals using gin (countries);
create index if not exists originals_outlet_idx    on public.originals (outlet_id) where outlet_id is not null;
create index if not exists originals_expires_idx   on public.originals (expires_at) where expires_at is not null;
create index if not exists originals_language_idx  on public.originals (language, kind);

-- ---------------------------------------------------------------------------
-- stock_cache: one stock-photo search per (provider, query), reused for days so
-- the hourly API budgets of the free tiers are not spent on repeats.
create table if not exists public.stock_cache (
  provider   text not null,
  query      text not null,
  photos     jsonb not null check (jsonb_typeof(photos) = 'array' and pg_column_size(photos) <= 65536),
  fetched_at timestamptz not null default now(),
  primary key (provider, query)
);

-- ---------------------------------------------------------------------------
-- interest_aggregates: written by an aggregation job from the feed profile
-- tables (a later work package); read by the discover agent. Buckets, never
-- people: no user id column exists. The agent also ignores buckets with fewer
-- than CONFIG.discover.minLearnersPerBucket learners.
create table if not exists public.interest_aggregates (
  topic       text not null,
  story_genre text not null default '',                  -- '' = no story preference
  learners    integer not null check (learners >= 0),
  weight      numeric(5, 4) not null check (weight between 0 and 1),
  computed_at timestamptz not null default now(),
  primary key (topic, story_genre)
);

-- ---------------------------------------------------------------------------
-- rewrite_cache: finished rewrites for CONFIG.rewrite.cacheTtlHours. The key is
-- original id + sha-256 of the tailoring parameters (language pair, level, weak
-- concept ids, target words, style hints). No user id, no install id. Not
-- shared content: rows are deleted by housekeeping, are never listed, and are
-- only ever read by exact key from the `rewrite` function.
create table if not exists public.rewrite_cache (
  cache_key  text primary key check (length(cache_key) <= 120),
  payload    jsonb not null check (pg_column_size(payload) <= 65536),
  created_at timestamptz not null default now(),
  expires_at timestamptz not null
);
create index if not exists rewrite_cache_expires_idx on public.rewrite_cache (expires_at);

-- ---------------------------------------------------------------------------
-- Caps and ledger.
create table if not exists public.rewrite_usage (
  subject  text not null check (subject ~ '^[ui]:[0-9a-f-]{36}$'),   -- u:<user uuid> or i:<install uuid>
  day      date not null,
  rewrites integer not null default 0,
  primary key (subject, day)
);

create table if not exists public.daily_counters (
  kind text not null,
  day  date not null,
  used integer not null default 0,
  primary key (kind, day)
);

create table if not exists public.llm_ledger (
  day               date not null,
  task              text not null,
  calls             integer not null default 0,
  micro_usd         bigint not null default 0,           -- ESTIMATED (config), replaced by measured cost after beta
  prompt_tokens     bigint not null default 0,
  completion_tokens bigint not null default 0,
  primary key (day, task)
);

-- Atomically counts one rewrite for a subject, refusing past the cap.
create or replace function public.consume_rewrite_allowance(p_subject text, p_day date, p_cap integer)
returns boolean
language plpgsql
set search_path = public
as $$
declare
  v_count integer;
begin
  insert into public.rewrite_usage as r (subject, day, rewrites)
  values (p_subject, p_day, 1)
  on conflict (subject, day) do update
    set rewrites = r.rewrites + 1
    where r.rewrites < p_cap
  returning rewrites into v_count;
  return v_count is not null;
end;
$$;

-- Gives one back (a rewrite that failed after the allowance was taken).
create or replace function public.refund_rewrite_allowance(p_subject text, p_day date)
returns void
language sql
set search_path = public
as $$
  update public.rewrite_usage set rewrites = greatest(rewrites - 1, 0) where subject = p_subject and day = p_day;
$$;

-- Same, for the global per-day counters.
create or replace function public.consume_daily_counter(p_kind text, p_day date, p_cap integer)
returns boolean
language plpgsql
set search_path = public
as $$
declare
  v_count integer;
begin
  insert into public.daily_counters as c (kind, day, used)
  values (p_kind, p_day, 1)
  on conflict (kind, day) do update
    set used = c.used + 1
    where c.used < p_cap
  returning used into v_count;
  return v_count is not null;
end;
$$;

create or replace function public.record_llm_usage(
  p_day date, p_task text, p_micro_usd bigint, p_prompt_tokens bigint, p_completion_tokens bigint
) returns void
language sql
set search_path = public
as $$
  insert into public.llm_ledger as l (day, task, calls, micro_usd, prompt_tokens, completion_tokens)
  values (p_day, p_task, 1, greatest(p_micro_usd, 0), greatest(p_prompt_tokens, 0), greatest(p_completion_tokens, 0))
  on conflict (day, task) do update
    set calls = l.calls + 1,
        micro_usd = l.micro_usd + excluded.micro_usd,
        prompt_tokens = l.prompt_tokens + excluded.prompt_tokens,
        completion_tokens = l.completion_tokens + excluded.completion_tokens;
$$;

create or replace function public.llm_spent_micro_usd(p_day date)
returns bigint
language sql
stable
set search_path = public
as $$
  select coalesce(sum(micro_usd), 0)::bigint from public.llm_ledger where day = p_day;
$$;

-- Outlets due for polling: enabled, least recently polled first, and an outlet
-- with repeated failures is skipped for a day after its last poll.
create or replace function public.news_outlets_due(p_limit integer, p_max_failures integer)
returns setof public.news_outlets
language sql
stable
set search_path = public
as $$
  select * from public.news_outlets
  where enabled
    and (consecutive_failures < p_max_failures or last_polled_at < now() - interval '1 day')
  order by last_polled_at nulls first
  limit p_limit;
$$;

-- ---------------------------------------------------------------------------
-- The run log (0002) learns the two new scheduled jobs. NOTE: if another
-- migration has already widened this constraint, merge the job lists (0007–0010
-- do not touch it; this list is 0002's plus the two jobs).
alter table public.ingest_runs drop constraint if exists ingest_runs_job_check;
alter table public.ingest_runs add constraint ingest_runs_job_check
  check (job in ('ingest', 'enrich', 'refresh', 'news_ingest', 'discover_agent'));

-- ---------------------------------------------------------------------------
-- RLS: on, with no client policy and no client grant. Only the service role
-- (Edge Functions) touches these tables.
alter table public.news_outlets        enable row level security;
alter table public.originals           enable row level security;
alter table public.stock_cache         enable row level security;
alter table public.interest_aggregates enable row level security;
alter table public.rewrite_cache       enable row level security;
alter table public.rewrite_usage       enable row level security;
alter table public.daily_counters      enable row level security;
alter table public.llm_ledger          enable row level security;

revoke all on public.news_outlets, public.originals, public.stock_cache, public.interest_aggregates,
              public.rewrite_cache, public.rewrite_usage, public.daily_counters, public.llm_ledger
  from anon, authenticated;

revoke execute on function public.consume_rewrite_allowance(text, date, integer) from public, anon, authenticated;
revoke execute on function public.refund_rewrite_allowance(text, date) from public, anon, authenticated;
revoke execute on function public.consume_daily_counter(text, date, integer) from public, anon, authenticated;
revoke execute on function public.record_llm_usage(date, text, bigint, bigint, bigint) from public, anon, authenticated;
revoke execute on function public.llm_spent_micro_usd(date) from public, anon, authenticated;
revoke execute on function public.news_outlets_due(integer, integer) from public, anon, authenticated;

grant execute on function public.consume_rewrite_allowance(text, date, integer) to service_role;
grant execute on function public.refund_rewrite_allowance(text, date) to service_role;
grant execute on function public.consume_daily_counter(text, date, integer) to service_role;
grant execute on function public.record_llm_usage(date, text, bigint, bigint, bigint) to service_role;
grant execute on function public.llm_spent_micro_usd(date) to service_role;
grant execute on function public.news_outlets_due(integer, integer) to service_role;

commit;
