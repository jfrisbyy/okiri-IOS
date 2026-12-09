-- Okiri Kids (migration 0044): checks on a throwaway Postgres 17, after 0035 and 0044 (run_kids_family_check.sh).
-- Every assertion raises on failure, so psql -v ON_ERROR_STOP=1 exits non-zero.

-- ---------------------------------------------------------------------------
-- 1. RLS on every kids table, nothing for anon / authenticated / public, functions for the service role only.
do $$
declare
  r record;
  v_count integer := 0;
begin
  for r in select c.relname, c.relrowsecurity
             from pg_class c where c.relnamespace = 'kids'::regnamespace and c.relkind = 'r'
  loop
    v_count := v_count + 1;
    if not r.relrowsecurity then
      raise exception 'kids.% has no row level security', r.relname;
    end if;
    if has_table_privilege('anon', 'kids.' || r.relname, 'select')
       or has_table_privilege('authenticated', 'kids.' || r.relname, 'select')
       or has_table_privilege('anon', 'kids.' || r.relname, 'insert')
       or has_table_privilege('authenticated', 'kids.' || r.relname, 'delete') then
      raise exception 'kids.% is reachable by anon/authenticated', r.relname;
    end if;
    if not has_table_privilege('service_role', 'kids.' || r.relname, 'select') then
      raise exception 'kids.% is not readable by the service role', r.relname;
    end if;
  end loop;
  if v_count <> 10 then
    raise exception 'expected 10 kids tables, found %', v_count;
  end if;
  if has_schema_privilege('anon', 'kids', 'usage') or has_schema_privilege('authenticated', 'kids', 'usage') then
    raise exception 'the kids schema is usable by anon/authenticated';
  end if;
  for r in select p.oid::regprocedure::text as sig, p.prosecdef, p.proconfig
             from pg_proc p where p.pronamespace = 'public'::regnamespace and p.proname like 'kids\_%'
  loop
    if has_function_privilege('anon', r.sig, 'execute') or has_function_privilege('authenticated', r.sig, 'execute') then
      raise exception '% is executable by anon/authenticated', r.sig;
    end if;
    if not has_function_privilege('service_role', r.sig, 'execute') then
      raise exception '% is not executable by the service role', r.sig;
    end if;
    if not r.prosecdef or not (r.proconfig @> array['search_path=""']) then
      raise exception '% is not security definer with an empty search_path (%)', r.sig, r.proconfig;
    end if;
  end loop;
  if (select count(*) from cron.job where jobname = 'okiri-kids-prune-progress') <> 1 then
    raise exception 'the Kids prune job is not scheduled exactly once';
  end if;
end
$$;

-- anon really cannot read (not only by the catalogue): a direct select fails.
set role anon;
do $$
begin
  begin
    perform 1 from kids.child_profiles;
    raise exception 'anon read kids.child_profiles';
  exception when insufficient_privilege then null;
  end;
  begin
    perform public.kids_profiles_list(gen_random_uuid());
    raise exception 'anon executed kids_profiles_list';
  exception when insufficient_privilege then null;
  end;
end
$$;
reset role;
set role authenticated;
do $$
begin
  begin
    perform 1 from kids.daily_progress;
    raise exception 'authenticated read kids.daily_progress';
  exception when insufficient_privilege then null;
  end;
end
$$;
reset role;

-- ---------------------------------------------------------------------------
-- 2. A family end to end through the functions, as the service role.
insert into auth.users (id) values ('a0000000-0000-4000-8000-00000000000a'), ('b0000000-0000-4000-8000-00000000000b')
  on conflict do nothing;

set role service_role;
do $$
declare
  pa uuid := 'a0000000-0000-4000-8000-00000000000a';
  pb uuid := 'b0000000-0000-4000-8000-00000000000b';
  fa uuid;
  fb uuid;
  kid uuid := 'c0000000-0000-4000-8000-00000000000c';
  kid2 uuid := 'd0000000-0000-4000-8000-00000000000d';
  kidb uuid := 'e0000000-0000-4000-8000-00000000000e';
  doc jsonb;
  claim jsonb;
  v jsonb;
  ok boolean;
