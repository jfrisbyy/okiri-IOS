-- 0015_feed_v2_schedules.sql
--
-- FOR REVIEW ONLY — not applied by any automation. Apply after 0014, and only
-- once the `level_versions` Edge Function is deployed.
--
-- FE-7: the scheduler learns the `level_versions` job (shared level versions of
-- shared originals, CONFIG.levelVersions.runEveryMinutes = 10), and the FE-7
-- tables get their housekeeping. `originals_invoke` (0012) is re-created with
-- the new job in its allow list; the Vault secrets of 0005/0012 are reused.

begin;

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
  if p_function not in ('news_ingest', 'discover_agent', 'level_versions') then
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
where jobname in ('originals-level-versions', 'feed-v2-housekeeping');

select cron.schedule('originals-level-versions', '*/10 * * * *', $$ select public.originals_invoke('level_versions'); $$);

select cron.schedule('feed-v2-housekeeping', '23 5 * * *', $$
  delete from public.news_demand where day < current_date - 30;
  delete from public.judge_verdicts where created_at < now() - interval '180 days';   -- CONFIG.judgeLog.retentionDays (6 months, owner 8 Dec 2026)
  delete from public.original_level_versions where status = 'failed' and updated_at < now() - interval '7 days';
$$);

commit;
