-- 0027 — smart search (docs/smart-search.md): signed-out rate limits and the web answer cache.
-- NOT applied by anyone but the owner. Independent of every other migration except 0011
-- (`consume_daily_counter`, the global daily cap `web_search` uses). Written as 0020 and renumbered
-- 0027 at the merge (0020 is wave 4's security hardening): nothing here depends on the number.
--
--   anon_usage        calls per (subject, service, fixed window) for callers with no account.
--                     subject is `i:<install uuid>` or `ip:<40 hex>` (a SALTED HASH of the address;
--                     the address itself is never stored). No user id, no query text.
--   web_search_cache  one web answer per hashed (language, level, answer flag, folded query).
--                     The payload holds the normalised query and the cited pages; no user id,
--                     no install id, no IP.

begin;

create table if not exists public.anon_usage (
  subject       text not null check (subject ~ '^(i:[0-9a-f-]{36}|ip:[0-9a-f]{40})$'),
  service       text not null check (service ~ '^[a-z_]{1,32}$'),
  window_start  timestamptz not null,
  window_secs   integer not null check (window_secs > 0),
  calls         integer not null default 0,
  primary key (subject, service, window_start, window_secs)
);
create index if not exists anon_usage_window_idx on public.anon_usage (window_start);

alter table public.anon_usage enable row level security;
revoke all on public.anon_usage from anon, authenticated;

-- Atomically counts one call, refusing past the cap. True = allowed.
create or replace function public.consume_anon_allowance(
  p_subject text, p_service text, p_window_start timestamptz, p_window_secs integer, p_cap integer
) returns boolean
language plpgsql
set search_path = public
as $$
declare
  v_count integer;
begin
  if p_cap <= 0 then
    return false;
  end if;
  insert into public.anon_usage as u (subject, service, window_start, window_secs, calls)
  values (p_subject, p_service, p_window_start, p_window_secs, 1)
  on conflict (subject, service, window_start, window_secs) do update
    set calls = u.calls + 1
    where u.calls < p_cap
  returning calls into v_count;
  return v_count is not null;
end;
$$;

-- Old windows are worthless; pruned daily below.
create or replace function public.prune_anon_usage(p_older_than interval default interval '3 days')
returns integer
language sql
set search_path = public
as $$
  with d as (delete from public.anon_usage where window_start < now() - p_older_than returning 1)
  select count(*)::integer from d;
$$;

create table if not exists public.web_search_cache (
  cache_key   text primary key check (cache_key ~ '^[0-9a-f]{64}$'),
  language    text not null check (language ~ '^[a-z]{2,3}$'),
  payload     jsonb not null check (jsonb_typeof(payload) = 'object' and pg_column_size(payload) <= 32768),
  created_at  timestamptz not null default now(),
  expires_at  timestamptz not null
);
create index if not exists web_search_cache_expires_idx on public.web_search_cache (expires_at);

alter table public.web_search_cache enable row level security;
revoke all on public.web_search_cache from anon, authenticated;

create or replace function public.prune_web_search_cache()
returns integer
language sql
set search_path = public
as $$
  with d as (delete from public.web_search_cache where expires_at < now() returning 1)
  select count(*)::integer from d;
$$;

revoke execute on function public.consume_anon_allowance(text, text, timestamptz, integer, integer) from public, anon, authenticated;
revoke execute on function public.prune_anon_usage(interval) from public, anon, authenticated;
revoke execute on function public.prune_web_search_cache() from public, anon, authenticated;
grant execute on function public.consume_anon_allowance(text, text, timestamptz, integer, integer) to service_role;
grant execute on function public.prune_anon_usage(interval) to service_role;
grant execute on function public.prune_web_search_cache() to service_role;

-- Daily housekeeping (pg_cron is enabled by 0005). Unscheduled first so re-running is safe.
do $$
begin
  if exists (select 1 from pg_extension where extname = 'pg_cron') then
    perform cron.unschedule(jobid) from cron.job where jobname in ('okiri-prune-anon-usage', 'okiri-prune-web-search-cache');
    perform cron.schedule('okiri-prune-anon-usage', '17 3 * * *', $c$select public.prune_anon_usage()$c$);
    perform cron.schedule('okiri-prune-web-search-cache', '23 3 * * *', $c$select public.prune_web_search_cache()$c$);
  end if;
end;
$$;

commit;

-- Smoke test (owner, after applying):
--   select public.consume_anon_allowance('i:00000000-0000-4000-8000-000000000001', 'web_search', date_trunc('day', now()), 86400, 2);
--   -- true, true, then false
