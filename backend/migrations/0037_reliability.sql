-- 0037_reliability.sql — the reliability layer (launch-roadmap §4; 24-hour push, session 4). FOR REVIEW: the lead applies it.
--
-- Additive and idempotent (re-applies cleanly). Nothing is dropped and no existing row is changed. No learner or install
-- data: provider events name a provider, a key SLOT ("primary"/"standby"), a function and an HTTP status, never a key,
-- a user or a prompt. Service role only (RLS on, no policies), so account deletion is unchanged.
--
--   • provider_events   one row per provider failover / failure / recovery (_shared/reliability_runtime.ts).
--   • ops_alerts        owner alerts, de-duplicated while open (dedupe_key), resolved by the health smoke when the
--                       condition clears. Okiri HQ reads them. raise_ops_alert() / resolve_ops_alerts().
--   • health_checks     one row per check per health_smoke run (pass/fail and a detail object).
--   • llm_ledger.settled_calls  counts settle_llm_spend calls, so "reserved but never settled" (a provider failing
--                       after the budget reservation, as on 9 Dec with OpenRouter 402) is visible per hour.
--   • ops_health_snapshot()  everything the smoke reads from the database in one call: open (crashed) runs, errored
--                       runs, failed cron jobs, today's LLM reserve/settle counts, provider failures in the last hour.
--   • health_smoke_invoke() + cron 'ops-health-smoke' (hourly, :11) and 'ops-reliability-prune' (daily).
--
-- Depends on 0002 (ingest_runs), 0011 (llm_ledger), 0020 (settle_llm_spend), pg_cron, pg_net and the Vault secrets
-- project_url / clip_pool_cron_secret that 0005/0012 already use.

begin;

-- ---------------------------------------------------------------------------
-- 1. Provider events.

create table if not exists public.provider_events (
  id       bigserial primary key,
  at       timestamptz not null default now(),
  provider text not null check (length(provider) between 1 and 40),
  slot     text not null check (length(slot) between 1 and 40),
  source   text not null check (length(source) between 1 and 80),
  status   integer,
  outcome  text not null check (outcome in ('failover', 'failed', 'recovered'))
);
create index if not exists provider_events_at_idx on public.provider_events (at desc);
create index if not exists provider_events_provider_idx on public.provider_events (provider, at desc);
alter table public.provider_events enable row level security;
revoke all on public.provider_events from anon, authenticated;
grant select, insert, delete on public.provider_events to service_role;
grant usage, select on sequence public.provider_events_id_seq to service_role;

-- ---------------------------------------------------------------------------
-- 2. Owner alerts.

create table if not exists public.ops_alerts (
  id          bigserial primary key,
  raised_at   timestamptz not null default now(),
  last_seen   timestamptz not null default now(),
  seen_count  integer not null default 1,
  kind        text not null check (length(kind) between 1 and 80),
  severity    text not null check (severity in ('critical', 'warning')),
  message     text not null check (length(message) between 1 and 500),
  detail      jsonb not null default '{}'::jsonb,
  dedupe_key  text not null check (length(dedupe_key) between 1 and 200),
  resolved_at timestamptz
);
create unique index if not exists ops_alerts_open_key on public.ops_alerts (dedupe_key) where resolved_at is null;
create index if not exists ops_alerts_raised_idx on public.ops_alerts (raised_at desc);
alter table public.ops_alerts enable row level security;
revoke all on public.ops_alerts from anon, authenticated;
grant select, insert, update on public.ops_alerts to service_role;
grant usage, select on sequence public.ops_alerts_id_seq to service_role;

-- Raises an alert. True when it is new; false when an open alert with the same key exists (its last_seen and
-- seen_count are bumped instead, so the owner is notified once per incident).
create or replace function public.raise_ops_alert(
  p_kind text, p_severity text, p_message text, p_detail jsonb, p_dedupe_key text
) returns boolean
language plpgsql
set search_path = public
as $$
declare
  v_id bigint;
