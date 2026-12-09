-- 24-hour push, session 4: assertions on migration 0037 (run by run_reliability_check.sh). Synthetic data only.
\set ON_ERROR_STOP 1
\pset tuples_only on
\pset format unaligned

create or replace function pg_temp.expect(label text, got anyelement, want anyelement) returns void
language plpgsql as $$
begin
  if got is distinct from want then
    raise exception 'FAIL %: got %, want %', label, got, want;
  end if;
  raise notice 'ok   %', label;
end $$;

-- Alerts: raised once per open key, bumped while open, raised again after resolution.
select pg_temp.expect('new alert', public.raise_ops_alert('provider_402', 'warning', 'openrouter primary out of credits', '{"a":1}', 'provider:openrouter:primary:402'), true);
select pg_temp.expect('same key while open: not new', public.raise_ops_alert('provider_402', 'critical', 'again', '{"a":2}', 'provider:openrouter:primary:402'), false);
select pg_temp.expect('one open row', (select count(*) from public.ops_alerts where resolved_at is null), 1::bigint);
select pg_temp.expect('seen twice, escalated', (select seen_count::text || severity from public.ops_alerts), '2critical');
select pg_temp.expect('other key', public.raise_ops_alert('health', 'warning', 'x', null, 'health:openrouter_credit'), true);
select pg_temp.expect('resolve all provider: but one still failing', public.resolve_ops_alerts('provider:', array['provider:x']), 1);
select pg_temp.expect('health alert untouched', (select resolved_at is null from public.ops_alerts where dedupe_key = 'health:openrouter_credit'), true);
select pg_temp.expect('still failing stays open', public.resolve_ops_alerts('health:', array['health:openrouter_credit']), 0);
select pg_temp.expect('raised again after resolution', public.raise_ops_alert('provider_402', 'warning', 'back', '{}', 'provider:openrouter:primary:402'), true);

-- settle_llm_spend counts settlements; reservations count calls.
select public.try_reserve_llm_spend(current_date, 'piece', 1000, 5000000);
select public.try_reserve_llm_spend(current_date, 'piece', 1000, 5000000);
select public.settle_llm_spend(current_date, 'piece', -200, 10, 20);
select public.try_reserve_llm_spend(current_date, 'proxy', 50, 5000000);
select public.settle_llm_spend(current_date, 'proxy', 0, 1, 1);
select pg_temp.expect('ledger: 2 calls, 1 settled', (select calls::text || '/' || settled_calls from public.llm_ledger where task = 'piece' and day = current_date), '2/1');
select pg_temp.expect('settle still corrects spend', (select micro_usd from public.llm_ledger where task = 'piece' and day = current_date), 1800::bigint);

-- The snapshot.
insert into public.ingest_runs (job, started_at) values ('news_ingest', now() - interval '3 hours');      -- crashed, open
insert into public.ingest_runs (job, started_at) values ('enrich', now() - interval '5 minutes');         -- running
insert into public.ingest_runs (job, started_at, status, stats) values ('discover_agent', now() - interval '10 minutes', 'error', '{"error":"openrouter 402"}');
insert into public.provider_events (provider, slot, source, status, outcome) values
  ('openrouter', 'primary', 'news_ingest', 402, 'failover'), ('openrouter', 'standby', 'news_ingest', 200, 'recovered'),
  ('elevenlabs', 'primary', 'tts-proxy', 401, 'failed'), ('elevenlabs', 'primary', 'tts-proxy', 401, 'failed');
insert into cron.job_run_details (jobid, status, return_message, start_time)
  select jobid, 'failed', 'boom', now() - interval '5 minutes' from cron.job where jobname = 'ops-health-smoke';

select pg_temp.expect('open run listed', (select jsonb_array_length(public.ops_health_snapshot(90) -> 'open_runs')), 1);
select pg_temp.expect('open run job', public.ops_health_snapshot(90) -> 'open_runs' -> 0 ->> 'job', 'news_ingest');
select pg_temp.expect('error run', public.ops_health_snapshot(90) -> 'error_runs' -> 0 ->> 'last', 'openrouter 402');
select pg_temp.expect('cron failure', public.ops_health_snapshot(90) -> 'cron_failures' -> 0 ->> 'job', 'ops-health-smoke');
select pg_temp.expect('llm backend counts', public.ops_health_snapshot(90) -> 'llm' -> 'backend', '{"calls": 2, "settled": 1}'::jsonb);
select pg_temp.expect('llm proxy counts', public.ops_health_snapshot(90) -> 'llm' -> 'proxy', '{"calls": 1, "settled": 1}'::jsonb);
select pg_temp.expect('provider failures (recovered excluded)', (select jsonb_array_length(public.ops_health_snapshot(90) -> 'provider_failures')), 2);

-- Schedules: once each, after two applies.
select pg_temp.expect('smoke scheduled once', (select count(*) from cron.job where jobname = 'ops-health-smoke'), 1::bigint);
select pg_temp.expect('smoke hourly at :11', (select schedule from cron.job where jobname = 'ops-health-smoke'), '11 * * * *');
select pg_temp.expect('prune scheduled once', (select count(*) from cron.job where jobname = 'ops-reliability-prune'), 1::bigint);

-- Prune.
insert into public.provider_events (at, provider, slot, source, status, outcome) values (now() - interval '20 days', 'x', 'primary', 's', 500, 'failed');
select public.prune_reliability(14);
select pg_temp.expect('old events pruned', (select count(*) from public.provider_events where at < now() - interval '14 days'), 0::bigint);
select pg_temp.expect('recent events kept', (select count(*) from public.provider_events), 4::bigint);

-- Service role only.
select pg_temp.expect('anon cannot read alerts', has_table_privilege('anon', 'public.ops_alerts', 'select'), false);
select pg_temp.expect('authenticated cannot read events', has_table_privilege('authenticated', 'public.provider_events', 'select'), false);
select pg_temp.expect('anon cannot raise', has_function_privilege('anon', 'public.raise_ops_alert(text,text,text,jsonb,text)', 'execute'), false);
select pg_temp.expect('anon cannot snapshot', has_function_privilege('anon', 'public.ops_health_snapshot(integer)', 'execute'), false);
select pg_temp.expect('service role can snapshot', has_function_privilege('service_role', 'public.ops_health_snapshot(integer)', 'execute'), true);
select pg_temp.expect('rls on', (select relrowsecurity from pg_class where oid = 'public.ops_alerts'::regclass), true);
