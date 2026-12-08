-- 0035_privacy_retention.sql — make the published privacy policy (docs/legal/privacy-policy.md) true in the database.
--
-- FOR REVIEW: applied only by the lead / owner. Additive and re-runnable: no table, column or row of learner data
-- is dropped by applying it. Two functions are redefined (delete_user_data and user_data_coverage, from the LIVE
-- version in 0028), two are added (prune_account_deletions, prune_unplayable_reports), and four daily jobs are scheduled. Depends on 0013
-- (proxy_usage), 0017 (speak_transcribe_*), 0021 (account_deletions) and 0022 (revenue_events,
-- store_subscriptions); apply after 0028.
--
--   1. delete_user_data(p_user): as 0028, plus the financial exception of the monetization spec (§10.2) and the
--      policy's retention table ("Subscription and transaction records: as long as tax and accounting law
--      requires. When you delete your account they are no longer linked to it"). Before the user_id sweep,
--      revenue_events rows get user_id = null and store_subscriptions rows get user_id = null and
--      app_account_token = null (Apple's appAccountToken is the account's id when the app sets it); the sweep
--      then skips both tables. The answer reports them under `unlinked:public.revenue_events` and
--      `unlinked:public.store_subscriptions`. Every other table is unchanged.
--   2. user_data_coverage(): as 0028, with the two financial tables listed explicitly (how they are covered).
--   3. prune_account_deletions(p_older_than_days): the deletion audit (a salted one-way hash, never the id once a
--      deletion is done) is kept about 3 years (PRIVACY_CONFIG.retention.accountDeletionsDays = 1095), long enough
--      to prove a deletion against a complaint or a regulator's question, then deleted. Only closed rows
--      (done / failed) go; an open row (pending, worker_pending) still holds the id the daily retry needs.
--   4. prune_unplayable_reports(p_older_than_days): the "would not play" reports (0026: video, install id, country,
--      error code) count only for CONFIG.availability.reportWindowDays (30) after their last occurrence; older rows
--      only kept an install id and a country, so they are deleted (PRIVACY_CONFIG.retention.unplayableReportsDays).
--   5. Daily jobs for the cleanup functions that existed but never ran (live check 8 Dec 2026: no cron.job named
--      them): prune_speak_transcribe (0017; 1 day = PRIVACY_CONFIG.retention.speakTranscribeHours) and
--      prune_proxy_usage (0013; 3 days = proxyUsageDays), and the new prune_account_deletions and
--      prune_unplayable_reports. Guarded on cron.schedule existing, so a database without pg_cron applies the rest.

begin;

-- ---------------------------------------------------------------------------
-- 1. delete_user_data: the 0028 function with the financial exception

create or replace function public.delete_user_data(p_user uuid)
returns jsonb
language plpgsql
security definer
set search_path = public
as $$
declare
  v_installs uuid[];
  v_subjects text[];
  v jsonb := '{}'::jsonb;
  v_n bigint;
  v_objects jsonb := '[]'::jsonb;
  r record;