begin
  update public.ops_alerts
     set last_seen = now(), seen_count = seen_count + 1, detail = coalesce(p_detail, detail),
         severity = case when p_severity = 'critical' then 'critical' else severity end
   where dedupe_key = p_dedupe_key and resolved_at is null
  returning id into v_id;
  if v_id is not null then
    return false;
  end if;
  insert into public.ops_alerts (kind, severity, message, detail, dedupe_key)
  values (p_kind, p_severity, left(p_message, 500), coalesce(p_detail, '{}'::jsonb), p_dedupe_key)
  on conflict (dedupe_key) where resolved_at is null do nothing
  returning id into v_id;
  return v_id is not null; -- a concurrent raise won the insert: not new
end;
$$;

-- Resolves the open alerts whose key starts with p_prefix and is NOT in p_still_failing. Returns how many.
create or replace function public.resolve_ops_alerts(p_prefix text, p_still_failing text[])
returns integer
language sql
set search_path = public
as $$
  with done as (
    update public.ops_alerts set resolved_at = now()
     where resolved_at is null and dedupe_key like p_prefix || '%'
       and not (dedupe_key = any (coalesce(p_still_failing, '{}'::text[])))
    returning 1
  )
  select count(*)::integer from done;
$$;

revoke execute on function public.raise_ops_alert(text, text, text, jsonb, text) from public, anon, authenticated;
revoke execute on function public.resolve_ops_alerts(text, text[]) from public, anon, authenticated;
grant execute on function public.raise_ops_alert(text, text, text, jsonb, text) to service_role;
grant execute on function public.resolve_ops_alerts(text, text[]) to service_role;

-- ---------------------------------------------------------------------------
-- 3. Health check results.

create table if not exists public.health_checks (
  id     bigserial primary key,
  at     timestamptz not null default now(),
  run_id text not null,
  name   text not null check (length(name) between 1 and 80),
  ok     boolean not null,
  detail jsonb not null default '{}'::jsonb
);
create index if not exists health_checks_name_idx on public.health_checks (name, at desc);
alter table public.health_checks enable row level security;
revoke all on public.health_checks from anon, authenticated;
grant select, insert, delete on public.health_checks to service_role;
grant usage, select on sequence public.health_checks_id_seq to service_role;

-- ---------------------------------------------------------------------------
-- 4. Settled LLM calls (the reservation already counts `calls`).

alter table public.llm_ledger add column if not exists settled_calls integer not null default 0;

-- 0020's settle_llm_spend, unchanged except that it also counts the settlement.
create or replace function public.settle_llm_spend(
  p_day date, p_task text, p_delta_micro_usd bigint, p_prompt_tokens bigint, p_completion_tokens bigint
) returns void
language sql
set search_path = public
as $$
  insert into public.llm_ledger as l (day, task, calls, micro_usd, prompt_tokens, completion_tokens, settled_calls)
  values (p_day, p_task, 0, greatest(coalesce(p_delta_micro_usd, 0), 0),
          greatest(coalesce(p_prompt_tokens, 0), 0), greatest(coalesce(p_completion_tokens, 0), 0), 1)
  on conflict (day, task) do update
    set micro_usd = greatest(l.micro_usd + coalesce(p_delta_micro_usd, 0), 0),
        prompt_tokens = l.prompt_tokens + greatest(coalesce(p_prompt_tokens, 0), 0),
        completion_tokens = l.completion_tokens + greatest(coalesce(p_completion_tokens, 0), 0),
        settled_calls = l.settled_calls + 1;
$$;

-- ---------------------------------------------------------------------------
-- 5. The database side of the health smoke, in one call.

create or replace function public.ops_health_snapshot(p_open_run_minutes integer default 90)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_open jsonb;
  v_errors jsonb;
  v_cron jsonb := '[]'::jsonb;
  v_llm jsonb;
  v_providers jsonb;
