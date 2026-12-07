-- 0010_lexicon.sql
--
-- FOR REVIEW ONLY — not applied by any automation. Apply manually after review,
-- after 0002–0004 and 0007 (it needs 0007's `languages` table). FE-5 (server
-- lexicon and per-item lexical profile), build plan §2.3, §2.15 and FE-5;
-- vocabulary plan §3.
--
-- Why: the engine needs to know which words an item contains — for
-- comprehensibility (known-word coverage on the device), for the `vocab`
-- candidate source, for tap-to-learn without a request, and for difficulty.
-- The frequency list is licensed share-alike (Lexique, CC BY-SA 4.0), and the
-- owner decided the RANK LIST STAYS ON THE SERVER: the app receives opaque
-- lemma ids and frequency bands only (pass-3 evening decision, owner decision 1).
--
-- What it does
--   1. `languages.band_edges`: each language's band edges (upper rank of bands
--      1…7; band 8 is beyond the last), the same values as
--      CONFIG.languages[code].bandEdges (a backend test holds them equal).
--   2. `lemmas`: one row per (language, lemma) with its coverage rank (raw
--      subtitle rank), teaching rank (reviewed order, null when flagged out),
--      book rank, band, universal part of speech, reviewed flags and syllables.
--      Ids are STABLE: a reload upserts on (language, lemma), so a lemma keeps
--      its id across lexicon versions (the device keys its vocabulary model by
--      it); a lemma a new version drops is retired (`retired_at`), never
--      deleted or renumbered, and gets its old id back if it returns.
--   3. `lemma_forms`: surface form → lemma, with the reading's share of the
--      form's frequency, its part of speech and the form's syllables. This
--      folds in `word_frequency` (0002), which enrich no longer reads once a
--      lexicon is loaded; it is dropped in FE-20 (legacy removal).
--   4. Staging tables and `lexicon_apply(language, version, hold_bands)`: the
--      loader (backend/tools/lexicon/load_lexicon.sh) copies the build tool's
--      TSVs into staging and applies them in one transaction — upsert lemmas,
--      retire missing ones, compute bands and teaching ranks, replace forms,
--      stamp `languages.lexicon_version`.
--   5. `lexicon_lookup(language, forms[])` for the Edge Functions: readings with
--      ids, shares, parts of speech, bands and syllables. NO RANK column.
--      `lexicon_loaded_version(language)`.
--   6. `videos` gains the lexical profile of the played window (clips) or the
--      whole Short: lemma_ids, lemma_counts, lemma_bands, form_map,
--      freq_profile (band shares), syllables_per_second, lex_stats (token
--      classes: lemmas, names, numbers, out-of-lexicon; wps), lexicon_version,
--      lexicon_backfill_at; a GIN index on lemma_ids (the `vocab` source,
--      `lemma_ids && learningLemmaIds`); `rarity_proxy` accepts 'lexicon_bands'.
--   7. `lexicon_backfill_queue(...)`: ready items with a native transcript whose
--      profile predates the loaded version; enrich re-profiles them within the
--      Supadata cap.
--   8. Grants: lemmas, lemma_forms and staging are service role only — no
--      client role can read them (RLS on, every client privilege revoked);
--      every function here is service role only. `videos` stays client-readable
--      (ready rows, 0003): its new columns hold ids and bands only.
--
-- Nothing is loaded here: no word list is part of this migration or the repo.
--
-- Rollback: drop the functions below, drop index videos_lemma_ids_gin, drop the
-- added videos columns, restore videos_rarity_proxy_check to
-- ('frequency_list', 'long_words'), drop tables lexicon_stage_forms,
-- lexicon_stage_lemmas, lemma_forms and lemmas, drop column languages.band_edges.

begin;

-- ---------------------------------------------------------------------------
-- 1. Band edges per language.
create or replace function public.lexicon_edges_ok(p_edges integer[]) returns boolean
language sql immutable parallel safe
set search_path = public
as $$
  select p_edges is null or (
    cardinality(p_edges) between 1 and 7
    and not exists (select 1 from unnest(p_edges) e where e is null or e <= 0)
    and not exists (
      select 1 from generate_subscripts(p_edges, 1) i
      where i > 1 and p_edges[i] <= p_edges[i - 1]
    )
  );
$$;

