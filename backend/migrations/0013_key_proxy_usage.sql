-- 0013 — per-user rate limiting for the key-proxy Edge Functions
-- (llm-proxy, tts-proxy, stt-proxy, youtube-proxy, news-proxy, transcript-proxy, gemini-live-token).
-- NOT applied by anyone but the owner. Counts calls per user, service and fixed window; no request content.
-- Written as 0007 on claude/server-key-proxies; renumbered 0013 when merged after feed-engine wave 1
-- (0007–0010) and the discover agent (0011–0012). Independent of both: it only needs auth.users.

begin;

create table if not exists public.proxy_usage (
  user_id       uuid not null references auth.users (id) on delete cascade,
  service       text not null,
  window_start  timestamptz not null,
  window_secs   integer not null,
  calls         integer not null default 0,
  primary key (user_id, service, window_start, window_secs)
);

alter table public.proxy_usage enable row level security;
revoke all on public.proxy_usage from anon, authenticated;

-- Atomically counts one call, refusing past the cap. True = allowed.
create or replace function public.consume_proxy_allowance(
  p_user_id uuid, p_service text, p_window_start timestamptz, p_window_secs integer, p_cap integer
) returns boolean
language plpgsql
set search_path = public
as $$
declare
  v_count integer;
begin
  insert into public.proxy_usage as u (user_id, service, window_start, window_secs, calls)
  values (p_user_id, p_service, p_window_start, p_window_secs, 1)
  on conflict (user_id, service, window_start, window_secs) do update
    set calls = u.calls + 1
    where u.calls < p_cap
  returning calls into v_count;
  return v_count is not null;
end;
$$;

-- Old windows are worthless; called by the owner or a cron when wanted.
create or replace function public.prune_proxy_usage(p_older_than interval default interval '3 days')
returns integer
language sql
set search_path = public
as $$
  with d as (delete from public.proxy_usage where window_start < now() - p_older_than returning 1)
  select count(*)::integer from d;
$$;

revoke execute on function public.consume_proxy_allowance(uuid, text, timestamptz, integer, integer) from public, anon, authenticated;
revoke execute on function public.prune_proxy_usage(interval) from public, anon, authenticated;
grant execute on function public.consume_proxy_allowance(uuid, text, timestamptz, integer, integer) to service_role;
grant execute on function public.prune_proxy_usage(interval) to service_role;

commit;
