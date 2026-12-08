-- Wave 5 (FE-19): assertions on migration 0032 (run by run_remote_config_check.sh). Synthetic data only.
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

insert into public.languages (code, display_name_en, enabled, tokenizer_id)
values ('xx', 'Synthetic', true, 'neutral') on conflict do nothing;

-- Seeded defaults; the owner's edit made between the two applies survived.
select pg_temp.expect('nine rows seeded', (select count(*) from public.remote_config), 9::bigint);
select pg_temp.expect('store mode off by default', (select value from public.remote_config where key = 'store_mode'), 'false'::jsonb);
select pg_temp.expect('kiri on by default', (select value from public.remote_config where key = 'kiri_chat'), 'true'::jsonb);
select pg_temp.expect('identity honest', (select value from public.remote_config where key = 'player_identity'), '"honest"'::jsonb);
select pg_temp.expect('owner edit kept on re-apply', (select value from public.remote_config where key = 'news'), 'false'::jsonb);

-- The snapshot: every row, and a version.
select pg_temp.expect('snapshot has every key', (select count(*) from jsonb_object_keys(public.remote_config_snapshot() -> 'values')), 9::bigint);
select pg_temp.expect('snapshot value', public.remote_config_snapshot() -> 'values' -> 'news', 'false'::jsonb);
select pg_temp.expect('version positive', (public.remote_config_snapshot() ->> 'version')::bigint > 0, true);

-- updated_at moves on change.
update public.remote_config set updated_at = now() - interval '1 day' where key = 'speech';
update public.remote_config set value = 'false'::jsonb where key = 'speech';
select pg_temp.expect('updated_at touched', (select updated_at > now() - interval '1 minute' from public.remote_config where key = 'speech'), true);

-- The key check.
do $$ begin
  insert into public.remote_config (key, value) values ('Bad Key', 'true'::jsonb);
  raise exception 'FAIL key check: a bad key was accepted';
exception when check_violation then raise notice 'ok   bad key refused';
end $$;

-- Official items: an original (fr), a licensed one (xx), a clip_commentary one, a withdrawn original, one not in app.
create or replace function pg_temp.official(p_lang text, p_item text, p_video text, p_tier text, p_in_app boolean,
  p_status text default 'live') returns void
language sql as $$
  insert into public.official_items (language, marketing_item_id, account, marketing_type, video_id, duration_seconds,
                                     is_short, title, rights_tier, in_app, status, published_at, withdrawn_at)
  values (p_lang, p_item, 'okiri', 'story', p_video, 60, true, 'Item ' || p_item, p_tier, p_in_app, p_status, now(),
          case when p_status = 'withdrawn' then now() else null end);
$$;
select pg_temp.official('fr', 'm1', 'orig0000001', 'original', true);
select pg_temp.official('xx', 'm2', 'lic00000001', 'licensed', true);
select pg_temp.official('fr', 'm3', 'clip0000001', 'clip_commentary', true);
select pg_temp.official('xx', 'm4', 'gone0000001', 'original', true, 'withdrawn');
select pg_temp.official('fr', 'm5', 'hide0000001', 'original', false);

-- Store mode off: every video may be captioned.
select pg_temp.expect('off: pool video', public.store_mode_allows_captions('pool0000001'), true);
select pg_temp.expect('off: clip commentary', public.store_mode_allows_captions('clip0000001'), true);

-- Store mode on: only Okiri's own rights.
update public.remote_config set value = 'true'::jsonb where key = 'store_mode';
select pg_temp.expect('on: pool video refused', public.store_mode_allows_captions('pool0000001'), false);
select pg_temp.expect('on: original (fr) allowed', public.store_mode_allows_captions('orig0000001'), true);
select pg_temp.expect('on: licensed (xx) allowed', public.store_mode_allows_captions('lic00000001'), true);
select pg_temp.expect('on: clip commentary refused', public.store_mode_allows_captions('clip0000001'), false);
select pg_temp.expect('on: withdrawn refused', public.store_mode_allows_captions('gone0000001'), false);
select pg_temp.expect('on: not in app refused', public.store_mode_allows_captions('hide0000001'), false);

-- A missing store_mode row means off.
delete from public.remote_config where key = 'store_mode';
select pg_temp.expect('no row: allowed', public.store_mode_allows_captions('pool0000001'), true);

-- Service role only.
select pg_temp.expect('anon cannot read the table', has_table_privilege('anon', 'public.remote_config', 'select'), false);
select pg_temp.expect('authenticated cannot write', has_table_privilege('authenticated', 'public.remote_config', 'update'), false);
select pg_temp.expect('anon cannot snapshot', has_function_privilege('anon', 'public.remote_config_snapshot()', 'execute'), false);
select pg_temp.expect('anon cannot ask captions rule', has_function_privilege('anon', 'public.store_mode_allows_captions(text)', 'execute'), false);
select pg_temp.expect('service role snapshots', has_function_privilege('service_role', 'public.remote_config_snapshot()', 'execute'), true);
select pg_temp.expect('service role asks', has_function_privilege('service_role', 'public.store_mode_allows_captions(text)', 'execute'), true);
