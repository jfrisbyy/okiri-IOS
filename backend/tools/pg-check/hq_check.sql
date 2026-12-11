-- Okiri HQ v1: assertions on migration 0080 (run by run_hq_check.sh). Synthetic data only.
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

-- Runs p_sql and expects it to fail with p_state (e.g. 42501).
create or replace function pg_temp.expect_error(label text, p_sql text, p_state text) returns void
language plpgsql as $$
begin
  execute p_sql;
  raise exception 'FAIL %: no error, want %', label, p_state;
exception when others then
  if sqlstate = 'P0001' and sqlerrm like 'FAIL %' then raise; end if;
  if sqlstate <> p_state then
    raise exception 'FAIL %: got % (%), want %', label, sqlstate, sqlerrm, p_state;
  end if;
  raise notice 'ok   % (%)', label, sqlstate;
end $$;

-- Acts as a Supabase caller: the JWT claims PostgREST would set.
-- The session id defaults to the user's main session (the sub with 1 in front instead of 0).
create or replace function pg_temp.as_user(p_sub text, p_aal text, p_anon boolean default false, p_session text default null)
returns void
language plpgsql as $$
begin
  perform set_config('request.jwt.claim.sub', coalesce(p_sub, ''), false);
  perform set_config('request.jwt.claims',
    case when p_sub is null then '' else jsonb_build_object('sub', p_sub, 'aal', p_aal, 'is_anonymous', p_anon,
      'role', 'authenticated', 'session_id', coalesce(p_session, '1' || substr(p_sub, 2)))::text end, false);
end $$;

-- Synthetic accounts: an owner (admin), a revoked admin, a learner, an anonymous user.
insert into auth.users (id, email, created_at, last_sign_in_at, is_anonymous) values
  ('00000000-0000-0000-0000-00000000000a', 'owner@example.test', now() - interval '40 days', now(), false),
  ('00000000-0000-0000-0000-00000000000b', 'former@example.test', now() - interval '3 days', null, false),
  ('00000000-0000-0000-0000-00000000000c', 'learner@example.test', now() - interval '2 hours', now(), false),
  ('00000000-0000-0000-0000-00000000000d', null, now(), now(), true);
insert into auth.users (id, email) values ('00000000-0000-0000-0000-00000000000e', 'pending@example.test');
-- Factors: f1 is the owner's pinned authenticator; f2 another factor on the same account (say an attacker's).
insert into public.hq_admins (user_id, note, factor_id) values
  ('00000000-0000-0000-0000-00000000000a', 'owner', 'f0000000-0000-0000-0000-000000000001');
insert into public.hq_admins (user_id, note, factor_id, revoked_at) values
  ('00000000-0000-0000-0000-00000000000b', 'former', 'f0000000-0000-0000-0000-00000000000b', now());
-- The anonymous account is listed too, to prove an anonymous session is refused even with a row.
insert into public.hq_admins (user_id, note, factor_id) values
  ('00000000-0000-0000-0000-00000000000d', 'anon test', 'f0000000-0000-0000-0000-00000000000d');
-- Listed but no factor pinned yet ("pending").
insert into public.hq_admins (user_id, note) values ('00000000-0000-0000-0000-00000000000e', 'pending');
-- Sessions (main session id = the user id with a leading 1).
insert into auth.sessions (id, user_id, factor_id, aal, not_after) values
  ('10000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-00000000000a', 'f0000000-0000-0000-0000-000000000001', 'aal2', null),
  ('20000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-00000000000a', 'f0000000-0000-0000-0000-000000000002', 'aal2', null),
  ('30000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-00000000000a', 'f0000000-0000-0000-0000-000000000001', 'aal2', now() - interval '1 minute'),
  ('40000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-00000000000a', null, 'aal1', null),
  ('10000000-0000-0000-0000-00000000000b', '00000000-0000-0000-0000-00000000000b', 'f0000000-0000-0000-0000-00000000000b', 'aal2', null),
  ('10000000-0000-0000-0000-00000000000c', '00000000-0000-0000-0000-00000000000c', 'f0000000-0000-0000-0000-00000000000c', 'aal2', null),
  ('10000000-0000-0000-0000-00000000000d', '00000000-0000-0000-0000-00000000000d', 'f0000000-0000-0000-0000-00000000000d', 'aal2', null),
  ('10000000-0000-0000-0000-00000000000e', '00000000-0000-0000-0000-00000000000e', 'f0000000-0000-0000-0000-00000000000e', 'aal2', null);

