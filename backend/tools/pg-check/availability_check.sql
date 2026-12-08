-- 0026: assertions on migration 0026 (run by run_availability_check.sh).
-- Synthetic data only: placeholder titles and ids, no target-language text.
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
insert into public.channels (id, title, language, status) values
  ('UCavail00000000000000000', 'Avail', 'fr', 'approved')
on conflict do nothing;

create or replace function pg_temp.vid(p_id text, p_language text, p_allowed text[], p_blocked text[]) returns void
language plpgsql as $$
begin
  insert into public.videos (id, title, language, audio_match, duration_seconds, is_short, kind, topic, source, pool_status,
                             band_rank, estimated_band, channel_id, channel_title, published_at, metadata_refreshed_at,
                             transcript_status, region_allowed, region_blocked)
  values (p_id, 'T ' || p_id, p_language, 'target', 300, false, 'clip', 'sports', 'channel', 'ready', 2, 'A2',
          'UCavail00000000000000000', 'Ch', now() - interval '2 days', now() - interval '1 day', 'native', p_allowed, p_blocked);
end $$;

-- Per language: one row per rule.
do $$
declare l text;
begin
  foreach l in array array['fr', 'xx'] loop
    perform pg_temp.vid('OPEN' || l || '00001', l, null, null);                     -- plays everywhere
    perform pg_temp.vid('BLUS' || l || '00001', l, null, array['US', 'CA']);        -- blocked in the US
    perform pg_temp.vid('ALFR' || l || '00001', l, array['FR', 'BE'], null);        -- France and Belgium only
    perform pg_temp.vid('NOWH' || l || '00001', l, array[]::text[], null);          -- nowhere
    perform pg_temp.vid('RPUS' || l || '00001', l, null, null);                     -- reported (150) from the US by 2 installs
    perform pg_temp.vid('RP1I' || l || '00001', l, null, null);                     -- reported (150) by 1 install only
    perform pg_temp.vid('RPGN' || l || '00001', l, null, null);                     -- reported (100) by 2 installs, 2 countries
    perform pg_temp.vid('RP05' || l || '00001', l, null, null);                     -- reported (5, 153): never excludes
    perform pg_temp.vid('RPOL' || l || '00001', l, null, null);                     -- reported long ago
    perform pg_temp.vid('RPFR' || l || '00001', l, null, null);                     -- code 2 from France by 2 installs
  end loop;
end $$;

-- The writer: rows, repeats, malformed input dropped.
select pg_temp.expect('record_unplayable_reports writes valid rows only',
  public.record_unplayable_reports(jsonb_build_array(
    jsonb_build_object('video_id', 'RPUSfr00001', 'install_id', 'a1111111-1111-4111-8111-111111111111', 'country', 'US', 'code', 150),
    jsonb_build_object('video_id', 'RPUSfr00001', 'install_id', 'a2222222-2222-4222-8222-222222222222', 'country', 'US', 'code', 150),
    jsonb_build_object('video_id', 'RPUSxx00001', 'install_id', 'a1111111-1111-4111-8111-111111111111', 'country', 'US', 'code', 150),
    jsonb_build_object('video_id', 'RPUSxx00001', 'install_id', 'a2222222-2222-4222-8222-222222222222', 'country', 'US', 'code', 150),
    jsonb_build_object('video_id', 'bad id', 'install_id', 'a1111111-1111-4111-8111-111111111111', 'country', 'US', 'code', 150),
    jsonb_build_object('video_id', 'RPUSfr00001', 'install_id', 'a3333333-3333-4333-8333-333333333333', 'country', 'usa', 'code', 150)
  )), 4);
select pg_temp.expect('a repeat bumps the count, not the rows',
  public.record_unplayable_reports(jsonb_build_array(
    jsonb_build_object('video_id', 'RPUSfr00001', 'install_id', 'a1111111-1111-4111-8111-111111111111', 'country', 'US', 'code', 150))), 1);
select pg_temp.expect('the repeat is counted',
  (select count from public.unplayable_reports where video_id = 'RPUSfr00001' and install_id = 'a1111111-1111-4111-8111-111111111111'), 2);
select pg_temp.expect('a missing country is stored as unknown',
  public.record_unplayable_reports(jsonb_build_array(
    jsonb_build_object('video_id', 'RP1Ifr00001', 'install_id', 'a1111111-1111-4111-8111-111111111111', 'code', 150))), 1);

