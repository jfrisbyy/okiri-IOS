-- 0028_deletion_coverage_legacy.sql
--
-- Account deletion missed one legacy table. `conversation_sessions` predates the repo migrations; its
-- `user_id` is text with no foreign key, so the uuid sweep in delete_user_data never reached it (found
-- by `select * from user_data_coverage() where not covered` right after 0021 went live). `profiles.id`
-- cascades from auth.users and only needed listing. 0021 carries the same change for fresh databases;
-- this re-creates both functions on the live one. Additive and idempotent.

begin;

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

revoke execute on function public.delete_user_data(uuid) from public, anon, authenticated;
revoke execute on function public.user_data_coverage() from public, anon, authenticated;
grant execute on function public.delete_user_data(uuid) to service_role;
grant execute on function public.user_data_coverage() to service_role;

commit;

-- Verify: select * from public.user_data_coverage() where not covered;   -- no rows