-- Some activity.
insert into public.events (user_id, install_id, session_id, event_name, client_ts, received_at)
select case when g % 2 = 0 then '00000000-0000-0000-0000-00000000000c'::uuid end,
       ('00000000-0000-0000-0000-0000000001' || lpad((g % 5)::text, 2, '0'))::uuid,
       'session_' || g, case when g = 1 then 'first_session_start' else 'feed_card_view' end, now(), now() - (g || ' hours')::interval
from generate_series(1, 30) g;
insert into public.daily_counters (kind, day, used) values
  ('tts_chars', current_date, 1200), ('tts_chars:00000000-0000-0000-0000-00000000000c', current_date, 300),
  ('tts_chars:00000000-0000-0000-0000-00000000000a', current_date, 50), ('captions_ip:abc:h01', current_date, 2),
  ('supadata_credits', current_date, 60);
insert into public.ingest_runs (job, started_at, finished_at, status, stats) values
  ('news_ingest', now() - interval '2 hours', null, null, '{}'),
  ('news_ingest', now() - interval '1 hour', now() - interval '59 minutes', 'ok', '{"n":1}'),
  ('enrich', now() - interval '10 minutes', now() - interval '9 minutes', 'partial', '{}'),
  ('pack_pregen', now() - interval '3 hours', now() - interval '3 hours', 'error',
   jsonb_build_object('failed', 24, 'error', 'openrouter 402 for someone@example.test at https://api.example.test/v1?key=abc&x=1 key sk-or-v1-0123456789abcdef0123 eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiIxIn0.c2lnbmF0dXJl'));
insert into cron.job (jobname, schedule, command) values ('hq-check-job', '7 * * * *', 'select 1');
insert into cron.job_run_details (jobid, status, start_time)
select jobid, 'succeeded', now() - interval '1 hour' from cron.job where jobname = 'hq-check-job';

-- ── Privileges ──────────────────────────────────────────────────────────────────────────────────────────────
select pg_temp.expect('anon cannot run hq_set_config',
  has_function_privilege('anon', 'public.hq_set_config(text, jsonb, text, timestamptz)', 'execute'), false);
select pg_temp.expect('anon cannot run hq_overview', has_function_privilege('anon', 'public.hq_overview()', 'execute'), false);
select pg_temp.expect('authenticated can call hq_overview (it checks itself)',
  has_function_privilege('authenticated', 'public.hq_overview()', 'execute'), true);
select pg_temp.expect('authenticated cannot read hq_admins', has_table_privilege('authenticated', 'public.hq_admins', 'select'), false);
select pg_temp.expect('authenticated cannot read the audit log', has_table_privilege('authenticated', 'public.hq_audit_log', 'select'), false);
select pg_temp.expect('anon cannot read the audit log', has_table_privilege('anon', 'public.hq_audit_log', 'select'), false);
select pg_temp.expect('service role cannot insert audit rows', has_table_privilege('service_role', 'public.hq_audit_log', 'insert'), false);
select pg_temp.expect('service role cannot delete audit rows', has_table_privilege('service_role', 'public.hq_audit_log', 'delete'), false);
select pg_temp.expect('service role cannot update audit rows', has_table_privilege('service_role', 'public.hq_audit_log', 'update'), false);
select pg_temp.expect('authenticated cannot write remote_config directly',
  has_table_privilege('authenticated', 'public.remote_config', 'update'), false);

