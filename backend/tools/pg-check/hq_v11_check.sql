-- Okiri HQ v1.1: assertions on migration 0081 (run by run_hq_v11_check.sh). Synthetic data only.
-- psql variable with0037 (true/false): whether session 4's 0037_reliability.sql was applied before 0080/0081.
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

create or replace function pg_temp.as_user(p_sub text, p_aal text, p_anon boolean default false, p_session text default null)
returns void
language plpgsql as $$
begin
  perform set_config('request.jwt.claim.sub', coalesce(p_sub, ''), false);
  perform set_config('request.jwt.claims',
    case when p_sub is null then '' else jsonb_build_object('sub', p_sub, 'aal', p_aal, 'is_anonymous', p_anon,
      'role', 'authenticated', 'session_id', coalesce(p_session, '1' || substr(p_sub, 2)))::text end, false);
end $$;

-- 60 (or n) distinct language codes: aaa, aab, …
create or replace function pg_temp.langs(n integer) returns jsonb language sql as $$
  select jsonb_object_agg(format('a%s%s', chr(97 + g / 26), chr(97 + g % 26)), '{"pct": 50}'::jsonb)
    from generate_series(0, n - 1) g $$;

-- Accounts: the owner (admin, pinned factor, live aal2 session), a learner.
insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-00000000000a', 'owner@example.test'),
  ('00000000-0000-0000-0000-00000000000c', 'learner@example.test');
insert into public.hq_admins (user_id, note, factor_id) values
  ('00000000-0000-0000-0000-00000000000a', 'owner', 'f0000000-0000-0000-0000-000000000001');
insert into auth.sessions (id, user_id, factor_id, aal, not_after) values
  ('10000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-00000000000a', 'f0000000-0000-0000-0000-000000000001', 'aal2', null),
  ('40000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-00000000000a', null, 'aal1', null),
  ('10000000-0000-0000-0000-00000000000c', '00000000-0000-0000-0000-00000000000c', 'f0000000-0000-0000-0000-00000000000c', 'aal2', null);

-- ── Shape after two applies ─────────────────────────────────────────────────────────────────────────────────
select pg_temp.expect('rollouts row seeded as {}', (select value from public.remote_config where key = 'rollouts'), '{}'::jsonb);
select pg_temp.expect('one hq_rollouts_guard trigger',
  (select count(*) from pg_trigger where tgname = 'hq_rollouts_guard' and tgrelid = 'public.remote_config'::regclass), 1::bigint);
select pg_temp.expect('remote_config_touch still there',
  (select count(*) from pg_trigger where tgname = 'remote_config_touch' and tgrelid = 'public.remote_config'::regclass), 1::bigint);
select pg_temp.expect('routing seeded on primary',
  (select string_agg(provider || '=' || preferred_slot, ',' order by provider) from public.ops_provider_routing),
  'elevenlabs=primary,openrouter=primary');
select pg_temp.expect('alert settings seeded', (select value from public.hq_settings where key = 'alerts'),
  '{"email": true, "push": true, "min_severity": "warning", "approvals": true}'::jsonb);
select pg_temp.expect('cron hq-alerts scheduled once every 5 minutes',
  (select string_agg(schedule || ' ' || command, ';') from cron.job where jobname = 'hq-alerts'),
  '*/5 * * * * select public.hq_alerts_invoke()');
select pg_temp.expect('0037 presence as the run expects', to_regclass('public.ops_alerts') is not null, :with0037);

-- ── Privileges ──────────────────────────────────────────────────────────────────────────────────────────────
select pg_temp.expect('anon cannot run ' || f, has_function_privilege('anon', f, 'execute'), false)
  from unnest(array[
    'public.hq_set_rollout(text, jsonb, text, timestamptz)', 'public.hq_set_provider_route(text, text, text, timestamptz)',
    'public.hq_reliability(integer)', 'public.hq_approvals(text, integer)', 'public.hq_decide_approval(bigint, text, text)',
    'public.hq_alerts(integer)', 'public.hq_ack_alert(bigint, text)', 'public.hq_set_alert_settings(jsonb, text, timestamptz)',
    'public.hq_push_subscribe(text, text, text, text)', 'public.hq_push_unsubscribe(bigint, text)',
    'public.hq_rollouts_valid(jsonb)']) f;
select pg_temp.expect('authenticated may call ' || f || ' (it checks itself)', has_function_privilege('authenticated', f, 'execute'), true)
  from unnest(array[
    'public.hq_set_rollout(text, jsonb, text, timestamptz)', 'public.hq_set_provider_route(text, text, text, timestamptz)',
    'public.hq_reliability(integer)', 'public.hq_approvals(text, integer)', 'public.hq_decide_approval(bigint, text, text)',
    'public.hq_alerts(integer)', 'public.hq_ack_alert(bigint, text)', 'public.hq_set_alert_settings(jsonb, text, timestamptz)',
    'public.hq_push_subscribe(text, text, text, text)', 'public.hq_push_unsubscribe(bigint, text)']) f;
select pg_temp.expect(r || ' cannot run ' || f, has_function_privilege(r, f, 'execute'), false)
  from unnest(array[
    'public.request_owner_approval(text, text, text, jsonb, text, text, timestamptz, text)',
    'public.owner_approval_status(bigint)', 'public.consume_owner_approval(bigint)', 'public.cancel_owner_approval(bigint)',
    'public.hq_alert_outbox(text)', 'public.hq_alert_mark(text, jsonb, boolean, text)', 'public.hq_push_gone(text)',
    'public.hq_safe_text(text, integer)', 'public.hq_held_elsewhere()', 'public.hq_alerts_invoke()',
    'public.hq_rollouts_guard()']) f,
  unnest(array['anon', 'authenticated']) r;
select pg_temp.expect('service role may run ' || f, has_function_privilege('service_role', f, 'execute'), true)
  from unnest(array[
    'public.request_owner_approval(text, text, text, jsonb, text, text, timestamptz, text)',
    'public.owner_approval_status(bigint)', 'public.consume_owner_approval(bigint)', 'public.cancel_owner_approval(bigint)',
    'public.hq_alert_outbox(text)', 'public.hq_alert_mark(text, jsonb, boolean, text)', 'public.hq_push_gone(text)']) f;
select pg_temp.expect('service role cannot run hq_alerts_invoke', has_function_privilege('service_role', 'public.hq_alerts_invoke()', 'execute'), false);
select pg_temp.expect(r || ' has no ' || p || ' on ' || t, has_table_privilege(r, t, p), false)
  from unnest(array['public.ops_provider_routing', 'public.hq_approvals', 'public.hq_alert_acks', 'public.hq_notifications',
                    'public.hq_push_subscriptions', 'public.hq_settings']) t,
  unnest(array['anon', 'authenticated']) r, unnest(array['select', 'insert', 'update', 'delete']) p;
select pg_temp.expect('RLS on ' || t, (select relrowsecurity from pg_class where oid = t::regclass), true)
  from unnest(array['public.ops_provider_routing', 'public.hq_approvals', 'public.hq_alert_acks', 'public.hq_notifications',
                    'public.hq_push_subscriptions', 'public.hq_settings']) t;
select pg_temp.expect('service role reads routing', has_table_privilege('service_role', 'public.ops_provider_routing', 'select'), true);
select pg_temp.expect('service role cannot write routing', has_table_privilege('service_role', 'public.ops_provider_routing', 'update'), false);
select pg_temp.expect('service role inserts approvals', has_table_privilege('service_role', 'public.hq_approvals', 'insert'), true);
select pg_temp.expect('service role cannot delete approvals', has_table_privilege('service_role', 'public.hq_approvals', 'delete'), false);
select pg_temp.expect('service role cannot write settings', has_table_privilege('service_role', 'public.hq_settings', 'update'), false);
select pg_temp.expect('service role cannot write acks', has_table_privilege('service_role', 'public.hq_alert_acks', 'insert'), false);
select pg_temp.expect('new admin_id/acked_by/decided_by columns need no deletion coverage',
  (select count(*) from public.user_data_coverage() where not covered), 0::bigint);

-- ── Admin gating on every new RPC ───────────────────────────────────────────────────────────────────────────
create temp table calls (sql text);
insert into calls values
  ($q$select public.hq_set_rollout('x', null, 'r')$q$),
  ($q$select public.hq_set_provider_route('openrouter', 'standby', 'r')$q$),
  ($q$select public.hq_reliability()$q$),
  ($q$select public.hq_approvals()$q$),
  ($q$select public.hq_decide_approval(1, 'approve', 'r')$q$),
  ($q$select public.hq_alerts()$q$),
  ($q$select public.hq_ack_alert(1, 'r')$q$),
  ($q$select public.hq_set_alert_settings('{}', 'r')$q$),
  ($q$select public.hq_push_subscribe('https://fcm.googleapis.com/fcm/send/x', 'a', 'b', null)$q$),
  ($q$select public.hq_push_unsubscribe(1, 'r')$q$);