do $$
declare l text;
begin
  foreach l in array array['fr', 'xx'] loop
    if l = 'xx' then
      insert into public.unplayable_reports (video_id, install_id, country, code) values
        ('RP1Ixx00001', 'a1111111-1111-4111-8111-111111111111', '', 150);
    end if;
    insert into public.unplayable_reports (video_id, install_id, country, code) values
      ('RPGN' || l || '00001', 'b1111111-1111-4111-8111-111111111111', 'DE', 100),
      ('RPGN' || l || '00001', 'b2222222-2222-4222-8222-222222222222', 'JP', 100),
      ('RP05' || l || '00001', 'c1111111-1111-4111-8111-111111111111', 'US', 5),
      ('RP05' || l || '00001', 'c2222222-2222-4222-8222-222222222222', 'US', 153),
      ('RP05' || l || '00001', 'c3333333-3333-4333-8333-333333333333', 'US', 5),
      ('RPFR' || l || '00001', 'd1111111-1111-4111-8111-111111111111', 'FR', 2),
      ('RPFR' || l || '00001', 'd2222222-2222-4222-8222-222222222222', 'FR', 2);
    insert into public.unplayable_reports (video_id, install_id, country, code, first_at, last_at) values
      ('RPOL' || l || '00001', 'e1111111-1111-4111-8111-111111111111', 'US', 100, now() - interval '90 days', now() - interval '60 days'),
      ('RPOL' || l || '00001', 'e2222222-2222-4222-8222-222222222222', 'US', 100, now() - interval '90 days', now() - interval '60 days');
  end loop;
end $$;

create or replace function pg_temp.eligible(p_language text, p_extra jsonb) returns text[]
language sql as $$
  select coalesce(array_agg(id order by id), '{}')
  from public.feed_v2_eligible(jsonb_build_object('language', p_language, 'kinds', '["clip"]'::jsonb, 'bandLo', 1, 'bandHi', 6) || p_extra);
$$;

do $$
declare
  l text;
  cfg jsonb := '{"unplayableMinInstalls":2,"unplayableDays":30,"unplayableGlobalCodes":[100,101,150],"unplayableCountryCodes":[2,100,101,150]}';
  none text[]; us text[]; fr text[]; de text[]; one text[];
begin
  foreach l in array array['fr', 'xx'] loop
    none := pg_temp.eligible(l, cfg);
    us := pg_temp.eligible(l, cfg || '{"country":"US"}');
    fr := pg_temp.eligible(l, cfg || '{"country":"FR"}');
    de := pg_temp.eligible(l, cfg || '{"country":"DE"}');
    one := pg_temp.eligible(l, cfg || '{"country":"US","unplayableMinInstalls":1}');

    -- Region lists.
    perform pg_temp.expect(l || ': no country, no region filtering', 'BLUS' || l || '00001' = any (none) and 'ALFR' || l || '00001' = any (none), true);
    perform pg_temp.expect(l || ': an empty allow-list plays nowhere, country or not',
      'NOWH' || l || '00001' = any (none) or 'NOWH' || l || '00001' = any (fr), false);
    perform pg_temp.expect(l || ': blocked in the US is not served there', 'BLUS' || l || '00001' = any (us), false);
    perform pg_temp.expect(l || ': blocked in the US is served in France', 'BLUS' || l || '00001' = any (fr), true);
    perform pg_temp.expect(l || ': an allow-list without the US is not served there', 'ALFR' || l || '00001' = any (us), false);
    perform pg_temp.expect(l || ': an allow-list with France is served there', 'ALFR' || l || '00001' = any (fr), true);
    perform pg_temp.expect(l || ': an unrestricted video is served everywhere',
      'OPEN' || l || '00001' = any (none) and 'OPEN' || l || '00001' = any (us) and 'OPEN' || l || '00001' = any (fr), true);

    -- Reports.
    perform pg_temp.expect(l || ': 150 from 2 US installs excludes it everywhere (global code)',
      'RPUS' || l || '00001' = any (us) or 'RPUS' || l || '00001' = any (fr) or 'RPUS' || l || '00001' = any (none), false);
    perform pg_temp.expect(l || ': 1 install is under the threshold', 'RP1I' || l || '00001' = any (us), true);
    perform pg_temp.expect(l || ': a threshold of 1 excludes it', 'RP1I' || l || '00001' = any (one), false);
    perform pg_temp.expect(l || ': 100 from 2 installs in 2 countries excludes it everywhere',
      'RPGN' || l || '00001' = any (fr) or 'RPGN' || l || '00001' = any (none), false);
    perform pg_temp.expect(l || ': codes 5 and 153 never exclude', 'RP05' || l || '00001' = any (us), true);
    perform pg_temp.expect(l || ': reports past the window count for nothing', 'RPOL' || l || '00001' = any (us), true);
    perform pg_temp.expect(l || ': code 2 from 2 French installs excludes it in France',
      'RPFR' || l || '00001' = any (fr), false);
    perform pg_temp.expect(l || ': code 2 from France does not exclude it in Germany or without a country',
      'RPFR' || l || '00001' = any (de) and 'RPFR' || l || '00001' = any (none), true);
  end loop;