begin
  select coalesce(jsonb_agg(jsonb_build_object('id', id, 'job', job, 'started_at', started_at) order by started_at), '[]'::jsonb)
    into v_open
    from public.ingest_runs
   where status is null and started_at < now() - make_interval(mins => p_open_run_minutes)
     and started_at > now() - interval '3 days';

  select coalesce(jsonb_agg(jsonb_build_object('job', job, 'runs', n, 'last', last_error)), '[]'::jsonb)
    into v_errors
    from (select job, count(*) as n, (array_agg(stats->>'error' order by started_at desc))[1] as last_error
            from public.ingest_runs
           where status = 'error' and started_at > now() - interval '1 hour'
           group by job) e;

  if to_regclass('cron.job_run_details') is not null then
    execute $q$
      select coalesce(jsonb_agg(jsonb_build_object('job', j.jobname, 'failures', f.n, 'last', f.msg)), '[]'::jsonb)
        from (select jobid, count(*) as n, (array_agg(left(return_message, 200) order by start_time desc))[1] as msg
                from cron.job_run_details
               where status = 'failed' and start_time > now() - interval '1 hour'
               group by jobid) f
        join cron.job j on j.jobid = f.jobid
    $q$ into v_cron;
  end if;

  select jsonb_build_object(
           'day', current_date,
           'backend', jsonb_build_object('calls', coalesce(sum(calls) filter (where task <> 'proxy'), 0),
                                         'settled', coalesce(sum(settled_calls) filter (where task <> 'proxy'), 0)),
           'proxy', jsonb_build_object('calls', coalesce(sum(calls) filter (where task = 'proxy'), 0),
                                       'settled', coalesce(sum(settled_calls) filter (where task = 'proxy'), 0)),
           'micro_usd', coalesce(sum(micro_usd), 0))
    into v_llm
    from public.llm_ledger
   where day = current_date;

  select coalesce(jsonb_agg(jsonb_build_object('provider', provider, 'slot', slot, 'status', status, 'outcome', outcome, 'n', n)), '[]'::jsonb)
    into v_providers
    from (select provider, slot, status, outcome, count(*) as n
            from public.provider_events
           where at > now() - interval '1 hour' and outcome <> 'recovered'
           group by provider, slot, status, outcome) p;

  return jsonb_build_object('open_runs', v_open, 'error_runs', v_errors, 'cron_failures', v_cron,
                            'llm', v_llm, 'provider_failures', v_providers, 'at', now());
end;
$$;

revoke execute on function public.ops_health_snapshot(integer) from public, anon, authenticated;
grant execute on function public.ops_health_snapshot(integer) to service_role;

-- ---------------------------------------------------------------------------
-- 6. The schedule. health_smoke is called like the other scheduled functions (x-okiri-cron-secret).

create or replace function public.health_smoke_invoke()
returns bigint
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_url text;
  v_secret text;
begin
  select decrypted_secret into v_url from vault.decrypted_secrets where name = 'project_url';
  select decrypted_secret into v_secret from vault.decrypted_secrets where name = 'clip_pool_cron_secret';
  if v_url is null or v_secret is null then
    raise exception 'health_smoke_invoke: Vault secrets project_url / clip_pool_cron_secret are missing';
  end if;
  return net.http_post(
    url := v_url || '/functions/v1/health_smoke',
    headers := jsonb_build_object('Content-Type', 'application/json', 'x-okiri-cron-secret', v_secret),
    body := jsonb_build_object('trigger', 'pg_cron', 'at', now()),
    timeout_milliseconds := 10000
  );
end;
$$;
revoke execute on function public.health_smoke_invoke() from public, anon, authenticated;

create or replace function public.prune_reliability(p_days integer default 14)
returns void
language sql
set search_path = public
as $$
  delete from public.provider_events where at < now() - make_interval(days => p_days);
  delete from public.health_checks where at < now() - make_interval(days => p_days);
  delete from public.ops_alerts where resolved_at is not null and resolved_at < now() - make_interval(days => 90);
$$;
revoke execute on function public.prune_reliability(integer) from public, anon, authenticated;

do $$
begin
  if to_regprocedure('cron.schedule(text,text,text)') is null then
    raise notice '0037: pg_cron missing; schedule ops-health-smoke and ops-reliability-prune by hand';
    return;
  end if;
  perform cron.unschedule(jobname) from cron.job where jobname in ('ops-health-smoke', 'ops-reliability-prune');
  perform cron.schedule('ops-health-smoke', '11 * * * *', $c$select public.health_smoke_invoke()$c$);
  perform cron.schedule('ops-reliability-prune', '29 4 * * *', $c$select public.prune_reliability(14)$c$);
end $$;

commit;
