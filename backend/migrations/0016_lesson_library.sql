-- 0016_lesson_library.sql
--
-- FOR REVIEW ONLY — not applied by any automation. Apply after 0014 (it names the
-- run log's job list as 0014 leaves it), and only once the `lessons` and
-- `lesson_starter` Edge Functions are ready to deploy.
--
-- The shared lesson library (wave 2; pass-3 notes, 8 December 2026: "Lessons are
-- generated, not hand-built per language", "Reuse or regenerate", "Comprehension
-- checks on media"):
--
--  1. `lesson_library`: every generated item that passed the rule checks and the
--     judge (micro lessons, full-lesson item sets, word, phrase and scenario packs,
--     comprehension checks), keyed by type, concept or targets, level, native
--     language, theme, source and target language, with its quality prior (the
--     judge's score) and outcome counts. No user id: a personal item is only
--     flagged `personal` so shared tiers never get it.
--  2. `lesson_candidates(...)`: the rows one fit lookup scores (same language and
--     type, the level and its neighbours, not retired; then the concept, the
--     targets, the theme or the source). The scoring itself is in
--     `_shared/lesson_fit.ts`.
--  3. `record_lesson_outcome(...)` adds one outcome atomically and returns the row;
--     `mark_lesson_served(...)` counts a serve. Promotion and retirement are
--     decided in `_shared/lesson_quality.ts` and written back as `status`.
--  4. `lesson_rejections`: generated items that failed (parse, rules or judge) with
--     their problems — training data for the generator and a smaller judge.
--  5. The run log learns the `lesson_starter` job.
--
-- Access: service role only (the Edge Functions).
--
-- Rollback: drop the functions and the two tables; re-add the 0014 job list.

-- ---------------------------------------------------------------------------
-- 1. The library.
create table if not exists public.lesson_library (
  id               uuid primary key,
  type             text not null check (type in ('micro_lesson', 'lesson_set', 'word_pack', 'phrase_pack', 'scenario_pack', 'comprehension_check')),
  language         text not null check (language ~ '^[a-z]{2,3}$'),
  native_language  text check (native_language is null or native_language ~ '^[a-z]{2,3}$'),
  level            text not null check (level in ('A1', 'A2', 'B1', 'B2', 'C1', 'C2')),
  concept_id       text check (concept_id is null or concept_id ~ '^[a-z0-9][a-z0-9_-]{0,59}$'),
  targets          text[] not null default '{}' check (cardinality(targets) <= 12),
  theme            text check (theme is null or theme ~ '^[a-z0-9][a-z0-9_-]{0,59}$'),
  source_ref       text check (source_ref is null or length(source_ref) <= 120),
  source_hash      text check (source_hash is null or source_hash ~ '^[0-9a-f]{64}$'),
  personal         boolean not null default false,
  status           text not null default 'active' check (status in ('active', 'promoted', 'retired')),
  item             jsonb not null check (jsonb_typeof(item) = 'object' and pg_column_size(item) <= 65536),
  prompt_version   smallint not null,
  writer_model     text,
  judge_model      text,
  judge_score      real not null check (judge_score between 0 and 1),
  judge_issues     jsonb not null default '[]'::jsonb check (jsonb_typeof(judge_issues) = 'array' and pg_column_size(judge_issues) <= 8192),
  n                integer not null default 0,
  completed        integer not null default 0,
  answered         integer not null default 0,
  correct          integer not null default 0,
  close_enough     integer not null default 0,
  retention_checks integer not null default 0,
  retained         integer not null default 0,
  reports          integer not null default 0,
  served           integer not null default 0,
  created_at       timestamptz not null default now(),
  updated_at       timestamptz not null default now(),
  check ((type = 'comprehension_check') = (source_ref is not null))
);
create index if not exists lesson_library_concept_idx
  on public.lesson_library (language, type, concept_id, level) where status <> 'retired';
create index if not exists lesson_library_targets_idx
  on public.lesson_library using gin (targets) where status <> 'retired';
create index if not exists lesson_library_source_idx
  on public.lesson_library (language, source_ref, level) where source_ref is not null and status <> 'retired';
create index if not exists lesson_library_theme_idx
  on public.lesson_library (language, type, theme, level) where theme is not null and status <> 'retired';

-- ---------------------------------------------------------------------------
-- 2. The rows one fit lookup scores. Personal items are returned too: the scorer
--    rules them out for shared tiers (it knows the caller's tier; SQL does not).
create or replace function public.lesson_candidates(
  p_language text, p_type text, p_levels text[], p_concept_id text, p_targets text[], p_source_ref text, p_limit integer
)
returns setof public.lesson_library
language sql
stable
set search_path = public
as $$
  select l.*
  from public.lesson_library l
  where l.language = p_language
    and l.type = p_type
    and l.level = any (coalesce(p_levels, '{}'))
    and l.status <> 'retired'
    and case
          when p_source_ref is not null then l.source_ref = p_source_ref
          when cardinality(coalesce(p_targets, '{}')) > 0 then l.targets && p_targets or (p_concept_id is not null and l.concept_id = p_concept_id)
          when p_concept_id is not null then l.concept_id = p_concept_id
          else true
        end
  order by (l.status = 'promoted') desc, l.judge_score desc, l.created_at desc
  limit greatest(1, least(coalesce(p_limit, 60), 200));
$$;

-- ---------------------------------------------------------------------------
-- 3. Outcomes and serves.
create or replace function public.record_lesson_outcome(
  p_id uuid, p_completed boolean, p_answered integer, p_correct integer, p_close_enough integer, p_retained boolean, p_report boolean
)
returns setof public.lesson_library
language sql
set search_path = public
as $$
  update public.lesson_library
  set n = n + 1,
      completed = completed + (case when p_completed then 1 else 0 end),
      answered = answered + greatest(0, least(coalesce(p_answered, 0), 100)),
      correct = correct + greatest(0, least(coalesce(p_correct, 0), 100)),
      close_enough = close_enough + greatest(0, least(coalesce(p_close_enough, 0), 100)),
      retention_checks = retention_checks + (case when p_retained is null then 0 else 1 end),
      retained = retained + (case when p_retained then 1 else 0 end),
      reports = reports + (case when p_report then 1 else 0 end),
      updated_at = now()
  where id = p_id
  returning *;
$$;

create or replace function public.mark_lesson_served(p_id uuid)
returns void
language sql
set search_path = public
as $$
  update public.lesson_library set served = served + 1 where id = p_id;
$$;

-- ---------------------------------------------------------------------------
-- 4. Rejections (training data; no user id).
create table if not exists public.lesson_rejections (
  id             bigint generated always as identity primary key,
  created_at     timestamptz not null default now(),
  type           text not null,
  language       text not null check (language ~ '^[a-z]{2,3}$'),
  level          text not null check (level in ('A1', 'A2', 'B1', 'B2', 'C1', 'C2')),
  concept_id     text,
  stage          text not null check (stage in ('parse', 'rules', 'judge')),
  problems       jsonb not null default '[]'::jsonb check (jsonb_typeof(problems) = 'array' and pg_column_size(problems) <= 16384),
  writer_model   text,
  judge_model    text,
  prompt_version smallint,
  candidate      text check (candidate is null or length(candidate) <= 12000)
);
create index if not exists lesson_rejections_time_idx on public.lesson_rejections (created_at desc);

-- Keeps six months of rejections (owner, 8 December 2026, night: "kept 6 months, like fact-check
-- records"; CONFIG.retention.lessonRejectionsDays). Already-deployed databases get the same
-- definition and a daily schedule from 0019.
create or replace function public.purge_lesson_rejections()
returns integer
language plpgsql
set search_path = public
as $$
declare
  v_count integer;
begin
  delete from public.lesson_rejections where created_at < now() - interval '180 days';   -- CONFIG.retention.lessonRejectionsDays
  get diagnostics v_count = row_count;
  return v_count;
end;
$$;

-- ---------------------------------------------------------------------------
-- 5. The run log learns the starter-set job.
alter table public.ingest_runs drop constraint if exists ingest_runs_job_check;
alter table public.ingest_runs add constraint ingest_runs_job_check
  check (job in ('ingest', 'enrich', 'refresh', 'news_ingest', 'discover_agent', 'level_versions', 'lesson_starter'));

-- ---------------------------------------------------------------------------
-- 6. RLS and grants: service role only.
alter table public.lesson_library    enable row level security;
alter table public.lesson_rejections enable row level security;
revoke all on public.lesson_library, public.lesson_rejections from anon, authenticated;
revoke all on function public.lesson_candidates(text, text, text[], text, text[], text, integer) from public, anon, authenticated;
revoke all on function public.record_lesson_outcome(uuid, boolean, integer, integer, integer, boolean, boolean) from public, anon, authenticated;
revoke all on function public.mark_lesson_served(uuid) from public, anon, authenticated;
revoke all on function public.purge_lesson_rejections() from public, anon, authenticated;
