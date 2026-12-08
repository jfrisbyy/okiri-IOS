-- 0025_video_captions.sql
--
-- FOR REVIEW ONLY — not applied by any automation. Apply before deploying the `captions`
-- function and the enrich version that stores captions (docs/captions-for-everyone.md).
-- Numbered 0025 because 0020–0024 belong to another in-progress wave; it depends only on
-- 0002 (`videos`), 0005 (pg_cron) and 0011 (`daily_counters`, `consume_daily_counter`), so it
-- can be applied before or after 0020–0024.
--
-- Shared captions: a learner starts signed out, and the app's only caption path
-- (`transcript-proxy`) needs a signed-in user, so signed-out learners saw no captions at all.
-- The server already fetches each pool video's native transcript once (enrich, Supadata); this
-- keeps the timed segments so the `captions` function can serve them to everyone.
--
--  1. `video_captions`: one row per (pool video, language). `segments` is a JSON array of
--     {start, dur, text} in seconds; `source` says what the fetch found ('native' lines, 'none' =
--     no native captions, 'unavailable' = video gone or restricted); `expires_at` is when the
--     function fetches it again (CONFIG.captions.*Ttl*). Rows go with their video (on delete
--     cascade), so only pool videos ever have captions here.
--     RLS on with NO client policy: only the service role (the Edge Functions) reads or writes it.
--  2. `prune_video_captions()`: deletes rows expired for more than 30 days and the per-IP
--     counters of the `captions` function (`daily_counters` kinds 'captions_ip:%', day-salted
--     hashes, never an address) older than yesterday. Scheduled daily at 05:41 UTC.
--
-- Additive and idempotent: create-if-not-exists, create-or-replace, unschedule-then-schedule.
-- Nothing existing is altered or deleted on apply.

begin;

create table if not exists public.video_captions (
  video_id   text not null references public.videos (id) on delete cascade,
  lang       text not null check (lang ~ '^[a-z]{2,3}$'),
  segments   jsonb not null default '[]'::jsonb check (jsonb_typeof(segments) = 'array'),
  source     text not null check (source in ('native', 'none', 'unavailable')),
  track_lang text,                                    -- the track's reported language ('fr', 'fr-CA')
  fetched_at timestamptz not null default now(),
  expires_at timestamptz,
  primary key (video_id, lang)
);

create index if not exists video_captions_expires_idx on public.video_captions (expires_at);

alter table public.video_captions enable row level security;
revoke all on public.video_captions from anon, authenticated;
grant select, insert, update, delete on public.video_captions to service_role;

create or replace function public.prune_video_captions()
returns integer
language plpgsql
set search_path = public
as $$
declare
  v_captions integer;
  v_counters integer;
begin
  delete from public.video_captions where expires_at < now() - interval '30 days';
  get diagnostics v_captions = row_count;
  delete from public.daily_counters where kind like 'captions_ip:%' and day < current_date - 1;
  get diagnostics v_counters = row_count;
  return v_captions + v_counters;
end;
$$;

revoke all on function public.prune_video_captions() from public, anon, authenticated;
grant execute on function public.prune_video_captions() to service_role;

select cron.unschedule(jobname) from cron.job where jobname = 'video-captions-prune';
select cron.schedule('video-captions-prune', '41 5 * * *', $$ select public.prune_video_captions(); $$);

commit;

-- Verification (run manually; the SQL editor runs as postgres, so switch role for the RLS checks):
--   select count(*) from public.video_captions;                                    -- 0 right after apply
--   select relrowsecurity from pg_class where oid = 'public.video_captions'::regclass;   -- true
--   select count(*) from pg_policies where tablename = 'video_captions';            -- 0 (service role only)
--   select jobname, schedule from cron.job where jobname = 'video-captions-prune';  -- 41 5 * * *
--   set role anon;
--   select * from public.video_captions;                                           -- ERROR: permission denied
--   reset role;
--   set role authenticated;
--   select * from public.video_captions;                                           -- ERROR: permission denied
--   reset role;
-- After enrich runs (or the backfill in docs/captions-for-everyone.md):
--   select source, count(*), sum(jsonb_array_length(segments)) as lines
--   from public.video_captions group by source;
--   select v.transcript_status, count(*) filter (where c.video_id is null) as without_captions, count(*)
--   from public.videos v left join public.video_captions c on c.video_id = v.id and c.lang = v.language
--   where v.pool_status = 'ready' group by 1;
--   select * from public.daily_counters where kind = 'captions_on_demand' order by day desc limit 7;
--   select * from public.quota_ledger where provider = 'supadata' and kind = 'captions' order by day desc limit 7;
