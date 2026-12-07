-- 0003_clip_pool_rls.sql
--
-- FOR REVIEW ONLY — not applied by any automation. Apply after 0002.
--
-- Who may do what:
--   • Clients (anon and authenticated) may READ the ready pool (public YouTube
--     metadata plus our clip windows and estimates). Nothing else of the pool.
--   • Only the service role (the Edge Functions) writes the pool, the bank,
--     the caches, the ledger and the run log. The service role bypasses RLS;
--     every other role gets no policy and no grant on those tables.
--   • Measurement (`events`, 0004) has its own insert-only policies there.
--   • The SQL helper functions are callable by the service role only: Supabase
--     exposes public-schema functions through the REST API, so EXECUTE is
--     revoked from public, anon and authenticated explicitly.

begin;

-- Enable RLS on every clip-pool table (no policy = no access for clients).
alter table public.channels        enable row level security;
alter table public.videos          enable row level security;
alter table public.rejected_videos enable row level security;
alter table public.query_bank      enable row level security;
alter table public.chart_state     enable row level security;
alter table public.search_cache    enable row level security;
alter table public.search_usage    enable row level security;
alter table public.quota_ledger    enable row level security;
alter table public.ingest_runs     enable row level security;
alter table public.word_frequency  enable row level security;

-- Defence in depth: Supabase's default privileges grant clients every table in
-- public; take them back, then grant only what a policy below allows.
revoke all on public.channels, public.videos, public.rejected_videos, public.query_bank,
              public.chart_state, public.search_cache, public.search_usage,
              public.quota_ledger, public.ingest_runs, public.word_frequency
  from anon, authenticated;
revoke all on public.channel_review_queue, public.popular_learner_queries from anon, authenticated;

-- The pool is readable by clients, ready rows only.
grant select on public.videos to anon, authenticated;

drop policy if exists "Clients read the ready pool" on public.videos;
create policy "Clients read the ready pool"
  on public.videos
  for select
  to anon, authenticated
  using (pool_status = 'ready');

-- Helper functions: service role only.
revoke execute on function public.record_quota_usage(date, text, text, integer, integer) from public, anon, authenticated;
revoke execute on function public.try_reserve_youtube_units(date, text, integer, integer, integer) from public, anon, authenticated;
revoke execute on function public.consume_search_allowance(uuid, date, integer) from public, anon, authenticated;
revoke execute on function public.upsert_pool_videos(jsonb) from public, anon, authenticated;
revoke execute on function public.apply_video_refresh(jsonb) from public, anon, authenticated;
revoke execute on function public.enrich_queue(integer, boolean) from public, anon, authenticated;
revoke execute on function public.feed_candidates(text, text[], smallint, smallint, text[], text[], integer) from public, anon, authenticated;
revoke execute on function public.search_pool(text, text, integer) from public, anon, authenticated;
revoke execute on function public.touch_search_cache(text, text) from public, anon, authenticated;
revoke execute on function public.clip_pool_set_updated_at() from public, anon, authenticated;

grant execute on function public.record_quota_usage(date, text, text, integer, integer) to service_role;
grant execute on function public.try_reserve_youtube_units(date, text, integer, integer, integer) to service_role;
grant execute on function public.consume_search_allowance(uuid, date, integer) to service_role;
grant execute on function public.upsert_pool_videos(jsonb) to service_role;
grant execute on function public.apply_video_refresh(jsonb) to service_role;
grant execute on function public.enrich_queue(integer, boolean) to service_role;
grant execute on function public.feed_candidates(text, text[], smallint, smallint, text[], text[], integer) to service_role;
grant execute on function public.search_pool(text, text, integer) to service_role;
grant execute on function public.touch_search_cache(text, text) to service_role;

commit;

-- Verification (run manually; the SQL editor runs as postgres, so switch role):
--   set role anon;
--   select count(*) from public.videos;                 -- only ready rows
--   insert into public.videos (id) values ('aaaaaaaaaaa'); -- ERROR: permission denied
--   select * from public.quota_ledger;                  -- ERROR: permission denied
--   select public.record_quota_usage(current_date, 'youtube', 'x', 1, 0); -- ERROR: permission denied
--   reset role;