alter table public.languages add column if not exists band_edges integer[];
alter table public.languages drop constraint if exists languages_band_edges_check;
alter table public.languages add constraint languages_band_edges_check check (public.lexicon_edges_ok(band_edges));
-- French: CONFIG.languages.fr.bandEdges (vocabulary plan §3.7; build plan §2.3).
update public.languages set band_edges = '{500,1000,2000,3000,5000,8000,12000}'
 where code = 'fr' and band_edges is null;

-- The band of a coverage rank: 1 up to edges[1], …, cardinality + 1 beyond the last edge.
-- Mirrors lexicon.ts `bandForLemmaRank`.
create or replace function public.lexicon_band(p_rank integer, p_edges integer[]) returns smallint
language sql immutable parallel safe
set search_path = public
as $$
  select case when p_rank is null or p_edges is null then null
              else least(8, 1 + (select count(*) from unnest(p_edges) e where e < p_rank))::smallint end;
$$;

-- ---------------------------------------------------------------------------
-- 2. lemmas
create table if not exists public.lemmas (
  id              integer generated always as identity primary key,
  language        text not null references public.languages (code),
  lemma           text not null check (btrim(lemma) <> '' and lemma = lower(lemma)),
  pos             text not null default 'X'
                  check (pos in ('NOUN', 'ADJ', 'VERB', 'AUX', 'DET', 'PRON', 'ADP', 'ADV', 'CONJ', 'NUM', 'INTJ', 'X')),
  rank            integer check (rank > 0),           -- coverage rank (raw subtitle rank): SERVER ONLY
  teaching_rank   integer check (teaching_rank > 0),  -- reviewed teaching order; null = never taught proactively
  book_rank       integer check (book_rank > 0),      -- written-text rank (reading difficulty), when the source has one
  band            smallint not null check (band between 1 and 8),
  flags           text[] not null default '{}'
                  check (flags <@ array['vulgar', 'name', 'artefact', 'teaching_hold']::text[]),
  syllables       smallint check (syllables > 0),
  lexicon_version smallint not null check (lexicon_version > 0),
  retired_at      timestamptz,                        -- dropped by a later version: id kept for ever
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  unique (language, lemma)
);
create index if not exists lemmas_language_band_idx on public.lemmas (language, band) where retired_at is null;
create index if not exists lemmas_language_teaching_idx on public.lemmas (language, teaching_rank) where teaching_rank is not null;

drop trigger if exists lemmas_set_updated_at on public.lemmas;
create trigger lemmas_set_updated_at before update on public.lemmas
  for each row execute function public.clip_pool_set_updated_at();

-- ---------------------------------------------------------------------------
-- 3. lemma_forms
create table if not exists public.lemma_forms (
  language  text not null references public.languages (code),
  form      text not null check (form <> '' and form = lower(form)),
  lemma_id  integer not null references public.lemmas (id) on delete cascade,
  share     real not null check (share >= 0 and share <= 1),  -- this reading's share of the form's frequency
  pos       text not null default 'X'
            check (pos in ('NOUN', 'ADJ', 'VERB', 'AUX', 'DET', 'PRON', 'ADP', 'ADV', 'CONJ', 'NUM', 'INTJ', 'X')),
  syllables smallint check (syllables > 0),                    -- of this surface form
  primary key (language, form, lemma_id)
);
create index if not exists lemma_forms_lemma_idx on public.lemma_forms (lemma_id);

-- ---------------------------------------------------------------------------
-- 4. Staging and apply. The loader \copy-es the build tool's TSVs here.
create unlogged table if not exists public.lexicon_stage_lemmas (
  language  text not null,
  lemma     text not null,
  pos       text,
  rank      integer,
  book_rank integer,
  flags     text,       -- comma-separated reviewed flags, empty for none
  syllables smallint
);
create unlogged table if not exists public.lexicon_stage_forms (
  language  text not null,
  form      text not null,
  lemma     text not null,
  share     real not null,
  pos       text,
  syllables smallint
);

create or replace function public.lexicon_apply(p_language text, p_version smallint, p_hold_bands integer default 1)
returns jsonb
language plpgsql
set search_path = public
as $$
declare
  v_edges   integer[];
  v_current smallint;
  v_lemmas  integer;
  v_forms   integer;
  v_retired integer;
  v_orphans integer;
