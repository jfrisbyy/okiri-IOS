-- 0021_app_store_blockers.sql
--
-- FOR REVIEW ONLY — not applied by any automation. The lead applies it after review.
-- Additive: new tables and functions only; nothing existing is altered or dropped.
-- (The one destructive step of this package, purging made-for-kids videos already in the
-- pool, is in 0024_app_store_mfk_purge.OWNER_APPROVAL_REQUIRED.sql.)
--
-- App Store blockers (docs/app-store-submission-kit.md, packages AS-1a and AS-2):
--   1. account_deletions   the audit row of every deletion (a salted hash of the user id, never the id
--                          itself once the deletion is complete), its status and per-table row counts;
--                          `retry_user_id` holds the id only while a step is still pending, so the
--                          daily retry can finish it (cleared on completion).
--   2. user_consents       the learner's consents (third-party AI; audio training, opt-in, 18+ only;
--                          marketing email later). The AI key proxies refuse a learner-content call
--                          without a live `third_party_ai` row (403 consent_required).
--   3. ai_reports          "Report this reply" on Kiri and scene replies: a reason and a hash of the
--                          message; the text only when the learner ticks "include the message".
--   4. delete_user_data(p_user)        every user-linked row, in every table (§5.3), and the
--                          anonymous events of the installs that user signed in on. Besides the explicit
--                          deletes it sweeps EVERY base table in `public` and `speech` with a uuid
--                          `user_id` column, so a table added later is covered by construction.
--   5. delete_install_data(p_install)  a guest's server-side rows (events with no user, rewrite
--                          allowance by install; where those tables exist, the install's "would not
--                          play" reports (0026) and its signed-out search allowance rows (0027)).
--   6. delete_user_recordings(p_user)  the learner's kept recordings only (scope "recordings").
--   7. user_data_coverage()            the registry check: every column that can identify a learner,
--                          with whether delete_user_data covers it (backend/tools/pg-check
--                          account_deletion_check.sql asserts none is uncovered).
--   8. a daily pg_cron job that asks `delete-account` to retry unfinished deletions (only when
--                          pg_cron and pg_net are installed, as on the live project).
--
-- Access: every object here is service role only (the Edge Functions).

begin;

-- ---------------------------------------------------------------------------
-- 1. account_deletions

create table if not exists public.account_deletions (
  id             bigint generated always as identity primary key,
  user_hash      text not null check (user_hash ~ '^[0-9a-f]{64}$'),  -- sha256(pepper || user id): proves completion, not reversible
  scope          text not null default 'account' check (scope in ('account', 'recordings', 'install')),
  retry_user_id  uuid,                                                 -- only while a step is pending; null once done
  requested_at   timestamptz not null default now(),
  completed_at   timestamptz,
  status         text not null default 'pending' check (status in ('pending', 'worker_pending', 'done', 'failed')),
  attempts       integer not null default 1,
  detail         jsonb not null default '{}'::jsonb                    -- row counts per table and step outcomes, never content
);
create index if not exists account_deletions_open_idx on public.account_deletions (requested_at)
  where status in ('pending', 'worker_pending');
create index if not exists account_deletions_hash_idx on public.account_deletions (user_hash);
alter table public.account_deletions enable row level security;
revoke all on public.account_deletions from anon, authenticated;

-- ---------------------------------------------------------------------------
-- 2. user_consents

create table if not exists public.user_consents (
  user_id       uuid not null references auth.users (id) on delete cascade,
  kind          text not null check (kind in ('third_party_ai', 'audio_training', 'marketing_email')),
  version       integer not null check (version between 1 and 1000),
  granted_at    timestamptz not null default now(),
  withdrawn_at  timestamptz,
  primary key (user_id, kind, version)
);
alter table public.user_consents enable row level security;
revoke all on public.user_consents from anon, authenticated;

-- ---------------------------------------------------------------------------
-- 3. ai_reports