begin
  fa := (public.kids_family_for_user(pa, true) ->> 'id')::uuid;
  if fa is null or (public.kids_family_for_user(pa, true) ->> 'id')::uuid <> fa then
    raise exception 'family create is not idempotent';
  end if;
  if public.kids_family_for_user(pb, false) is not null then
    raise exception 'a family appeared without p_create';
  end if;
  fb := (public.kids_family_for_user(pb, true) ->> 'id')::uuid;

  -- s08 Main record CAS.
  doc := public.kids_family_read(fa);
  if (doc ->> 'ownerUserId')::uuid <> pa or (doc ->> 'revision')::bigint <> 0 or (doc ->> 'childSeatLimit')::int <> 5 then
    raise exception 'unexpected family doc %', doc;
  end if;
  doc := jsonb_set(jsonb_set(doc, '{revision}', '1'), '{children}',
                   jsonb_build_array(jsonb_build_object('childRef', kid, 'parentUserId', pa, 'state', 'active')));
  if not public.kids_family_cas(doc, 0) then raise exception 'cas at 0 failed'; end if;
  if public.kids_family_cas(doc, 0) then raise exception 'stale cas succeeded'; end if;

  -- A profile needs current consent first; the checks hold.
  if public.kids_profile_insert(fa, kid, pa, 1, 'Maple', 'fox', '4-6', 'fr') then
    raise exception 'a profile was inserted without consent';
  end if;
  if public.kids_consent_record(fb, kid, pa, 1, 'parent_account') is not null then
    raise exception 'consent recorded on another parent''s family';
  end if;
  perform public.kids_consent_record(fa, kid, pa, 1, 'parent_account');
  perform public.kids_consent_record(fa, kid, pa, 1, 'parent_account');
  if (select count(*) from kids.consent_records where profile_id = kid and withdrawn_at is null) <> 1 then
    raise exception 'consent record is not idempotent';
  end if;
  if not public.kids_profile_insert(fa, kid, pa, 1, 'Maple', 'fox', '4-6', 'fr') then
    raise exception 'profile insert failed';
  end if;
  perform public.kids_consent_record(fa, kid2, pa, 1, 'parent_account');
  begin
    perform public.kids_profile_insert(fa, kid2, pa, 1, 'A nickname that is far too long', 'fox', '4-6', 'fr');
    raise exception 'a 31-character nickname was accepted';
  exception when check_violation then null;
  end;
  begin
    perform public.kids_profile_insert(fa, kid2, pa, 1, 'Ash', 'photo', '4-6', 'fr');
    raise exception 'an avatar outside the set was accepted';
  exception when check_violation then null;
  end;
  begin
    perform public.kids_profile_insert(fa, kid2, pa, 1, 'Ash', 'owl', '13-17', 'fr');
    raise exception 'a 13-17 band was accepted';
  exception when check_violation then null;
  end;
  if not public.kids_profile_insert(fa, kid2, pa, 1, 'Ash', 'owl', '7-9', 'fr') then
    raise exception 'second profile insert failed';
  end if;
  perform public.kids_consent_record(fb, kidb, pb, 1, 'parent_account');
  perform public.kids_profile_insert(fb, kidb, pb, 1, 'Bea', 'cat', '10-12', 'fr');
  if jsonb_array_length(public.kids_profiles_list(fa)) <> 2 then raise exception 'profile list'; end if;
  if public.kids_profile_update(fb, kid, 'Hacker', null, null, null) then
    raise exception 'a profile was updated through another family';
  end if;

  -- Controls CAS.
  if not public.kids_controls_cas(kid, 0, '{"version":1,"effectiveAt":"2026-12-09T10:00:00Z","dailyMinutes":15,"extraPlay":false,"bedtime":false,"news":true,"guidedTalk":false,"microphone":false,"blockedItems":["x-1"]}') then
    raise exception 'controls insert failed';
  end if;
  if public.kids_controls_cas(kid, 0, '{"version":1,"effectiveAt":"2026-12-09T10:00:00Z","extraPlay":false,"bedtime":false,"news":false,"guidedTalk":false,"microphone":false}') then
    raise exception 'stale controls insert succeeded';
  end if;
  v := public.kids_controls_read(kid);
  if (v ->> 'news')::boolean is not true or v -> 'blockedItems' <> '["x-1"]'::jsonb then
    raise exception 'controls read %', v;
  end if;

  -- Pairing: a code claims once; an expired code never does.
  perform public.kids_pairing_create(fa, repeat('1', 64), 10);
  claim := public.kids_pairing_claim(repeat('1', 64), repeat('a', 64), 10);
  if (claim ->> 'familyId')::uuid <> fa then raise exception 'claim failed %', claim; end if;
  if public.kids_pairing_claim(repeat('1', 64), repeat('b', 64), 10) is not null then
    raise exception 'a code claimed twice';
  end if;
  perform public.kids_pairing_create(fa, repeat('2', 64), 10);
  update kids.pairing_codes set expires_at = now() - interval '1 second' where code_hash = repeat('2', 64);
  if public.kids_pairing_claim(repeat('2', 64), repeat('c', 64), 10) is not null then
    raise exception 'an expired code claimed';
  end if;
  if (public.kids_device_resolve(repeat('a', 64)) ->> 'familyId')::uuid <> fa then raise exception 'device resolve'; end if;
  if public.kids_device_resolve(repeat('c', 64)) is not null then raise exception 'unknown token resolved'; end if;
  perform public.kids_pairing_create(fb, repeat('3', 64), 10);
  perform public.kids_pairing_claim(repeat('3', 64), repeat('d', 64), 10);

  -- Progress: counts only, greatest-wins per day, the CHECKs refuse implausible values.
  perform public.kids_progress_upsert(kid, '[{"day":"2026-12-08","minutes":12,"wordsProven":3,"songsLearned":1,"storiesFinished":0}]');
  perform public.kids_progress_upsert(kid, '[{"day":"2026-12-08","minutes":5,"wordsProven":4,"songsLearned":0,"storiesFinished":1}]');
  v := public.kids_progress_read(kid);
  if v -> 'days' -> 0 ->> 'minutes' <> '12' or v -> 'days' -> 0 ->> 'wordsProven' <> '4' then
    raise exception 'progress merge %', v;
  end if;
  begin
    perform public.kids_progress_upsert(kid, '[{"day":"2026-12-07","minutes":2000,"wordsProven":0,"songsLearned":0,"storiesFinished":0}]');
    raise exception '2000 minutes in a day were accepted';
  exception when check_violation then null;
  end;