begin
  select band_edges, lexicon_version into v_edges, v_current from languages where code = p_language;
  if not found then raise exception 'lexicon_apply: language % is not in languages', p_language; end if;
  if v_edges is null then raise exception 'lexicon_apply: language % has no band_edges', p_language; end if;
  if p_version is null or p_version < 1 then raise exception 'lexicon_apply: version must be positive'; end if;
  if v_current is not null and p_version < v_current then
    raise exception 'lexicon_apply: version % is older than the loaded %', p_version, v_current;
  end if;
  if p_hold_bands is null or p_hold_bands < 0 then raise exception 'lexicon_apply: hold bands must be >= 0'; end if;

  select count(*) into v_lemmas from lexicon_stage_lemmas where language = p_language;
  if v_lemmas = 0 then raise exception 'lexicon_apply: nothing staged for %', p_language; end if;
  if exists (select 1 from lexicon_stage_lemmas where language = p_language group by lemma having count(*) > 1) then
    raise exception 'lexicon_apply: a lemma is staged twice for %', p_language;
  end if;
  select count(*) into v_orphans
    from lexicon_stage_forms f
   where f.language = p_language
     and not exists (select 1 from lexicon_stage_lemmas l where l.language = p_language and l.lemma = f.lemma);
  if v_orphans > 0 then raise exception 'lexicon_apply: % staged forms name no staged lemma', v_orphans; end if;

  -- Lemmas: upsert on (language, lemma) — an existing lemma keeps its id; a returning one is un-retired.
  insert into lemmas as m (language, lemma, pos, rank, book_rank, band, flags, syllables, lexicon_version, retired_at)
  select p_language, s.lemma, coalesce(nullif(s.pos, ''), 'X'), s.rank, s.book_rank,
         coalesce(lexicon_band(s.rank, v_edges), 8),
         coalesce(array_remove(string_to_array(coalesce(s.flags, ''), ','), ''), '{}'),
         s.syllables, p_version, null
    from lexicon_stage_lemmas s
   where s.language = p_language
  on conflict (language, lemma) do update
     set pos = excluded.pos, rank = excluded.rank, book_rank = excluded.book_rank, band = excluded.band,
         flags = excluded.flags, syllables = excluded.syllables, lexicon_version = excluded.lexicon_version,
         retired_at = null;

  -- Lemmas this version no longer has: retired, never deleted (ids are for ever).
  update lemmas m set retired_at = now(), teaching_rank = null
   where m.language = p_language and m.retired_at is null
     and not exists (select 1 from lexicon_stage_lemmas s where s.language = p_language and s.lemma = m.lemma);
  get diagnostics v_retired = row_count;

  -- Teaching order (vocabulary plan §3.6): coverage order, `teaching_hold` lemmas moved down
  -- p_hold_bands bands, vulgar/name/artefact lemmas left out (null).
  update lemmas m set teaching_rank = null where m.language = p_language;
  with eligible as (
    select id, row_number() over (
             order by band + case when 'teaching_hold' = any (flags) then p_hold_bands else 0 end,
                      rank nulls last, id) as r
      from lemmas
     where language = p_language and retired_at is null
       and not (flags && array['vulgar', 'name', 'artefact']::text[])
  )
  update lemmas m set teaching_rank = e.r from eligible e where m.id = e.id;

  -- Forms: replaced wholesale for the language (they carry no identity of their own).
  delete from lemma_forms where language = p_language;
  -- A form staged twice for one lemma (two parts of speech) becomes one reading: shares add up,
  -- the larger row's part of speech wins.
  insert into lemma_forms (language, form, lemma_id, share, pos, syllables)
  select p_language, f.form, m.id,
         least(1, greatest(0, sum(f.share)))::real,
         (array_agg(coalesce(nullif(f.pos, ''), 'X') order by f.share desc))[1],
         max(f.syllables)
    from lexicon_stage_forms f
    join lemmas m on m.language = p_language and m.lemma = f.lemma
   where f.language = p_language
   group by f.form, m.id;
  get diagnostics v_forms = row_count;

  update languages set lexicon_version = p_version where code = p_language;
  delete from lexicon_stage_forms where language = p_language;
  delete from lexicon_stage_lemmas where language = p_language;
  return jsonb_build_object('language', p_language, 'version', p_version, 'lemmas', v_lemmas,
                            'forms', v_forms, 'retired', v_retired);
end;
$$;

-- ---------------------------------------------------------------------------
-- 5. Lookups for the Edge Functions. No rank column, by design.
create or replace function public.lexicon_lookup(p_language text, p_forms text[])
returns table (form text, lemma_id integer, share real, pos text, band smallint, syllables smallint)
language sql
stable
set search_path = public
as $$
  select f.form, f.lemma_id, f.share, f.pos, m.band, f.syllables
    from lemma_forms f
    join lemmas m on m.id = f.lemma_id
   where f.language = p_language
     and f.form = any (p_forms[1:1000])
     and m.retired_at is null;
