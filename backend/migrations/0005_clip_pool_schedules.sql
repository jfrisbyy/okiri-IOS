-- 0005_clip_pool_schedules.sql
--
-- FOR REVIEW ONLY — not applied by any automation. Apply LAST: after 0002–0004
-- are applied, the six Edge Functions are deployed, and the secrets below exist.
--
-- Scheduling: pg_cron + pg_net (Supabase's documented way to schedule Edge
-- Functions; the dashboard's Integrations → Cron page shows these same jobs).
-- Chosen over an external scheduler because the schedule then lives in the
-- database next to the data it governs, is versioned here for review, and needs
-- no new vendor. Each job POSTs to its function with the shared cron secret;
-- the function answers 202 at once and works in the background, so pg_net's
-- HTTP timeout never cuts a run.
--
-- BEFORE applying, the owner creates two Vault secrets in the SQL editor
-- (values are NOT in this file):
--   select vault.create_secret('https://<project-ref>.supabase.co', 'project_url');
--   select vault.create_secret('<the same random value as the CLIP_POOL_CRON_SECRET function secret>',
--                              'clip_pool_cron_secret');

begin;

create extension if not exists pg_cron;
create extension if not exists pg_net with schema extensions;

-- Invokes one clip-pool function. SECURITY DEFINER so cron can read Vault;
-- callable by no client role.
create or replace function public.clip_pool_invoke(p_function text)
returns bigint
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_url text;
  v_secret text;
begin
  if p_function not in ('ingest', 'enrich', 'refresh') then
    raise exception 'clip_pool_invoke: unknown function %', p_function;
  end if;
  select decrypted_secret into v_url from vault.decrypted_secrets where name = 'project_url';
  select decrypted_secret into v_secret from vault.decrypted_secrets where name = 'clip_pool_cron_secret';
  if v_url is null or v_secret is null then
    raise exception 'clip_pool_invoke: Vault secrets project_url / clip_pool_cron_secret are missing';
  end if;
  return net.http_post(
    url := v_url || '/functions/v1/' || p_function,
    headers := jsonb_build_object(
      'Content-Type', 'application/json',
      'x-okiri-cron-secret', v_secret
    ),
    body := jsonb_build_object('trigger', 'pg_cron', 'at', now()),
    timeout_milliseconds := 10000
  );
end;
$$;

revoke execute on function public.clip_pool_invoke(text) from public, anon, authenticated;

-- Remove earlier versions of these jobs so re-applying is safe.
select cron.unschedule(jobname) from cron.job
where jobname in ('clip-pool-ingest', 'clip-pool-enrich', 'clip-pool-refresh', 'clip-pool-housekeeping');

-- Ingest: hourly at :07. Each run is capped (channels, searches, time); the
-- daily YouTube budget in quota_ledger is what really bounds a day.
select cron.schedule('clip-pool-ingest', '7 * * * *', $$ select public.clip_pool_invoke('ingest'); $$);

-- Enrich: every 10 minutes, a few dozen transcripts per run, capped per day.
select cron.schedule('clip-pool-enrich', '*/10 * * * *', $$ select public.clip_pool_invoke('enrich'); $$);

-- Refresh: daily at 03:23 UTC (re-fetch metadata older than ~27 days, delete what is gone).
select cron.schedule('clip-pool-refresh', '23 3 * * *', $$ select public.clip_pool_invoke('refresh'); $$);

-- Housekeeping in SQL alone: expired cache entries and pg_cron's own history.
select cron.schedule('clip-pool-housekeeping', '41 4 * * *', $$
  delete from public.search_cache where expires_at < now() - interval '1 day';
  delete from cron.job_run_details where end_time < now() - interval '14 days';
$$);

commit;

-- Verification (run manually):
--   select jobname, schedule, active from cron.job where jobname like 'clip-pool-%';
--   select public.clip_pool_invoke('ingest');            -- returns a pg_net request id
--   select status_code, content from net._http_response order by created desc limit 5;  -- 202 {"job":"ingest","accepted":true}
--   select * from public.ingest_runs order by id desc limit 5;
-- Pause everything:  update cron.job set active = false where jobname like 'clip-pool-%';
