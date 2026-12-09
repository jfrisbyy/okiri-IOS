-- 0080_okiri_hq.sql — Okiri HQ v1, the owner console (docs/launch-handoff.md §11; docs/okiri-hq.md).
-- FOR REVIEW: session 4 applies it (24-hour push, plan-24h.md row 11). Number 0080 because the reserved 0057–0058
-- are taken by the school branches; nothing else uses 0080.
--
-- Additive and idempotent (re-applies cleanly; no existing table, row, policy or grant is changed).
--
--   • hq_admins: who may open HQ. One row per owner account, added by hand in the SQL editor (never from the app),
--     in two steps so nobody else's authenticator can ever count:
--       1. insert into public.hq_admins (user_id, note)
--          select id, 'owner' from auth.users where email = '<owner email>';
--          (the row is "pending": HQ only offers TOTP enrolment, never data)
--       2. after enrolling the authenticator at /hq/, pin THAT factor (check it is the only one, created just now):
--          select id, friendly_name, created_at from auth.mfa_factors
--           where user_id = (select user_id from public.hq_admins where note = 'owner') and status = 'verified';
--          update public.hq_admins set factor_id = '<that id>' where note = 'owner';
--     revoked_at set = no longer an admin, effective on the next request (rows are never deleted, so the audit trail
--     keeps its actors).
--   • hq_audit_log: every HQ write, in the same transaction as the write (who, when, MFA level, old and new value,
--     reason). Append-only: nobody but the service role can touch it, and the service role only reads it.
--   • hq_is_admin(): true only for an hq_admins user whose CURRENT session (auth.sessions, still alive) passed MFA
--     (aal2) with the PINNED factor. Signing out, removing the factor or revoking the row ends access at once, not
--     when the access token expires.
--   • Read RPCs (hq_overview, hq_usage, hq_spend, hq_content, hq_jobs, hq_config): SECURITY DEFINER, callable by
--     `authenticated` only, each refusing anyone hq_is_admin() rejects. They return aggregates only: counts, sums
--     and job rows. No email, no learner text, no user ids leave the database through them.
--   • The one write path, hq_set_config(key, value, reason, expected_updated_at): an existing remote_config key
--     only, the value's type must match the key (store_mode a boolean, …), optimistic concurrency, audited.
--   • hq_safe_stats(jsonb): job stats with strings cut to 160 characters and secrets, emails and URL query
--     strings masked (ingest_runs.stats can carry raw provider error text).
--
-- No learner or install data is stored (hq_admins holds the owner's own user id), so account deletion is unchanged;
-- an admin's own deletion cascades their hq_admins row, and their audit rows keep the uuid (actor_id has no FK).

-- ── Tables ────────────────────────────────────────────────────────────────────────────────────────────────────
create table if not exists public.hq_admins (
  user_id    uuid primary key references auth.users (id) on delete cascade,
  factor_id  uuid,
  note       text check (note is null or length(note) <= 200),
  added_at   timestamptz not null default now(),
  revoked_at timestamptz
);
alter table public.hq_admins add column if not exists factor_id uuid;
alter table public.hq_admins enable row level security;
revoke all on public.hq_admins from anon, authenticated;
grant select, insert, update on public.hq_admins to service_role;

create table if not exists public.hq_audit_log (
  id          bigint generated always as identity primary key,
  at          timestamptz not null default now(),
  actor_id    uuid not null,
  aal         text,
  action      text not null check (action ~ '^[a-z][a-z0-9_.]{0,63}$'),
  target      text not null check (length(target) <= 200),
  old_value   jsonb,
  new_value   jsonb,
  reason      text check (reason is null or length(reason) <= 500)
);
create index if not exists hq_audit_log_at on public.hq_audit_log (at desc);
alter table public.hq_audit_log enable row level security;
revoke all on public.hq_audit_log from anon, authenticated;
revoke insert, update, delete, truncate on public.hq_audit_log from service_role;
grant select on public.hq_audit_log to service_role;

-- ── Who may use HQ ────────────────────────────────────────────────────────────────────────────────────────────
-- plpgsql (not sql) so the body is not resolved at create time: a bare local Postgres without auth.jwt() still applies.
create or replace function public.hq_is_admin()
returns boolean
language plpgsql stable security definer
set search_path = public, pg_temp
as $$
begin
  if auth.uid() is null
     or coalesce(auth.jwt() ->> 'aal', '') <> 'aal2'
     or coalesce((auth.jwt() ->> 'is_anonymous')::boolean, false)
     or coalesce(auth.jwt() ->> 'session_id', '') !~ '^[0-9a-fA-F-]{36}$' then
    return false;
  end if;
  -- The session must still exist (not signed out), be aal2, and have been raised to aal2 by the pinned factor.
  return exists (
    select 1
      from public.hq_admins a
      join auth.sessions s on s.user_id = a.user_id
     where a.user_id = auth.uid()
       and a.revoked_at is null
       and a.factor_id is not null
       and s.id = (auth.jwt() ->> 'session_id')::uuid
       and s.aal::text = 'aal2'
       and s.factor_id = a.factor_id
       and (s.not_after is null or s.not_after > now()));
end $$;

create or replace function public.hq_require_admin()
returns void
language plpgsql stable security definer
set search_path = public, pg_temp
as $$
begin
  if not public.hq_is_admin() then
    raise exception 'hq: not authorised' using errcode = '42501';
  end if;
end $$;

-- What the sign-in screen needs to guide the owner (enrol MFA, enter the code, or "not an admin"). Only the caller's
-- own status; it reveals nothing about anyone else.
create or replace function public.hq_whoami()
returns jsonb
language plpgsql stable security definer
set search_path = public, pg_temp
as $$
begin
  return jsonb_build_object(
    'signed_in', auth.uid() is not null,
    'aal', auth.jwt() ->> 'aal',
    'listed', exists (select 1 from public.hq_admins a where a.user_id = auth.uid() and a.revoked_at is null),
    'factor_pinned', exists (select 1 from public.hq_admins a
                              where a.user_id = auth.uid() and a.revoked_at is null and a.factor_id is not null),
    'admin', public.hq_is_admin());
end $$;

-- ── Overview: users and activity ──────────────────────────────────────────────────────────────────────────────
-- Active = distinct coalesce(user_id, install_id) in `events` (signed-in and guest installs alike).
create or replace function public.hq_overview()
returns jsonb
language plpgsql stable security definer
set search_path = public, pg_temp
as $$
declare
  r jsonb;
begin
  perform public.hq_require_admin();
  select jsonb_build_object(
    'generated_at', now(),
    'accounts', (select jsonb_build_object(
        'total', count(*),
        'anonymous', count(*) filter (where coalesce(u.is_anonymous, false)),
        'new_1d', count(*) filter (where u.created_at > now() - interval '1 day'),
        'new_7d', count(*) filter (where u.created_at > now() - interval '7 days'),
        'new_30d', count(*) filter (where u.created_at > now() - interval '30 days'),
        'signed_in_7d', count(*) filter (where u.last_sign_in_at > now() - interval '7 days'))
      from auth.users u),
    'active', (select jsonb_build_object(
        'dau', count(distinct coalesce(e.user_id, e.install_id)) filter (where e.received_at > now() - interval '1 day'),
        'wau', count(distinct coalesce(e.user_id, e.install_id)) filter (where e.received_at > now() - interval '7 days'),
        'mau', count(distinct coalesce(e.user_id, e.install_id)),
        'installs_30d', count(distinct e.install_id),
        'signed_in_30d', count(distinct e.user_id))
      from public.events e where e.received_at > now() - interval '30 days'),
    'first_opens', (select jsonb_build_object(
        'd1', count(*) filter (where e.received_at > now() - interval '1 day'),
        'd7', count(*) filter (where e.received_at > now() - interval '7 days'),
        'd30', count(*))
      from public.events e where e.event_name = 'first_session_start' and e.received_at > now() - interval '30 days'),
    'by_language', (select coalesce(jsonb_agg(x order by x.users desc), '[]'::jsonb) from (
        select coalesce(e.target_language, '?') as language,
               count(distinct coalesce(e.user_id, e.install_id)) as users, count(*) as events
        from public.events e where e.received_at > now() - interval '30 days'
        group by 1) x),
    'entitlements', (select coalesce(jsonb_object_agg(t.k, t.n), '{}'::jsonb) from (
        select coalesce(tier, '?') || ':' || coalesce(status, '?') as k, count(*) as n
        from public.user_entitlements group by 1) t),
    'revenue_30d', (select jsonb_build_object(
        'events', count(*),
        'proceeds_usd', round(coalesce(sum(proceeds_usd_milli), 0) / 1000.0, 2))
      from public.revenue_events where occurred_at > now() - interval '30 days' and coalesce(environment, '') <> 'Sandbox'),
    'support', jsonb_build_object(
        'ai_reports_open', (select count(*) from public.ai_reports where coalesce(status, 'open') = 'open'),
        'deletions_pending', (select count(*) from public.account_deletions where completed_at is null),
        'unplayable_videos_7d', (select count(distinct video_id) from public.unplayable_reports where last_at > now() - interval '7 days'))
  ) into r;
  return r;
end $$;

-- ── Usage: events and per-service calls per day ───────────────────────────────────────────────────────────────
create or replace function public.hq_usage(p_days integer default 14)
returns jsonb
language plpgsql stable security definer
set search_path = public, pg_temp
as $$
declare
  d integer := least(greatest(coalesce(p_days, 14), 1), 90);
  r jsonb;
begin
  perform public.hq_require_admin();
  select jsonb_build_object(
    'days', d,
    'daily_active', (select coalesce(jsonb_agg(x order by x.day), '[]'::jsonb) from (
        select (e.received_at at time zone 'UTC')::date as day,
               count(distinct coalesce(e.user_id, e.install_id)) as active,
               count(distinct e.user_id) as signed_in, count(*) as events
        from public.events e where e.received_at > now() - make_interval(days => d)
        group by 1) x),
    'events_by_name', (select coalesce(jsonb_agg(x order by x.n desc), '[]'::jsonb) from (
        select e.event_name as name, count(*) as n, count(distinct coalesce(e.user_id, e.install_id)) as actors
        from public.events e where e.received_at > now() - make_interval(days => d)
        group by 1) x),
    'signed_in_calls', (select coalesce(jsonb_agg(x order by x.day, x.service), '[]'::jsonb) from (
        select (p.window_start at time zone 'UTC')::date as day, p.service, sum(p.calls) as calls,
               count(distinct p.user_id) as users
        from public.proxy_usage p where p.window_start > now() - make_interval(days => d)
        group by 1, 2) x),
    'guest_calls', (select coalesce(jsonb_agg(x order by x.day, x.service), '[]'::jsonb) from (
        select (a.window_start at time zone 'UTC')::date as day, a.service, sum(a.calls) as calls,
               count(distinct a.subject) as subjects
        from public.anon_usage a where a.window_start > now() - make_interval(days => d)
        group by 1, 2) x),
    'searches', (select coalesce(jsonb_agg(x order by x.day), '[]'::jsonb) from (
        select s.day, sum(s.live_searches) as live_searches, count(distinct s.user_id) as users
        from public.search_usage s where s.day > current_date - d group by 1) x)
  ) into r;
  return r;
end $$;

-- ── Spend: LLM ledger, provider quota ledger, the global daily counters (TTS characters, Supadata credits) ─────
-- Per-user counters (kind contains ':') are summed per family, never listed one by one.
create or replace function public.hq_spend(p_days integer default 14)
returns jsonb
language plpgsql stable security definer
set search_path = public, pg_temp
as $$
declare
  d integer := least(greatest(coalesce(p_days, 14), 1), 90);
  r jsonb;
begin
  perform public.hq_require_admin();
  select jsonb_build_object(
    'days', d,
    'llm', (select coalesce(jsonb_agg(x order by x.day, x.task), '[]'::jsonb) from (
        select l.day, l.task, l.calls, l.micro_usd, l.prompt_tokens, l.completion_tokens
        from public.llm_ledger l where l.day > current_date - d) x),
    'quota', (select coalesce(jsonb_agg(x order by x.day, x.provider, x.kind), '[]'::jsonb) from (
        select q.day, q.provider, q.kind, q.units, q.calls
        from public.quota_ledger q where q.day > current_date - d) x),
    'counters', (select coalesce(jsonb_agg(x order by x.day, x.kind), '[]'::jsonb) from (
        select c.day,
               case when position(':' in c.kind) > 0 then split_part(c.kind, ':', 1) || ':*' else c.kind end as kind,
               sum(c.used) as used, count(*) as rows
        from public.daily_counters c
        where c.day > current_date - d
          and c.kind not like 'captions_ip:%'
        group by 1, 2) x),
    'lesson_rejections', (select coalesce(jsonb_agg(x order by x.day, x.stage), '[]'::jsonb) from (
        select (lr.created_at at time zone 'UTC')::date as day, lr.stage, count(*) as n
        from public.lesson_rejections lr where lr.created_at > now() - make_interval(days => d)
        group by 1, 2) x)
  ) into r;
  return r;
end $$;

-- ── Content per language ──────────────────────────────────────────────────────────────────────────────────────
create or replace function public.hq_content()
returns jsonb
language plpgsql stable security definer
set search_path = public, pg_temp
as $$
declare
  r jsonb;
begin
  perform public.hq_require_admin();
  select jsonb_build_object(
    'languages', (select coalesce(jsonb_agg(x order by x.code), '[]'::jsonb) from (
        select l.code, l.display_name_en, l.enabled, l.feed_ready, l.lexicon_version
        from public.languages l) x),
    'videos', (select coalesce(jsonb_agg(x order by x.language, x.pool_status), '[]'::jsonb) from (
        select v.language, coalesce(v.pool_status, '?') as pool_status, count(*) as n,
               count(*) filter (where v.is_short) as shorts,
               count(*) filter (where v.transcript_status = 'native') as native_transcript,
               count(*) filter (where v.lexicon_version is not null) as lexicon_profiled
        from public.videos v group by 1, 2) x),
    'transcripts', (select coalesce(jsonb_agg(x order by x.language, x.transcript_status), '[]'::jsonb) from (
        select v.language, coalesce(v.transcript_status, '?') as transcript_status, count(*) as n
        from public.videos v group by 1, 2) x),
    'captions', (select coalesce(jsonb_agg(x order by x.lang), '[]'::jsonb) from (
        select c.lang, c.source, count(*) as n from public.video_captions c group by 1, 2) x),
    'originals', (select coalesce(jsonb_agg(x order by x.language, x.kind), '[]'::jsonb) from (
        select o.language, o.kind, count(*) as n,
               count(*) filter (where o.created_at > now() - interval '1 day') as new_1d,
               count(*) filter (where o.expires_at is not null and o.expires_at < now()) as expired
        from public.originals o group by 1, 2) x),
    'level_versions', (select coalesce(jsonb_agg(x order by x.language, x.status), '[]'::jsonb) from (
        select lv.language, lv.status, count(*) as n from public.original_level_versions lv group by 1, 2) x),
    'lessons', (select coalesce(jsonb_agg(x order by x.language, x.type), '[]'::jsonb) from (
        select ll.language, ll.type, ll.status, count(*) as n from public.lesson_library ll group by 1, 2, 3) x),
    'lexicon', (select coalesce(jsonb_agg(x order by x.language), '[]'::jsonb) from (
        select le.language, count(*) as lemmas, max(le.lexicon_version) as version
        from public.lemmas le where le.retired_at is null group by 1) x),
    'official_items', (select coalesce(jsonb_agg(x order by x.language, x.status), '[]'::jsonb) from (
        select oi.language, oi.status, count(*) as n from public.official_items oi group by 1, 2) x)
  ) into r;
  return r;
end $$;

-- ── Job stats made safe to show ───────────────────────────────────────────────────────────────────────────────
-- Numbers, booleans and nulls pass; strings are masked (emails, JWTs, bearer tokens, provider keys, URL query
-- strings) and cut to 160 characters; nested objects and arrays are walked (depth 4, then dropped).
create or replace function public.hq_safe_stats(p jsonb, p_depth integer default 0)
returns jsonb
language plpgsql immutable
set search_path = public, pg_temp
as $$
declare
  t text := jsonb_typeof(p);
  s text;
  r jsonb;
begin
  if p is null or t in ('number', 'boolean', 'null') then
    return p;
  end if;
  if p_depth >= 4 then
    return to_jsonb('…'::text);
  end if;
  if t = 'string' then
    s := p #>> '{}';
    s := regexp_replace(s, '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}', '[email]', 'g');
    s := regexp_replace(s, 'eyJ[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+', '[jwt]', 'g');
    s := regexp_replace(s, '(?i)bearer\s+[A-Za-z0-9._~+/=-]+', 'Bearer [token]', 'g');
    s := regexp_replace(s, '\m(sk|pk|rk|sb|sbp|xi|AIza)[_-]?[A-Za-z0-9_-]{16,}', '[key]', 'g');
    s := regexp_replace(s, '\?[A-Za-z0-9_.-]+=[^\s"'']*', '?[query]', 'g');
    if length(s) > 160 then s := left(s, 159) || '…'; end if;
    return to_jsonb(s);
  end if;
  if t = 'array' then
    select coalesce(jsonb_agg(public.hq_safe_stats(e, p_depth + 1)), '[]'::jsonb) into r
      from (select e from jsonb_array_elements(p) e limit 50) x;
    return r;
  end if;
  select coalesce(jsonb_object_agg(k, public.hq_safe_stats(v, p_depth + 1)), '{}'::jsonb) into r
    from jsonb_each(p) as x(k, v);
  return r;
end $$;

-- ── Job health: ingest_runs, pg_cron, pg_net responses ────────────────────────────────────────────────────────
-- A run with no finished_at that started over p_stuck_minutes ago is "stuck" (a function that threw before closing
-- its row). cron and net are read through dynamic SQL so the migration applies where they are absent.
create or replace function public.hq_jobs(p_hours integer default 24, p_stuck_minutes integer default 30)
returns jsonb
language plpgsql stable security definer
set search_path = public, pg_temp
as $$
declare
  h integer := least(greatest(coalesce(p_hours, 24), 1), 24 * 14);
  stuck interval := make_interval(mins => least(greatest(coalesce(p_stuck_minutes, 30), 5), 24 * 60));
  r jsonb;
  v_cron jsonb := null;
  v_net jsonb := null;
begin
  perform public.hq_require_admin();

  select jsonb_build_object(
    'hours', h,
    'ingest_jobs', (select coalesce(jsonb_agg(x order by x.job), '[]'::jsonb) from (
        select j.job,
               count(*) filter (where j.started_at > now() - make_interval(hours => h)) as runs,
               count(*) filter (where j.started_at > now() - make_interval(hours => h) and j.status = 'ok') as ok,
               count(*) filter (where j.started_at > now() - make_interval(hours => h) and j.status = 'partial') as partial,
               count(*) filter (where j.started_at > now() - make_interval(hours => h)
                                  and j.status is not null and j.status not in ('ok', 'partial', 'running')) as failed,
               count(*) filter (where j.started_at > now() - make_interval(hours => h)
                                  and j.finished_at is null and j.started_at < now() - stuck) as stuck,
               max(j.started_at) as last_started_at,
               (array_agg(j.status order by j.started_at desc))[1] as last_status,
               public.hq_safe_stats((array_agg(j.stats order by j.started_at desc))[1]) as last_stats
        from public.ingest_runs j group by j.job) x),
    'recent_runs', (select coalesce(jsonb_agg(x order by x.started_at desc), '[]'::jsonb) from (
        select j.id, j.job, j.language, j.started_at, j.finished_at, j.status,
               case when j.finished_at is null and j.started_at < now() - stuck then true else false end as stuck,
               public.hq_safe_stats(j.stats) as stats
        from public.ingest_runs j
        where j.started_at > now() - make_interval(hours => h)
          and (j.status is distinct from 'ok' or j.finished_at is null)
        order by j.started_at desc limit 60) x)
  ) into r;

  if to_regclass('cron.job') is not null and to_regclass('cron.job_run_details') is not null then
    begin
      execute format($q$
        select coalesce(jsonb_agg(x order by x.jobname), '[]'::jsonb) from (
          select j.jobname, j.schedule,
                 count(d.*) filter (where d.start_time > now() - interval '%1$s hours') as runs,
                 count(d.*) filter (where d.start_time > now() - interval '%1$s hours' and d.status = 'succeeded') as succeeded,
                 count(d.*) filter (where d.start_time > now() - interval '%1$s hours' and d.status = 'failed') as failed,
                 max(d.start_time) as last_run_at,
                 (array_agg(d.status order by d.start_time desc) filter (where d.start_time is not null))[1] as last_status
          from cron.job j left join cron.job_run_details d on d.jobid = j.jobid
          group by j.jobname, j.schedule) x $q$, h) into v_cron;
    exception when others then
      v_cron := jsonb_build_object('error', sqlerrm);
    end;
  end if;

  if to_regclass('net._http_response') is not null then
    begin
      execute $q$
        select jsonb_build_object(
          'total', count(*),
          'non_2xx', count(*) filter (where status_code is null or status_code < 200 or status_code >= 300),
          'by_status', coalesce((select jsonb_object_agg(coalesce(s::text, 'none'), n) from (
              select status_code as s, count(*) as n from net._http_response group by 1) t), '{}'::jsonb))
        from net._http_response $q$ into v_net;
    exception when others then
      v_net := jsonb_build_object('error', sqlerrm);
    end;
  end if;

  return r || jsonb_build_object('cron', v_cron, 'net', v_net);
end $$;

-- ── Remote config: the switches and the latest HQ writes ──────────────────────────────────────────────────────
create or replace function public.hq_config()
returns jsonb
language plpgsql stable security definer
set search_path = public, pg_temp
as $$
declare
  r jsonb;
begin
  perform public.hq_require_admin();
  select jsonb_build_object(
    'switches', (select coalesce(jsonb_agg(x order by x.key), '[]'::jsonb) from (
        select c.key, c.value, c.description, c.updated_at from public.remote_config c) x),
    'audit', (select coalesce(jsonb_agg(x order by x.at desc), '[]'::jsonb) from (
        select a.id, a.at, a.action, a.target, a.old_value, a.new_value, a.reason, a.aal,
               (a.actor_id = auth.uid()) as by_me
        from public.hq_audit_log a order by a.at desc limit 50) x)
  ) into r;
  return r;
end $$;

-- ── The one write path ────────────────────────────────────────────────────────────────────────────────────────
-- Changes an EXISTING remote_config key (never creates or deletes one). The new value must keep the key's type
-- (store_mode and the kill switches booleans, player_identity one of its two strings, features an object of
-- booleans). p_expected_updated_at, when given, must equal the row's updated_at (someone else changed it otherwise).
-- A reason is required. The audit row is written in the same transaction, so a write without its audit row cannot
-- happen. Returns the new row.
create or replace function public.hq_set_config(
  p_key text,
  p_value jsonb,
  p_reason text,
  p_expected_updated_at timestamptz default null)
returns jsonb
language plpgsql volatile security definer
set search_path = public, pg_temp
as $$
declare
  v_old public.remote_config%rowtype;
  v_new public.remote_config%rowtype;
  v_reason text := nullif(btrim(coalesce(p_reason, '')), '');
  v_flag record;
begin
  perform public.hq_require_admin();

  if v_reason is null then
    raise exception 'hq: a reason is required' using errcode = '22023';
  end if;
  if length(v_reason) > 500 then
    raise exception 'hq: the reason is longer than 500 characters' using errcode = '22023';
  end if;
  if p_value is null then
    raise exception 'hq: a value is required' using errcode = '22023';
  end if;

  select * into v_old from public.remote_config where key = p_key for update;
  if not found then
    raise exception 'hq: unknown switch %', p_key using errcode = '22023';
  end if;
  if p_expected_updated_at is not null and v_old.updated_at is distinct from p_expected_updated_at then
    raise exception 'hq: % changed since you loaded it; reload and try again', p_key using errcode = '40001';
  end if;

  -- Type and shape rules.
  if jsonb_typeof(p_value) is distinct from jsonb_typeof(v_old.value) then
    raise exception 'hq: % must stay a %', p_key, jsonb_typeof(v_old.value) using errcode = '22023';
  end if;
  if p_key = 'player_identity' and p_value not in ('"honest"'::jsonb, '"legacy_origin"'::jsonb) then
    raise exception 'hq: player_identity is "honest" or "legacy_origin"' using errcode = '22023';
  end if;
  if jsonb_typeof(p_value) = 'object' then
    for v_flag in select key, value from jsonb_each(p_value) loop
      if v_flag.key !~ '^[a-z][a-z0-9_]{0,63}$' or jsonb_typeof(v_flag.value) <> 'boolean' then
        raise exception 'hq: % holds flag names (a-z, 0-9, _) set to true or false', p_key using errcode = '22023';
      end if;
    end loop;
  end if;
  if jsonb_typeof(p_value) = 'string' and length(p_value #>> '{}') > 200 then
    raise exception 'hq: value too long' using errcode = '22023';
  end if;
  if jsonb_typeof(p_value) in ('array') then
    raise exception 'hq: % cannot be set from HQ', p_key using errcode = '22023';
  end if;

  if p_value = v_old.value then
    return to_jsonb(v_old) || jsonb_build_object('changed', false);
  end if;

  update public.remote_config set value = p_value where key = p_key returning * into v_new;

  insert into public.hq_audit_log (actor_id, aal, action, target, old_value, new_value, reason)
  values (auth.uid(), auth.jwt() ->> 'aal', 'remote_config.set', p_key, v_old.value, p_value, v_reason);

  return to_jsonb(v_new) || jsonb_build_object('changed', true);
end $$;

-- ── Grants: authenticated may call the RPCs (each checks hq_is_admin itself); nobody else ───────────────────────
do $$
declare
  f text;
begin
  foreach f in array array[
    'public.hq_is_admin()', 'public.hq_require_admin()', 'public.hq_whoami()', 'public.hq_overview()',
    'public.hq_usage(integer)', 'public.hq_spend(integer)', 'public.hq_content()', 'public.hq_jobs(integer, integer)',
    'public.hq_config()', 'public.hq_set_config(text, jsonb, text, timestamptz)', 'public.hq_safe_stats(jsonb, integer)']
  loop
    execute format('revoke all on function %s from public, anon', f);
    execute format('grant execute on function %s to authenticated, service_role', f);
  end loop;
end $$;

-- Checks after apply (as the owner, in the SQL editor):
--   select count(*) from public.hq_admins;                         → 1 once the owner's row is added
--   select public.hq_overview();                                     → ERROR 42501 (the SQL editor has no aal2 JWT)
--   select has_function_privilege('anon', 'public.hq_set_config(text, jsonb, text, timestamptz)', 'execute'); → f