create table if not exists public.ai_reports (
  id            bigint generated always as identity primary key,
  user_id       uuid not null references auth.users (id) on delete cascade,
  created_at    timestamptz not null default now(),
  language      text not null check (language ~ '^[a-z]{2,3}$'),
  surface       text not null check (surface in ('coach', 'inCharacter', 'journal', 'lesson', 'other')),
  reason        text not null check (reason in ('unsafe', 'inappropriate', 'wrong', 'offensive', 'other')),
  message_hash  text not null check (message_hash ~ '^[0-9a-f]{64}$'),
  message_text  text check (message_text is null or length(message_text) <= 4000),  -- only when the learner ticked "include the message"
  app_version   text check (app_version is null or length(app_version) <= 32),
  status        text not null default 'new' check (status in ('new', 'triaged', 'actioned', 'dismissed'))
);
create index if not exists ai_reports_new_idx on public.ai_reports (created_at) where status = 'new';
create index if not exists ai_reports_user_idx on public.ai_reports (user_id);
alter table public.ai_reports enable row level security;
revoke all on public.ai_reports from anon, authenticated;

-- ---------------------------------------------------------------------------
-- 4. delete_user_data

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

  -- Tables a later migration adds (0026 unplayable_reports, 0027 anon_usage), keyed by the same installs.
  -- Guarded: on a fresh database this function is created before them; live, 0026 landed first.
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

  -- The sweep: every base table in public and speech with a uuid user_id column (user_consents,
  -- ai_reports, user_seen, user_feed_profile, user_follows, search_usage, proxy_usage,
  -- speak_transcribe_sessions and chunks, user_entitlements, lesson_outcome_votes, and any table
  -- added later). Belt and braces for the cascading ones: a live FK may differ from its migration.
  for r in
    select c.table_schema as s, c.table_name as t
      from information_schema.columns c
      join information_schema.tables tb
        on tb.table_schema = c.table_schema and tb.table_name = c.table_name
     where c.table_schema in ('public', 'speech')
       and c.column_name = 'user_id'
       and c.data_type = 'uuid'
       and tb.table_type = 'BASE TABLE'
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
-- 5. delete_install_data (a guest's "Delete my data"; the install id is a random secret UUID)

create or replace function public.delete_install_data(p_install uuid)
returns jsonb
language plpgsql
security definer
set search_path = public
as $$
declare
  v_events bigint;
  v_usage bigint;
  v_n bigint;
  v jsonb;
begin
  if p_install is null then
    raise exception 'delete_install_data: no install';
  end if;
  delete from public.events where user_id is null and install_id = p_install;
  get diagnostics v_events = row_count;
  delete from public.rewrite_usage where subject = 'i:' || p_install::text;
  get diagnostics v_usage = row_count;
  v := jsonb_build_object('public.events', v_events, 'public.rewrite_usage', v_usage);
  -- Later tables keyed by the install (guarded, as in delete_user_data).
  if to_regclass('public.unplayable_reports') is not null then
    execute 'delete from public.unplayable_reports where install_id = $1' using p_install;
    get diagnostics v_n = row_count;
    v := v || jsonb_build_object('public.unplayable_reports', v_n);
  end if;
  if to_regclass('public.anon_usage') is not null then
    execute 'delete from public.anon_usage where subject = $1' using 'i:' || p_install::text;
    get diagnostics v_n = row_count;
    v := v || jsonb_build_object('public.anon_usage', v_n);
  end if;
  return v;
end;
$$;

-- ---------------------------------------------------------------------------
-- 6. delete_user_recordings (scope "recordings"; the consent row is withdrawn by the Edge Function)

create or replace function public.delete_user_recordings(p_user uuid)
returns jsonb
language plpgsql
security definer
set search_path = public
as $$
declare
  v_objects jsonb := '[]'::jsonb;
  v_n bigint := 0;
begin
  if p_user is null then
    raise exception 'delete_user_recordings: no user';
  end if;
  if to_regclass('speech.clips') is not null then
    execute $q$select coalesce(jsonb_agg(audio_sha256 || '.' || audio_format), '[]'::jsonb)
                 from speech.clips where user_id = $1$q$ into v_objects using p_user;
    execute 'delete from speech.clips where user_id = $1' using p_user;
    get diagnostics v_n = row_count;
  end if;
  return jsonb_build_object('speech.clips', v_n, 'clip_objects', v_objects);
end;
$$;

-- ---------------------------------------------------------------------------
-- 7. user_data_coverage: the registry check

-- Every column in public/speech that can identify a learner: a uuid `user_id` (swept), any column with a
-- foreign key to auth.users, any column named like an account or install reference. `covered` says whether
-- delete_user_data removes its rows. A new table whose learner column is named anything else shows up
-- here as uncovered, and the pg-check fails until delete_user_data handles it.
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
    ('speech', 'clips', 'user_id', 'rows and bucket objects (explicit)')
  )
  select c.s, c.t, c.col,
         (e.how is not null) or (c.col = 'user_id' and c.dt = 'uuid') as covered,
         coalesce(e.how, case when c.col = 'user_id' and c.dt = 'uuid' then 'user_id sweep' end) as how
    from candidates c
    left join explicit e on e.s = c.s and e.t = c.t and e.col = c.col
   order by 1, 2, 3;
