-- Wave 5 privacy package: check migration 0035 on a throwaway local Postgres (run_privacy_check.sh).
--
-- Seeds two users' financial rows (revenue_events, store_subscriptions, one of them unbound but carrying A's
-- appAccountToken), deletes user A, then asserts: A's financial rows are KEPT and unlinked (user_id and
-- app_account_token null), B's are untouched, the answer reports them as unlinked, the registry explains both
-- tables; the three prune jobs are scheduled exactly once (0035 was applied twice); prune_account_deletions
-- removes only closed audit rows past the retention; prune_speak_transcribe, prune_proxy_usage and
-- prune_unplayable_reports clear old rows. Revoking a school membership preserves Personal progress, and
-- deleting the adult account removes its access grants while preserving the school's audit.
-- Learner rows are tagged with French and the synthetic "xx" language where a language applies.

\set ON_ERROR_STOP 1
begin;

insert into public.languages (code, display_name_en, enabled, tokenizer_id)
values ('xx', 'Synthetic', true, 'neutral') on conflict do nothing;
insert into auth.users (id) values
  ('aaaaaaaa-0000-4000-8000-00000000000a'), ('bbbbbbbb-0000-4000-8000-00000000000b')
on conflict do nothing;

do $$
declare
  a uuid := 'aaaaaaaa-0000-4000-8000-00000000000a';
  b uuid := 'bbbbbbbb-0000-4000-8000-00000000000b';
begin
  insert into public.store_subscriptions (original_transaction_id, user_id, app_account_token, product_id, environment, last_signed_at) values
    ('otx-a-1', a, a, 'okiri.plus.monthly', 'Production', now()),
    ('otx-a-2', null, a, 'okiri.plus.yearly', 'Sandbox', now()),        -- not bound yet, but carries A's token
    ('otx-b-1', b, b, 'okiri.plus.monthly', 'Production', now());
  insert into public.revenue_events (occurred_at, user_id, original_transaction_id, transaction_id, kind, environment, price_milli) values
    (now(), a, 'otx-a-1', 'tx-a-1', 'trial_started', 'Production', 0),
    (now(), a, 'otx-a-1', 'tx-a-2', 'converted', 'Production', 4990),
    (now(), b, 'otx-b-1', 'tx-b-1', 'converted', 'Production', 4990);
  insert into public.user_seen (user_id, language, item_id, first_seen, last_seen) values
    (a, 'fr', 'yt:abcdefghijk', now(), now()), (a, 'xx', 'yt:abcdefghijk', now(), now());
  -- Per-learner daily counters (wave 5 integration): A's go, B's and the service-wide ones stay.
  insert into public.daily_counters (kind, day, used) values
    ('tts_chars:' || a::text, current_date, 120), ('tts_standard_chars:' || a::text, current_date, 80),
    ('tts_chars:' || b::text, current_date, 40), ('tts_chars', current_date, 160)
  on conflict do nothing;
end $$;

-- The registry explains both financial tables (and nothing is uncovered).
do $$
declare v text;
begin
  select string_agg(table_schema || '.' || table_name || '.' || column_name, ', ') into v
    from public.user_data_coverage() where not covered;
  if v is not null then raise exception 'uncovered learner columns: %', v; end if;
  if not exists (select 1 from public.user_data_coverage()
                  where table_name = 'revenue_events' and column_name = 'user_id' and covered and how like 'kept for accounting%') then
    raise exception 'revenue_events must be listed as kept and unlinked';
  end if;
  if not exists (select 1 from public.user_data_coverage()
                  where table_name = 'store_subscriptions' and column_name = 'user_id' and covered and how like 'kept for accounting%') then
    raise exception 'store_subscriptions must be listed as kept and unlinked';
  end if;
end $$;

-- Delete A.
do $$
declare
  a uuid := 'aaaaaaaa-0000-4000-8000-00000000000a';
  b uuid := 'bbbbbbbb-0000-4000-8000-00000000000b';
  v jsonb;