grant select on calls to anon, authenticated;
set role authenticated;
select pg_temp.as_user(null, null);
select pg_temp.expect_error('no session: ' || sql, sql, '42501') from calls;
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal1', false, '40000000-0000-0000-0000-00000000000a');
select pg_temp.expect_error('owner at aal1: ' || sql, sql, '42501') from calls;
select pg_temp.as_user('00000000-0000-0000-0000-00000000000c', 'aal2');
select pg_temp.expect_error('learner at aal2: ' || sql, sql, '42501') from calls;
reset role;
set role anon;
select pg_temp.expect_error('anon role: ' || sql, sql, '42501') from calls;
select pg_temp.expect_error('anon role: producer not executable',
  $q$select public.request_owner_approval('job', 't', '', '{}', 's')$q$, '42501');
reset role;
set role authenticated;
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2');
select pg_temp.expect_error('owner cannot call a producer', $q$select public.request_owner_approval('job', 't', '', '{}', 's')$q$, '42501');
select pg_temp.expect_error('owner cannot read the outbox', $q$select public.hq_alert_outbox('email')$q$, '42501');
select pg_temp.expect_error('owner cannot read hq_approvals directly', 'select count(*) from public.hq_approvals', '42501');
select pg_temp.expect_error('owner cannot write routing directly', $q$update public.ops_provider_routing set preferred_slot = 'standby'$q$, '42501');
reset role;

-- ── §1 Rollout validation ───────────────────────────────────────────────────────────────────────────────────
select pg_temp.expect('valid: {}', public.hq_rollouts_valid('{}'), true);
select pg_temp.expect('valid: the contract example', public.hq_rollouts_valid(
  '{"new_feed": {"on": true, "pct": 100, "apps": {"okiri": {"on": true, "pct": 50}, "kids": {"on": false}},
    "langs": {"fr": {"pct": 100}, "es": {"on": false}, "pt-BR": {"pct": 10}, "zh-Hant": {"pct": 5}}}}'), true);
select pg_temp.expect('valid: off at 0', public.hq_rollouts_valid('{"a": {"on": false, "pct": 0}}'), true);
select pg_temp.expect('valid: 60 langs', public.hq_rollouts_valid(jsonb_build_object('a', jsonb_build_object('on', true, 'pct', 5, 'langs', pg_temp.langs(60)))), true);
select pg_temp.expect('valid: 100 rules',
  public.hq_rollouts_valid((select jsonb_object_agg('r' || g, '{"on": true, "pct": 1}'::jsonb) from generate_series(1, 100) g)), true);
select pg_temp.expect('invalid: ' || label, public.hq_rollouts_valid(v::jsonb), false)
  from (values
    ('null', null),
    ('an array', '[]'),
    ('a boolean', 'true'),
    ('rule not an object', '{"a": true}'),
    ('missing on', '{"a": {"pct": 5}}'),
    ('missing pct', '{"a": {"on": true}}'),
    ('on a string', '{"a": {"on": "yes", "pct": 5}}'),
    ('pct 101', '{"a": {"on": true, "pct": 101}}'),
    ('pct -1', '{"a": {"on": true, "pct": -1}}'),
    ('pct 50.5', '{"a": {"on": true, "pct": 50.5}}'),
    ('pct a string', '{"a": {"on": true, "pct": "50"}}'),
    ('pct null', '{"a": {"on": true, "pct": null}}'),
    ('an extra rule key', '{"a": {"on": true, "pct": 5, "note": "x"}}'),
    ('apps not an object', '{"a": {"on": true, "pct": 5, "apps": []}}'),
    ('an unknown app', '{"a": {"on": true, "pct": 5, "apps": {"web": {"on": true}}}}'),
    ('an empty override', '{"a": {"on": true, "pct": 5, "apps": {"kids": {}}}}'),
    ('an override with an extra key', '{"a": {"on": true, "pct": 5, "apps": {"kids": {"on": true, "x": 1}}}}'),
    ('an override pct 200', '{"a": {"on": true, "pct": 5, "langs": {"fr": {"pct": 200}}}}'),
    ('an override on "no"', '{"a": {"on": true, "pct": 5, "langs": {"fr": {"on": "no"}}}}'),
    ('an override not an object', '{"a": {"on": true, "pct": 5, "langs": {"fr": 50}}}'),
    ('langs not an object', '{"a": {"on": true, "pct": 5, "langs": ["fr"]}}'),
    ('lang FR', '{"a": {"on": true, "pct": 5, "langs": {"FR": {"pct": 5}}}}'),
    ('lang fr-fr', '{"a": {"on": true, "pct": 5, "langs": {"fr-fr": {"pct": 5}}}}'),
    ('lang english', '{"a": {"on": true, "pct": 5, "langs": {"english": {"pct": 5}}}}'),
    ('name with a capital', '{"Bad": {"on": true, "pct": 5}}'),
    ('name starting with a digit', '{"1a": {"on": true, "pct": 5}}'),
    ('name with a dash', '{"a-b": {"on": true, "pct": 5}}'),
    ('store_mode', '{"store_mode": {"on": true, "pct": 5}}'),
    ('player_identity', '{"player_identity": {"on": true, "pct": 5}}')) x(label, v);
select pg_temp.expect('invalid: a 65-character name', public.hq_rollouts_valid(jsonb_build_object('a' || repeat('b', 64), '{"on": true, "pct": 5}'::jsonb)), false);
select pg_temp.expect('valid: a 64-character name', public.hq_rollouts_valid(jsonb_build_object('a' || repeat('b', 63), '{"on": true, "pct": 5}'::jsonb)), true);
select pg_temp.expect('invalid: 61 langs', public.hq_rollouts_valid(jsonb_build_object('a', jsonb_build_object('on', true, 'pct', 5, 'langs', pg_temp.langs(61)))), false);
select pg_temp.expect('invalid: 101 rules',
  public.hq_rollouts_valid((select jsonb_object_agg('r' || g, '{"on": true, "pct": 1}'::jsonb) from generate_series(1, 101) g)), false);
select pg_temp.expect('invalid: over 32,768 bytes though every rule is valid',
  (select row(octet_length(o::text) > 32768,
              bool_and(public.hq_rollout_rule_valid(k, v)), public.hq_rollouts_valid(o))::text
     from (select jsonb_object_agg('big' || g, jsonb_build_object('on', true, 'pct', 5, 'langs', pg_temp.langs(60))) o
             from generate_series(1, 40) g) b, jsonb_each(b.o) e(k, v) group by o),
  row(true, true, false)::text);

-- ── §1 The guard on remote_config ───────────────────────────────────────────────────────────────────────────
select pg_temp.expect_error('raw bad UPDATE of rollouts refused', $q$update public.remote_config set value = '{"x": true}' where key = 'rollouts'$q$, '22023');
select pg_temp.expect_error('raw rollouts set to an array refused', $q$update public.remote_config set value = '[]' where key = 'rollouts'$q$, '22023');
select pg_temp.expect_error('raw bad upsert of rollouts refused',
  $q$insert into public.remote_config (key, value) values ('rollouts', '{"x": 1}') on conflict (key) do update set value = excluded.value$q$, '22023');
set role service_role;
select pg_temp.expect_error('service role bad write refused by the trigger', $q$update public.remote_config set value = '{"x": true}' where key = 'rollouts'$q$, '22023');
update public.remote_config set value = '{"svc": {"on": true, "pct": 3}}' where key = 'rollouts';
reset role;
select pg_temp.expect('the good service-role write landed', (select value -> 'svc' ->> 'pct' from public.remote_config where key = 'rollouts'), '3');
update public.remote_config set value = '{}' where key = 'rollouts';
update public.remote_config set value = 'false' where key = 'store_mode';
select pg_temp.expect('other keys pass untouched: raw store_mode write', (select value from public.remote_config where key = 'store_mode'), 'false'::jsonb);
update public.remote_config set value = '{"raw_flag": true}' where key = 'features';
select pg_temp.expect('features raw write landed', (select value from public.remote_config where key = 'features'), '{"raw_flag": true}'::jsonb);
set role authenticated;
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2');
select pg_temp.expect_error('hq_set_config cannot write {"x": true} over rollouts',
  $q$select public.hq_set_config('rollouts', '{"x": true}'::jsonb, 'v1 path')$q$, '22023');