-- ── Who is an admin ─────────────────────────────────────────────────────────────────────────────────────────
set role authenticated;
select pg_temp.as_user(null, null);
select pg_temp.expect('no session: not admin', public.hq_is_admin(), false);
select pg_temp.expect_error('no session: overview refused', 'select public.hq_overview()', '42501');
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal1');
select pg_temp.expect('owner at aal1: not admin', public.hq_is_admin(), false);
select pg_temp.expect('owner at aal1: whoami listed', (public.hq_whoami() ->> 'listed')::boolean, true);
select pg_temp.expect('owner at aal1: whoami admin false', (public.hq_whoami() ->> 'admin')::boolean, false);
select pg_temp.expect_error('owner at aal1: overview refused', 'select public.hq_overview()', '42501');
select pg_temp.expect_error('owner at aal1: write refused',
  $q$select public.hq_set_config('store_mode', 'true'::jsonb, 'test')$q$, '42501');
select pg_temp.as_user('00000000-0000-0000-0000-00000000000b', 'aal2');
select pg_temp.expect('revoked admin at aal2: not admin', public.hq_is_admin(), false);
select pg_temp.expect('revoked admin: whoami not listed', (public.hq_whoami() ->> 'listed')::boolean, false);
select pg_temp.expect_error('revoked admin: overview refused', 'select public.hq_overview()', '42501');
select pg_temp.as_user('00000000-0000-0000-0000-00000000000c', 'aal2');
select pg_temp.expect('learner at aal2: not admin', public.hq_is_admin(), false);
select pg_temp.expect_error('learner: config refused', 'select public.hq_config()', '42501');
select pg_temp.expect_error('learner: write refused',
  $q$select public.hq_set_config('store_mode', 'true'::jsonb, 'test')$q$, '42501');
select pg_temp.as_user('00000000-0000-0000-0000-00000000000d', 'aal2', true);
select pg_temp.expect('anonymous session with a row: not admin', public.hq_is_admin(), false);
select pg_temp.as_user('00000000-0000-0000-0000-00000000000e', 'aal2');
select pg_temp.expect('pending admin (no pinned factor): not admin', public.hq_is_admin(), false);
select pg_temp.expect('pending admin: whoami listed', (public.hq_whoami() ->> 'listed')::boolean, true);
select pg_temp.expect('pending admin: whoami factor not pinned', (public.hq_whoami() ->> 'factor_pinned')::boolean, false);
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2', false, '20000000-0000-0000-0000-00000000000a');
select pg_temp.expect('owner session raised by another factor: not admin', public.hq_is_admin(), false);
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2', false, '30000000-0000-0000-0000-00000000000a');
select pg_temp.expect('owner session past not_after: not admin', public.hq_is_admin(), false);
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2', false, '40000000-0000-0000-0000-00000000000a');
select pg_temp.expect('aal2 JWT on a session that is aal1 in auth.sessions: not admin', public.hq_is_admin(), false);
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2', false, '10000000-0000-0000-0000-00000000000c');
select pg_temp.expect('owner JWT naming another user''s session: not admin', public.hq_is_admin(), false);
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2', false, 'not-a-uuid');
select pg_temp.expect('malformed session id: not admin (no error)', public.hq_is_admin(), false);
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2', false, '90000000-0000-0000-0000-00000000000a');
select pg_temp.expect('signed-out (deleted) session: not admin', public.hq_is_admin(), false);
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2');
select pg_temp.expect('owner at aal2 on the pinned factor''s live session: admin', public.hq_is_admin(), true);
select pg_temp.expect('owner at aal2: whoami admin', (public.hq_whoami() ->> 'admin')::boolean, true);
select pg_temp.expect_error('owner cannot read hq_admins directly', 'select count(*) from public.hq_admins', '42501');
select pg_temp.expect_error('owner cannot insert audit rows directly',
  $q$insert into public.hq_audit_log (actor_id, action, target) values (auth.uid(), 'x', 'y')$q$, '42501');
reset role;
set role anon;
select pg_temp.expect_error('anon role: overview not executable', 'select public.hq_overview()', '42501');
reset role;