begin
  v := public.delete_user_data(a);
  -- Kept, unlinked.
  if (select count(*) from public.revenue_events where original_transaction_id = 'otx-a-1') <> 2 then raise exception 'A''s revenue rows were deleted'; end if;
  if exists (select 1 from public.revenue_events where user_id = a) then raise exception 'A''s revenue rows are still linked'; end if;
  if (select count(*) from public.store_subscriptions where original_transaction_id in ('otx-a-1', 'otx-a-2')) <> 2 then
    raise exception 'A''s subscription rows were deleted';
  end if;
  if exists (select 1 from public.store_subscriptions where user_id = a or app_account_token = a) then
    raise exception 'A''s subscription rows are still linked (user_id or app_account_token)';
  end if;
  -- B untouched.
  if (select count(*) from public.revenue_events where user_id = b) <> 1 then raise exception 'B''s revenue rows touched'; end if;
  if not exists (select 1 from public.store_subscriptions where user_id = b and app_account_token = b) then raise exception 'B''s subscription touched'; end if;
  -- The answer.
  if (v ->> 'unlinked:public.revenue_events')::int <> 2 then raise exception 'revenue unlinked count %', v; end if;
  if (v ->> 'unlinked:public.store_subscriptions')::int <> 2 then raise exception 'subscription unlinked count %', v; end if;
  if v ? 'public.revenue_events' or v ? 'public.store_subscriptions' then raise exception 'the sweep touched a financial table: %', v; end if;
  if (v ->> 'public.user_seen')::int <> 2 then raise exception 'the sweep still runs (fr and xx rows): %', v; end if;
  if (v ->> 'public.daily_counters')::int <> 2 then raise exception 'A''s per-learner counters: %', v; end if;
  if exists (select 1 from public.daily_counters where kind like '%:' || a::text) then raise exception 'A''s counters remain'; end if;
  if (select count(*) from public.daily_counters where kind in ('tts_chars:' || b::text, 'tts_chars')) <> 2 then
    raise exception 'B''s or the service-wide counters were touched';
  end if;
  -- A second run unlinks nothing more and does not fail.
  v := public.delete_user_data(a);
  if (v ->> 'unlinked:public.revenue_events')::int <> 0 or (v ->> 'unlinked:public.store_subscriptions')::int <> 0 then
    raise exception 'second run %', v;
  end if;
end $$;

-- School authorization and the school-controlled audit have separate retention.
do $$
declare
  a uuid := 'aaaaaaaa-0000-4000-8000-00000000000a';
  b uuid := 'bbbbbbbb-0000-4000-8000-00000000000b';
  org uuid := 'aaaaaaaa-0000-4000-8000-00000000000c';
  class_a uuid := 'aaaaaaaa-0000-4000-8000-00000000000d';
  class_b uuid := 'aaaaaaaa-0000-4000-8000-00000000000e';
begin
  insert into public.user_seen (user_id, language, item_id, first_seen, last_seen)
  values (a, 'fr', 'yt:abcdefghijk', now(), now());
  insert into school.orgs (id, kind) values (org, 'school');
  insert into school.class_memberships (class_id, actor_id, role, age_band) values
    (class_a, a, 'student', '18_plus'), (class_b, a, 'student', '18_plus');
  insert into school.data_access_log (school_id, class_id, target_language, actor_id, subject_id, action, reason) values
    (org, class_a, 'fr', a, b, 'read', 'instruction'), (org, class_a, 'fr', b, a, 'read', 'instruction');

  update school.class_memberships set revoked_at = statement_timestamp() where actor_id = a and class_id = class_a;
  if not exists (select 1 from public.user_seen where user_id = a and language = 'fr')
     or not exists (select 1 from school.class_memberships where actor_id = a and class_id = class_b and revoked_at is null)
     or (select count(*) from school.data_access_log where class_id = class_a) <> 2 then
    raise exception 'class A revocation touched Personal, class B, or school audit';
  end if;

  perform public.delete_user_data(a);
  delete from auth.users where id = a;
  if exists (select 1 from public.user_seen where user_id = a)
     or exists (select 1 from school.class_memberships where actor_id = a)
     or (select count(*) from school.data_access_log where class_id = class_a and (actor_id = a or subject_id = a)) <> 2 then
    raise exception 'account deletion must remove Personal and access grants and retain school audit';
  end if;
end $$;

