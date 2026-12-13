-- 0081_okiri_hq_v11.sql — Okiri HQ v1.1: rollouts, provider routing and health, owner approvals, alerts
-- (docs/okiri-hq-v11.md, the contract; 24-hour push, session 11).
-- FOR REVIEW: session 4 applies it (after 0080; 0037 may come before or after it, see below).
--
-- Additive and idempotent (re-applies cleanly). No existing table, row, policy, grant or function is changed. The
-- two exceptions, both new: a BEFORE INSERT OR UPDATE trigger on remote_config (hq_rollouts_guard, which only looks
-- at the `rollouts` row) and the seeded `rollouts` row itself (on conflict do nothing). Depends on 0032
-- (remote_config) and 0080 (hq_require_admin, hq_audit_log, hq_safe_stats).
--
-- Session 4's 0037 (provider_events, ops_alerts, health_checks, llm_ledger.settled_calls) is OPTIONAL: those tables
-- are read only inside plpgsql bodies, behind to_regclass / column checks and through EXECUTE, so this file applies
-- and every RPC answers whether or not 0037 is in place. Without it the reliability parts answer "installed": false
-- (empty lists), alerts cannot be acknowledged (P0002) and the alert outbox carries approvals only.
--
-- Every HQ RPC follows the 0080 pattern: SECURITY DEFINER, search_path = public, pg_temp, hq_require_admin() first,
-- execute for authenticated and service_role only. Every HQ write takes a reason (1–500 characters, trimmed; the
-- one exception is hq_push_subscribe, whose contract has no reason parameter), writes its hq_audit_log row in the
-- same transaction, and raises 40001 when p_expected_updated_at is stale. Errors: 22023 bad input, 42501 not
-- authorised, 40001 stale, P0002 not found. Only aggregates and owner-entered text leave through them.
--
-- §1 Rollouts
--   • remote_config row `rollouts` (seeded {}): {name: {on, pct, apps?: {okiri|kids: override}, langs?: {code:
--     override}}}; an override is {on?, pct?} with at least one key.
--   • hq_rollouts_valid(jsonb): the shared, immutable validator (≤ 100 rules, ≤ 32,768 bytes as text, rule names
--     ^[a-z][a-z0-9_]{0,63}$ except store_mode and player_identity, which are not rollout-able; ≤ 60 langs per rule).
--     hq_rollout_rule_valid(name, rule), hq_rollout_override_valid(override) and hq_rollout_pct_valid(pct) are
--     its pieces.
--   • trigger hq_rollouts_guard on remote_config: for key = 'rollouts' only, raises 22023 on an invalid value. It
--     stops 0080's hq_set_config from writing an object of booleans over `rollouts`, and bad SQL-editor writes.
--   • hq_set_rollout(name, rule | null, reason, expected_updated_at): set, update or delete one rule. Audited
--     rollout.set / rollout.delete, target rollouts.<name>, old and new rule.
--
-- §2 Providers
--   • ops_provider_routing (provider, preferred_slot, updated_at), seeded openrouter and elevenlabs on primary.
--     RLS on; anon and authenticated get nothing; service_role reads only (the backend routing reader).
--   • hq_set_provider_route(provider, slot, reason, expected_updated_at): audited provider.route.
--   • hq_reliability(hours): routing, provider events, hourly failovers, open and recent alerts (with their HQ
--     acks), latest health checks with pass rates, the last smoke and today's LLM reserve/settle counts.
--     Alert messages go through hq_safe_text (300 characters, the hq_safe_stats masks); details through
--     hq_safe_stats.
--
-- §3 Approvals
--   • hq_approvals: the queue of owner-gated actions. RLS on, anon and authenticated get nothing, service_role
--     select/insert/update. One pending row per dedupe_key.
--   • Producers (service role only): request_owner_approval, owner_approval_status, consume_owner_approval,
--     cancel_owner_approval. Producers must never put learner text, emails or user ids in title/summary/payload.
--   • HQ: hq_approvals(status, limit) (expires overdue rows first; held_elsewhere counts content waiting in other
--     review states, see below) and hq_decide_approval(id, approve|reject, reason), audited approval.<decision>.
--   • held_elsewhere sources (counts only; each guarded by to_regclass + information_schema column checks, read
--     with EXECUTE, so a missing table or column is simply left out):
--       ai_reports      status in (new, triaged)                         "AI reports to review" (0021)
--       channels        status = pending                                 "Channels waiting for approval" (0002)
--       query_bank      status = proposed                                "Proposed searches" (0002)
--       official_items  live, not in_app, not expired                    "Official items held from the app" (0023)
--       originals       news with quality_ok or tone_ok false, last 24 h "News held by the quality check" (0034)
--     lesson_library (active/promoted/retired) and original_level_versions (queued/ready/failed) have no review
--     or held state, so they are not counted.
--
-- §4 Alerts
--   • hq_alert_acks, hq_notifications, hq_push_subscriptions, hq_settings (seeded `alerts`). RLS on, anon and
--     authenticated get nothing; service_role reads them (and the delivery functions write).
--   • HQ: hq_alerts, hq_ack_alert, hq_set_alert_settings, hq_push_subscribe (push-service hosts only),
--     hq_push_unsubscribe.
--   • Delivery (service role only, the hq-alerts Edge Function): hq_alert_outbox(channel), hq_alert_mark(channel,
--     items, ok, error), hq_push_gone(endpoint).
--   • hq_alerts_invoke() + cron 'hq-alerts' every 5 minutes, built like 0037's health_smoke_invoke (Vault
--     project_url and clip_pool_cron_secret, POST /functions/v1/hq-alerts with x-okiri-cron-secret). Guarded when
--     pg_cron is missing.
--
-- hq_safe_text(text, max): hq_safe_stats's masks (emails, JWTs, bearer tokens, provider keys, URL query strings)
-- for one string, cut to max characters. Internal: execute for service_role only (the definer RPCs call it).
--
-- No learner or install data is stored: approvals carry producer-written text, alerts carry ops text, push
-- subscriptions and acks carry the admin's own uuid (no FK, like hq_audit_log.actor_id), so account deletion and
-- user_data_coverage() are unchanged.

-- ── §1 Rollouts: validation ───────────────────────────────────────────────────────────────────────────────────
-- A percentage: a JSON integer from 0 to 100 (nested ifs: the cast runs only on a number).
create or replace function public.hq_rollout_pct_valid(p jsonb)
returns boolean
language plpgsql immutable
set search_path = public, pg_temp
as $$
declare
  n numeric;