begin
  if p_user is null then
    raise exception 'delete_user_data: no user';
  end if;

  -- Events: the user's rows, plus the anonymous pre-sign-in rows of the installs the user signed in on.
  -- Another account's rows on the same phone keep their user_id (kit §5.3 note).
  select coalesce(array_agg(distinct install_id), '{}'::uuid[]) into v_installs
    from public.events where user_id = p_user;
  delete from public.events
   where user_id = p_user or (user_id is null and install_id = any(v_installs));
  get diagnostics v_n = row_count;
  v := v || jsonb_build_object('public.events', v_n, 'installs', coalesce(array_length(v_installs, 1), 0));

  -- rewrite_usage has no FK: the user's subject and the installs' subjects.
  v_subjects := array['u:' || p_user::text] || array(select 'i:' || i::text from unnest(v_installs) as i);
  delete from public.rewrite_usage where subject = any(v_subjects);
  get diagnostics v_n = row_count;
  v := v || jsonb_build_object('public.rewrite_usage', v_n);

  -- Wave 5 integration: per-learner daily counters carry the user id in their kind (`tts_chars:<uuid>`,
  -- `tts_standard_chars:<uuid>`, `tts_premium_chars:<uuid>`, `lesson_user:<uuid>`, `news_demand:<uuid>`).
  -- They hold no content, only a count, but they name the account, so they go with it.
  delete from public.daily_counters where kind like '%:' || p_user::text;
  get diagnostics v_n = row_count;
  v := v || jsonb_build_object('public.daily_counters', v_n);

  -- Tables a later migration adds (0026 unplayable_reports, 0027 anon_usage), keyed by the same installs.
  if to_regclass('public.unplayable_reports') is not null then
    execute 'delete from public.unplayable_reports where install_id = any($1)' using v_installs;
    get diagnostics v_n = row_count;
    v := v || jsonb_build_object('public.unplayable_reports', v_n);
  end if;
  if to_regclass('public.anon_usage') is not null then
    execute 'delete from public.anon_usage where subject = any($1)' using v_subjects;
    get diagnostics v_n = row_count;
    v := v || jsonb_build_object('public.anon_usage', v_n);
  end if;

  -- The progress snapshot table predates the migrations (its FK, and even the column's type, are unknown here),
  -- so it compares as text.
  if to_regclass('public.ios_progress_snapshots') is not null then
    execute 'delete from public.ios_progress_snapshots where user_id::text = $1::text' using p_user;
    get diagnostics v_n = row_count;
    v := v || jsonb_build_object('public.ios_progress_snapshots', v_n);
  end if;

  -- The legacy conversation table also predates the migrations: its user_id is text with no FK.
  if to_regclass('public.conversation_sessions') is not null then
    execute 'delete from public.conversation_sessions where user_id::text = $1::text' using p_user;
    get diagnostics v_n = row_count;
    v := v || jsonb_build_object('public.conversation_sessions', v_n);
  end if;

  -- Kept recordings: the storage object names go back to the Edge Function, which removes them
  -- from the speech-audio bucket; the rows go here (they are `on delete set null`, which would orphan them).
  if to_regclass('speech.clips') is not null then
    execute $q$select coalesce(jsonb_agg(audio_sha256 || '.' || audio_format), '[]'::jsonb)
                 from speech.clips where user_id = $1$q$ into v_objects using p_user;
    execute 'delete from speech.clips where user_id = $1' using p_user;
    get diagnostics v_n = row_count;
    v := v || jsonb_build_object('speech.clips', v_n);
  end if;

  -- 0035: financial records are kept for tax and accounting, no longer linked to the account (monetization spec
  -- §10.2; privacy policy §8). Unlinked BEFORE the sweep, which skips both tables.
  if to_regclass('public.revenue_events') is not null then
    execute 'update public.revenue_events set user_id = null where user_id = $1' using p_user;
    get diagnostics v_n = row_count;
    v := v || jsonb_build_object('unlinked:public.revenue_events', v_n);
  end if;
  if to_regclass('public.store_subscriptions') is not null then
    execute 'update public.store_subscriptions set user_id = null, app_account_token = null
              where user_id = $1 or app_account_token = $1' using p_user;
    get diagnostics v_n = row_count;
    v := v || jsonb_build_object('unlinked:public.store_subscriptions', v_n);
  end if;

  -- The sweep: every base table in public and speech with a uuid user_id column (user_consents,
  -- ai_reports, user_seen, user_feed_profile, user_follows, search_usage, proxy_usage,
  -- speak_transcribe_sessions and chunks, user_entitlements, lesson_outcome_votes, and any table
  -- added later), except the two financial tables unlinked above. Belt and braces for the cascading ones:
  -- a live FK may differ from its migration.
  for r in
    select c.table_schema as s, c.table_name as t
      from information_schema.columns c
      join information_schema.tables tb
        on tb.table_schema = c.table_schema and tb.table_name = c.table_name
     where c.table_schema in ('public', 'speech')
       and c.column_name = 'user_id'
       and c.data_type = 'uuid'
       and tb.table_type = 'BASE TABLE'
       and not (c.table_schema = 'public' and c.table_name in ('revenue_events', 'store_subscriptions'))
     order by c.table_schema, c.table_name
  loop
    execute format('delete from %I.%I where user_id = $1', r.s, r.t) using p_user;
    get diagnostics v_n = row_count;
    if v_n > 0 then
      v := v || jsonb_build_object(r.s || '.' || r.t, coalesce((v ->> (r.s || '.' || r.t))::bigint, 0) + v_n);
    end if;
  end loop;

  return v || jsonb_build_object('clip_objects', v_objects);
end;
$$;

-- ---------------------------------------------------------------------------
-- 2. user_data_coverage: the 0028 function with the financial tables explained

create or replace function public.user_data_coverage()
returns table (table_schema text, table_name text, column_name text, covered boolean, how text)
language sql
stable
security definer
set search_path = public
as $$
  with auth_fk as (
    select n.nspname::text as s, cl.relname::text as t, a.attname::text as col
      from pg_constraint k
      join pg_class cl on cl.oid = k.conrelid
      join pg_namespace n on n.oid = cl.relnamespace
      join pg_attribute a on a.attrelid = k.conrelid and a.attnum = any(k.conkey)
     where k.contype = 'f' and k.confrelid = 'auth.users'::regclass
       and n.nspname in ('public', 'speech')
  ),
  named as (
    select c.table_schema::text as s, c.table_name::text as t, c.column_name::text as col, c.data_type::text as dt
      from information_schema.columns c
      join information_schema.tables tb
        on tb.table_schema = c.table_schema and tb.table_name = c.table_name and tb.table_type = 'BASE TABLE'
     where c.table_schema in ('public', 'speech')
       and (c.column_name in ('user_id', 'install_id', 'subject', 'owner', 'owner_id', 'account_id', 'learner_id',
                              'created_by', 'device_id', 'device_token', 'email')
            or c.column_name like '%user_id' or c.column_name like '%install_id' or c.column_name like '%learner_id')
  ),
  candidates as (
    select s, t, col, coalesce((select dt from named n2 where n2.s = f.s and n2.t = f.t and n2.col = f.col), 'uuid') as dt from auth_fk f
    union
    select s, t, col, dt from named
  ),
  explicit(s, t, col, how) as (values
    ('public', 'events', 'install_id', 'anonymous rows of the user''s installs'),
    ('public', 'rewrite_usage', 'subject', 'u:<user> and i:<install> subjects'),
    ('public', 'unplayable_reports', 'install_id', 'the user''s installs (0026; guarded)'),
    ('public', 'anon_usage', 'subject', 'i:<install> subjects of the user''s installs (0027; guarded; ip:<hash> rows identify no one)'),
    ('public', 'account_deletions', 'retry_user_id', 'the deletion audit itself; cleared on completion'),
    ('public', 'ios_progress_snapshots', 'user_id', 'explicit, compared as text (created outside the migrations)'),
    ('public', 'conversation_sessions', 'user_id', 'explicit, compared as text (legacy table, created outside the migrations)'),
    ('public', 'profiles', 'id', 'on delete cascade from auth.users (legacy table, created outside the migrations)'),
    ('speech', 'clips', 'user_id', 'rows and bucket objects (explicit)'),
    ('public', 'revenue_events', 'user_id', 'kept for accounting, unlinked: user_id set null (0035; monetization §10.2)'),
    ('public', 'store_subscriptions', 'user_id', 'kept for accounting, unlinked: user_id and app_account_token set null (0035)')
  )
  select c.s, c.t, c.col,
         (e.how is not null) or (c.col = 'user_id' and c.dt = 'uuid') as covered,
         coalesce(e.how, case when c.col = 'user_id' and c.dt = 'uuid' then 'user_id sweep' end) as how
    from candidates c
    left join explicit e on e.s = c.s and e.t = c.t and e.col = c.col
   order by 1, 2, 3;
$$;

revoke execute on function public.delete_user_data(uuid) from public, anon, authenticated;
revoke execute on function public.user_data_coverage() from public, anon, authenticated;
grant execute on function public.delete_user_data(uuid) to service_role;
grant execute on function public.user_data_coverage() to service_role;

-- ---------------------------------------------------------------------------
-- 3. prune_account_deletions: the deletion audit's retention

-- p_older_than_days defaults to PRIVACY_CONFIG.retention.accountDeletionsDays (1095, about 3 years); never under a
-- year, so a mistaken argument cannot wipe recent proof.
create or replace function public.prune_account_deletions(p_older_than_days integer default 1095)
returns integer
language sql
set search_path = public
as $$
  with d as (
    delete from public.account_deletions
     where status in ('done', 'failed')
       and coalesce(completed_at, requested_at) < now() - make_interval(days => greatest(p_older_than_days, 365))
    returning 1
  )
  select count(*)::integer from d;
$$;

revoke execute on function public.prune_account_deletions(integer) from public, anon, authenticated;
grant execute on function public.prune_account_deletions(integer) to service_role;

-- ---------------------------------------------------------------------------
-- 4. prune_unplayable_reports: reports past the availability window

-- p_older_than_days defaults to PRIVACY_CONFIG.retention.unplayableReportsDays (30 = CONFIG.availability.reportWindowDays).
create or replace function public.prune_unplayable_reports(p_older_than_days integer default 30)
returns integer
language plpgsql
set search_path = public
as $$
declare
  v_n integer := 0;
begin
  if to_regclass('public.unplayable_reports') is null then
    return 0;
  end if;
  execute 'delete from public.unplayable_reports where last_at < now() - make_interval(days => greatest($1, 1))'
    using p_older_than_days;
  get diagnostics v_n = row_count;
  return v_n;
end;
$$;

revoke execute on function public.prune_unplayable_reports(integer) from public, anon, authenticated;
grant execute on function public.prune_unplayable_reports(integer) to service_role;

-- ---------------------------------------------------------------------------
-- 5. The daily jobs (unscheduled first, so re-running is safe). 03:47–04:05 UTC, clear of the other jobs.

do $$
begin
  if to_regprocedure('cron.schedule(text,text,text)') is null then
    raise notice '0035: pg_cron is not available here; the prune jobs were not scheduled';
    return;
  end if;
  perform cron.unschedule(jobname) from cron.job
   where jobname in ('okiri-prune-speak-transcribe', 'okiri-prune-proxy-usage', 'okiri-prune-account-deletions',
                     'okiri-prune-unplayable-reports');
  -- PRIVACY_CONFIG.retention.speakTranscribeHours = 24 (prune_speak_transcribe's own default, 0017).
  perform cron.schedule('okiri-prune-speak-transcribe', '47 3 * * *', $c$select public.prune_speak_transcribe(interval '24 hours')$c$);
  -- PRIVACY_CONFIG.retention.proxyUsageDays = 3 (prune_proxy_usage's own default, 0013).
  perform cron.schedule('okiri-prune-proxy-usage', '53 3 * * *', $c$select public.prune_proxy_usage(interval '3 days')$c$);
  -- PRIVACY_CONFIG.retention.accountDeletionsDays = 1095.
  perform cron.schedule('okiri-prune-account-deletions', '59 3 * * *', $c$select public.prune_account_deletions(1095)$c$);
  -- PRIVACY_CONFIG.retention.unplayableReportsDays = 30.
  perform cron.schedule('okiri-prune-unplayable-reports', '5 4 * * *', $c$select public.prune_unplayable_reports(30)$c$);
end
$$;

commit;

-- Checks after apply (as the owner, in the SQL editor):
--   select * from public.user_data_coverage() where not covered;                         -- no rows
--   select jobname, schedule, command from cron.job where jobname like 'okiri-prune-%';  -- the three new jobs listed
--   select public.prune_speak_transcribe(interval '24 hours'), public.prune_proxy_usage(interval '3 days'),
--          public.prune_account_deletions(1095), public.prune_unplayable_reports(30);     -- counts, no error
