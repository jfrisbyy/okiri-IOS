-- 0020_security_hardening.sql
--
-- FOR REVIEW ONLY — not applied by any automation. Apply after 0019, and BEFORE redeploying
-- the wave-4 security hotfix functions (they call the functions defined in parts 2–5; until
-- this runs, the proxies answer 503 "rate limiter unavailable" and lessons/news fail closed).
--
-- The security hotfix of docs/security-audit-2026-12-08.md, "Fix before beta". Additive and
-- idempotent: every statement can run again, and on the live database part 1 is a no-op.
--
--  1. Mirror of the live migration `security_hardening_20261208` (applied by hand on
--     8 December 2026; docs/deploy-2026-12-08.md, "Update: security hardening applied live"):
--       H2  `translation_cache`: client policies dropped, client grants revoked (the app's
--           cloud read fails softly to its device cache plus a live translation);
--       M3  `events`: the direct REST insert revoked (the `events` function still writes);
--       L1  EXECUTE revoked on `handle_new_user` and `rls_auto_enable`; `search_path = ''`
--           on `handle_new_user` and the two plain trigger functions.
--     Objects that predate the repo migrations (`translation_cache`, `handle_new_user`,
--     `rls_auto_enable`) are touched only when they exist, so a fresh database applies too.
--     NOTE: 0004 still grants INSERT on `events` and creates the two client policies; this
--     file must stay after it.
--  2. C1  `consume_daily_amount`: a weighted daily counter in `daily_counters` (TTS
--     characters, STT bytes, Supadata credits, global call caps), refusing past the cap.
--  3. M2  `try_reserve_llm_spend` / `settle_llm_spend`: the LLM day budget as a real
--     ceiling. A call's estimate is reserved atomically (one advisory lock per day) before
--     the call and corrected to the real cost after it. Two pools: llm-proxy's own line
--     (task 'proxy', CONFIG.security.llmBudget.proxyDailyMicroUsd) and every backend task
--     (CONFIG.costCaps.llmDailyBudgetMicroUsd), so learners' chat never starves the backend.
--  4. H4  `lesson_outcome_votes` + `claim_lesson_outcome`: a lesson outcome needs a signed-in
--     user and counts once per (item, user).
--  5. H5  `news_sources.approved`: the owner's switch that lets news search narrow to an
--     outlet's domain (news_ingest also accepts CONFIG.security.newsOutlets).
--  6. C1  `transcript_cache`: transcript-proxy keeps each fetched transcript (and each "no
--     captions" answer) so one Supadata credit serves every learner, not one per view; with
--     the new 60-credit day this is what keeps captions working in the beta. Storing
--     transcripts is allowed (pass-3 notes, "Transcripts are stored on the server").
--     Pruned daily at 05:37 UTC after CONFIG.proxy.transcript.cacheDays (30).
--
-- Access: every new object is service role only (the Edge Functions).
--
-- Rollback (nothing else depends on it): unschedule 'transcript-cache-purge'; drop the five
-- functions, `lesson_outcome_votes`, `transcript_cache` and the `news_sources.approved`
-- column. Part 1 is never rolled back.

begin;

-- ---------------------------------------------------------------------------
-- 1. Mirror of security_hardening_20261208 (H2, M3, L1).

do $$
begin
  if to_regclass('public.translation_cache') is not null then
    drop policy if exists translation_cache_read   on public.translation_cache;
    drop policy if exists translation_cache_insert on public.translation_cache;
    drop policy if exists translation_cache_update on public.translation_cache;
    revoke all on public.translation_cache from anon, authenticated;
  end if;
end;
$$;

drop policy if exists "Anonymous installs insert events without a user" on public.events;
drop policy if exists "Signed-in clients insert their own events" on public.events;
revoke insert on public.events from anon, authenticated;

do $$
begin
  if to_regprocedure('public.handle_new_user()') is not null then
    revoke execute on function public.handle_new_user() from public, anon, authenticated;
    alter function public.handle_new_user() set search_path = '';
  end if;
  if to_regprocedure('public.rls_auto_enable()') is not null then
    revoke execute on function public.rls_auto_enable() from public, anon, authenticated;
  end if;
  if to_regprocedure('public.ios_progress_snapshots_set_updated_at()') is not null then
    alter function public.ios_progress_snapshots_set_updated_at() set search_path = '';
  end if;
  if to_regprocedure('public.clip_pool_set_updated_at()') is not null then
    alter function public.clip_pool_set_updated_at() set search_path = '';
  end if;
end;
$$;

-- ---------------------------------------------------------------------------
-- 2. C1: weighted daily counters (0011's `daily_counters`; pruned after 30 days by 0012).

create or replace function public.consume_daily_amount(p_kind text, p_day date, p_amount integer, p_cap integer)
returns boolean
language plpgsql
set search_path = public
as $$
declare
  v integer;
begin
  if p_amount is null or p_cap is null or p_amount <= 0 or p_amount > p_cap then
    return false;
  end if;
  insert into public.daily_counters as c (kind, day, used)
  values (p_kind, p_day, p_amount)
  on conflict (kind, day) do update
    set used = c.used + p_amount
    where c.used + p_amount <= p_cap
  returning used into v;
  return v is not null;
end;
$$;

-- ---------------------------------------------------------------------------
-- 3. M2: the LLM day budget as a real ceiling (0011's `llm_ledger`).

-- Books `p_micro_usd` for one call of `p_task` when the day's spend in the task's pool stays
-- within `p_budget`. Pools: task 'proxy' (llm-proxy) alone; every other task together.
create or replace function public.try_reserve_llm_spend(p_day date, p_task text, p_micro_usd bigint, p_budget bigint)
returns boolean
language plpgsql
set search_path = public
as $$
declare
  v_spent bigint;
begin
  if p_micro_usd is null or p_micro_usd < 0 or p_budget is null then
    return false;
  end if;
  -- Serialise reservations for the day (as try_reserve_youtube_units does).
  perform pg_advisory_xact_lock(hashtext('llm-budget:' || p_day::text));
  select coalesce(sum(micro_usd), 0) into v_spent
    from public.llm_ledger
    where day = p_day and ((task = 'proxy') = (p_task = 'proxy'));
  if v_spent + p_micro_usd > p_budget then
    return false;
  end if;
  insert into public.llm_ledger as l (day, task, calls, micro_usd, prompt_tokens, completion_tokens)
  values (p_day, p_task, 1, p_micro_usd, 0, 0)
  on conflict (day, task) do update
    set calls = l.calls + 1,
        micro_usd = l.micro_usd + excluded.micro_usd;
  return true;
end;
$$;

-- Corrects a reservation to the real cost (the delta may be negative) and adds the tokens.
create or replace function public.settle_llm_spend(
  p_day date, p_task text, p_delta_micro_usd bigint, p_prompt_tokens bigint, p_completion_tokens bigint
) returns void
language sql
set search_path = public
as $$
  insert into public.llm_ledger as l (day, task, calls, micro_usd, prompt_tokens, completion_tokens)
  values (p_day, p_task, 0, greatest(coalesce(p_delta_micro_usd, 0), 0),
          greatest(coalesce(p_prompt_tokens, 0), 0), greatest(coalesce(p_completion_tokens, 0), 0))
  on conflict (day, task) do update
    set micro_usd = greatest(l.micro_usd + coalesce(p_delta_micro_usd, 0), 0),
        prompt_tokens = l.prompt_tokens + greatest(coalesce(p_prompt_tokens, 0), 0),
        completion_tokens = l.completion_tokens + greatest(coalesce(p_completion_tokens, 0), 0);
$$;

-- ---------------------------------------------------------------------------
-- 4. H4: one outcome per (item, signed-in user).

create table if not exists public.lesson_outcome_votes (
  item_id    uuid not null references public.lesson_library (id) on delete cascade,
  user_id    uuid not null references auth.users (id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (item_id, user_id)
);
create index if not exists lesson_outcome_votes_user_idx on public.lesson_outcome_votes (user_id);
alter table public.lesson_outcome_votes enable row level security;
revoke all on public.lesson_outcome_votes from anon, authenticated;

-- True only for the first outcome of this user on this (existing) item.
create or replace function public.claim_lesson_outcome(p_item_id uuid, p_user_id uuid)
returns boolean
language sql
set search_path = public
as $$
  with ins as (
    insert into public.lesson_outcome_votes (item_id, user_id)
    select id, p_user_id from public.lesson_library where id = p_item_id
    on conflict do nothing
    returning 1
  )
  select exists (select 1 from ins);
$$;

-- ---------------------------------------------------------------------------
-- 5. H5: the owner's approval of an outlet for domain-narrowed news search.

alter table public.news_sources add column if not exists approved boolean not null default false;

-- ---------------------------------------------------------------------------
-- 6. C1: the shared transcript cache (service role only).

create table if not exists public.transcript_cache (
  endpoint   text not null check (endpoint in ('transcript', 'transcript/translate')),
  video_id   text not null check (video_id ~ '^[A-Za-z0-9_-]{11}$'),
  lang       text not null check (lang ~ '^[a-z]{2,3}$'),
  status     smallint not null check (status in (200, 404)),
  body       text not null default '' check (length(body) <= 2000000),   -- CONFIG.proxy.transcript.maxCachedBytes
  fetched_at timestamptz not null default now(),
  primary key (endpoint, video_id, lang)
);
alter table public.transcript_cache enable row level security;
revoke all on public.transcript_cache from anon, authenticated;

create or replace function public.purge_transcript_cache()
returns integer
language plpgsql
set search_path = public
as $$
declare
  v_count integer;
begin
  delete from public.transcript_cache where fetched_at < now() - interval '30 days';   -- CONFIG.proxy.transcript.cacheDays
  get diagnostics v_count = row_count;
  return v_count;
end;
$$;

select cron.unschedule(jobname) from cron.job where jobname = 'transcript-cache-purge';
select cron.schedule('transcript-cache-purge', '37 5 * * *', $$ select public.purge_transcript_cache(); $$);

-- ---------------------------------------------------------------------------
-- Grants: service role only.

revoke execute on function public.consume_daily_amount(text, date, integer, integer) from public, anon, authenticated;
revoke execute on function public.try_reserve_llm_spend(date, text, bigint, bigint) from public, anon, authenticated;
revoke execute on function public.settle_llm_spend(date, text, bigint, bigint, bigint) from public, anon, authenticated;
revoke execute on function public.claim_lesson_outcome(uuid, uuid) from public, anon, authenticated;
revoke execute on function public.purge_transcript_cache() from public, anon, authenticated;

grant execute on function public.consume_daily_amount(text, date, integer, integer) to service_role;
grant execute on function public.try_reserve_llm_spend(date, text, bigint, bigint) to service_role;
grant execute on function public.settle_llm_spend(date, text, bigint, bigint, bigint) to service_role;
grant execute on function public.claim_lesson_outcome(uuid, uuid) to service_role;
grant all on public.lesson_outcome_votes to service_role;
grant all on public.transcript_cache to service_role;

commit;

-- Checks after apply (as the owner, in the SQL editor):
--   select public.consume_daily_amount('check', current_date, 5, 10);   -- true
--   select public.consume_daily_amount('check', current_date, 6, 10);   -- false (5 + 6 > 10)
--   delete from public.daily_counters where kind = 'check';
--   select public.try_reserve_llm_spend(current_date, 'check', 1, 0);   -- false (over a zero budget)
--   select has_function_privilege('anon', 'public.claim_lesson_outcome(uuid, uuid)', 'execute'); -- false
--   select column_name from information_schema.columns where table_name = 'news_sources' and column_name = 'approved';