end
$$;
reset role;

-- ---------------------------------------------------------------------------
-- 3. Retention: rows older than 90 days fold into totals and go; recent rows stay.
insert into kids.daily_progress (profile_id, day, minutes, words_proven, songs_learned, stories_finished) values
  ('c0000000-0000-4000-8000-00000000000c', current_date - 91, 10, 2, 1, 1),
  ('c0000000-0000-4000-8000-00000000000c', current_date - 120, 20, 3, 0, 0),
  ('c0000000-0000-4000-8000-00000000000c', current_date - 89, 7, 1, 0, 0);
set role service_role;
do $$
declare
  v_n integer;
  t kids.progress_totals;
begin
  v_n := public.kids_prune_progress(90);
  if v_n <> 2 then raise exception 'pruned % rows, expected 2', v_n; end if;
  if exists (select 1 from kids.daily_progress where day < current_date - 90) then
    raise exception 'old per-day rows survived';
  end if;
  if not exists (select 1 from kids.daily_progress where day = current_date - 89) then
    raise exception 'a recent row was pruned';
  end if;
  select * into t from kids.progress_totals where profile_id = 'c0000000-0000-4000-8000-00000000000c';
  if t.minutes <> 30 or t.words_proven <> 5 or t.songs_learned <> 1 or t.stories_finished <> 1 then
    raise exception 'totals not folded: %', row_to_json(t);
  end if;
  if public.kids_prune_progress(90) <> 0 then raise exception 'prune is not idempotent'; end if;
  if (select count(*) from kids.progress_totals where profile_id = 'c0000000-0000-4000-8000-00000000000c' and minutes = 30) <> 1 then
    raise exception 'a second prune changed the totals';
  end if;
  if exists (select 1 from kids.pairing_codes where consumed_at is not null) then
    raise exception 'used pairing codes survived the prune';
  end if;
end
$$;
reset role;

