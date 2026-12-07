-- 0012_originals_schedules.sql
--
-- FOR REVIEW ONLY — not applied by any automation. Apply LAST: after 0011, with
-- the news_ingest and discover_agent functions deployed and their secrets set.
--
-- Same mechanism as 0005 (pg_cron + pg_net, shared cron secret, the function
-- answers 202 and works in the background). It reuses the Vault secrets
-- `project_url` and `clip_pool_cron_secret` created for 0005, and the
-- CLIP_POOL_CRON_SECRET function secret: one scheduler credential for every
-- scheduled function.
--
-- Cadence:
--   news_ingest     hourly at :17        (CONFIG.newsIngest.pollMinutes = 60)
--   discover_agent  every 6 hours at :37 (CONFIG.discover.runEveryHours = 6)
--   housekeeping    daily 04:51 UTC      expired originals, rewrite cache, stock cache, usage rows

begin;

create extension if not exists pg_cron;
create extension if not exists pg_net with schema extensions;

create or replace function public.originals_invoke(p_function text)
returns bigint
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_url text;
  v_secret text;
begin
  if p_function not in ('news_ingest', 'discover_agent') then
    raise exception 'originals_invoke: unknown function %', p_function;
  end if;
  select decrypted_secret into v_url from vault.decrypted_secrets where name = 'project_url';
  select decrypted_secret into v_secret from vault.decrypted_secrets where name = 'clip_pool_cron_secret';
  if v_url is null or v_secret is null then
    raise exception 'originals_invoke: Vault secrets project_url / clip_pool_cron_secret are missing';
  end if;
  return net.http_post(
    url := v_url || '/functions/v1/' || p_function,
    headers := jsonb_build_object('Content-Type', 'application/json', 'x-okiri-cron-secret', v_secret),
    body := jsonb_build_object('trigger', 'pg_cron', 'at', now()),
    timeout_milliseconds := 10000
  );
end;
$$;

revoke execute on function public.originals_invoke(text) from public, anon, authenticated;

select cron.unschedule(jobname) from cron.job
where jobname in ('originals-news-ingest', 'originals-discover-agent', 'originals-housekeeping');

select cron.schedule('originals-news-ingest', '17 * * * *', $$ select public.originals_invoke('news_ingest'); $$);
select cron.schedule('originals-discover-agent', '37 */6 * * *', $$ select public.originals_invoke('discover_agent'); $$);

select cron.schedule('originals-housekeeping', '51 4 * * *', $$
  delete from public.originals where expires_at is not null and expires_at < now() - interval '1 day';
  delete from public.rewrite_cache where expires_at < now();
  delete from public.stock_cache where fetched_at < now() - interval '45 days';
  delete from public.rewrite_usage where day < current_date - 7;
  delete from public.daily_counters where day < current_date - 30;
$$);

commit;