-- ── Reads (as the owner at aal2) ────────────────────────────────────────────────────────────────────────────
set role authenticated;
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2');
select pg_temp.expect('overview: 5 accounts', (public.hq_overview() -> 'accounts' ->> 'total')::int, 5);
select pg_temp.expect('overview: 1 anonymous', (public.hq_overview() -> 'accounts' ->> 'anonymous')::int, 1);
select pg_temp.expect('overview: dau counts installs and users', (public.hq_overview() -> 'active' ->> 'dau')::int, 6);
select pg_temp.expect('overview: first opens', (public.hq_overview() -> 'first_opens' ->> 'd1')::int, 1);
select pg_temp.expect('overview: no emails leak', position('example.test' in public.hq_overview()::text) = 0, true);
select pg_temp.expect('usage: days clamped to 90', (public.hq_usage(1000) ->> 'days')::int, 90);
select pg_temp.expect('usage: days clamped to 1', (public.hq_usage(-5) ->> 'days')::int, 1);
select pg_temp.expect('usage: events by name', jsonb_array_length(public.hq_usage(14) -> 'events_by_name'), 2);
select pg_temp.expect('spend: per-user tts counters folded',
  (select (c ->> 'used')::int from jsonb_array_elements(public.hq_spend(7) -> 'counters') c where c ->> 'kind' = 'tts_chars:*'), 350);
select pg_temp.expect('spend: no per-user ids leak', position('00000000-0000-0000-0000-00000000000c' in public.hq_spend(7)::text) = 0, true);
select pg_temp.expect('spend: captions_ip rows left out',
  position('captions_ip' in public.hq_spend(7)::text) = 0, true);
select pg_temp.expect('content: has languages', jsonb_typeof(public.hq_content() -> 'languages'), 'array');
select pg_temp.expect('jobs: news_ingest stuck run seen',
  (select (j ->> 'stuck')::int from jsonb_array_elements(public.hq_jobs(24, 30) -> 'ingest_jobs') j where j ->> 'job' = 'news_ingest'), 1);
select pg_temp.expect('jobs: pack_pregen failure counted',
  (select (j ->> 'failed')::int from jsonb_array_elements(public.hq_jobs(24, 30) -> 'ingest_jobs') j where j ->> 'job' = 'pack_pregen'), 1);
select pg_temp.expect('jobs: enrich partial counted',
  (select (j ->> 'partial')::int from jsonb_array_elements(public.hq_jobs(24, 30) -> 'ingest_jobs') j where j ->> 'job' = 'enrich'), 1);
select pg_temp.expect('jobs: stats made safe',
  (select r -> 'stats' ->> 'error' from jsonb_array_elements(public.hq_jobs(24, 30) -> 'recent_runs') r where r ->> 'job' = 'pack_pregen'),
  'openrouter 402 for [email] at https://api.example.test/v1?[query] key [key] [jwt]');