$$;

-- ---------------------------------------------------------------------------
-- Grants: service role only.

revoke execute on function public.delete_user_data(uuid) from public, anon, authenticated;
revoke execute on function public.delete_install_data(uuid) from public, anon, authenticated;
revoke execute on function public.delete_user_recordings(uuid) from public, anon, authenticated;
revoke execute on function public.user_data_coverage() from public, anon, authenticated;
grant execute on function public.delete_user_data(uuid) to service_role;
grant execute on function public.delete_install_data(uuid) to service_role;
grant execute on function public.delete_user_recordings(uuid) to service_role;
grant execute on function public.user_data_coverage() to service_role;
grant all on public.account_deletions to service_role;
grant all on public.user_consents to service_role;
grant all on public.ai_reports to service_role;

-- ---------------------------------------------------------------------------
-- 8. The daily deletion retry (APP_STORE_CONFIG.deletion: retries for up to 7 days, then 'failed').
-- Only where pg_cron and pg_net exist (the live project); a plain Postgres (pg-check) skips it.
-- Reuses the Vault secrets of 0005/0012 (project_url, clip_pool_cron_secret).

do $outer$
begin
  if exists (select 1 from pg_extension where extname = 'pg_cron')
     and exists (select 1 from pg_extension where extname = 'pg_net') then
    execute $fn$
      create or replace function public.account_deletion_retry_invoke()
      returns bigint
      language plpgsql
      security definer
      set search_path = ''
      as $body$
      declare
        v_url text;
        v_secret text;
      begin
        if not exists (select 1 from public.account_deletions where status in ('pending', 'worker_pending')) then
          return null;
        end if;
        select decrypted_secret into v_url from vault.decrypted_secrets where name = 'project_url';
        select decrypted_secret into v_secret from vault.decrypted_secrets where name = 'clip_pool_cron_secret';
        if v_url is null or v_secret is null then
          raise exception 'account_deletion_retry_invoke: Vault secrets project_url / clip_pool_cron_secret are missing';
        end if;
        return net.http_post(
          url := v_url || '/functions/v1/delete-account',
          headers := jsonb_build_object('Content-Type', 'application/json', 'x-okiri-cron-secret', v_secret),
          body := jsonb_build_object('action', 'retry', 'at', now()),
          timeout_milliseconds := 10000
        );
      end;
      $body$;
    $fn$;
    execute 'revoke execute on function public.account_deletion_retry_invoke() from public, anon, authenticated';
    perform cron.unschedule(jobname) from cron.job where jobname = 'account-deletion-retry';
    perform cron.schedule('account-deletion-retry', '41 4 * * *', 'select public.account_deletion_retry_invoke();');
  end if;
end;
$outer$;

commit;

-- Checks after apply (as the owner, in the SQL editor):
--   select * from public.user_data_coverage() where not covered;   -- no rows
--   select public.delete_install_data('00000000-0000-0000-0000-000000000000');   -- {"public.events": 0, ...}