-- ---------------------------------------------------------------------------
-- 4. Deletion: a profile purge, then the parent's account deletion removes the whole family; B is untouched.
set role service_role;
do $$
declare
  fa uuid := (select id from kids.families where user_id = 'a0000000-0000-4000-8000-00000000000a');
  v jsonb;
begin
  perform public.kids_profile_purge(fa, 'd0000000-0000-4000-8000-00000000000d');
  perform public.kids_profile_purge(fa, 'd0000000-0000-4000-8000-00000000000d');
  if exists (select 1 from kids.child_profiles where id = 'd0000000-0000-4000-8000-00000000000d')
     or exists (select 1 from kids.consent_records where profile_id = 'd0000000-0000-4000-8000-00000000000d') then
    raise exception 'profile purge left rows';
  end if;
  v := public.delete_user_data('a0000000-0000-4000-8000-00000000000a');
  if (v ->> 'kids.families')::int <> 1 or (v ->> 'kids.child_profiles')::int <> 1 then
    raise exception 'delete_user_data kids counts %', v;
  end if;
  if exists (select 1 from kids.families where id = fa)
     or exists (select 1 from kids.child_profiles where family_id = fa)
     or exists (select 1 from kids.parent_controls where profile_id = 'c0000000-0000-4000-8000-00000000000c')
     or exists (select 1 from kids.daily_progress where profile_id = 'c0000000-0000-4000-8000-00000000000c')
     or exists (select 1 from kids.progress_totals where profile_id = 'c0000000-0000-4000-8000-00000000000c')
     or exists (select 1 from kids.consent_records where family_id = fa)
     or exists (select 1 from kids.devices where family_id = fa)
     or exists (select 1 from kids.pairing_codes where family_id = fa) then
    raise exception 'the parent''s deletion left Kids rows';
  end if;
  if (select count(*) from kids.child_profiles) <> 1 or (select count(*) from kids.devices) <> 1 then
    raise exception 'the other family was touched';
  end if;
  v := public.delete_user_data('a0000000-0000-4000-8000-00000000000a');
  if (v ->> 'kids.families')::int <> 0 then raise exception 'second deletion %', v; end if;
  -- The family deletion route.
  v := public.kids_family_delete((select id from kids.families where user_id = 'b0000000-0000-4000-8000-00000000000b'));
  if (v ->> 'kids.families')::int <> 1 or exists (select 1 from kids.child_profiles) or exists (select 1 from kids.devices) then
    raise exception 'family delete %', v;
  end if;
end
$$;
reset role;

-- ---------------------------------------------------------------------------
-- 5. Pack manifests: stage, conflict, stale, activate forward only, roll back.
set role service_role;
do $$
begin
  if public.kids_pack_stage(1, now() - interval '1 hour', now() + interval '14 days', '{"version":1}') <> 'staged' then
    raise exception 'stage 1';
  end if;
  if public.kids_pack_stage(1, now() - interval '1 hour', now() + interval '14 days', '{"version":1}') <> 'exists' then
    raise exception 'restage 1';
  end if;
  if public.kids_pack_stage(1, now() - interval '1 hour', now() + interval '14 days', '{"version":1,"x":1}') <> 'conflict' then
    raise exception 'conflict 1';
  end if;
  if public.kids_pack_activate(2, false) then raise exception 'activated an unknown version'; end if;
  if not public.kids_pack_activate(1, false) then raise exception 'activate 1'; end if;
  perform public.kids_pack_stage(2, now(), now() + interval '14 days', '{"version":2}');
  if public.kids_pack_stage(1, now(), now() + interval '14 days', '{"version":1,"y":1}') not in ('conflict', 'stale') then
    raise exception 'stale';
  end if;
  if public.kids_pack_activate(1, false) then raise exception 'forward-activated an old version'; end if;
  if not public.kids_pack_activate(2, false) then raise exception 'activate 2'; end if;
  if not public.kids_pack_activate(1, true) then raise exception 'rollback to 1'; end if;
  if public.kids_pack_read() -> 'active' ->> 'version' <> '1' or public.kids_pack_read() -> 'latest' ->> 'version' <> '2' then
    raise exception 'pack read %', public.kids_pack_read();
  end if;
end
$$;
reset role;

\echo 'kids_family_check: all assertions hold'