-- The jobs: scheduled once each although 0035 ran twice, with the configured retention.
do $$
begin
  if (select count(*) from cron.job where jobname = 'okiri-prune-speak-transcribe'
        and command like '%public.prune_speak_transcribe(interval ''24 hours'')%') <> 1 then
    raise exception 'speak-transcribe prune job: %', (select string_agg(jobname || ' ' || command, '; ') from cron.job);
  end if;
  if (select count(*) from cron.job where jobname = 'okiri-prune-proxy-usage'
        and command like '%public.prune_proxy_usage(interval ''3 days'')%') <> 1 then
    raise exception 'proxy-usage prune job missing';
  end if;
  if (select count(*) from cron.job where jobname = 'okiri-prune-account-deletions'
        and command like '%public.prune_account_deletions(1095)%') <> 1 then
    raise exception 'account-deletions prune job missing';
  end if;
  if (select count(*) from cron.job where jobname = 'okiri-prune-unplayable-reports'
        and command like '%public.prune_unplayable_reports(30)%') <> 1 then
    raise exception 'unplayable-reports prune job missing';
  end if;
end $$;

-- The prunes do what the jobs ask.
do $$
declare
  b uuid := 'bbbbbbbb-0000-4000-8000-00000000000b';
  n integer;
begin
  delete from public.account_deletions;
  insert into public.account_deletions (user_hash, scope, retry_user_id, requested_at, completed_at, status) values
    (repeat('1', 64), 'account', null, now() - interval '1200 days', now() - interval '1200 days', 'done'),     -- past: goes
    (repeat('2', 64), 'install', null, now() - interval '1200 days', null, 'failed'),                         -- past, closed: goes
    (repeat('3', 64), 'account', null, now() - interval '400 days', now() - interval '400 days', 'done'),       -- within: stays
    (repeat('4', 64), 'account', b, now() - interval '1200 days', null, 'pending');                           -- open: stays
  n := public.prune_account_deletions(1095);
  if n <> 2 then raise exception 'prune_account_deletions removed % rows', n; end if;
  if (select count(*) from public.account_deletions) <> 2
     or not exists (select 1 from public.account_deletions where status = 'pending') then
    raise exception 'the wrong audit rows were pruned';
  end if;
  -- The floor: a mistaken tiny argument is read as one year (the 400-day row goes, nothing newer would).
  if public.prune_account_deletions(0) <> 1 then raise exception 'the one-year floor does not hold'; end if;
  if not exists (select 1 from public.account_deletions where status = 'pending') then raise exception 'an open row was pruned'; end if;

  insert into public.speak_transcribe_sessions (user_id, session_id, language, consent, opened_at) values
    (b, 'sessB-old', 'fr', 'none', now() - interval '2 days'), (b, 'sessB-new', 'xx', 'none', now());
  if public.prune_speak_transcribe(interval '24 hours') <> 1 then raise exception 'prune_speak_transcribe'; end if;
  insert into public.proxy_usage (user_id, service, window_start, window_secs, calls) values
    (b, 'llm', now() - interval '5 days', 3600, 1), (b, 'llm', date_trunc('hour', now()), 3600, 1);
  if public.prune_proxy_usage(interval '3 days') <> 1 then raise exception 'prune_proxy_usage'; end if;
  delete from public.unplayable_reports;
  insert into public.unplayable_reports (video_id, install_id, country, code, first_at, last_at) values
    ('abcdefghijk', 'c1c1c1c1-0000-4000-8000-0000000000c1', 'FR', 150, now() - interval '40 days', now() - interval '31 days'),
    ('abcdefghijk', 'd1d1d1d1-0000-4000-8000-0000000000d1', 'FR', 150, now() - interval '40 days', now() - interval '2 days');
  if public.prune_unplayable_reports(30) <> 1 then raise exception 'prune_unplayable_reports'; end if;
  if (select count(*) from public.unplayable_reports) <> 1 then raise exception 'a report inside the window was pruned'; end if;
end $$;

-- Grants: service role only.
do $$
begin
  if has_function_privilege('anon', 'public.prune_unplayable_reports(integer)', 'execute')
     or has_function_privilege('anon', 'public.prune_account_deletions(integer)', 'execute')
     or has_function_privilege('authenticated', 'public.prune_account_deletions(integer)', 'execute') then
    raise exception 'prune_account_deletions must be service role only';
  end if;
  if not has_function_privilege('service_role', 'public.prune_account_deletions(integer)', 'execute') then
    raise exception 'service role cannot prune';
  end if;
end $$;

rollback;
\echo 'privacy_check: all assertions hold'