select pg_temp.expect('jobs: long strings cut', length(public.hq_safe_stats(to_jsonb(repeat('x', 500))) #>> '{}'), 160);
select pg_temp.expect('jobs: numbers kept', public.hq_safe_stats('{"n": 3, "ok": true, "a": [1, "b"]}'::jsonb),
  '{"n": 3, "ok": true, "a": [1, "b"]}'::jsonb);
select pg_temp.expect('jobs: recent non-ok runs listed', jsonb_array_length(public.hq_jobs(24, 30) -> 'recent_runs'), 3);
select pg_temp.expect('jobs: cron read',
  (select (c ->> 'succeeded')::int from jsonb_array_elements(public.hq_jobs(24, 30) -> 'cron') c where c ->> 'jobname' = 'hq-check-job'), 1);
select pg_temp.expect('jobs: net absent is null', public.hq_jobs() -> 'net', 'null'::jsonb);
-- The nine keys of HQ v1. 0081 (HQ v1.1) adds a tenth row, `rollouts`, which hq_v11_check.sql counts; this check
-- runs on the whole chain, so it leaves that row out.
select pg_temp.expect('config: nine switches',
  (select count(*) from jsonb_array_elements(public.hq_config() -> 'switches') s where s ->> 'key' <> 'rollouts'), 9::bigint);

-- ── The write path ──────────────────────────────────────────────────────────────────────────────────────────
select pg_temp.expect_error('reason required', $q$select public.hq_set_config('store_mode', 'true'::jsonb, '  ')$q$, '22023');
select pg_temp.expect_error('null reason refused', $q$select public.hq_set_config('store_mode', 'true'::jsonb, null)$q$, '22023');
select pg_temp.expect_error('null value refused', $q$select public.hq_set_config('store_mode', null, 'x')$q$, '22023');
select pg_temp.expect_error('unknown key refused', $q$select public.hq_set_config('new_key', 'true'::jsonb, 'x')$q$, '22023');
select pg_temp.expect_error('store_mode must stay boolean', $q$select public.hq_set_config('store_mode', '"on"'::jsonb, 'x')$q$, '22023');
select pg_temp.expect_error('kill switch must stay boolean', $q$select public.hq_set_config('news', '1'::jsonb, 'x')$q$, '22023');
select pg_temp.expect_error('player_identity enum', $q$select public.hq_set_config('player_identity', '"spoof"'::jsonb, 'x')$q$, '22023');
select pg_temp.expect_error('features flags must be booleans', $q$select public.hq_set_config('features', '{"a": 1}'::jsonb, 'x')$q$, '22023');
select pg_temp.expect_error('features flag names checked', $q$select public.hq_set_config('features', '{"Bad Flag": true}'::jsonb, 'x')$q$, '22023');
select pg_temp.expect_error('stale write refused',
  $q$select public.hq_set_config('store_mode', 'true'::jsonb, 'x', now() - interval '10 years')$q$, '40001');
select pg_temp.expect('no audit rows after refusals', (select count(*) from public.hq_config() c, jsonb_array_elements(c -> 'audit')), 0::bigint);

select pg_temp.expect('store mode on',
  (public.hq_set_config('store_mode', 'true'::jsonb, 'App Review build 1',
     (select (s ->> 'updated_at')::timestamptz from jsonb_array_elements(public.hq_config() -> 'switches') s where s ->> 'key' = 'store_mode'))
   ->> 'changed')::boolean, true);
select pg_temp.expect('same value is a no-op', (public.hq_set_config('store_mode', 'true'::jsonb, 'again') ->> 'changed')::boolean, false);
select pg_temp.expect('player identity set', (public.hq_set_config('player_identity', '"legacy_origin"'::jsonb, 'rollback test') ->> 'changed')::boolean, true);
select pg_temp.expect('features flag set', (public.hq_set_config('features', '{"hq_test": true}'::jsonb, 'flag test') ->> 'changed')::boolean, true);
select pg_temp.expect('audit: three rows', jsonb_array_length(public.hq_config() -> 'audit'), 3);
select pg_temp.expect('audit: newest first is the flag', public.hq_config() -> 'audit' -> 0 ->> 'target', 'features');
select pg_temp.expect('audit: by_me', (public.hq_config() -> 'audit' -> 0 ->> 'by_me')::boolean, true);
reset role;
select pg_temp.expect('remote_config holds store_mode true', (select value from public.remote_config where key = 'store_mode'), 'true'::jsonb);
select pg_temp.expect('audit row: actor, aal, old, new, reason',
  (select row(actor_id::text, aal, old_value, new_value, reason)::text from public.hq_audit_log where target = 'store_mode'),
  row('00000000-0000-0000-0000-00000000000a', 'aal2', 'false'::jsonb, 'true'::jsonb, 'App Review build 1')::text);
select pg_temp.expect('snapshot serves the new value', public.remote_config_snapshot() -> 'values' -> 'store_mode', 'true'::jsonb);
set role service_role;
select pg_temp.expect_error('service role cannot erase the audit trail', 'delete from public.hq_audit_log', '42501');
reset role;

-- An admin's account deletion removes their admin row but keeps the audit trail.
delete from auth.users where id = '00000000-0000-0000-0000-00000000000a';
select pg_temp.expect('admin row cascaded', (select count(*) from public.hq_admins where user_id = '00000000-0000-0000-0000-00000000000a'), 0::bigint);
select pg_temp.expect('audit trail kept', (select count(*) from public.hq_audit_log), 3::bigint);
