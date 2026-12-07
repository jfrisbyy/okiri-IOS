-- 0007_languages.sql
--
-- FOR REVIEW ONLY — not applied by any automation. Apply manually after review,
-- after 0002–0006. FE-21 (language plumbing), build plan §2.15 and §3.
--
-- Why: Okiri is multi-language and French is only the first configuration.
-- Every later table (lexicon, news summaries, follows, seen, profile, stats) is
-- keyed by target language, so the language itself becomes a row the keys can
-- reference, and the pool tables that already carry `language` get a foreign
-- key to it. Nothing here changes how the French pool behaves:
--   • the `fr` row is seeded, so every existing row (all `fr`) satisfies the keys;
--   • the existing `default 'fr'` column defaults are KEPT for now (the v1 code
--     paths and pg_cron jobs still name no language; the Edge Functions resolve
--     CONFIG.defaultLanguage). They are dropped once every writer passes a
--     language explicitly (FE-20 legacy removal).
--
-- What it does
--   1. `languages`: one row per target language — the server-side facts that SQL
--      needs (text-search configuration, tokeniser id, lexicon version, allowed
--      varieties, chart regions) and two switches, `enabled` (requests accepted)
--      and `feed_ready` (passes LanguageReadiness: lexicon, starter set per band,
--      outlet scope, approved channels). CONFIG.languages in
--      `_shared/config.ts` stays the Edge Functions' source; this table is what
--      SQL joins and the owner's dashboards read.
--   2. Foreign keys from the existing `language` columns (videos, channels,
--      query_bank, search_cache, word_frequency) to `languages(code)`.
--   3. `chart_state` keyed by (chart_key, region_code): a second language's
--      charts no longer overwrite the first's (the old key was chart_key alone).
--   4. `ingest_runs.language`: which language a scheduled run worked for.
--   5. `events.target_language`: a stored generated column from
--      `properties->>'targetLanguage'` (the FE-0 events contract requires it on
--      every v2 event), indexed, so every dashboard view can split by language
--      without parsing jsonb per row. v1 events have none (null).
--      Adding a STORED generated column rewrites `events` once; apply before the
--      table is large (it is empty until the events function is deployed).
--
-- Rollback: drop the added constraints, columns and index, restore
-- chart_state's primary key to (chart_key), then drop table languages.

begin;

-- ---------------------------------------------------------------------------
-- 1. languages
create table if not exists public.languages (
  code               text primary key check (code ~ '^[a-z]{2,3}$'),
  display_name_en    text not null,
  enabled            boolean not null default false,     -- requests for it are accepted
  feed_ready         boolean not null default false,     -- passes LanguageReadiness (build plan §2.15)
  text_search_config regconfig not null default 'simple',
  tokenizer_id       text not null,
  lexicon_version    smallint,                           -- null until FE-5 loads a lexicon
  allowed_varieties  text[] not null default '{}',       -- e.g. standard European French only (D12)
  chart_region_codes text[] not null default '{}',       -- YouTube regionCode(s) for the trending charts
  created_at         timestamptz not null default now(),
  updated_at         timestamptz not null default now()
);

drop trigger if exists languages_set_updated_at on public.languages;
create trigger languages_set_updated_at before update on public.languages
  for each row execute function public.clip_pool_set_updated_at();

-- French: mirrors CONFIG.languages.fr. Not yet feed_ready: it has no lexicon,
-- starter set or outlet scope until FE-5, FE-15 and FE-14 land.
insert into public.languages (code, display_name_en, enabled, feed_ready, text_search_config,
                              tokenizer_id, lexicon_version, allowed_varieties, chart_region_codes)
values ('fr', 'French', true, false, 'french', 'fr-elision-v1', null, '{standard-european}', '{FR}')
on conflict (code) do nothing;

-- Service role only, like the rest of the pool (0003): clients never read it.
alter table public.languages enable row level security;
revoke all on public.languages from anon, authenticated;

-- ---------------------------------------------------------------------------
-- 2. Foreign keys from the existing language columns. NOT VALID then VALIDATE:
-- the check runs without a long exclusive lock (every existing row is 'fr').
-- Guarded, so re-running the file is a no-op.
do $$
declare
  t text;
begin
  foreach t in array array['videos', 'channels', 'query_bank', 'search_cache', 'word_frequency'] loop
    if not exists (select 1 from pg_constraint where conname = t || '_language_fkey') then
      execute format('alter table public.%I add constraint %I foreign key (language) references public.languages (code) not valid',
                     t, t || '_language_fkey');
      execute format('alter table public.%I validate constraint %I', t, t || '_language_fkey');
    end if;
  end loop;
end
$$;

-- ---------------------------------------------------------------------------
-- 3. chart_state: one row per (chart, region), so languages do not collide.
-- The ingest function upserts on the primary key, which now includes the region.
alter table public.chart_state drop constraint if exists chart_state_pkey;
alter table public.chart_state add constraint chart_state_pkey primary key (chart_key, region_code);

-- ---------------------------------------------------------------------------
-- 4. ingest_runs: the language a run worked for (null for runs before 0007).
alter table public.ingest_runs
  add column if not exists language text references public.languages (code);

-- ---------------------------------------------------------------------------
-- 5. events: the target language of every v2 event, as a column.
alter table public.events
  add column if not exists target_language text
  generated always as (properties ->> 'targetLanguage') stored;
create index if not exists events_language_name_time_idx
  on public.events (target_language, event_name, client_ts);

commit;