select pg_temp.expect('hq_set_config still writes features',
  (public.hq_set_config('features', '{"raw_flag": true, "hq_flag": true}'::jsonb, 'v1 still works') ->> 'changed')::boolean, true);
select pg_temp.expect('hq_config lists ten rows including rollouts',
  (select count(*) from jsonb_array_elements(public.hq_config() -> 'switches') s), 10::bigint);
reset role;
select pg_temp.expect('rollouts untouched by the refusals', (select value from public.remote_config where key = 'rollouts'), '{}'::jsonb);

-- ── §1 hq_set_rollout ───────────────────────────────────────────────────────────────────────────────────────
set role authenticated;
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2');
select pg_temp.expect_error('rollout: blank reason', $q$select public.hq_set_rollout('a', '{"on": true, "pct": 5}', '  ')$q$, '22023');
select pg_temp.expect_error('rollout: null reason', $q$select public.hq_set_rollout('a', '{"on": true, "pct": 5}', null)$q$, '22023');
select pg_temp.expect_error('rollout: 501-character reason', format($q$select public.hq_set_rollout('a', '{"on": true, "pct": 5}', %L)$q$, repeat('r', 501)), '22023');
select pg_temp.expect_error('rollout: bad name', $q$select public.hq_set_rollout('Bad Name', '{"on": true, "pct": 5}', 'r')$q$, '22023');
select pg_temp.expect_error('rollout: null name', $q$select public.hq_set_rollout(null, '{"on": true, "pct": 5}', 'r')$q$, '22023');
select pg_temp.expect_error('rollout: store_mode refused', $q$select public.hq_set_rollout('store_mode', '{"on": true, "pct": 5}', 'r')$q$, '22023');
select pg_temp.expect_error('rollout: player_identity refused', $q$select public.hq_set_rollout('player_identity', null, 'r')$q$, '22023');
select pg_temp.expect_error('rollout: bad rule', $q$select public.hq_set_rollout('a', '{"on": true}', 'r')$q$, '22023');
select pg_temp.expect_error('rollout: bad override', $q$select public.hq_set_rollout('a', '{"on": true, "pct": 5, "apps": {"tv": {"on": true}}}', 'r')$q$, '22023');
select public.hq_set_rollout('new_feed', '{"on": true, "pct": 20, "langs": {"fr": {"pct": 100}}}', 'start the French rollout') as r1 \gset
select pg_temp.expect('rollout set: changed', (:'r1'::jsonb ->> 'changed')::boolean, true);
select pg_temp.expect('rollout set: key', :'r1'::jsonb ->> 'key', 'rollouts');
select pg_temp.expect('rollout set: value holds the rule', :'r1'::jsonb -> 'value' -> 'new_feed' -> 'langs' -> 'fr' ->> 'pct', '100');
select pg_temp.expect('rollout set: updated_at returned', (:'r1'::jsonb ->> 'updated_at') is not null, true);
select pg_temp.expect('rollout set again: no-op',
  (public.hq_set_rollout('new_feed', '{"on": true, "pct": 20, "langs": {"fr": {"pct": 100}}}', 'again') ->> 'changed')::boolean, false);
select pg_temp.expect_error('rollout: stale write refused',
  $q$select public.hq_set_rollout('new_feed', '{"on": true, "pct": 50}', 'r', now() - interval '10 years')$q$, '40001');
select public.hq_set_rollout('new_feed', '{"on": true, "pct": 50}', 'widen', (:'r1'::jsonb ->> 'updated_at')::timestamptz) as r2 \gset
select pg_temp.expect('rollout update with the current updated_at: changed', (:'r2'::jsonb ->> 'changed')::boolean, true);
select pg_temp.expect('rollout update replaced the rule', :'r2'::jsonb -> 'value' -> 'new_feed', '{"on": true, "pct": 50}'::jsonb);
select pg_temp.expect('rollout second rule', (public.hq_set_rollout('other', '{"on": false, "pct": 0}', 'park it') -> 'value') ? 'new_feed', true);
select pg_temp.expect('rollout delete: changed', (public.hq_set_rollout('other', null, 'drop it') ->> 'changed')::boolean, true);
select pg_temp.expect('rollout delete of a missing rule: no-op', (public.hq_set_rollout('never_was', null, 'drop it') ->> 'changed')::boolean, false);
reset role;
select pg_temp.expect('rollouts row after the writes', (select value from public.remote_config where key = 'rollouts'),
  '{"new_feed": {"on": true, "pct": 50}}'::jsonb);
select pg_temp.expect('rollout audit: actions in order',
  (select string_agg(action || ' ' || target, ', ' order by id) from public.hq_audit_log where action like 'rollout.%'),
  'rollout.set rollouts.new_feed, rollout.set rollouts.new_feed, rollout.set rollouts.other, rollout.delete rollouts.other');
select pg_temp.expect('rollout audit: update old and new rule',
  (select row(old_value, new_value, reason, aal)::text from public.hq_audit_log where action = 'rollout.set' and reason = 'widen'),
  row('{"on": true, "pct": 20, "langs": {"fr": {"pct": 100}}}'::jsonb, '{"on": true, "pct": 50}'::jsonb, 'widen', 'aal2')::text);
select pg_temp.expect('rollout audit: delete keeps the old rule, new null',
  (select row(old_value, new_value)::text from public.hq_audit_log where action = 'rollout.delete'),
  row('{"on": false, "pct": 0}'::jsonb, null::jsonb)::text);
-- The 100-rule limit through the RPC.
update public.remote_config set value = value || (select jsonb_object_agg('r' || g, '{"on": true, "pct": 1}'::jsonb) from generate_series(1, 98) g)
 where key = 'rollouts';
set role authenticated;
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2');
select pg_temp.expect('rollout: the 100th rule fits', (public.hq_set_rollout('r100', '{"on": true, "pct": 1}', 'fill') ->> 'changed')::boolean, true);
select pg_temp.expect_error('rollout: the 101st rule refused', $q$select public.hq_set_rollout('r101', '{"on": true, "pct": 1}', 'fill')$q$, '22023');
select pg_temp.expect('rollout: editing a rule at 100 still works', (public.hq_set_rollout('r1', '{"on": false, "pct": 1}', 'edit') ->> 'changed')::boolean, true);
reset role;
update public.remote_config set value = '{"new_feed": {"on": true, "pct": 50}}' where key = 'rollouts';

-- ── §2 Provider routing ─────────────────────────────────────────────────────────────────────────────────────
set role authenticated;
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2');
select pg_temp.expect_error('route: unknown provider', $q$select public.hq_set_provider_route('openai', 'standby', 'r')$q$, '22023');
select pg_temp.expect_error('route: unknown slot', $q$select public.hq_set_provider_route('openrouter', 'backup', 'r')$q$, '22023');
select pg_temp.expect_error('route: reason required', $q$select public.hq_set_provider_route('openrouter', 'standby', '')$q$, '22023');
select pg_temp.expect_error('route: stale', $q$select public.hq_set_provider_route('openrouter', 'standby', 'r', now() - interval '1 year')$q$, '40001');
select public.hq_set_provider_route('openrouter', 'standby', 'OpenRouter 402 on the primary key') as p1 \gset
select pg_temp.expect('route: switched', (:'p1'::jsonb ->> 'changed')::boolean, true);
select pg_temp.expect('route: row returned', :'p1'::jsonb ->> 'preferred_slot', 'standby');
select pg_temp.expect('route: same slot is a no-op', (public.hq_set_provider_route('openrouter', 'standby', 'again') ->> 'changed')::boolean, false);
select pg_temp.expect('route: back with the current updated_at',
  (public.hq_set_provider_route('openrouter', 'primary', 'recovered', (:'p1'::jsonb ->> 'updated_at')::timestamptz) ->> 'changed')::boolean, true);