begin
  if p is null or jsonb_typeof(p) <> 'number' then
    return false;
  end if;
  n := (p #>> '{}')::numeric;
  return n = trunc(n) and n >= 0 and n <= 100;
end $$;

-- An override: {on?: boolean, pct?: integer 0–100}, at least one, nothing else.
create or replace function public.hq_rollout_override_valid(p jsonb)
returns boolean
language plpgsql immutable
set search_path = public, pg_temp
as $$
declare
  k text;
  v jsonb;
  n integer := 0;
begin
  if p is null or jsonb_typeof(p) <> 'object' then
    return false;
  end if;
  for k, v in select x.key, x.value from jsonb_each(p) x loop
    n := n + 1;
    if k = 'on' then
      if jsonb_typeof(v) <> 'boolean' then return false; end if;
    elsif k = 'pct' then
      if not public.hq_rollout_pct_valid(v) then return false; end if;
    else
      return false;
    end if;
  end loop;
  return n >= 1;
end $$;

-- One rule under its name.
create or replace function public.hq_rollout_rule_valid(p_name text, p_rule jsonb)
returns boolean
language plpgsql immutable
set search_path = public, pg_temp
as $$
declare
  k text;
  v jsonb;
  n integer;
begin
  if p_name is null or p_name !~ '^[a-z][a-z0-9_]{0,63}$' or p_name in ('store_mode', 'player_identity') then
    return false;
  end if;
  if p_rule is null or jsonb_typeof(p_rule) <> 'object' then
    return false;
  end if;
  if jsonb_typeof(p_rule -> 'on') is distinct from 'boolean' then
    return false;
  end if;
  if not public.hq_rollout_pct_valid(p_rule -> 'pct') then
    return false;
  end if;
  for k in select jsonb_object_keys(p_rule) loop
    if k not in ('on', 'pct', 'apps', 'langs') then
      return false;
    end if;
  end loop;
  if p_rule ? 'apps' then
    if jsonb_typeof(p_rule -> 'apps') <> 'object' then
      return false;
    end if;
    for k, v in select x.key, x.value from jsonb_each(p_rule -> 'apps') x loop
      if k not in ('okiri', 'kids') or not public.hq_rollout_override_valid(v) then
        return false;
      end if;
    end loop;
  end if;
  if p_rule ? 'langs' then
    if jsonb_typeof(p_rule -> 'langs') <> 'object' then
      return false;
    end if;
    n := 0;
    for k, v in select x.key, x.value from jsonb_each(p_rule -> 'langs') x loop
      n := n + 1;
      if n > 60 or k !~ '^[a-z]{2,3}(-[A-Z]{2}|-[A-Z][a-z]{3})?$' or not public.hq_rollout_override_valid(v) then
        return false;
      end if;
    end loop;
  end if;
  return true;
end $$;

-- The whole `rollouts` object. Shared by the trigger and hq_set_rollout.
create or replace function public.hq_rollouts_valid(p jsonb)
returns boolean
language plpgsql immutable
set search_path = public, pg_temp
as $$
declare
  k text;
  v jsonb;
  n integer := 0;
begin
  if p is null or jsonb_typeof(p) <> 'object' or octet_length(p::text) > 32768 then
    return false;
  end if;
  for k, v in select x.key, x.value from jsonb_each(p) x loop
    n := n + 1;
    if n > 100 or not public.hq_rollout_rule_valid(k, v) then
      return false;
    end if;
  end loop;
  return true;
end $$;

-- ── §1 Rollouts: the guard and the row ────────────────────────────────────────────────────────────────────────
create or replace function public.hq_rollouts_guard()
returns trigger
language plpgsql
set search_path = public, pg_temp
as $$
begin
  if new.key = 'rollouts' and not public.hq_rollouts_valid(new.value) then
    raise exception 'hq: rollouts must be {name: {on, pct, apps?, langs?}} (docs/okiri-hq-v11.md §1)'
      using errcode = '22023';
  end if;
  return new;
end $$;

drop trigger if exists hq_rollouts_guard on public.remote_config;
create trigger hq_rollouts_guard before insert or update on public.remote_config
  for each row when (new.key = 'rollouts') execute function public.hq_rollouts_guard();

insert into public.remote_config (key, value, description) values
  ('rollouts', '{}'::jsonb,
   'Rollouts: {name: {on, pct, apps?: {okiri|kids: {on?, pct?}}, langs?: {code: {on?, pct?}}}} (docs/okiri-hq-v11.md §1). Edit from HQ (hq_set_rollout).')
on conflict (key) do nothing;

-- ── §1 Rollouts: the write RPC ────────────────────────────────────────────────────────────────────────────────
-- p_rule null deletes the rule (a missing rule: no-op). The rule is checked alone, then the whole object after the
-- change. Concurrency against the rollouts row's updated_at. Returns {key, value, updated_at, changed}.
create or replace function public.hq_set_rollout(
  p_name text,
  p_rule jsonb,
  p_reason text,
  p_expected_updated_at timestamptz default null)
returns jsonb
language plpgsql volatile security definer
set search_path = public, pg_temp
as $$
declare
  v_reason text := nullif(btrim(coalesce(p_reason, '')), '');
  v_row public.remote_config%rowtype;
  v_old_rule jsonb;
  v_value jsonb;
begin
  perform public.hq_require_admin();

  if v_reason is null then
    raise exception 'hq: a reason is required' using errcode = '22023';
  end if;
  if length(v_reason) > 500 then
    raise exception 'hq: the reason is longer than 500 characters' using errcode = '22023';
  end if;
  if p_name is null or p_name !~ '^[a-z][a-z0-9_]{0,63}$' then
    raise exception 'hq: a rollout name is a-z, 0-9 and _ (64 at most), starting with a letter' using errcode = '22023';
  end if;
  if p_name in ('store_mode', 'player_identity') then
    raise exception 'hq: % cannot be rolled out', p_name using errcode = '22023';
  end if;
  if p_rule is not null and not public.hq_rollout_rule_valid(p_name, p_rule) then
    raise exception 'hq: a rule is {on: bool, pct: 0-100, apps?: {okiri|kids: {on?, pct?}}, langs?: {code: {on?, pct?}}}'
      using errcode = '22023';
  end if;

  insert into public.remote_config (key, value, description) values ('rollouts', '{}'::jsonb, 'Rollouts (HQ).')
  on conflict (key) do nothing;
  select * into v_row from public.remote_config where key = 'rollouts' for update;
  if p_expected_updated_at is not null and v_row.updated_at is distinct from p_expected_updated_at then
    raise exception 'hq: rollouts changed since you loaded them; reload and try again' using errcode = '40001';
  end if;

  v_old_rule := v_row.value -> p_name;
  if p_rule is null then
    if v_old_rule is null then
      return jsonb_build_object('key', v_row.key, 'value', v_row.value, 'updated_at', v_row.updated_at, 'changed', false);
    end if;
    v_value := v_row.value - p_name;
  else
    if v_old_rule = p_rule then
      return jsonb_build_object('key', v_row.key, 'value', v_row.value, 'updated_at', v_row.updated_at, 'changed', false);
    end if;
    v_value := v_row.value || jsonb_build_object(p_name, p_rule);
  end if;
  if not public.hq_rollouts_valid(v_value) then
    raise exception 'hq: rollouts would hold more than 100 rules or 32 KB' using errcode = '22023';
  end if;

  update public.remote_config set value = v_value where key = 'rollouts' returning * into v_row;

  insert into public.hq_audit_log (actor_id, aal, action, target, old_value, new_value, reason)
  values (auth.uid(), auth.jwt() ->> 'aal', case when p_rule is null then 'rollout.delete' else 'rollout.set' end,
          'rollouts.' || p_name, v_old_rule, p_rule, v_reason);

  return jsonb_build_object('key', v_row.key, 'value', v_row.value, 'updated_at', v_row.updated_at, 'changed', true);
end $$;

-- ── Safe text (alert messages, notification errors) ───────────────────────────────────────────────────────────
-- The masks of hq_safe_stats (0080) for one string, cut to p_max characters (… when cut).
create or replace function public.hq_safe_text(p text, p_max integer default 300)
returns text
language plpgsql immutable
set search_path = public, pg_temp
as $$
declare
  s text := p;
  m integer := least(greatest(coalesce(p_max, 300), 1), 2000);
begin
  if s is null then
    return null;
  end if;
  s := regexp_replace(s, '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}', '[email]', 'g');
  s := regexp_replace(s, 'eyJ[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+', '[jwt]', 'g');
  s := regexp_replace(s, '(?i)bearer\s+[A-Za-z0-9._~+/=-]+', 'Bearer [token]', 'g');
  s := regexp_replace(s, '\m(sk|pk|rk|sb|sbp|xi|AIza)[_-]?[A-Za-z0-9_-]{16,}', '[key]', 'g');
  s := regexp_replace(s, '\?[A-Za-z0-9_.-]+=[^\s"'']*', '?[query]', 'g');
  if length(s) > m then s := left(s, m - 1) || '…'; end if;
  return s;
end $$;

-- ── §2 Providers: routing ─────────────────────────────────────────────────────────────────────────────────────
create table if not exists public.ops_provider_routing (
  provider       text primary key check (provider in ('openrouter', 'elevenlabs')),
  preferred_slot text not null default 'primary' check (preferred_slot in ('primary', 'standby')),
  updated_at     timestamptz not null default now()
);
alter table public.ops_provider_routing enable row level security;
revoke all on public.ops_provider_routing from anon, authenticated;
revoke insert, update, delete, truncate, references, trigger on public.ops_provider_routing from service_role;
grant select on public.ops_provider_routing to service_role;
insert into public.ops_provider_routing (provider, preferred_slot) values ('openrouter', 'primary'), ('elevenlabs', 'primary')
on conflict (provider) do nothing;

create or replace function public.hq_set_provider_route(
  p_provider text,
  p_slot text,
  p_reason text,
  p_expected_updated_at timestamptz default null)
returns jsonb
language plpgsql volatile security definer
set search_path = public, pg_temp
as $$
declare
  v_reason text := nullif(btrim(coalesce(p_reason, '')), '');
  v_old public.ops_provider_routing%rowtype;
  v_new public.ops_provider_routing%rowtype;
begin
  perform public.hq_require_admin();

  if v_reason is null then
    raise exception 'hq: a reason is required' using errcode = '22023';
  end if;
  if length(v_reason) > 500 then
    raise exception 'hq: the reason is longer than 500 characters' using errcode = '22023';
  end if;
  if p_provider is null or p_provider not in ('openrouter', 'elevenlabs') then
    raise exception 'hq: provider is openrouter or elevenlabs' using errcode = '22023';
  end if;
  if p_slot is null or p_slot not in ('primary', 'standby') then
    raise exception 'hq: slot is primary or standby' using errcode = '22023';
  end if;

  select * into v_old from public.ops_provider_routing where provider = p_provider for update;
  if not found then
    raise exception 'hq: no routing row for %', p_provider using errcode = 'P0002';
  end if;
  if p_expected_updated_at is not null and v_old.updated_at is distinct from p_expected_updated_at then
    raise exception 'hq: % routing changed since you loaded it; reload and try again', p_provider using errcode = '40001';
  end if;
  if v_old.preferred_slot = p_slot then
    return to_jsonb(v_old) || jsonb_build_object('changed', false);
  end if;

  update public.ops_provider_routing set preferred_slot = p_slot, updated_at = now()
   where provider = p_provider returning * into v_new;

  insert into public.hq_audit_log (actor_id, aal, action, target, old_value, new_value, reason)
  values (auth.uid(), auth.jwt() ->> 'aal', 'provider.route', 'provider.' || p_provider,
          to_jsonb(v_old.preferred_slot), to_jsonb(v_new.preferred_slot), v_reason);

  return to_jsonb(v_new) || jsonb_build_object('changed', true);
end $$;

-- ── §4 Alerts: tables (hq_reliability reads the acks) ─────────────────────────────────────────────────────────
create table if not exists public.hq_alert_acks (
  alert_id bigint primary key,
  acked_at timestamptz not null default now(),
  acked_by uuid not null,
  note     text check (note is null or length(note) <= 500)
);
alter table public.hq_alert_acks enable row level security;
revoke all on public.hq_alert_acks from anon, authenticated;
revoke insert, update, delete, truncate, references, trigger on public.hq_alert_acks from service_role;
grant select on public.hq_alert_acks to service_role;

create table if not exists public.hq_notifications (
  id           bigint generated always as identity primary key,
  channel      text not null check (channel in ('email', 'push')),
  subject_kind text not null check (subject_kind in ('alert', 'approval')),
  subject_id   bigint not null,
  sent_at      timestamptz not null default now(),
  ok           boolean not null,
  error        text check (error is null or length(error) <= 300),
  unique (channel, subject_kind, subject_id)
);
create index if not exists hq_notifications_sent_idx on public.hq_notifications (sent_at desc);
alter table public.hq_notifications enable row level security;
revoke all on public.hq_notifications from anon, authenticated;
revoke update, delete, truncate, references, trigger on public.hq_notifications from service_role;
grant select, insert on public.hq_notifications to service_role;

create table if not exists public.hq_push_subscriptions (
  id         bigint generated always as identity primary key,
  admin_id   uuid not null,
  endpoint   text not null unique check (length(endpoint) <= 1000 and endpoint ~ '^https://'),
  p256dh     text not null check (length(p256dh) <= 200),
  auth       text not null check (length(auth) <= 100),
  label      text check (label is null or length(label) <= 80),
  created_at timestamptz not null default now(),
  revoked_at timestamptz
);
alter table public.hq_push_subscriptions enable row level security;
revoke all on public.hq_push_subscriptions from anon, authenticated;
revoke insert, delete, truncate, references, trigger on public.hq_push_subscriptions from service_role;
grant select, update on public.hq_push_subscriptions to service_role;

create table if not exists public.hq_settings (
  key        text primary key check (key ~ '^[a-z][a-z0-9_]{0,63}$'),
  value      jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.hq_settings enable row level security;
revoke all on public.hq_settings from anon, authenticated;
revoke insert, update, delete, truncate, references, trigger on public.hq_settings from service_role;
grant select on public.hq_settings to service_role;
insert into public.hq_settings (key, value) values
  ('alerts', '{"email": true, "push": true, "min_severity": "warning", "approvals": true}'::jsonb)
on conflict (key) do nothing;

-- ── §2 Providers: the health read ─────────────────────────────────────────────────────────────────────────────
-- 0037's tables through EXECUTE only, behind to_regclass, so this answers "installed": false without them.
create or replace function public.hq_reliability(p_hours integer default 24)
returns jsonb
language plpgsql stable security definer
set search_path = public, pg_temp
as $$
declare
  h integer := least(greatest(coalesce(p_hours, 24), 1), 168);
  v_installed boolean := to_regclass('public.provider_events') is not null
                         and to_regclass('public.ops_alerts') is not null
                         and to_regclass('public.health_checks') is not null;
  v_routing jsonb;
  v_events jsonb := '[]'::jsonb;
  v_hourly jsonb := '[]'::jsonb;
  v_open jsonb := '[]'::jsonb;
  v_recent jsonb := '[]'::jsonb;
  v_checks jsonb := '[]'::jsonb;
  v_last_smoke timestamptz := null;
  v_llm jsonb := jsonb_build_object('calls', 0, 'settled', null);
begin
  perform public.hq_require_admin();

  select coalesce(jsonb_agg(x order by x.provider), '[]'::jsonb) into v_routing
    from (select r.provider, r.preferred_slot, r.updated_at from public.ops_provider_routing r) x;

  if v_installed then
    execute $q$
      select coalesce(jsonb_agg(x order by x.provider, x.slot, x.outcome, x.status), '[]'::jsonb) from (
        select e.provider, e.slot, e.outcome, e.status, count(*) as n, max(e.at) as last_at
          from public.provider_events e where e.at > now() - make_interval(hours => $1)
         group by 1, 2, 3, 4) x $q$ into v_events using h;
    execute $q$
      select coalesce(jsonb_agg(x order by x.hour, x.provider), '[]'::jsonb) from (
        select date_trunc('hour', e.at) as hour, e.provider,
               count(*) filter (where e.outcome = 'failover') as failovers,
               count(*) filter (where e.outcome = 'failed') as failures,
               count(*) filter (where e.outcome = 'recovered') as recoveries
          from public.provider_events e where e.at > now() - make_interval(hours => $1)
         group by 1, 2) x $q$ into v_hourly using h;
    execute $q$
      select coalesce(jsonb_agg(x order by x.sev, x.raised_at desc), '[]'::jsonb) from (
        select a.id, a.raised_at, a.last_seen, a.seen_count, a.kind, a.severity,
               public.hq_safe_text(a.message, 300) as message, k.acked_at, k.note as ack_note,
               case when a.severity = 'critical' then 0 else 1 end as sev
          from public.ops_alerts a left join public.hq_alert_acks k on k.alert_id = a.id
         where a.resolved_at is null
         order by sev, a.raised_at desc limit 200) x $q$ into v_open;
    v_open := coalesce((select jsonb_agg(e - 'sev') from jsonb_array_elements(v_open) e), '[]'::jsonb);
    execute $q$
      select coalesce(jsonb_agg(x order by x.resolved_at desc), '[]'::jsonb) from (
        select a.id, a.raised_at, a.resolved_at, a.kind, a.severity, public.hq_safe_text(a.message, 300) as message
          from public.ops_alerts a
         where a.resolved_at is not null and a.resolved_at > now() - make_interval(hours => $1)
         order by a.resolved_at desc limit 50) x $q$ into v_recent using h;
    execute $q$
      select coalesce(jsonb_agg(x order by x.name), '[]'::jsonb) from (
        select l.name, l.ok, l.at, public.hq_safe_stats(l.detail) as detail, w.pass_rate, coalesce(w.runs, 0) as runs
          from (select distinct on (c.name) c.name, c.ok, c.at, c.detail
                  from public.health_checks c order by c.name, c.at desc) l
          left join (select c.name, count(*) as runs, round(avg(case when c.ok then 1 else 0 end), 3) as pass_rate
                       from public.health_checks c where c.at > now() - make_interval(hours => $1)
                      group by c.name) w on w.name = l.name) x $q$ into v_checks using h;
    execute 'select max(at) from public.health_checks' into v_last_smoke;
  end if;

  if to_regclass('public.llm_ledger') is not null then
    if exists (select 1 from information_schema.columns
                where table_schema = 'public' and table_name = 'llm_ledger' and column_name = 'settled_calls') then
      execute $q$ select jsonb_build_object('calls', coalesce(sum(calls), 0), 'settled', coalesce(sum(settled_calls), 0))
                    from public.llm_ledger where day = current_date $q$ into v_llm;
    else
      execute $q$ select jsonb_build_object('calls', coalesce(sum(calls), 0), 'settled', null)
                    from public.llm_ledger where day = current_date $q$ into v_llm;
    end if;
  end if;

  return jsonb_build_object(
    'installed', v_installed, 'hours', h, 'routing', v_routing, 'events', v_events, 'hourly', v_hourly,
    'alerts_open', v_open, 'alerts_recent', v_recent, 'checks', v_checks,
    'last_smoke_at', v_last_smoke, 'llm_today', v_llm);
end $$;

-- ── §3 Approvals ──────────────────────────────────────────────────────────────────────────────────────────────
create table if not exists public.hq_approvals (
  id            bigint generated always as identity primary key,
  kind          text not null check (kind in ('content', 'job', 'send', 'other')),
  title         text not null check (length(title) between 1 and 200),
  summary       text not null default '' check (length(summary) <= 2000),
  payload       jsonb not null default '{}' check (pg_column_size(payload) <= 16384),
  source        text not null check (length(source) between 1 and 80),
  link          text check (link is null or (length(link) <= 500 and link ~ '^(https://|/)')),
  dedupe_key    text check (dedupe_key is null or length(dedupe_key) between 1 and 200),
  requested_at  timestamptz not null default now(),
  expires_at    timestamptz,
  status        text not null default 'pending' check (status in ('pending', 'approved', 'rejected', 'expired', 'cancelled')),
  decided_at    timestamptz,
  decided_by    uuid,
  decision_note text check (decision_note is null or length(decision_note) <= 500),
  consumed_at   timestamptz
);
create unique index if not exists hq_approvals_pending_dedupe on public.hq_approvals (dedupe_key) where status = 'pending';
create index if not exists hq_approvals_status_idx on public.hq_approvals (status, requested_at desc);
alter table public.hq_approvals enable row level security;
revoke all on public.hq_approvals from anon, authenticated;
revoke delete, truncate, references, trigger on public.hq_approvals from service_role;
grant select, insert, update on public.hq_approvals to service_role;

-- Pending rows past expires_at become expired. Internal (service role and the definer RPCs).
create or replace function public.hq_expire_approvals()
returns integer
language plpgsql volatile security definer
set search_path = public, pg_temp
as $$
declare
  n integer;
begin
  update public.hq_approvals set status = 'expired'
   where status = 'pending' and expires_at is not null and expires_at <= now();
  get diagnostics n = row_count;
  return n;
end $$;

-- Producers. Returns the id of the pending row (the existing one when dedupe_key matches a pending row).
create or replace function public.request_owner_approval(
  p_kind text,
  p_title text,
  p_summary text,
  p_payload jsonb,
  p_source text,
  p_dedupe_key text default null,
  p_expires_at timestamptz default null,
  p_link text default null)
returns bigint
language plpgsql volatile security definer
set search_path = public, pg_temp
as $$
declare
  v_id bigint;
begin
  if p_payload is not null and jsonb_typeof(p_payload) not in ('object', 'array') then
    raise exception 'approvals: payload is a JSON object or array' using errcode = '22023';
  end if;
  if p_expires_at is not null and p_expires_at <= now() then
    raise exception 'approvals: expires_at is in the past' using errcode = '22023';
  end if;
  if p_dedupe_key is not null then
    update public.hq_approvals set status = 'expired'
     where dedupe_key = p_dedupe_key and status = 'pending' and expires_at is not null and expires_at <= now();
    select id into v_id from public.hq_approvals where dedupe_key = p_dedupe_key and status = 'pending';
    if v_id is not null then
      return v_id;
    end if;
  end if;
  begin
    insert into public.hq_approvals (kind, title, summary, payload, source, link, dedupe_key, expires_at)
    values (p_kind, p_title, coalesce(p_summary, ''), coalesce(p_payload, '{}'::jsonb), p_source, p_link,
            p_dedupe_key, p_expires_at)
    on conflict (dedupe_key) where status = 'pending' do nothing
    returning id into v_id;
  exception when check_violation or not_null_violation then
    raise exception 'approvals: bad request (%)', sqlerrm using errcode = '22023';
  end;
  if v_id is null then  -- a concurrent request with the same key won
    select id into v_id from public.hq_approvals where dedupe_key = p_dedupe_key and status = 'pending';
  end if;
  return v_id;
end $$;

create or replace function public.owner_approval_status(p_id bigint)
returns text
language plpgsql volatile security definer
set search_path = public, pg_temp
as $$
declare
  v text;
begin
  update public.hq_approvals set status = 'expired'
   where id = p_id and status = 'pending' and expires_at is not null and expires_at <= now();
  select status into v from public.hq_approvals where id = p_id;
  return v;
end $$;

-- True exactly once, for an approved row not yet consumed.
create or replace function public.consume_owner_approval(p_id bigint)
returns boolean
language plpgsql volatile security definer
set search_path = public, pg_temp
as $$
begin
  update public.hq_approvals set consumed_at = now()
   where id = p_id and status = 'approved' and consumed_at is null;
  return found;
end $$;

create or replace function public.cancel_owner_approval(p_id bigint)
returns boolean
language plpgsql volatile security definer
set search_path = public, pg_temp
as $$
begin
  update public.hq_approvals set status = 'cancelled' where id = p_id and status = 'pending';
  return found;
end $$;

-- Content waiting in other review or held states (counts only). Each source is guarded by to_regclass and a column
-- check and read with EXECUTE, so a missing table or column leaves the source out instead of failing.
create or replace function public.hq_held_elsewhere()
returns jsonb
language plpgsql stable security definer
set search_path = public, pg_temp
as $$
declare
  s record;
  n bigint;
  r jsonb := '[]'::jsonb;
begin
  for s in select * from (values
      (1, 'ai_reports', 'AI reports to review', 'ai_reports', array['status'],
       $w$status in ('new', 'triaged')$w$),
      (2, 'channels', 'Channels waiting for approval', 'channels', array['status'],
       $w$status = 'pending'$w$),
      (3, 'query_bank', 'Proposed searches', 'query_bank', array['status'],
       $w$status = 'proposed'$w$),
      (4, 'official_items', 'Official items held from the app', 'official_items', array['status', 'in_app', 'expires_at'],
       $w$status = 'live' and not in_app and (expires_at is null or expires_at > now())$w$),
      (5, 'news_quality', 'News held by the quality check (24 h)', 'originals',
       array['kind', 'quality_ok', 'tone_ok', 'fetched_at'],
       $w$kind = 'news' and (quality_ok is false or tone_ok is false) and fetched_at > now() - interval '24 hours'$w$)
    ) v(ord, source, label, tbl, cols, cond) order by ord
  loop
    continue when to_regclass('public.' || s.tbl) is null;
    continue when (select count(distinct c.column_name) from information_schema.columns c
                    where c.table_schema = 'public' and c.table_name = s.tbl and c.column_name = any(s.cols))
                  <> cardinality(s.cols);
    begin
      execute format('select count(*) from public.%I where %s', s.tbl, s.cond) into n;
    exception when others then
      continue;
    end;
    r := r || jsonb_build_array(jsonb_build_object('source', s.source, 'label', s.label, 'count', n));
  end loop;
  return r;
end $$;

create or replace function public.hq_approvals(p_status text default 'pending', p_limit integer default 100)
returns jsonb
language plpgsql volatile security definer
set search_path = public, pg_temp
as $$
declare
  v_status text := coalesce(p_status, 'pending');
  v_limit integer := least(greatest(coalesce(p_limit, 100), 1), 200);
  r jsonb;
begin
  perform public.hq_require_admin();
  if v_status not in ('pending', 'decided', 'all') then
    raise exception 'hq: status is pending, decided or all' using errcode = '22023';
  end if;
  perform public.hq_expire_approvals();

  select jsonb_build_object(
    'items', (select coalesce(jsonb_agg(x order by x.ord desc, x.id desc), '[]'::jsonb) from (
        select a.id, a.kind, a.title, a.summary, a.payload, a.source, a.link, a.requested_at, a.expires_at, a.status,
               a.decided_at, a.decision_note, a.consumed_at, (a.decided_by is not null and a.decided_by = auth.uid()) as by_me,
               coalesce(a.decided_at, a.requested_at) as ord
          from public.hq_approvals a
         where (v_status = 'pending' and a.status = 'pending')
            or (v_status = 'decided' and a.status in ('approved', 'rejected'))
            or v_status = 'all'
         order by coalesce(a.decided_at, a.requested_at) desc, a.id desc
         limit v_limit) x),
    'counts', (select jsonb_build_object(
        'pending', count(*) filter (where a.status = 'pending'),
        'pending_by_kind', jsonb_build_object(
            'content', count(*) filter (where a.status = 'pending' and a.kind = 'content'),
            'job', count(*) filter (where a.status = 'pending' and a.kind = 'job'),
            'send', count(*) filter (where a.status = 'pending' and a.kind = 'send'),
            'other', count(*) filter (where a.status = 'pending' and a.kind = 'other')),
        'approved_7d', count(*) filter (where a.status = 'approved' and a.decided_at > now() - interval '7 days'),
        'rejected_7d', count(*) filter (where a.status = 'rejected' and a.decided_at > now() - interval '7 days'))
      from public.hq_approvals a),
    'held_elsewhere', public.hq_held_elsewhere()
  ) into r;
  r := jsonb_set(r, '{items}', coalesce((select jsonb_agg(e - 'ord') from jsonb_array_elements(r -> 'items') e), '[]'::jsonb));
  return r;
end $$;

create or replace function public.hq_decide_approval(p_id bigint, p_decision text, p_reason text)
returns jsonb
language plpgsql volatile security definer
set search_path = public, pg_temp
as $$
declare
  v_reason text := nullif(btrim(coalesce(p_reason, '')), '');
  v_old public.hq_approvals%rowtype;
  v_new public.hq_approvals%rowtype;
  v_status text;
begin
  perform public.hq_require_admin();
  if v_reason is null then
    raise exception 'hq: a reason is required' using errcode = '22023';
  end if;
  if length(v_reason) > 500 then
    raise exception 'hq: the reason is longer than 500 characters' using errcode = '22023';
  end if;
  if p_decision is null or p_decision not in ('approve', 'reject') then
    raise exception 'hq: the decision is approve or reject' using errcode = '22023';
  end if;
  v_status := case p_decision when 'approve' then 'approved' else 'rejected' end;

  select * into v_old from public.hq_approvals where id = p_id for update;
  if not found then
    raise exception 'hq: no approval %', p_id using errcode = 'P0002';
  end if;
  if v_old.status <> 'pending' or (v_old.expires_at is not null and v_old.expires_at <= now()) then
    raise exception 'hq: approval % is no longer pending (%); reload', p_id,
      case when v_old.status = 'pending' then 'expired' else v_old.status end using errcode = '40001';
  end if;

  update public.hq_approvals
     set status = v_status, decided_at = now(), decided_by = auth.uid(), decision_note = v_reason
   where id = p_id returning * into v_new;

  insert into public.hq_audit_log (actor_id, aal, action, target, old_value, new_value, reason)
  values (auth.uid(), auth.jwt() ->> 'aal', 'approval.' || p_decision, 'approval:' || p_id,
          jsonb_build_object('status', v_old.status), jsonb_build_object('status', v_status), v_reason);

  return jsonb_build_object('id', v_new.id, 'kind', v_new.kind, 'title', v_new.title, 'status', v_new.status,
    'decided_at', v_new.decided_at, 'decision_note', v_new.decision_note, 'consumed_at', v_new.consumed_at,
    'by_me', true, 'changed', true);
end $$;

-- ── §4 Alerts: HQ RPCs ────────────────────────────────────────────────────────────────────────────────────────
-- The host of a push endpoint (https://host/…; userinfo and ports are not accepted), or null.
create or replace function public.hq_push_host(p_endpoint text)
returns text
language sql immutable
set search_path = public, pg_temp
as $$
  select lower(substring(p_endpoint from '^https://([A-Za-z0-9.-]+)(?:/|$)'))
$$;

create or replace function public.hq_alerts(p_limit integer default 100)
returns jsonb
language plpgsql stable security definer
set search_path = public, pg_temp
as $$
declare
  v_limit integer := least(greatest(coalesce(p_limit, 100), 1), 200);
  v_installed boolean := to_regclass('public.ops_alerts') is not null;
  v_open jsonb := '[]'::jsonb;
  v_recent jsonb := '[]'::jsonb;
  v_settings public.hq_settings%rowtype;
begin
  perform public.hq_require_admin();

  if v_installed then
    execute $q$
      select coalesce(jsonb_agg(x order by x.sev, x.raised_at desc), '[]'::jsonb) from (
        select a.id, a.raised_at, a.last_seen, a.seen_count, a.kind, a.severity,
               public.hq_safe_text(a.message, 300) as message, k.acked_at, k.note as ack_note,
               case when a.severity = 'critical' then 0 else 1 end as sev
          from public.ops_alerts a left join public.hq_alert_acks k on k.alert_id = a.id
         where a.resolved_at is null
         order by sev, a.raised_at desc limit $1) x $q$ into v_open using v_limit;
    v_open := coalesce((select jsonb_agg(e - 'sev') from jsonb_array_elements(v_open) e), '[]'::jsonb);
    execute $q$
      select coalesce(jsonb_agg(x order by x.resolved_at desc), '[]'::jsonb) from (
        select a.id, a.raised_at, a.resolved_at, a.kind, a.severity, public.hq_safe_text(a.message, 300) as message,
               k.acked_at, k.note as ack_note
          from public.ops_alerts a left join public.hq_alert_acks k on k.alert_id = a.id
         where a.resolved_at is not null and a.resolved_at > now() - interval '7 days'
         order by a.resolved_at desc limit $1) x $q$ into v_recent using v_limit;
  end if;

  select * into v_settings from public.hq_settings where key = 'alerts';

  return jsonb_build_object(
    'installed', v_installed,
    'open', v_open,
    'recent', v_recent,
    'notifications', (select coalesce(jsonb_agg(x order by x.sent_at desc), '[]'::jsonb) from (
        select n.channel, n.subject_kind, n.subject_id, n.sent_at, n.ok, public.hq_safe_text(n.error, 300) as error
          from public.hq_notifications n order by n.sent_at desc, n.id desc limit 50) x),
    'settings', v_settings.value,
    'settings_updated_at', v_settings.updated_at,
    'push_subscriptions', (select coalesce(jsonb_agg(x order by x.created_at desc), '[]'::jsonb) from (
        select s.id, s.label, public.hq_push_host(s.endpoint) as host, s.created_at, s.revoked_at
          from public.hq_push_subscriptions s) x));
end $$;

create or replace function public.hq_ack_alert(p_alert_id bigint, p_reason text)
returns jsonb
language plpgsql volatile security definer
set search_path = public, pg_temp
as $$
declare
  v_reason text := nullif(btrim(coalesce(p_reason, '')), '');
  v_exists boolean := false;
  v_old public.hq_alert_acks%rowtype;
  v_new public.hq_alert_acks%rowtype;
begin
  perform public.hq_require_admin();
  if v_reason is null then
    raise exception 'hq: a reason is required' using errcode = '22023';
  end if;
  if length(v_reason) > 500 then
    raise exception 'hq: the reason is longer than 500 characters' using errcode = '22023';
  end if;
  if to_regclass('public.ops_alerts') is not null then
    execute 'select exists (select 1 from public.ops_alerts where id = $1)' into v_exists using p_alert_id;
  end if;
  if not v_exists then
    raise exception 'hq: no alert %', p_alert_id using errcode = 'P0002';
  end if;

  select * into v_old from public.hq_alert_acks where alert_id = p_alert_id for update;
  insert into public.hq_alert_acks (alert_id, acked_at, acked_by, note)
  values (p_alert_id, now(), auth.uid(), v_reason)
  on conflict (alert_id) do update set acked_at = excluded.acked_at, acked_by = excluded.acked_by, note = excluded.note
  returning * into v_new;

  insert into public.hq_audit_log (actor_id, aal, action, target, old_value, new_value, reason)
  values (auth.uid(), auth.jwt() ->> 'aal', 'alert.ack', 'alert:' || p_alert_id,
          case when v_old.alert_id is null then null
               else jsonb_build_object('acked_at', v_old.acked_at, 'note', v_old.note) end,
          jsonb_build_object('acked_at', v_new.acked_at, 'note', v_new.note), v_reason);

  return jsonb_build_object('alert_id', v_new.alert_id, 'acked_at', v_new.acked_at, 'note', v_new.note);
end $$;

create or replace function public.hq_set_alert_settings(
  p_value jsonb,
  p_reason text,
  p_expected_updated_at timestamptz default null)
returns jsonb
language plpgsql volatile security definer
set search_path = public, pg_temp
as $$
declare
  v_reason text := nullif(btrim(coalesce(p_reason, '')), '');
  v_old public.hq_settings%rowtype;
  v_new public.hq_settings%rowtype;
begin
  perform public.hq_require_admin();
  if v_reason is null then
    raise exception 'hq: a reason is required' using errcode = '22023';
  end if;
  if length(v_reason) > 500 then
    raise exception 'hq: the reason is longer than 500 characters' using errcode = '22023';
  end if;
  if p_value is null or jsonb_typeof(p_value) <> 'object'
     or (select array_agg(k order by k) from jsonb_object_keys(p_value) k)
        is distinct from array['approvals', 'email', 'min_severity', 'push']
     or jsonb_typeof(p_value -> 'email') <> 'boolean'
     or jsonb_typeof(p_value -> 'push') <> 'boolean'
     or jsonb_typeof(p_value -> 'approvals') <> 'boolean'
     or jsonb_typeof(p_value -> 'min_severity') <> 'string'
     or (p_value ->> 'min_severity') not in ('warning', 'critical') then
    raise exception 'hq: alert settings are exactly {email: bool, push: bool, min_severity: warning|critical, approvals: bool}'
      using errcode = '22023';
  end if;

  insert into public.hq_settings (key, value)
  values ('alerts', '{"email": true, "push": true, "min_severity": "warning", "approvals": true}'::jsonb)
  on conflict (key) do nothing;
  select * into v_old from public.hq_settings where key = 'alerts' for update;
  if p_expected_updated_at is not null and v_old.updated_at is distinct from p_expected_updated_at then
    raise exception 'hq: alert settings changed since you loaded them; reload and try again' using errcode = '40001';
  end if;
  if v_old.value = p_value then
    return to_jsonb(v_old) || jsonb_build_object('changed', false);
  end if;

  update public.hq_settings set value = p_value, updated_at = now() where key = 'alerts' returning * into v_new;

  insert into public.hq_audit_log (actor_id, aal, action, target, old_value, new_value, reason)
  values (auth.uid(), auth.jwt() ->> 'aal', 'alerts.settings', 'hq_settings.alerts', v_old.value, p_value, v_reason);

  return to_jsonb(v_new) || jsonb_build_object('changed', true);
end $$;

-- No reason parameter (the contract's signature): the audit row records the label instead.
create or replace function public.hq_push_subscribe(p_endpoint text, p_p256dh text, p_auth text, p_label text)
returns jsonb
language plpgsql volatile security definer
set search_path = public, pg_temp
as $$
declare
  v_host text := public.hq_push_host(p_endpoint);
  v_label text := nullif(btrim(coalesce(p_label, '')), '');
  v_old public.hq_push_subscriptions%rowtype;
  v_new public.hq_push_subscriptions%rowtype;
begin
  perform public.hq_require_admin();
  if p_endpoint is null or length(p_endpoint) > 1000 or v_host is null
     or not (v_host in ('fcm.googleapis.com', 'updates.push.services.mozilla.com', 'push.services.mozilla.com',
                        'web.push.apple.com')
             or v_host ~ '^[a-z0-9-]+(\.[a-z0-9-]+)*\.notify\.windows\.com$') then
    raise exception 'hq: not a push service endpoint' using errcode = '22023';
  end if;
  if p_p256dh is null or length(p_p256dh) not between 1 and 200 or p_p256dh !~ '^[A-Za-z0-9_-]+={0,2}$' then
    raise exception 'hq: p256dh is a base64url key (200 characters at most)' using errcode = '22023';
  end if;
  if p_auth is null or length(p_auth) not between 1 and 100 or p_auth !~ '^[A-Za-z0-9_-]+={0,2}$' then
    raise exception 'hq: auth is a base64url secret (100 characters at most)' using errcode = '22023';
  end if;
  if v_label is not null and length(v_label) > 80 then
    raise exception 'hq: the label is longer than 80 characters' using errcode = '22023';
  end if;

  select * into v_old from public.hq_push_subscriptions where endpoint = p_endpoint for update;
  insert into public.hq_push_subscriptions (admin_id, endpoint, p256dh, auth, label)
  values (auth.uid(), p_endpoint, p_p256dh, p_auth, v_label)
  on conflict (endpoint) do update
    set admin_id = excluded.admin_id, p256dh = excluded.p256dh, auth = excluded.auth, label = excluded.label,
        revoked_at = null
  returning * into v_new;

  insert into public.hq_audit_log (actor_id, aal, action, target, old_value, new_value, reason)
  values (auth.uid(), auth.jwt() ->> 'aal', 'push.subscribe', v_host,
          case when v_old.id is null then null
               else jsonb_build_object('id', v_old.id, 'label', v_old.label, 'revoked_at', v_old.revoked_at) end,
          jsonb_build_object('id', v_new.id, 'label', v_new.label), v_label);

  return jsonb_build_object('id', v_new.id, 'label', v_new.label, 'host', v_host,
                            'created_at', v_new.created_at, 'revoked_at', v_new.revoked_at);
end $$;

create or replace function public.hq_push_unsubscribe(p_id bigint, p_reason text)
returns jsonb
language plpgsql volatile security definer
set search_path = public, pg_temp
as $$
declare
  v_reason text := nullif(btrim(coalesce(p_reason, '')), '');
  v_old public.hq_push_subscriptions%rowtype;
  v_new public.hq_push_subscriptions%rowtype;
begin
  perform public.hq_require_admin();
  if v_reason is null then
    raise exception 'hq: a reason is required' using errcode = '22023';
  end if;
  if length(v_reason) > 500 then
    raise exception 'hq: the reason is longer than 500 characters' using errcode = '22023';
  end if;
  select * into v_old from public.hq_push_subscriptions where id = p_id for update;
  if not found then
    raise exception 'hq: no push subscription %', p_id using errcode = 'P0002';
  end if;
  if v_old.revoked_at is not null then
    return jsonb_build_object('id', v_old.id, 'label', v_old.label, 'host', public.hq_push_host(v_old.endpoint),
                              'created_at', v_old.created_at, 'revoked_at', v_old.revoked_at, 'changed', false);
  end if;

  update public.hq_push_subscriptions set revoked_at = now() where id = p_id returning * into v_new;

  insert into public.hq_audit_log (actor_id, aal, action, target, old_value, new_value, reason)
  values (auth.uid(), auth.jwt() ->> 'aal', 'push.unsubscribe', coalesce(public.hq_push_host(v_old.endpoint), 'push:' || p_id),
          jsonb_build_object('id', v_old.id, 'revoked_at', null), jsonb_build_object('id', v_new.id, 'revoked_at', v_new.revoked_at),
          v_reason);

  return jsonb_build_object('id', v_new.id, 'label', v_new.label, 'host', public.hq_push_host(v_new.endpoint),
                            'created_at', v_new.created_at, 'revoked_at', v_new.revoked_at, 'changed', true);
end $$;

-- ── §4 Alerts: delivery (service role only; the hq-alerts Edge Function) ──────────────────────────────────────
-- What to send on one channel: open, unacked alerts of the last 24 h at or above min_severity, and pending approvals
-- of the last 24 h (when settings.approvals), each not yet notified on this channel; plus the active push
-- subscriptions for 'push'. Empty lists when the channel is off.
create or replace function public.hq_alert_outbox(p_channel text)
returns jsonb
language plpgsql volatile security definer
set search_path = public, pg_temp
as $$
declare
  v_settings jsonb;
  v_alerts jsonb := '[]'::jsonb;
  v_approvals jsonb := '[]'::jsonb;
  v_subs jsonb := '[]'::jsonb;
  v_min integer;
begin
  if p_channel is null or p_channel not in ('email', 'push') then
    raise exception 'hq: channel is email or push' using errcode = '22023';
  end if;
  select value into v_settings from public.hq_settings where key = 'alerts';
  v_settings := coalesce(v_settings, '{"email": true, "push": true, "min_severity": "warning", "approvals": true}'::jsonb);

  if coalesce((v_settings ->> p_channel)::boolean, false) then
    v_min := case when v_settings ->> 'min_severity' = 'critical' then 2 else 1 end;
    if to_regclass('public.ops_alerts') is not null then
      execute $q$
        select coalesce(jsonb_agg(x order by x.sev desc, x.raised_at), '[]'::jsonb) from (
          select a.id, a.raised_at, a.last_seen, a.seen_count, a.kind, a.severity,
                 public.hq_safe_text(a.message, 300) as message,
                 case when a.severity = 'critical' then 2 else 1 end as sev
            from public.ops_alerts a
           where a.resolved_at is null
             and a.raised_at > now() - interval '24 hours'
             and (case when a.severity = 'critical' then 2 else 1 end) >= $2
             and not exists (select 1 from public.hq_alert_acks k where k.alert_id = a.id)
             and not exists (select 1 from public.hq_notifications n
                              where n.channel = $1 and n.subject_kind = 'alert' and n.subject_id = a.id)
           order by sev desc, a.raised_at limit 50) x $q$ into v_alerts using p_channel, v_min;
      v_alerts := coalesce((select jsonb_agg(e - 'sev') from jsonb_array_elements(v_alerts) e), '[]'::jsonb);
    end if;

    if coalesce((v_settings ->> 'approvals')::boolean, false) then
      perform public.hq_expire_approvals();
      select coalesce(jsonb_agg(x order by x.requested_at), '[]'::jsonb) into v_approvals from (
        select a.id, a.kind, a.title, a.requested_at
          from public.hq_approvals a
         where a.status = 'pending' and a.requested_at > now() - interval '24 hours'
           and not exists (select 1 from public.hq_notifications n
                            where n.channel = p_channel and n.subject_kind = 'approval' and n.subject_id = a.id)
         order by a.requested_at limit 50) x;
      v_approvals := coalesce((select jsonb_agg(e - 'requested_at') from jsonb_array_elements(v_approvals) e), '[]'::jsonb);
    end if;

    if p_channel = 'push' then
      select coalesce(jsonb_agg(x order by x.id), '[]'::jsonb) into v_subs from (
        select s.id, s.endpoint, s.p256dh, s.auth, s.label
          from public.hq_push_subscriptions s where s.revoked_at is null) x;
    end if;
  end if;

  return jsonb_build_object('settings', v_settings, 'alerts', v_alerts, 'approvals', v_approvals, 'subscriptions', v_subs);
end $$;

-- Records a send (ok or failed) for [{kind: 'alert'|'approval', id}]; a repeat is ignored. Returns rows inserted.
create or replace function public.hq_alert_mark(p_channel text, p_items jsonb, p_ok boolean, p_error text)
returns integer
language plpgsql volatile security definer
set search_path = public, pg_temp
as $$
declare
  n integer;
begin
  if p_channel is null or p_channel not in ('email', 'push') then
    raise exception 'hq: channel is email or push' using errcode = '22023';
  end if;
  if p_ok is null then
    raise exception 'hq: ok is required' using errcode = '22023';
  end if;
  if p_items is null or jsonb_typeof(p_items) <> 'array' or jsonb_array_length(p_items) > 200
     or exists (select 1 from jsonb_array_elements(p_items) e
                 where jsonb_typeof(e) <> 'object' or coalesce(e ->> 'kind', '') not in ('alert', 'approval')
                    or jsonb_typeof(e -> 'id') is distinct from 'number'
                    or (e ->> 'id') !~ '^[0-9]{1,18}$') then
    raise exception 'hq: items are [{kind: alert|approval, id}] (200 at most)' using errcode = '22023';
  end if;
  insert into public.hq_notifications (channel, subject_kind, subject_id, ok, error)
  select distinct p_channel, e ->> 'kind', (e ->> 'id')::bigint, p_ok,
         case when p_ok then null else public.hq_safe_text(p_error, 300) end
    from jsonb_array_elements(p_items) e
  on conflict (channel, subject_kind, subject_id) do nothing;
  get diagnostics n = row_count;
  return n;
end $$;

-- A push service answered 404 or 410: the subscription is gone.
create or replace function public.hq_push_gone(p_endpoint text)
returns boolean
language plpgsql volatile security definer
set search_path = public, pg_temp
as $$
begin
  update public.hq_push_subscriptions set revoked_at = now() where endpoint = p_endpoint and revoked_at is null;
  return found;
end $$;

-- ── §4 Alerts: the schedule (as 0037's health_smoke_invoke) ───────────────────────────────────────────────────
create or replace function public.hq_alerts_invoke()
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
    raise exception 'hq_alerts_invoke: Vault secrets project_url / clip_pool_cron_secret are missing';
  end if;
  return net.http_post(
    url := v_url || '/functions/v1/hq-alerts',
    headers := jsonb_build_object('Content-Type', 'application/json', 'x-okiri-cron-secret', v_secret),
    body := jsonb_build_object('trigger', 'pg_cron', 'at', now()),
    timeout_milliseconds := 10000
  );
end;
$$;

do $$
begin
  if to_regprocedure('cron.schedule(text,text,text)') is null then
    raise notice '0081: pg_cron missing; schedule hq-alerts by hand';
    return;
  end if;
  perform cron.unschedule(jobname) from cron.job where jobname = 'hq-alerts';
  perform cron.schedule('hq-alerts', '*/5 * * * *', $c$select public.hq_alerts_invoke()$c$);
end $$;

-- ── §2b Providers: today's usage at a glance, and the provider watch ──────────────────────────────────────────
-- hq_providers(): one admin read for the Providers tab's at-a-glance cards. Per provider it returns today's
-- usage (the caps live in web/hq/config.js COSTS, next to their sources) and the last 24 h of provider events.
-- Everything optional is behind to_regclass, so it answers on a database without 0037 or the ledgers.
create or replace function public.hq_providers()
returns jsonb
language plpgsql stable security definer
set search_path = public, pg_temp
as $$
declare
  v_events jsonb := '[]'::jsonb;
  v_checks jsonb := '[]'::jsonb;
  v_alerts jsonb := '[]'::jsonb;
  v_llm jsonb := jsonb_build_object('calls', 0, 'micro_usd', 0, 'by_task', '[]'::jsonb);
  v_supadata jsonb := jsonb_build_object('credits', 0, 'calls', 0, 'by_kind', '[]'::jsonb);
  v_youtube jsonb := jsonb_build_object('units', 0, 'calls', 0, 'by_kind', '[]'::jsonb);
  v_tts_chars bigint := 0;
  v_events_installed boolean := to_regclass('public.provider_events') is not null;
  v_pacific date := (now() at time zone 'America/Los_Angeles')::date;  -- YouTube resets at midnight PT
begin
  perform public.hq_require_admin();

  if to_regclass('public.llm_ledger') is not null then
    select jsonb_build_object(
        'calls', coalesce(sum(l.calls), 0), 'micro_usd', coalesce(sum(l.micro_usd), 0),
        'by_task', coalesce(jsonb_agg(jsonb_build_object('task', l.task, 'calls', l.calls, 'micro_usd', l.micro_usd) order by l.micro_usd desc), '[]'::jsonb))
      into v_llm from public.llm_ledger l where l.day = current_date;
  end if;

  if to_regclass('public.quota_ledger') is not null then
    select jsonb_build_object(
        'credits', coalesce(sum(q.units), 0), 'calls', coalesce(sum(q.calls), 0),
        'by_kind', coalesce(jsonb_agg(jsonb_build_object('kind', q.kind, 'units', q.units, 'calls', q.calls) order by q.units desc), '[]'::jsonb))
      into v_supadata from public.quota_ledger q where q.provider = 'supadata' and q.day = current_date;
    select jsonb_build_object(
        'units', coalesce(sum(q.units), 0), 'calls', coalesce(sum(q.calls), 0),
        'by_kind', coalesce(jsonb_agg(jsonb_build_object('kind', q.kind, 'units', q.units, 'calls', q.calls) order by q.units desc), '[]'::jsonb))
      into v_youtube from public.quota_ledger q where q.provider = 'youtube' and q.day = v_pacific;
  end if;

  if to_regclass('public.daily_counters') is not null then
    -- Both proxy routes reserve the same characters against the learner and the service.
    -- Use the service counter alone. A learner counter can also outlive a rejected request.
    select coalesce(sum(c.used), 0) into v_tts_chars
      from public.daily_counters c where c.day = (now() at time zone 'UTC')::date and c.kind = 'tts_chars';
  end if;

  if v_events_installed then
    execute $q$
      select coalesce(jsonb_agg(x order by x.provider), '[]'::jsonb) from (
        select e.provider,
               count(*) filter (where e.outcome <> 'recovered') as failures,
               count(*) filter (where e.status = 402) as n_402,
               count(*) filter (where e.status = 429) as n_429,
               max(e.at) as last_at,
               (array_agg(e.status order by e.at desc))[1] as last_status,
               (array_agg(e.outcome order by e.at desc))[1] as last_outcome
        from public.provider_events e where e.at > now() - interval '24 hours'
        group by 1) x $q$ into v_events;
  end if;

  if to_regclass('public.health_checks') is not null then
    execute $q$
      select coalesce(jsonb_agg(x order by x.name), '[]'::jsonb) from (
        select distinct on (c.name) c.name, c.ok, c.at
        from public.health_checks c
        where c.name like 'provider%' or c.name like 'x_%' or c.name like 'supadata%' or c.name like 'youtube%'
           or c.name like 'openrouter%' or c.name like 'elevenlabs%'
        order by c.name, c.at desc) x $q$ into v_checks;
  end if;

  if to_regclass('public.ops_alerts') is not null then
    execute $q$
      select coalesce(jsonb_agg(x order by x.raised_at desc), '[]'::jsonb) from (
        select a.id, a.raised_at, a.last_seen, a.seen_count, a.kind, a.severity,
               public.hq_safe_text(a.message, 300) as message
        from public.ops_alerts a
        where a.resolved_at is null and (a.kind like 'provider%' or a.dedupe_key like 'provider%')
        order by a.raised_at desc limit 50) x $q$ into v_alerts;
  end if;

  return jsonb_build_object(
    'events_installed', v_events_installed,
    'openrouter', jsonb_build_object('llm_today', v_llm),
    'supadata', jsonb_build_object('today', v_supadata),
    'youtube', jsonb_build_object('today', v_youtube, 'quota_day', v_pacific),
    'elevenlabs', jsonb_build_object('tts_chars_today', v_tts_chars),
    'events', v_events,
    'checks', v_checks,
    'alerts_open', v_alerts);
end $$;

-- hq_provider_watch(): the provider watch (service role; the hq-alerts run calls it first, so an OpenRouter 402
-- or a Supadata rate limit is on the owner's phone within one cron tick, not noticed a day later). It raises
--   provider:openrouter:402   critical  a 402 in the last hour (payment / credit exhausted)
--   provider:supadata:429     warning   a 429 in the last hour (rate limited)
--   provider:<p>:quota        warning at 90 % of the day's cap, critical at 100 % (supadata 100 credits,
--                             youtube 10,000 units, elevenlabs 500,000 characters — the caps of web/hq/config.js)
-- and resolves each one when its condition clears. Without 0037 (no ops_alerts) it returns installed: false.
create or replace function public.hq_provider_watch()
returns jsonb
language plpgsql security definer
set search_path = public, pg_temp
as $$
declare
  v_raised text[] := '{}';
  v_still text[] := '{}';
  v_resolved integer := 0;
  n_402 bigint := 0;
  n_429 bigint := 0;
  v_supadata bigint := 0;
  v_youtube bigint := 0;
  v_tts bigint := 0;
  v_new boolean;
  r record;
begin
  if to_regclass('public.ops_alerts') is null or to_regproc('public.raise_ops_alert') is null then
    return jsonb_build_object('installed', false);
  end if;

  if to_regclass('public.provider_events') is not null then
    execute $q$select count(*) filter (where provider = 'openrouter' and status = 402),
                       count(*) filter (where provider = 'supadata' and status = 429)
                from public.provider_events where at > now() - interval '1 hour'$q$ into n_402, n_429;
  end if;
  if n_402 > 0 then
    v_still := array_append(v_still, 'provider:openrouter:402');
    perform public.raise_ops_alert('provider.openrouter.payment', 'critical',
      format('OpenRouter answered 402 (payment required / out of credit) %s time(s) in the last hour. News, discover and lessons stall until credit is added.', n_402),
      jsonb_build_object('n_402_1h', n_402), 'provider:openrouter:402');
    v_raised := array_append(v_raised, 'provider:openrouter:402');
  end if;
  if n_429 > 0 then
    v_still := array_append(v_still, 'provider:supadata:429');
    perform public.raise_ops_alert('provider.supadata.rate_limit', 'warning',
      format('Supadata rate-limited (429) %s call(s) in the last hour. Transcripts and captions are delayed.', n_429),
      jsonb_build_object('n_429_1h', n_429), 'provider:supadata:429');
    v_raised := array_append(v_raised, 'provider:supadata:429');
  end if;

  if to_regclass('public.quota_ledger') is not null then
    select coalesce(sum(units), 0) into v_supadata from public.quota_ledger where provider = 'supadata' and day = current_date;
    select coalesce(sum(units), 0) into v_youtube from public.quota_ledger
      where provider = 'youtube' and day = (now() at time zone 'America/Los_Angeles')::date;
  end if;
  if to_regclass('public.daily_counters') is not null then
    select coalesce(sum(used), 0) into v_tts from public.daily_counters
      where day = (now() at time zone 'UTC')::date and kind = 'tts_chars';
  end if;
  for r in select * from (values ('supadata', v_supadata, 100::bigint, 'credits'),
                                 ('youtube', v_youtube, 10000::bigint, 'units'),
                                 ('elevenlabs', v_tts, 500000::bigint, 'characters')) as t(p, used, cap, unit)
  loop
    if r.used >= (r.cap * 9) / 10 then
      v_still := array_append(v_still, 'provider:' || r.p || ':quota');
      perform public.raise_ops_alert('provider.' || r.p || '.quota',
        case when r.used >= r.cap then 'critical' else 'warning' end,
        format('%s used %s of %s %s today (%s%%).', initcap(r.p), r.used, r.cap, r.unit, (r.used * 100) / r.cap),
        jsonb_build_object('used', r.used, 'cap', r.cap), 'provider:' || r.p || ':quota');
      v_raised := array_append(v_raised, 'provider:' || r.p || ':quota');
    end if;
  end loop;

  select public.resolve_ops_alerts('provider:', v_still) into v_resolved;
  return jsonb_build_object('installed', true, 'raised', to_jsonb(v_raised), 'resolved', v_resolved);
end $$;

-- ── §2c The content pipeline, per language ────────────────────────────────────────────────────────────────────
-- hq_pipeline(): the Content tab's pipeline table. Per language: videos ready vs waiting (candidates, and the
-- candidates that wait on target-language captions), the last news / discover / reverse / ingest / enrich run,
-- and the failures of the last 48 h (status partial or error, or stuck past 30 min), stats made safe.
create or replace function public.hq_pipeline()
returns jsonb
language plpgsql stable security definer
set search_path = public, pg_temp
as $$
declare
  r jsonb;
begin
  perform public.hq_require_admin();
  select jsonb_build_object(
    'videos', (select coalesce(jsonb_agg(x order by x.language), '[]'::jsonb) from (
        select v.language,
               count(*) filter (where v.pool_status = 'ready') as ready,
               count(*) filter (where v.pool_status = 'candidate') as candidates,
               count(*) filter (where v.pool_status = 'candidate' and v.requires_target_transcript
                                and not exists (select 1 from public.video_captions c
                                                where c.video_id = v.id and c.lang = split_part(v.language, '-', 1)
                                                  and c.source = 'native')) as waiting_captions
        from public.videos v group by 1) x),
    'runs', (select coalesce(jsonb_agg(x order by x.language nulls first, x.job), '[]'::jsonb) from (
        select distinct on (j.language, j.job) j.language, j.job, j.started_at, j.finished_at, j.status
        from public.ingest_runs j
        where j.job in ('news_ingest', 'discover_agent', 'reverse', 'ingest', 'enrich', 'level_versions', 'lesson_starter')
        order by j.language, j.job, j.started_at desc) x),
    'failures', (select coalesce(jsonb_agg(x order by x.language nulls first, x.job), '[]'::jsonb) from (
        select j.language, j.job, count(*) as n, max(j.started_at) as last_at,
               count(*) filter (where j.finished_at is null) as stuck,
               public.hq_safe_stats((array_agg(j.stats order by j.started_at desc))[1]) as last_stats
        from public.ingest_runs j
        where j.started_at > now() - interval '48 hours'
          and (j.status in ('partial', 'error')
               or (j.finished_at is null and j.started_at < now() - interval '30 minutes'))
        group by 1, 2) x)
  ) into r;
  return r;
end $$;

-- ── Grants ────────────────────────────────────────────────────────────────────────────────────────────────────
-- HQ RPCs and the shared validators: authenticated may call them (each RPC checks hq_is_admin itself); not anon.
do $$
declare
  f text;
begin
  foreach f in array array[
    'public.hq_rollout_pct_valid(jsonb)', 'public.hq_rollout_override_valid(jsonb)',
    'public.hq_rollout_rule_valid(text, jsonb)',
    'public.hq_rollouts_valid(jsonb)',
    'public.hq_set_rollout(text, jsonb, text, timestamptz)',
    'public.hq_set_provider_route(text, text, text, timestamptz)', 'public.hq_reliability(integer)',
    'public.hq_approvals(text, integer)', 'public.hq_decide_approval(bigint, text, text)',
    'public.hq_alerts(integer)', 'public.hq_ack_alert(bigint, text)',
    'public.hq_set_alert_settings(jsonb, text, timestamptz)',
    'public.hq_push_subscribe(text, text, text, text)', 'public.hq_push_unsubscribe(bigint, text)',
    'public.hq_providers()', 'public.hq_pipeline()']
  loop
    execute format('revoke all on function %s from public, anon', f);
    execute format('grant execute on function %s to authenticated, service_role', f);
  end loop;
  -- Producers, delivery and internal helpers: the service role only.
  foreach f in array array[
    'public.request_owner_approval(text, text, text, jsonb, text, text, timestamptz, text)',
    'public.owner_approval_status(bigint)', 'public.consume_owner_approval(bigint)',
    'public.cancel_owner_approval(bigint)', 'public.hq_expire_approvals()', 'public.hq_held_elsewhere()',
    'public.hq_alert_outbox(text)', 'public.hq_alert_mark(text, jsonb, boolean, text)', 'public.hq_push_gone(text)',
    'public.hq_safe_text(text, integer)', 'public.hq_push_host(text)', 'public.hq_provider_watch()']
  loop
    execute format('revoke all on function %s from public, anon, authenticated', f);
    execute format('grant execute on function %s to service_role', f);
  end loop;
  -- The trigger function and the cron caller: nobody calls them directly.
  foreach f in array array['public.hq_rollouts_guard()', 'public.hq_alerts_invoke()']
  loop
    execute format('revoke all on function %s from public, anon, authenticated', f);
  end loop;
end $$;

-- Checks after apply (as the owner, in the SQL editor):
--   select value from public.remote_config where key = 'rollouts';            → {} (or the rules set from HQ)
--   update public.remote_config set value = '{"x": true}' where key = 'rollouts';  → ERROR 22023
--   select * from public.ops_provider_routing;                                  → openrouter, elevenlabs on primary
--   select jobname, schedule from cron.job where jobname = 'hq-alerts';         → */5 * * * *
--   select public.hq_reliability();                                             → ERROR 42501 (no aal2 JWT)
--   select has_function_privilege('authenticated', 'public.request_owner_approval(text, text, text, jsonb, text, text, timestamptz, text)', 'execute'); → f