$$;

-- The loaded lexicon version of a language, or null when none is loaded.
create or replace function public.lexicon_loaded_version(p_language text) returns smallint
language sql
stable
set search_path = public
as $$
  select l.lexicon_version
    from languages l
   where l.code = p_language
     and exists (select 1 from lemma_forms f where f.language = p_language);
$$;

-- ---------------------------------------------------------------------------
-- 6. The lexical profile on videos.
alter table public.videos
  add column if not exists lemma_ids            integer[],
  add column if not exists lemma_counts         smallint[],
  add column if not exists lemma_bands          smallint[],
  add column if not exists form_map             jsonb,
  add column if not exists freq_profile         real[],
  add column if not exists syllables_per_second real,
  add column if not exists lex_stats            jsonb,
  add column if not exists lexicon_version      smallint,
  add column if not exists lexicon_backfill_at  timestamptz;

alter table public.videos drop constraint if exists videos_lex_profile_check;
alter table public.videos add constraint videos_lex_profile_check check (
  (lemma_ids is null and lemma_counts is null and lemma_bands is null)
  or (lemma_ids is not null and lemma_counts is not null and lemma_bands is not null
      and coalesce(cardinality(lemma_ids), 0) = coalesce(cardinality(lemma_counts), 0)
      and coalesce(cardinality(lemma_ids), 0) = coalesce(cardinality(lemma_bands), 0)
      and lexicon_version is not null)
);
alter table public.videos drop constraint if exists videos_rarity_proxy_check;
alter table public.videos add constraint videos_rarity_proxy_check
  check (rarity_proxy in ('frequency_list', 'long_words', 'lexicon_bands'));

create index if not exists videos_lemma_ids_gin on public.videos using gin (lemma_ids);

-- ---------------------------------------------------------------------------
-- 7. Backfill queue: ready items with a native transcript and an older (or no) profile.
create or replace function public.lexicon_backfill_queue(
  p_language text, p_version smallint, p_limit integer, p_include_shorts boolean, p_retry_days integer
) returns table (
  id text, kind text, duration_seconds integer, clip_start double precision, clip_end double precision, clip_method text
)
language sql
stable
set search_path = public
as $$
  select v.id, v.kind, v.duration_seconds, v.clip_start, v.clip_end, v.clip_method
    from videos v
   where v.language = p_language
     and v.pool_status = 'ready'
     and v.transcript_status = 'native'
     and (v.lexicon_version is null or v.lexicon_version < p_version)
     and (v.lexicon_backfill_at is null or v.lexicon_backfill_at < now() - make_interval(days => greatest(p_retry_days, 0)))
     and (p_include_shorts or v.kind = 'clip')
   order by v.published_at desc nulls last, v.id
   limit greatest(p_limit, 0);
$$;

-- ---------------------------------------------------------------------------
-- 8. Grants: the lexicon is service role only. No client role reads lemmas (ranks) or forms.
alter table public.lemmas               enable row level security;
alter table public.lemma_forms          enable row level security;
alter table public.lexicon_stage_lemmas enable row level security;
alter table public.lexicon_stage_forms  enable row level security;
revoke all on public.lemmas, public.lemma_forms, public.lexicon_stage_lemmas, public.lexicon_stage_forms
  from public, anon, authenticated;

revoke execute on function public.lexicon_edges_ok(integer[]) from public, anon, authenticated;
revoke execute on function public.lexicon_band(integer, integer[]) from public, anon, authenticated;
revoke execute on function public.lexicon_apply(text, smallint, integer) from public, anon, authenticated;
revoke execute on function public.lexicon_lookup(text, text[]) from public, anon, authenticated;
revoke execute on function public.lexicon_loaded_version(text) from public, anon, authenticated;
revoke execute on function public.lexicon_backfill_queue(text, smallint, integer, boolean, integer) from public, anon, authenticated;
grant execute on function public.lexicon_edges_ok(integer[]) to service_role;
grant execute on function public.lexicon_band(integer, integer[]) to service_role;
grant execute on function public.lexicon_apply(text, smallint, integer) to service_role;
grant execute on function public.lexicon_lookup(text, text[]) to service_role;
grant execute on function public.lexicon_loaded_version(text) to service_role;
grant execute on function public.lexicon_backfill_queue(text, smallint, integer, boolean, integer) to service_role;

commit;