select pg_temp.expect('route: elevenlabs to standby', (public.hq_set_provider_route('elevenlabs', 'standby', 'quota') ->> 'preferred_slot'), 'standby');
reset role;
select pg_temp.expect('route audit rows',
  (select string_agg(target || ':' || (old_value #>> '{}') || '>' || (new_value #>> '{}'), ', ' order by id) from public.hq_audit_log where action = 'provider.route'),
  'provider.openrouter:primary>standby, provider.openrouter:standby>primary, provider.elevenlabs:primary>standby');
set role service_role;
select pg_temp.expect('service role reads the routing', (select preferred_slot from public.ops_provider_routing where provider = 'elevenlabs'), 'standby');
select pg_temp.expect_error('service role cannot write the routing', $q$update public.ops_provider_routing set preferred_slot = 'primary'$q$, '42501');
reset role;

-- ── §2 Reliability (shape both ways; data with 0037) ────────────────────────────────────────────────────────
insert into public.llm_ledger (day, task, calls) values (current_date, 'feed', 7);
\if :with0037
update public.llm_ledger set settled_calls = 5 where day = current_date and task = 'feed';
insert into public.provider_events (at, provider, slot, source, status, outcome) values
  (now() - interval '10 minutes', 'openrouter', 'primary', 'rewrite', 402, 'failover'),
  (now() - interval '9 minutes', 'openrouter', 'primary', 'rewrite', 402, 'failover'),
  (now() - interval '8 minutes', 'openrouter', 'standby', 'rewrite', 500, 'failed'),
  (now() - interval '5 minutes', 'openrouter', 'primary', 'rewrite', 200, 'recovered'),
  (now() - interval '3 days', 'elevenlabs', 'primary', 'tts', 429, 'failover');
insert into public.ops_alerts (id, raised_at, last_seen, kind, severity, message, detail, dedupe_key, resolved_at) values
  (101, now() - interval '30 minutes', now(), 'provider', 'critical',
   'OpenRouter 402 for owner@example.test at https://api.example.test/v1?key=abc key sk-or-v1-0123456789abcdef0123 ' || repeat('x', 300),
   '{}', 'provider:openrouter', null),
  (102, now() - interval '20 minutes', now(), 'cron', 'warning', 'cron job failed', '{}', 'cron:x', null),
  (103, now() - interval '2 days', now(), 'cron', 'critical', 'old open critical', '{}', 'cron:old', null),
  (104, now() - interval '5 hours', now(), 'smoke', 'warning', 'resolved in window', '{}', 'smoke:a', now() - interval '1 hour'),
  (105, now() - interval '9 days', now(), 'smoke', 'warning', 'resolved long ago', '{}', 'smoke:b', now() - interval '8 days');
insert into public.health_checks (at, run_id, name, ok, detail) values
  (now() - interval '3 hours', 'r1', 'feed', true, '{}'),
  (now() - interval '2 hours', 'r2', 'feed', false, '{"error": "502 from https://x.test/a?token=zzz for a@b.example"}'),
  (now() - interval '1 hour', 'r3', 'feed', true, '{}'),
  (now() - interval '1 hour', 'r3', 'tts', true, '{"ms": 120}');
\endif
set role authenticated;
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2');
select public.hq_reliability(24) as rel \gset
select pg_temp.expect('reliability: installed flag', (:'rel'::jsonb ->> 'installed')::boolean, :with0037);
select pg_temp.expect('reliability: routing has both providers', jsonb_array_length(:'rel'::jsonb -> 'routing'), 2);
select pg_temp.expect('reliability: hours clamped to 168', (public.hq_reliability(1000) ->> 'hours')::int, 168);
select pg_temp.expect('reliability: hours clamped to 1', (public.hq_reliability(-3) ->> 'hours')::int, 1);
select pg_temp.expect('reliability: every key present',
  (select array_agg(k order by k) from jsonb_object_keys(:'rel'::jsonb) k),
  array['alerts_open', 'alerts_recent', 'checks', 'events', 'hourly', 'hours', 'installed', 'last_smoke_at', 'llm_today', 'routing']);
select pg_temp.expect('reliability: llm_today calls', (:'rel'::jsonb -> 'llm_today' ->> 'calls')::int, 7);
\if :with0037
select pg_temp.expect('reliability: llm_today settled', (:'rel'::jsonb -> 'llm_today' ->> 'settled')::int, 5);
select pg_temp.expect('reliability: events grouped in the window', jsonb_array_length(:'rel'::jsonb -> 'events'), 3);
select pg_temp.expect('reliability: failover count',
  (select (e ->> 'n')::int from jsonb_array_elements(:'rel'::jsonb -> 'events') e where e ->> 'outcome' = 'failover'), 2);
select pg_temp.expect('reliability: hourly failovers+failures+recoveries',
  (select sum((e ->> 'failovers')::int + (e ->> 'failures')::int + (e ->> 'recoveries')::int)::int from jsonb_array_elements(:'rel'::jsonb -> 'hourly') e), 4);
select pg_temp.expect('reliability: the 3-day-old event shows over 168 h',
  jsonb_array_length(public.hq_reliability(168) -> 'events'), 4);
select pg_temp.expect('reliability: three open alerts', jsonb_array_length(:'rel'::jsonb -> 'alerts_open'), 3);
select pg_temp.expect('reliability: critical first', :'rel'::jsonb -> 'alerts_open' -> 0 ->> 'severity', 'critical');
select pg_temp.expect('reliability: message masked',
  position('owner@example.test' in :'rel'::jsonb ->> 'alerts_open') = 0 and position('sk-or-v1' in :'rel'::jsonb ->> 'alerts_open') = 0
  and position('key=abc' in :'rel'::jsonb ->> 'alerts_open') = 0, true);
select pg_temp.expect('reliability: message cut to 300',
  (select length(e ->> 'message') from jsonb_array_elements(:'rel'::jsonb -> 'alerts_open') e where (e ->> 'id')::int = 101), 300);
select pg_temp.expect('reliability: message start kept',
  (select left(e ->> 'message', 81) from jsonb_array_elements(:'rel'::jsonb -> 'alerts_open') e where (e ->> 'id')::int = 101),
  'OpenRouter 402 for [email] at https://api.example.test/v1?[query] key [key] xxxxx');
select pg_temp.expect('reliability: recent alerts in the window', jsonb_array_length(:'rel'::jsonb -> 'alerts_recent'), 1);
select pg_temp.expect('reliability: two checks', jsonb_array_length(:'rel'::jsonb -> 'checks'), 2);
select pg_temp.expect('reliability: feed pass rate',
  (select (c ->> 'pass_rate')::numeric from jsonb_array_elements(:'rel'::jsonb -> 'checks') c where c ->> 'name' = 'feed'), 0.667);
select pg_temp.expect('reliability: feed runs', (select (c ->> 'runs')::int from jsonb_array_elements(:'rel'::jsonb -> 'checks') c where c ->> 'name' = 'feed'), 3);
select pg_temp.expect('reliability: latest feed check ok', (select (c ->> 'ok')::boolean from jsonb_array_elements(:'rel'::jsonb -> 'checks') c where c ->> 'name' = 'feed'), true);
select pg_temp.expect('reliability: tts detail kept', (select c -> 'detail' from jsonb_array_elements(:'rel'::jsonb -> 'checks') c where c ->> 'name' = 'tts'), '{"ms": 120}'::jsonb);
select pg_temp.expect('reliability: last smoke', (:'rel'::jsonb ->> 'last_smoke_at') is not null, true);
\else
select pg_temp.expect('reliability without 0037: llm_today settled null', :'rel'::jsonb -> 'llm_today' -> 'settled', 'null'::jsonb);
select pg_temp.expect('reliability without 0037: lists empty',
  jsonb_array_length(:'rel'::jsonb -> 'events') + jsonb_array_length(:'rel'::jsonb -> 'hourly') + jsonb_array_length(:'rel'::jsonb -> 'alerts_open')
  + jsonb_array_length(:'rel'::jsonb -> 'alerts_recent') + jsonb_array_length(:'rel'::jsonb -> 'checks'), 0);
select pg_temp.expect('reliability without 0037: no last smoke', :'rel'::jsonb -> 'last_smoke_at', 'null'::jsonb);
\endif
reset role;
select pg_temp.expect('safe text: masks and cuts', public.hq_safe_text('mail a@b.example Bearer abc.def ' || repeat('y', 50), 30),
  'mail [email] Bearer [token] y…');
select pg_temp.expect('safe text: null stays null', public.hq_safe_text(null, 10), null::text);

-- ── §3 Approvals: producers ─────────────────────────────────────────────────────────────────────────────────
set role service_role;
select public.request_owner_approval('content', 'Publish 3 French news shorts', 'Batch of 9 Dec', '{"items": 3}', 'social-publish', 'publish:2026-12-09') as a1 \gset
select pg_temp.expect('approval: dedupe returns the pending id',
  public.request_owner_approval('content', 'Publish 3 French news shorts', 'again', '{}', 'social-publish', 'publish:2026-12-09'), :a1::bigint);
select public.request_owner_approval('job', 'Re-run pack_pregen', '', null, 'ops', null, now() + interval '1 day', '/hq/#jobs') as a2 \gset
select public.request_owner_approval('send', 'Send the newsletter', '', '{}', 'newsletter', null, null, 'https://okiri.app/x') as a3 \gset
select public.request_owner_approval('other', 'Another', null, '{}', 'ops') as a4 \gset
select public.request_owner_approval('other', 'Will expire', '', '{}', 'ops', 'exp:1', now() + interval '1 hour') as a5 \gset
select pg_temp.expect('approval: no dedupe key gives distinct rows',
  public.request_owner_approval('other', 'Another', null, '{}', 'ops') <> :a4::bigint, true);
select pg_temp.expect_error('approval: unknown kind', $q$select public.request_owner_approval('deploy', 't', '', '{}', 's')$q$, '22023');
select pg_temp.expect_error('approval: empty title', $q$select public.request_owner_approval('job', '', '', '{}', 's')$q$, '22023');
select pg_temp.expect_error('approval: null source', $q$select public.request_owner_approval('job', 't', '', '{}', null)$q$, '22023');
select pg_temp.expect_error('approval: http link', $q$select public.request_owner_approval('job', 't', '', '{}', 's', null, null, 'http://evil.test')$q$, '22023');
select pg_temp.expect_error('approval: expiry in the past', $q$select public.request_owner_approval('job', 't', '', '{}', 's', null, now() - interval '1 minute')$q$, '22023');
select pg_temp.expect_error('approval: payload over 16 KB', format($q$select public.request_owner_approval('job', 't', '', %L, 's')$q$,
  jsonb_build_object('blob', (select string_agg(md5(g::text), '') from generate_series(1, 700) g))), '22023');
select pg_temp.expect_error('approval: payload a string', $q$select public.request_owner_approval('job', 't', '', '"x"', 's')$q$, '22023');
select pg_temp.expect('approval: status pending', public.owner_approval_status(:a1), 'pending');
select pg_temp.expect('approval: unknown id status null', public.owner_approval_status(999999), null::text);
select pg_temp.expect('approval: consume of a pending row false', public.consume_owner_approval(:a1), false);
reset role;
update public.hq_approvals set expires_at = now() - interval '1 second' where id = :a5;
set role service_role;
select pg_temp.expect('approval: overdue becomes expired on status', public.owner_approval_status(:a5), 'expired');
select pg_temp.expect('approval: an expired dedupe key gets a new row',
  public.request_owner_approval('other', 'Will expire', '', '{}', 'ops', 'exp:1') <> :a5::bigint, true);
reset role;

-- Content held elsewhere.
insert into public.ai_reports (user_id, language, surface, reason, message_hash, status)
select '00000000-0000-0000-0000-00000000000c', 'fr', 'coach', 'wrong', md5(g::text) || md5(g::text), s
  from generate_series(1, 4) g, (values ('new'), ('triaged'), ('dismissed')) v(s) where g <= case s when 'new' then 3 when 'triaged' then 1 else 4 end;
insert into public.channels (id, status, language) values
  ('UC' || repeat('a', 22), 'pending', 'fr'), ('UC' || repeat('b', 22), 'pending', 'fr'), ('UC' || repeat('c', 22), 'approved', 'fr');
insert into public.query_bank (query, status, language) values ('les infos', 'proposed', 'fr'), ('la météo', 'active', 'fr');

-- ── §3 Approvals: HQ ────────────────────────────────────────────────────────────────────────────────────────
set role authenticated;
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2');
select public.hq_approvals() as q1 \gset
select pg_temp.expect('hq_approvals: pending items', jsonb_array_length(:'q1'::jsonb -> 'items'), 6);
select pg_temp.expect('hq_approvals: pending count', (:'q1'::jsonb -> 'counts' ->> 'pending')::int, 6);
select pg_temp.expect('hq_approvals: pending by kind', :'q1'::jsonb -> 'counts' -> 'pending_by_kind',
  '{"content": 1, "job": 1, "send": 1, "other": 3}'::jsonb);
select pg_temp.expect('hq_approvals: item keys',
  (select array_agg(k order by k) from jsonb_object_keys(:'q1'::jsonb -> 'items' -> 0) k),
  array['by_me', 'consumed_at', 'decided_at', 'decision_note', 'expires_at', 'id', 'kind', 'link', 'payload', 'requested_at',
        'source', 'status', 'summary', 'title']);
select pg_temp.expect('hq_approvals: no decided_by uuid leaks', position('00000000-0000' in :'q1'::text) = 0, true);
select pg_temp.expect('held_elsewhere: AI reports to review (new + triaged)',
  (select (h ->> 'count')::int from jsonb_array_elements(:'q1'::jsonb -> 'held_elsewhere') h where h ->> 'source' = 'ai_reports'), 4);
select pg_temp.expect('held_elsewhere: channels waiting',
  (select (h ->> 'count')::int from jsonb_array_elements(:'q1'::jsonb -> 'held_elsewhere') h where h ->> 'source' = 'channels'), 2);
select pg_temp.expect('held_elsewhere: proposed searches',
  (select (h ->> 'count')::int from jsonb_array_elements(:'q1'::jsonb -> 'held_elsewhere') h where h ->> 'source' = 'query_bank'), 1);
select pg_temp.expect('held_elsewhere: all five sources found',
  (select string_agg(h ->> 'source', ',') from jsonb_array_elements(:'q1'::jsonb -> 'held_elsewhere') h),
  'ai_reports,channels,query_bank,official_items,news_quality');
select pg_temp.expect('held_elsewhere: labels present',
  (select bool_and(length(h ->> 'label') > 0) from jsonb_array_elements(:'q1'::jsonb -> 'held_elsewhere') h), true);
select pg_temp.expect_error('hq_approvals: bad status', $q$select public.hq_approvals('open')$q$, '22023');
select pg_temp.expect('hq_approvals: limit clamped', jsonb_array_length(public.hq_approvals('all', 0) -> 'items'), 1);
select pg_temp.expect('hq_approvals: all includes the expired row', jsonb_array_length(public.hq_approvals('all', 500) -> 'items'), 7);
select pg_temp.expect_error('decide: bad decision', format($q$select public.hq_decide_approval(%s, 'maybe', 'r')$q$, :a1), '22023');
select pg_temp.expect_error('decide: reason required', format($q$select public.hq_decide_approval(%s, 'approve', ' ')$q$, :a1), '22023');
select pg_temp.expect_error('decide: unknown id', $q$select public.hq_decide_approval(999999, 'approve', 'r')$q$, 'P0002');
select pg_temp.expect_error('decide: expired row', format($q$select public.hq_decide_approval(%s, 'approve', 'r')$q$, :a5), '40001');
select public.hq_decide_approval(:a1, 'approve', 'looks right') as d1 \gset
select pg_temp.expect('decide: approved', :'d1'::jsonb ->> 'status', 'approved');
select pg_temp.expect('decide: note is the reason', :'d1'::jsonb ->> 'decision_note', 'looks right');
select pg_temp.expect_error('decide twice: stale', format($q$select public.hq_decide_approval(%s, 'reject', 'changed my mind')$q$, :a1), '40001');
select pg_temp.expect('decide: reject', public.hq_decide_approval(:a2, 'reject', 'not now') ->> 'status', 'rejected');
select public.hq_approvals('decided') as q2 \gset
select pg_temp.expect('decided tab: two items', jsonb_array_length(:'q2'::jsonb -> 'items'), 2);
select pg_temp.expect('decided tab: by_me', (select bool_and((i ->> 'by_me')::boolean) from jsonb_array_elements(:'q2'::jsonb -> 'items') i), true);
select pg_temp.expect('counts: approved_7d', (:'q2'::jsonb -> 'counts' ->> 'approved_7d')::int, 1);
select pg_temp.expect('counts: rejected_7d', (:'q2'::jsonb -> 'counts' ->> 'rejected_7d')::int, 1);
reset role;
select pg_temp.expect('decide: decided_by is the owner',
  (select decided_by::text from public.hq_approvals where id = :a1), '00000000-0000-0000-0000-00000000000a');
select pg_temp.expect('decide: audit rows',
  (select string_agg(action || ' ' || target || ' ' || old_value::text || '>' || new_value::text, '; ' order by id)
     from public.hq_audit_log where action like 'approval.%'),
  format('approval.approve approval:%s {"status": "pending"}>{"status": "approved"}; approval.reject approval:%s {"status": "pending"}>{"status": "rejected"}', :a1, :a2));
update public.hq_approvals set expires_at = now() - interval '1 second' where id = :a3;
set role authenticated;
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2');
select pg_temp.expect('hq_approvals expires overdue rows first', (public.hq_approvals() -> 'counts' ->> 'pending')::int, 3);
reset role;
select pg_temp.expect('the overdue row is expired', (select status from public.hq_approvals where id = :a3), 'expired');
set role service_role;
select pg_temp.expect('consume: approved row once', public.consume_owner_approval(:a1), true);
select pg_temp.expect('consume: not twice', public.consume_owner_approval(:a1), false);
select pg_temp.expect('consume: rejected row false', public.consume_owner_approval(:a2), false);
select pg_temp.expect('consume: unknown false', public.consume_owner_approval(999999), false);
select pg_temp.expect('cancel: pending row', public.cancel_owner_approval(:a4), true);
select pg_temp.expect('cancel: not twice', public.cancel_owner_approval(:a4), false);
select pg_temp.expect('cancel: approved row untouched', public.cancel_owner_approval(:a1), false);
select pg_temp.expect('cancel: status cancelled', public.owner_approval_status(:a4), 'cancelled');
reset role;

-- ── §4 Alerts: settings ─────────────────────────────────────────────────────────────────────────────────────
set role authenticated;
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2');
select pg_temp.expect_error('settings: ' || label, format('select public.hq_set_alert_settings(%L, %L)', v, 'r'), '22023')
  from (values
    ('not an object', '[]'),
    ('a missing key', '{"email": true, "push": true, "min_severity": "warning"}'),
    ('an extra key', '{"email": true, "push": true, "min_severity": "warning", "approvals": true, "sms": true}'),
    ('email a string', '{"email": "yes", "push": true, "min_severity": "warning", "approvals": true}'),
    ('min_severity info', '{"email": true, "push": true, "min_severity": "info", "approvals": true}'),
    ('min_severity a number', '{"email": true, "push": true, "min_severity": 2, "approvals": true}')) x(label, v);
select pg_temp.expect_error('settings: reason required',
  $q$select public.hq_set_alert_settings('{"email": true, "push": true, "min_severity": "critical", "approvals": true}', '')$q$, '22023');
select pg_temp.expect_error('settings: stale',
  $q$select public.hq_set_alert_settings('{"email": true, "push": true, "min_severity": "critical", "approvals": true}', 'r', now() - interval '1 year')$q$, '40001');
select pg_temp.expect('settings: no-op',
  (public.hq_set_alert_settings('{"email": true, "push": true, "min_severity": "warning", "approvals": true}', 'same') ->> 'changed')::boolean, false);
select pg_temp.expect('hq_alerts: settings shown', public.hq_alerts() -> 'settings' ->> 'min_severity', 'warning');
select pg_temp.expect('hq_alerts: installed flag', (public.hq_alerts() ->> 'installed')::boolean, :with0037);

-- ── §4 Push subscriptions ───────────────────────────────────────────────────────────────────────────────────
select pg_temp.expect_error('push: refuses ' || e, format('select public.hq_push_subscribe(%L, %L, %L, %L)', e, 'BNcR-abc_123', 'k-9_x', 'phone'), '22023')
  from unnest(array[
    'http://fcm.googleapis.com/fcm/send/x',
    'https://evil.example/fcm/send/x',
    'https://fcm.googleapis.com.evil.example/x',
    'https://fcm.googleapis.com@evil.example/x',
    'https://fcm.googleapis.com:8443/x',
    'https://notify.windows.com/x',
    'https://evilnotify.windows.com/x',
    'https://evil.example/?h=fcm.googleapis.com',
    'ftp://web.push.apple.com/x']) e;
select pg_temp.expect_error('push: null endpoint', $q$select public.hq_push_subscribe(null, 'a', 'b', null)$q$, '22023');
select pg_temp.expect_error('push: p256dh not base64url', $q$select public.hq_push_subscribe('https://fcm.googleapis.com/fcm/send/x', 'a b<', 'b', null)$q$, '22023');
select pg_temp.expect_error('push: auth too long', format($q$select public.hq_push_subscribe('https://fcm.googleapis.com/fcm/send/x', 'a', %L, null)$q$, repeat('b', 101)), '22023');
select pg_temp.expect_error('push: label too long', format($q$select public.hq_push_subscribe('https://fcm.googleapis.com/fcm/send/x', 'a', 'b', %L)$q$, repeat('l', 81)), '22023');
select public.hq_push_subscribe('https://fcm.googleapis.com/fcm/send/tok-1', 'BNcR-abc_123', 'k-9_x', 'Pixel') as s1 \gset
select pg_temp.expect('push: fcm accepted, host only', :'s1'::jsonb ->> 'host', 'fcm.googleapis.com');
select public.hq_push_subscribe('https://wns2-par02p.notify.windows.com/w/?token=AbC', 'BNcR', 'k9', 'Surface') as s2 \gset
select pg_temp.expect('push: *.notify.windows.com accepted', :'s2'::jsonb ->> 'host', 'wns2-par02p.notify.windows.com');
select public.hq_push_subscribe('https://web.push.apple.com/QGx', 'BNcR', 'k9', 'iPhone') as s3 \gset
select pg_temp.expect('push: apple accepted', :'s3'::jsonb ->> 'host', 'web.push.apple.com');
select pg_temp.expect('push: mozilla accepted',
  public.hq_push_subscribe('https://updates.push.services.mozilla.com/wpush/v2/x', 'BNcR', 'k9', null) ->> 'host', 'updates.push.services.mozilla.com');
select pg_temp.expect('hq_alerts: four subscriptions', jsonb_array_length(public.hq_alerts() -> 'push_subscriptions'), 4);
select pg_temp.expect('hq_alerts: endpoints never shown', position('tok-1' in (public.hq_alerts() -> 'push_subscriptions')::text) = 0
  and position('token=AbC' in (public.hq_alerts() -> 'push_subscriptions')::text) = 0, true);
select pg_temp.expect_error('unsubscribe: reason required', format($q$select public.hq_push_unsubscribe(%s, '')$q$, :'s1'::jsonb ->> 'id'), '22023');
select pg_temp.expect_error('unsubscribe: unknown', $q$select public.hq_push_unsubscribe(999999, 'r')$q$, 'P0002');
select pg_temp.expect('unsubscribe: revoked', (public.hq_push_unsubscribe((:'s1'::jsonb ->> 'id')::bigint, 'lost the phone') ->> 'revoked_at') is not null, true);
select pg_temp.expect('unsubscribe again: no-op', (public.hq_push_unsubscribe((:'s1'::jsonb ->> 'id')::bigint, 'again') ->> 'changed')::boolean, false);
select pg_temp.expect('re-subscribe un-revokes the same row',
  (select row((r ->> 'id')::bigint, r -> 'revoked_at')::text
     from (select public.hq_push_subscribe('https://fcm.googleapis.com/fcm/send/tok-1', 'BNcR', 'k9', 'Pixel again') r) z),
  row((:'s1'::jsonb ->> 'id')::bigint, 'null'::jsonb)::text);
select public.hq_push_unsubscribe((:'s3'::jsonb ->> 'id')::bigint, 'not used') as u3 \gset
reset role;
select pg_temp.expect('push audit: subscribe targets are hosts',
  (select count(*) from public.hq_audit_log where action = 'push.subscribe' and target in ('fcm.googleapis.com', 'wns2-par02p.notify.windows.com',
     'web.push.apple.com', 'updates.push.services.mozilla.com')), 5::bigint);
select pg_temp.expect('push audit: two unsubscribes', (select count(*) from public.hq_audit_log where action = 'push.unsubscribe'), 2::bigint);
select pg_temp.expect('push audit: endpoint tokens never in the audit',
  (select count(*) from public.hq_audit_log where target like '%tok-1%' or new_value::text like '%tok-1%'), 0::bigint);

-- ── §4 Acks ─────────────────────────────────────────────────────────────────────────────────────────────────
set role authenticated;
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2');
select pg_temp.expect_error('ack: reason required', $q$select public.hq_ack_alert(102, ' ')$q$, '22023');
select pg_temp.expect_error('ack: unknown alert', $q$select public.hq_ack_alert(999999, 'r')$q$, 'P0002');
\if :with0037
select pg_temp.expect('ack: acked', public.hq_ack_alert(101, 'switching to standby') ->> 'note', 'switching to standby');
select pg_temp.expect('ack: re-ack updates the note', public.hq_ack_alert(101, 'standby is fine') ->> 'note', 'standby is fine');
select pg_temp.expect('hq_alerts: open list shows the ack',
  (select a ->> 'ack_note' from jsonb_array_elements(public.hq_alerts() -> 'open') a where (a ->> 'id')::int = 101), 'standby is fine');
select pg_temp.expect('hq_alerts: three open, critical first',
  (select string_agg(a ->> 'id', ',') from jsonb_array_elements(public.hq_alerts() -> 'open') a), '101,103,102');
select pg_temp.expect('hq_alerts: recent (7 days)', jsonb_array_length(public.hq_alerts() -> 'recent'), 1);
select pg_temp.expect('hq_alerts: message masked', position('owner@example.test' in (public.hq_alerts() -> 'open')::text) = 0, true);
reset role;
select pg_temp.expect('ack audit: two rows, second with the old note',
  (select string_agg(coalesce(old_value ->> 'note', '-') || '>' || (new_value ->> 'note'), ', ' order by id) from public.hq_audit_log
    where action = 'alert.ack' and target = 'alert:101'),
  '->switching to standby, switching to standby>standby is fine');
\else
select pg_temp.expect_error('ack without 0037: P0002', $q$select public.hq_ack_alert(101, 'r')$q$, 'P0002');
select pg_temp.expect('hq_alerts without 0037: open and recent empty',
  jsonb_array_length(public.hq_alerts() -> 'open') + jsonb_array_length(public.hq_alerts() -> 'recent'), 0);
reset role;
\endif

-- ── §4 Delivery ─────────────────────────────────────────────────────────────────────────────────────────────
set role service_role;
select pg_temp.expect_error('outbox: bad channel', $q$select public.hq_alert_outbox('sms')$q$, '22023');
select public.hq_alert_outbox('email') as o1 \gset
select pg_temp.expect('outbox email: approvals pending in 24 h (not cancelled, expired or decided)', jsonb_array_length(:'o1'::jsonb -> 'approvals'), 2);
select pg_temp.expect('outbox email: approvals carry id, kind, title only',
  (select array_agg(k order by k) from jsonb_object_keys(:'o1'::jsonb -> 'approvals' -> 0) k), array['id', 'kind', 'title']);
select pg_temp.expect('outbox email: no subscriptions', jsonb_array_length(:'o1'::jsonb -> 'subscriptions'), 0);
select pg_temp.expect('outbox email: settings', :'o1'::jsonb -> 'settings' ->> 'min_severity', 'warning');
select public.hq_alert_outbox('push') as o2 \gset
select pg_temp.expect('outbox push: active subscriptions only', jsonb_array_length(:'o2'::jsonb -> 'subscriptions'), 3);
select pg_temp.expect('outbox push: subscription carries the endpoint',
  (select count(*) from jsonb_array_elements(:'o2'::jsonb -> 'subscriptions') s where s ->> 'endpoint' like 'https://%'), 3::bigint);
\if :with0037
select pg_temp.expect('outbox email: unacked open alerts of 24 h at warning+ (102 only: 101 acked, 103 old)',
  (select string_agg(a ->> 'id', ',') from jsonb_array_elements(:'o1'::jsonb -> 'alerts') a), '102');
reset role;
insert into public.ops_alerts (id, raised_at, kind, severity, message, dedupe_key) values
  (106, now() - interval '1 minute', 'provider', 'critical', 'elevenlabs down; key xi-0123456789abcdef0123456789', 'provider:elevenlabs');
set role service_role;
select pg_temp.expect('outbox: critical first',
  (select string_agg(a ->> 'id', ',') from jsonb_array_elements(public.hq_alert_outbox('email') -> 'alerts') a), '106,102');
select pg_temp.expect('outbox: message masked',
  (select a ->> 'message' from jsonb_array_elements(public.hq_alert_outbox('email') -> 'alerts') a where (a ->> 'id')::int = 106),
  'elevenlabs down; key [key]');
\else
select pg_temp.expect('outbox without 0037: no alerts', jsonb_array_length(:'o1'::jsonb -> 'alerts'), 0);
\endif
select pg_temp.expect_error('mark: bad items', $q$select public.hq_alert_mark('email', '[{"kind": "user", "id": 1}]', true, null)$q$, '22023');
select pg_temp.expect_error('mark: id not a number', $q$select public.hq_alert_mark('email', '[{"kind": "alert", "id": "1"}]', true, null)$q$, '22023');
select pg_temp.expect_error('mark: items not an array', $q$select public.hq_alert_mark('email', '{}', true, null)$q$, '22023');
select pg_temp.expect_error('mark: bad channel', $q$select public.hq_alert_mark('sms', '[]', true, null)$q$, '22023');
select pg_temp.expect_error('mark: ok required', $q$select public.hq_alert_mark('email', '[]', null, null)$q$, '22023');
select pg_temp.expect('mark: inserts', public.hq_alert_mark('email',
  jsonb_build_array(jsonb_build_object('kind', 'alert', 'id', 102), jsonb_build_object('kind', 'approval', 'id', :a4),
                    jsonb_build_object('kind', 'approval', 'id', (:'o1'::jsonb -> 'approvals' -> 0 ->> 'id')::bigint)), true, null), 3);
select pg_temp.expect('mark: idempotent', public.hq_alert_mark('email',
  jsonb_build_array(jsonb_build_object('kind', 'alert', 'id', 102)), true, null), 0);
select pg_temp.expect('mark: failed send recorded with a masked error', public.hq_alert_mark('push',
  jsonb_build_array(jsonb_build_object('kind', 'alert', 'id', 102)), false, 'HTTP 500 from https://push.test/a?auth=secret for a@b.example'), 1);
select pg_temp.expect('outbox email: notified items gone',
  jsonb_array_length(public.hq_alert_outbox('email') -> 'approvals'), 1);
\if :with0037
select pg_temp.expect('outbox email: alert 102 notified, 106 left',
  (select string_agg(a ->> 'id', ',') from jsonb_array_elements(public.hq_alert_outbox('email') -> 'alerts') a), '106');
select pg_temp.expect('outbox push: 102 marked failed is not retried',
  (select string_agg(a ->> 'id', ',') from jsonb_array_elements(public.hq_alert_outbox('push') -> 'alerts') a), '106');
\endif
select pg_temp.expect('outbox push: approvals still pending for push', jsonb_array_length(public.hq_alert_outbox('push') -> 'approvals'), 2);
select pg_temp.expect('push gone: revoked', public.hq_push_gone((:'o2'::jsonb -> 'subscriptions' -> 0 ->> 'endpoint')), true);
select pg_temp.expect('push gone: not twice', public.hq_push_gone((:'o2'::jsonb -> 'subscriptions' -> 0 ->> 'endpoint')), false);
select pg_temp.expect('push gone: unknown endpoint', public.hq_push_gone('https://fcm.googleapis.com/none'), false);
select pg_temp.expect('outbox push: gone subscription dropped', jsonb_array_length(public.hq_alert_outbox('push') -> 'subscriptions'), 2);
reset role;
select pg_temp.expect('mark: error masked in the table',
  (select error from public.hq_notifications where channel = 'push' and subject_id = 102), 'HTTP 500 from https://push.test/a?[query] for [email]');
set role authenticated;
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2');
select pg_temp.expect('hq_alerts: notification log', jsonb_array_length(public.hq_alerts() -> 'notifications'), 4);
select (public.hq_alerts() ->> 'settings_updated_at') as sts \gset
select pg_temp.expect('settings: critical only, push off',
  (public.hq_set_alert_settings('{"email": true, "push": false, "min_severity": "critical", "approvals": false}', 'quiet week', :'sts'::timestamptz) ->> 'changed')::boolean, true);
reset role;
select pg_temp.expect('settings audit', (select row(target, old_value ->> 'push', new_value ->> 'push', reason)::text
  from public.hq_audit_log where action = 'alerts.settings'), row('hq_settings.alerts', 'true', 'false', 'quiet week')::text);
set role service_role;
select pg_temp.expect('outbox push off: empty lists', (select row(jsonb_array_length(o -> 'alerts'), jsonb_array_length(o -> 'approvals'),
  jsonb_array_length(o -> 'subscriptions'))::text from (select public.hq_alert_outbox('push') o) z), row(0, 0, 0)::text);
select pg_temp.expect('outbox email approvals off: none', jsonb_array_length(public.hq_alert_outbox('email') -> 'approvals'), 0);
\if :with0037
select pg_temp.expect('outbox email critical only: 106 (critical) stays',
  (select string_agg(a ->> 'id', ',') from jsonb_array_elements(public.hq_alert_outbox('email') -> 'alerts') a), '106');
reset role;
insert into public.ops_alerts (id, raised_at, kind, severity, message, dedupe_key) values
  (107, now(), 'cron', 'warning', 'new warning', 'cron:new');
set role service_role;
select pg_temp.expect('outbox email critical only: new warning held back',
  (select string_agg(a ->> 'id', ',') from jsonb_array_elements(public.hq_alert_outbox('email') -> 'alerts') a), '106');
\endif
reset role;

-- ── The schedule ────────────────────────────────────────────────────────────────────────────────────────────
select pg_temp.expect_error('invoke: Vault secrets missing', 'select public.hq_alerts_invoke()', 'P0001');
insert into vault.secrets (name, secret) values ('project_url', 'https://example.supabase.test'), ('clip_pool_cron_secret', 's3cret')
on conflict (name) do nothing;
select pg_temp.expect('invoke: posts through pg_net', public.hq_alerts_invoke(), 1::bigint);

-- ── §2b Providers at a glance, the provider watch, and §2c the pipeline ─────────────────────────────────────
reset role;
select pg_temp.expect('anon cannot run ' || f, has_function_privilege('anon', f, 'execute'), false)
  from unnest(array['public.hq_providers()', 'public.hq_pipeline()', 'public.hq_provider_watch()']) f;
select pg_temp.expect('authenticated may call ' || f, has_function_privilege('authenticated', f, 'execute'), true)
  from unnest(array['public.hq_providers()', 'public.hq_pipeline()']) f;
select pg_temp.expect('hq_provider_watch is the service role''s',
  has_function_privilege('authenticated', 'public.hq_provider_watch()', 'execute'), false);
select pg_temp.expect('service_role may run hq_provider_watch',
  has_function_privilege('service_role', 'public.hq_provider_watch()', 'execute'), true);

-- Today's usage, seeded.
insert into public.llm_ledger (day, task, calls, micro_usd) values (current_date, 'news', 5, 123456);
insert into public.quota_ledger (day, provider, kind, units, calls) values
  (current_date, 'supadata', 'transcript', 95, 40),
  ((now() at time zone 'America/Los_Angeles')::date, 'youtube', 'search', 9500, 95);
-- The same reservations hit account, tier and global counters. Only the global counter
-- measures the whole service. Counting them again would trigger a false 90% warning.
insert into public.daily_counters (kind, day, used) values
  ('tts_chars:u1', current_date, 220000), ('tts_chars_standard', current_date, 250000),
  ('tts_chars', current_date, 250000);

set role authenticated;
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2');
select public.hq_providers() as prov \gset
select pg_temp.expect('providers: openrouter spend today', (:'prov'::jsonb #>> '{openrouter,llm_today,micro_usd}')::bigint, 123456::bigint);
select pg_temp.expect('providers: supadata credits today', (:'prov'::jsonb #>> '{supadata,today,credits}')::bigint, 95::bigint);
select pg_temp.expect('providers: youtube units today (Pacific day)', (:'prov'::jsonb #>> '{youtube,today,units}')::bigint, 9500::bigint);
select pg_temp.expect('providers: elevenlabs counts each reservation once',
  (:'prov'::jsonb #>> '{elevenlabs,tts_chars_today}')::bigint, 250000::bigint);
select pg_temp.as_user('00000000-0000-0000-0000-00000000000c', 'aal2');
select pg_temp.expect_error('providers: a learner gets 42501', 'select public.hq_providers()', '42501');
select pg_temp.expect_error('pipeline: a learner gets 42501', 'select public.hq_pipeline()', '42501');
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2');
reset role;

\if :with0037
-- The watch: a 402 and a 429 in the last hour raise; quota at 95 % warns; clearing resolves.
insert into public.provider_events (at, provider, slot, source, status, outcome) values
  (now(), 'openrouter', 'primary', 'news_ingest', 402, 'failed'),
  (now(), 'supadata', 'primary', 'captions', 429, 'failed');
set role service_role;
select public.hq_provider_watch() as w1 \gset
select pg_temp.expect('watch: installed', (:'w1'::jsonb ->> 'installed')::boolean, true);
reset role;
select pg_temp.expect('watch: 402, 429 and two quota alerts open',
  (select string_agg(dedupe_key, ',' order by dedupe_key) from public.ops_alerts where resolved_at is null and dedupe_key like 'provider:%'),
  'provider:openrouter:402,provider:supadata:429,provider:supadata:quota,provider:youtube:quota');
select pg_temp.expect('watch: the 402 is critical',
  (select severity from public.ops_alerts where dedupe_key = 'provider:openrouter:402' and resolved_at is null), 'critical');
select pg_temp.expect('watch: quota at 95% is a warning',
  (select severity from public.ops_alerts where dedupe_key = 'provider:supadata:quota' and resolved_at is null), 'warning');
set role service_role;
select pg_temp.expect('watch: a second run bumps, not duplicates',
  (select public.hq_provider_watch() is not null), true);
reset role;
select pg_temp.expect('watch: still four open', (select count(*) from public.ops_alerts where resolved_at is null and dedupe_key like 'provider:%'), 4::bigint);
update public.daily_counters set used = 450000 where kind = 'tts_chars' and day = current_date;
set role service_role;
select public.hq_provider_watch() as w_tts \gset
reset role;
select pg_temp.expect('watch: TTS warns at exactly 90 percent of the global cap',
  (select severity from public.ops_alerts where dedupe_key = 'provider:elevenlabs:quota' and resolved_at is null), 'warning');
update public.daily_counters set used = 250000 where kind = 'tts_chars' and day = current_date;
update public.provider_events set at = at - interval '2 hours' where status in (402, 429);
update public.quota_ledger set units = 10 where provider = 'supadata';
set role service_role;
select public.hq_provider_watch() as w2 \gset
reset role;
select pg_temp.expect('watch: cleared conditions resolve (youtube quota stays)',
  (select string_agg(dedupe_key, ',' order by dedupe_key) from public.ops_alerts where resolved_at is null and dedupe_key like 'provider:%'),
  'provider:youtube:quota');
set role authenticated;
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2');
select pg_temp.expect('providers: the open provider alert is in the read',
  (select jsonb_array_length(public.hq_providers() -> 'alerts_open') >= 1), true);
reset role;
\endif

-- §2c The pipeline.
insert into public.videos (id, title, language, audio_match, duration_seconds, is_short, kind, topic, source, pool_status, requires_target_transcript) values
  ('vidready001', 'ready', 'fr', 'target', 60, true, 'short', 'random', 'chart', 'ready', false),
  ('vidwaitcap1', 'waiting on captions', 'fr', 'unknown', 60, true, 'short', 'random', 'chart', 'candidate', true),
  ('vidcapdone1', 'captions arrived', 'fr', 'unknown', 60, true, 'short', 'random', 'chart', 'candidate', true);
insert into public.video_captions (video_id, lang, segments, source) values ('vidcapdone1', 'fr', '[]', 'native');
insert into public.ingest_runs (job, language, started_at, finished_at, status, stats) values
  ('news_ingest', 'fr', now() - interval '3 hours', now() - interval '3 hours', 'ok', '{}'),
  ('news_ingest', 'fr', now() - interval '1 hour', now() - interval '1 hour', 'ok', '{"stories": 4}'),
  ('discover_agent', 'fr', now() - interval '2 hours', now() - interval '2 hours', 'error', '{"error": "owner@example.test saw OpenRouter 402"}'),
  ('reverse', 'fr', now() - interval '2 hours', null, null, '{}');
set role authenticated;
select pg_temp.as_user('00000000-0000-0000-0000-00000000000a', 'aal2');
select public.hq_pipeline() as pipe \gset
select pg_temp.expect('pipeline: fr ready / candidates / waiting on captions',
  (select row((v ->> 'ready')::int, (v ->> 'candidates')::int, (v ->> 'waiting_captions')::int)::text
     from jsonb_array_elements(:'pipe'::jsonb -> 'videos') v where v ->> 'language' = 'fr'), row(1, 2, 1)::text);
select pg_temp.expect('pipeline: the last news run is the newest, ok',
  (select (r ->> 'status') || '/' || ((r ->> 'started_at')::timestamptz > now() - interval '90 minutes')::text
     from jsonb_array_elements(:'pipe'::jsonb -> 'runs') r where r ->> 'job' = 'news_ingest' and r ->> 'language' = 'fr'), 'ok/true');
select pg_temp.expect('pipeline: discover failure and the stuck reverse run are failures',
  (select string_agg((f ->> 'job') || ':' || (f ->> 'n') || ':stuck=' || (f ->> 'stuck'), ',' order by f ->> 'job')
     from jsonb_array_elements(:'pipe'::jsonb -> 'failures') f where f ->> 'language' = 'fr'),
  'discover_agent:1:stuck=0,reverse:1:stuck=1');
select pg_temp.expect('pipeline: failure stats are redacted',
  (select f #>> '{last_stats,error}' from jsonb_array_elements(:'pipe'::jsonb -> 'failures') f where f ->> 'job' = 'discover_agent'),
  '[email] saw OpenRouter 402');
reset role;