end $$;

-- An old `feed` function sends none of the new keys: no region filtering, report
-- rules at their SQL defaults (2 installs, 30 days, global 100/101/150).
select pg_temp.expect('old request: a US-blocked video is still served',
  'BLUSfr00001' = any (pg_temp.eligible('fr', '{}'::jsonb)), true);
select pg_temp.expect('old request: the global report rule still applies',
  'RPGNfr00001' = any (pg_temp.eligible('fr', '{}'::jsonb)), false);

-- feed_candidates_v2 passes the country through to eligibility.
select pg_temp.expect('feed_candidates_v2 drops the US-blocked video for a US learner',
  (select count(*) from public.feed_candidates_v2(jsonb_build_object(
     'language', 'fr', 'kinds', '["clip"]'::jsonb, 'band', 'A2', 'bandLo', 1, 'bandHi', 6, 'country', 'US',
     'limits', jsonb_build_object('fresh', 50))) where id = 'BLUSfr00001')::int, 0);
select pg_temp.expect('feed_candidates_v2 keeps it for a French learner',
  (select count(*) from public.feed_candidates_v2(jsonb_build_object(
     'language', 'fr', 'kinds', '["clip"]'::jsonb, 'band', 'A2', 'bandLo', 1, 'bandHi', 6, 'country', 'FR',
     'limits', jsonb_build_object('fresh', 50))) where id = 'BLUSfr00001')::int > 0, true);

-- Ingest and refresh write the region lists.
select public.upsert_pool_videos(jsonb_build_array(jsonb_build_object(
  'id', 'INGEST00001', 'channel_id', 'UCavail00000000000000000', 'title', 'T', 'language', 'fr', 'audio_match', 'target',
  'duration_seconds', 300, 'is_short', false, 'kind', 'clip', 'topic', 'sports', 'source', 'channel',
  'region_allowed', jsonb_build_array('FR'), 'region_blocked', null)));
select pg_temp.expect('upsert_pool_videos stores the allow-list',
  (select region_allowed from public.videos where id = 'INGEST00001'), array['FR']::text[]);
select public.apply_video_refresh(jsonb_build_array(jsonb_build_object(
  'id', 'INGEST00001', 'title', 'T2', 'is_embeddable', true, 'metadata_refreshed_at', now(),
  'region_allowed', null, 'region_blocked', jsonb_build_array('US'))));
select pg_temp.expect('apply_video_refresh rewrites both lists',
  (select array[coalesce(array_to_string(region_allowed, ','), 'null'), array_to_string(region_blocked, ',')] from public.videos where id = 'INGEST00001'),
  array['null', 'US']);

-- Access: clients neither read reports nor call the writer.
set role anon;
do $$
begin
  begin
    perform count(*) from public.unplayable_reports;
    raise exception 'FAIL anon read unplayable_reports';
  exception when insufficient_privilege then raise notice 'ok   anon cannot read unplayable_reports';
  end;
  begin
    perform public.record_unplayable_reports('[]'::jsonb);
    raise exception 'FAIL anon called record_unplayable_reports';
  exception when insufficient_privilege then raise notice 'ok   anon cannot call record_unplayable_reports';
  end;
end $$;
reset role;
set role service_role;
select pg_temp.expect('the service role writes reports', public.record_unplayable_reports('[]'::jsonb), 0);
reset role;
