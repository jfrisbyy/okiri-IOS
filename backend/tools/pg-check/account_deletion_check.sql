-- AS-1a: check migration 0021 (account deletion) on a throwaway local Postgres (run_account_deletion_check.sh).
--
-- Seeds two users (A, B) and one guest install across every learner table, deletes user A, then asserts:
-- zero rows for A anywhere, A's anonymous install rows gone, B and the guest untouched, the clip objects
-- returned, delete_install_data for the guest, delete_user_recordings, the registry (user_data_coverage has no
-- uncovered column), the grants (service role only), and that a table added later with a user_id column is
-- swept with no change to the function. In French and the synthetic "xx" language.

\set ON_ERROR_STOP 1
begin;

-- Stubs for objects created outside these migrations.
create table if not exists public.ios_progress_snapshots (
  user_id uuid primary key references auth.users (id),   -- the live FK is unknown (kit §5.2): no cascade here on purpose
  snapshot jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
-- Legacy tables from before the migrations (0028): text user_id with no FK, and a cascading profile row.
create table if not exists public.conversation_sessions (id bigserial primary key, user_id text, data jsonb);
create table if not exists public.profiles (id uuid primary key references auth.users (id) on delete cascade);
create schema if not exists speech;
create table if not exists speech.clips (
  id bigint generated always as identity primary key,
  audio_sha256 text not null,
  audio_format text not null,
  user_id uuid references auth.users (id) on delete set null
);
insert into public.languages (code, display_name_en, enabled, tokenizer_id)
values ('xx', 'Synthetic', true, 'neutral') on conflict do nothing;

-- Users and installs.
insert into auth.users (id) values
  ('aaaaaaaa-0000-4000-8000-00000000000a'), ('bbbbbbbb-0000-4000-8000-00000000000b');

do $$
declare
  a uuid := 'aaaaaaaa-0000-4000-8000-00000000000a';
  b uuid := 'bbbbbbbb-0000-4000-8000-00000000000b';
  ia uuid := 'a1a1a1a1-0000-4000-8000-0000000000a1';   -- A's phone (also used as a guest before A signed in)
  ib uuid := 'b1b1b1b1-0000-4000-8000-0000000000b1';   -- B's phone
  ig uuid := 'c1c1c1c1-0000-4000-8000-0000000000c1';   -- a guest who never signed in
  lang text;
begin
  insert into public.events (user_id, install_id, session_id, event_name, client_ts) values
    (a, ia, 'sessionA1', 'card_impression', now()), (a, ia, 'sessionA1', 'card_exit', now()),
    (null, ia, 'sessionA0', 'first_session_start', now() - interval '1 day'),
    (b, ib, 'sessionB1', 'card_impression', now()), (null, ib, 'sessionB0', 'first_session_start', now()),
    (null, ig, 'sessionG1', 'first_session_start', now());
  -- 0014 narrowed rewrite_usage to signed-in subjects (u:<user>); the i:<install> deletes stay for older rows.
  insert into public.rewrite_usage (subject, day, rewrites) values ('u:' || a, current_date, 2), ('u:' || b, current_date, 3);
  -- 0026: "would not play" reports by install; 0027: signed-out allowance windows by install (and by IP hash).
  insert into public.unplayable_reports (video_id, install_id, country, code) values
    ('abcdefghijk', ia, 'FR', 150), ('abcdefghijk', ib, '', 150), ('abcdefghijk', ig, 'FR', 101);
  insert into public.anon_usage (subject, service, window_start, window_secs, calls) values
    ('i:' || ia, 'web_search', date_trunc('day', now()), 86400, 1), ('i:' || ib, 'web_search', date_trunc('day', now()), 86400, 1),
    ('i:' || ig, 'video_search', date_trunc('day', now()), 86400, 2), ('ip:' || repeat('0', 40), 'web_search', date_trunc('day', now()), 86400, 3);
  foreach lang in array array['fr', 'xx'] loop
    insert into public.user_seen (user_id, language, item_id, first_seen, last_seen) values
      (a, lang, 'yt:abcdefghijk', now(), now()), (b, lang, 'yt:abcdefghijk', now(), now());
    insert into public.user_follows (user_id, language, kind, ref) values
      (a, lang, 'channel', 'UC' || repeat('a', 22)), (b, lang, 'channel', 'UC' || repeat('b', 22));
    insert into public.user_feed_profile (user_id, language, profile) values (a, lang, '{}'), (b, lang, '{}');
  end loop;
  insert into public.search_usage (user_id, day, live_searches) values (a, current_date, 1), (b, current_date, 1);
  insert into public.proxy_usage (user_id, service, window_start, window_secs, calls) values
    (a, 'llm', date_trunc('hour', now()), 3600, 4), (b, 'llm', date_trunc('hour', now()), 3600, 4);
  insert into public.user_entitlements (user_id, tier, source) values (a, 'paid', 'store'), (b, 'free', 'store');
  insert into public.speak_transcribe_sessions (user_id, session_id, language, consent) values
    (a, 'sessA-0001', 'fr', 'training'), (b, 'sessB-0001', 'xx', 'none');
  insert into public.speak_transcribe_chunks (user_id, session_id, seq, start_s, end_s, digest, job_id) values
    (a, 'sessA-0001', 0, 0, 1, repeat('d', 64), 'job-a'), (b, 'sessB-0001', 0, 0, 1, repeat('e', 64), 'job-b');
  insert into public.user_consents (user_id, kind, version) values (a, 'third_party_ai', 1), (a, 'audio_training', 1), (b, 'third_party_ai', 1);
  insert into public.ai_reports (user_id, language, surface, reason, message_hash) values
    (a, 'fr', 'coach', 'unsafe', repeat('f', 64)), (b, 'xx', 'inCharacter', 'wrong', repeat('f', 64));
  insert into public.ios_progress_snapshots (user_id) values (a), (b);
  insert into public.conversation_sessions (user_id) values (a::text), (a::text), (b::text);
  insert into public.profiles (id) values (a), (b);
  insert into speech.clips (audio_sha256, audio_format, user_id) values
    (repeat('1', 64), 'wav', a), (repeat('2', 64), 'wav', a), (repeat('3', 64), 'wav', b);
end $$;

-- A table another package adds later: covered by the sweep with no change to delete_user_data.
create table public.later_feature (user_id uuid not null references auth.users (id), note text);
insert into public.later_feature values ('aaaaaaaa-0000-4000-8000-00000000000a', 'x'), ('bbbbbbbb-0000-4000-8000-00000000000b', 'y');

-- The registry: nothing uncovered.
do $$
declare v text;
begin
  select string_agg(table_schema || '.' || table_name || '.' || column_name, ', ') into v
    from public.user_data_coverage() where not covered;
  if v is not null then raise exception 'uncovered learner columns: %', v; end if;
  if not exists (select 1 from public.user_data_coverage() where table_name = 'events' and column_name = 'install_id' and covered) then
    raise exception 'events.install_id must be listed as covered';
  end if;
end $$;

-- A learner column NOT named user_id is caught.
create table public.bad_feature (learner uuid references auth.users (id));
do $$
begin
  if not exists (select 1 from public.user_data_coverage() where table_name = 'bad_feature' and not covered) then
    raise exception 'the registry missed a foreign key to auth.users';
  end if;
end $$;
drop table public.bad_feature;

-- Delete A.
create temp table answer as select public.delete_user_data('aaaaaaaa-0000-4000-8000-00000000000a') as v;

do $$
declare
  a uuid := 'aaaaaaaa-0000-4000-8000-00000000000a';
  b uuid := 'bbbbbbbb-0000-4000-8000-00000000000b';
  r record;
  n bigint;
  v jsonb;
begin
  select answer.v into v from answer;
  -- Zero rows for A in every table with a user_id column.
  for r in select c.table_schema s, c.table_name t from information_schema.columns c
             join information_schema.tables tb on tb.table_schema = c.table_schema and tb.table_name = c.table_name and tb.table_type = 'BASE TABLE'
            where c.column_name = 'user_id' and c.table_schema in ('public', 'speech') loop
    execute format('select count(*) from %I.%I where user_id::text = $1::text', r.s, r.t) into n using a;
    if n <> 0 then raise exception '% rows of A left in %.%', n, r.s, r.t; end if;
  end loop;
  -- A's anonymous install rows went; B's and the guest's stayed.
  if exists (select 1 from public.events where install_id = 'a1a1a1a1-0000-4000-8000-0000000000a1') then raise exception 'A''s install rows left'; end if;
  if (select count(*) from public.events where install_id = 'b1b1b1b1-0000-4000-8000-0000000000b1') <> 2 then raise exception 'B''s events touched'; end if;
  if (select count(*) from public.events where install_id = 'c1c1c1c1-0000-4000-8000-0000000000c1') <> 1 then raise exception 'the guest''s events touched'; end if;
  if exists (select 1 from public.rewrite_usage where subject = 'u:' || a) then raise exception 'A''s rewrite usage left'; end if;
  if (select count(*) from public.rewrite_usage) <> 1 then raise exception 'B''s rewrite usage touched'; end if;
  if exists (select 1 from public.unplayable_reports where install_id = 'a1a1a1a1-0000-4000-8000-0000000000a1') then raise exception 'A''s install reports left'; end if;
  if (select count(*) from public.unplayable_reports) <> 2 then raise exception 'B''s or the guest''s reports touched'; end if;
  if exists (select 1 from public.anon_usage where subject = 'i:a1a1a1a1-0000-4000-8000-0000000000a1') then raise exception 'A''s install allowance rows left'; end if;
  if (select count(*) from public.anon_usage) <> 3 then raise exception 'other anon_usage rows touched'; end if;
  if (v ->> 'public.unplayable_reports')::int <> 1 or (v ->> 'public.anon_usage')::int <> 1 then raise exception 'install tables count %', v; end if;
  -- B untouched everywhere.
  if (select count(*) from public.user_seen where user_id = b) <> 2 then raise exception 'B user_seen touched'; end if;
  if (select count(*) from public.user_follows where user_id = b) <> 2 then raise exception 'B follows touched'; end if;
  if (select count(*) from public.speak_transcribe_chunks where user_id = b) <> 1 then raise exception 'B chunks touched'; end if;
  if (select count(*) from public.ios_progress_snapshots where user_id = b) <> 1 then raise exception 'B snapshot touched'; end if;
  if (select count(*) from public.conversation_sessions where user_id = a::text) <> 0 then raise exception 'A conversation_sessions left'; end if;
  if (select count(*) from public.conversation_sessions where user_id = b::text) <> 1 then raise exception 'B conversation_sessions touched'; end if;
  if (select count(*) from speech.clips where user_id = b) <> 1 then raise exception 'B clips touched'; end if;
  if (select count(*) from public.later_feature where user_id = b) <> 1 then raise exception 'B later_feature touched'; end if;
  -- The answer: counts and the clip objects for the bucket.
  if (v ->> 'public.events')::int <> 3 then raise exception 'events count %', v ->> 'public.events'; end if;
  if jsonb_array_length(v -> 'clip_objects') <> 2 then raise exception 'clip objects %', v -> 'clip_objects'; end if;
  if (v -> 'clip_objects') ->> 0 not like '%.wav' then raise exception 'object name %', (v -> 'clip_objects') ->> 0; end if;
  if (v ->> 'public.later_feature')::int <> 1 then raise exception 'the sweep missed later_feature: %', v; end if;
end $$;

-- Idempotent: a second run deletes nothing and does not fail.
do $$
declare v jsonb;
begin
  v := public.delete_user_data('aaaaaaaa-0000-4000-8000-00000000000a');
  if (v ->> 'public.events')::int <> 0 or jsonb_array_length(v -> 'clip_objects') <> 0 then raise exception 'second run deleted %', v; end if;
end $$;

-- The guest's "Delete my data".
do $$
declare v jsonb;
begin
  v := public.delete_install_data('c1c1c1c1-0000-4000-8000-0000000000c1');
  if (v ->> 'public.events')::int <> 1 or (v ->> 'public.rewrite_usage')::int <> 0 then raise exception 'install delete %', v; end if;
  if (v ->> 'public.unplayable_reports')::int <> 1 or (v ->> 'public.anon_usage')::int <> 1 then raise exception 'install delete (0026/0027) %', v; end if;
  if exists (select 1 from public.anon_usage where subject = 'i:c1c1c1c1-0000-4000-8000-0000000000c1') then raise exception 'the guest''s allowance rows left'; end if;
  -- A signed-in learner's rows are never deleted by install id.
  v := public.delete_install_data('b1b1b1b1-0000-4000-8000-0000000000b1');
  if (select count(*) from public.events where user_id = 'bbbbbbbb-0000-4000-8000-00000000000b') <> 1 then raise exception 'install delete touched B''s own rows'; end if;
end $$;

-- Scope recordings: B's clips only; the account stays.
do $$
declare v jsonb;
begin
  v := public.delete_user_recordings('bbbbbbbb-0000-4000-8000-00000000000b');
  if (v ->> 'speech.clips')::int <> 1 or jsonb_array_length(v -> 'clip_objects') <> 1 then raise exception 'recordings %', v; end if;
  if (select count(*) from public.user_follows where user_id = 'bbbbbbbb-0000-4000-8000-00000000000b') <> 2 then raise exception 'recordings touched follows'; end if;
end $$;

-- Grants: service role only.
do $$
begin
  if has_function_privilege('anon', 'public.delete_user_data(uuid)', 'execute')
     or has_function_privilege('authenticated', 'public.delete_user_data(uuid)', 'execute')
     or has_function_privilege('authenticated', 'public.delete_install_data(uuid)', 'execute')
     or has_function_privilege('anon', 'public.user_data_coverage()', 'execute') then
    raise exception 'deletion functions must be service role only';
  end if;
  if not has_function_privilege('service_role', 'public.delete_user_data(uuid)', 'execute') then raise exception 'service role cannot delete'; end if;
  if has_table_privilege('authenticated', 'public.user_consents', 'select') or has_table_privilege('anon', 'public.ai_reports', 'insert')
     or has_table_privilege('authenticated', 'public.account_deletions', 'select') then
    raise exception 'the new tables must be service role only';
  end if;
end $$;

rollback;
\echo 'account_deletion_check: all assertions hold'
