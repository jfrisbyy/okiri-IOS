-- FE-7: assertions on migration 0014 (run by run_feed_v2_check.sh).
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
insert into auth.users (id) values ('11111111-1111-4111-8111-111111111111') on conflict do nothing;
insert into public.channels (id, title, language, status) values
  ('UCapproved0000000000000a', 'Approved', 'fr', 'approved'),
  ('UCblocked00000000000000b', 'Blocked', 'fr', 'approved'),
  ('UCfollowed0000000000000c', 'Followed', 'fr', 'pending')
on conflict do nothing;

-- A small hand-made pool per language: each row exercises one rule.
create or replace function pg_temp.video(p_id text, p_language text, p_band smallint, p_channel text,
  p_extra jsonb default '{}'::jsonb) returns void language plpgsql as $$
begin
  insert into public.videos (id, title, language, audio_match, duration_seconds, is_short, kind, topic, source, pool_status,
                             band_rank, estimated_band, channel_id, channel_title, published_at, metadata_refreshed_at,
                             transcript_status, lemma_ids, lemma_counts, lemma_bands, form_map, lexicon_version, starter_band, is_age_restricted, is_embeddable)
  values (p_id, 'T ' || p_id, p_language,
          coalesce(p_extra ->> 'audio', 'target'), 300, false, 'clip', coalesce(p_extra ->> 'topic', 'sports'), 'channel',
          coalesce(p_extra ->> 'status', 'ready'), p_band,
          case when p_band is null then null else (array['A1','A2','B1','B2','C1','C2'])[p_band] end,
          p_channel, 'Ch ' || coalesce(p_channel, '-'),
          coalesce((p_extra ->> 'published')::timestamptz, now() - interval '2 days'),
          coalesce((p_extra ->> 'refreshed')::timestamptz, now() - interval '1 day'),
          coalesce(p_extra ->> 'transcript', 'native'),
          case when p_extra ? 'lemmas' then array(select jsonb_array_elements_text(p_extra -> 'lemmas'))::int[] else null end,
          case when p_extra ? 'lemmas' then array(select 1 from jsonb_array_elements(p_extra -> 'lemmas'))::smallint[] else null end,
          case when p_extra ? 'lemmas' then array(select 1 from jsonb_array_elements(p_extra -> 'lemmas'))::smallint[] else null end,
          case when p_extra ? 'lemmas' then '{}'::jsonb else null end,
          case when p_extra ? 'lemmas' then 1 else null end,
          p_extra ->> 'starter', coalesce((p_extra ->> 'ageRestricted')::boolean, false), coalesce((p_extra ->> 'embeddable')::boolean, true));
end $$;

do $$
declare l text;
begin
  foreach l in array array['fr', 'xx'] loop
    perform pg_temp.video('OK' || l || 'A200001', l, 2::smallint, 'UCapproved0000000000000a');
    perform pg_temp.video('NB' || l || '0000001', l, null, 'UCapproved0000000000000a');                         -- no band: allowed
    perform pg_temp.video('HI' || l || 'C200001', l, 6::smallint, 'UCapproved0000000000000a');                 -- above the window
    perform pg_temp.video('BC' || l || 'A200001', l, 2::smallint, 'UCblocked00000000000000b');                 -- blocked creator
    perform pg_temp.video('BT' || l || 'A200001', l, 2::smallint, 'UCapproved0000000000000a', '{"topic":"politics"}'); -- blocked topic
    perform pg_temp.video('SN' || l || 'A200001', l, 2::smallint, 'UCapproved0000000000000a');                 -- seen recently
    perform pg_temp.video('SO' || l || 'A200001', l, 2::smallint, 'UCapproved0000000000000a');                 -- seen long ago
    perform pg_temp.video('SC' || l || 'A200001', l, 2::smallint, 'UCapproved0000000000000a');                 -- completed long ago
    perform pg_temp.video('ST' || l || 'A200001', l, 2::smallint, 'UCapproved0000000000000a', '{"refreshed":"2026-01-01T00:00:00Z"}'); -- stale metadata
    perform pg_temp.video('AR' || l || 'A200001', l, 2::smallint, 'UCapproved0000000000000a', '{"ageRestricted":true}');
    perform pg_temp.video('NA' || l || 'A200001', l, 2::smallint, 'UCapproved0000000000000a', '{"audio":"other","transcript":"none"}');
    perform pg_temp.video('CA' || l || 'A200001', l, 2::smallint, 'UCapproved0000000000000a', '{"status":"candidate"}');
    perform pg_temp.video('FO' || l || 'A200001', l, 2::smallint, 'UCfollowed0000000000000c', '{"published":"2026-01-01T00:00:00Z"}');
    perform pg_temp.video('VO' || l || 'A200001', l, 2::smallint, 'UCapproved0000000000000a', '{"lemmas":[512, 77]}');
    perform pg_temp.video('SB' || l || 'A200001', l, 2::smallint, 'UCapproved0000000000000a', '{"starter":"A2"}');
    perform pg_temp.video('MU' || l || 'A200001', l, 2::smallint, 'UCapproved0000000000000a', '{"topic":"music"}');
    insert into public.user_seen (user_id, language, item_id, first_seen, last_seen, times, completed) values
      ('11111111-1111-4111-8111-111111111111', l, 'yt:SN' || l || 'A200001', now() - interval '2 days', now() - interval '2 days', 1, false),
      ('11111111-1111-4111-8111-111111111111', l, 'yt:SO' || l || 'A200001', now() - interval '60 days', now() - interval '60 days', 1, false),
      ('11111111-1111-4111-8111-111111111111', l, 'yt:SC' || l || 'A200001', now() - interval '60 days', now() - interval '60 days', 1, true);
    -- Basketball (1203) on the music video too, so interest and search find it at level 2.
    insert into public.item_topics (item_id, topic_id, weight, source, language) values ('MU' || l || 'A200001', 1203, 0.6, 'llm', l)
    on conflict do nothing;
    insert into public.item_stats (item_id, language, level_band, kind, impressions, exits, completions)
    values ('yt:OK' || l || 'A200001', l, 'A2', 'clip', 100, 100, 80);
    insert into public.item_stats_hourly (item_id, language, level_band, hour, kind, impressions, completions, shares, saves)
    values ('yt:OK' || l || 'A200001', l, 'A2', date_trunc('hour', now()) - interval '1 hour', 'clip', 40, 30, 4, 3);
  end loop;
end $$;

create or replace function pg_temp.params(p_language text, p_extra jsonb default '{}'::jsonb) returns jsonb language sql as $$
  select jsonb_build_object(
    'language', p_language, 'kinds', jsonb_build_array('short', 'clip'), 'band', 'A2', 'bandLo', 1, 'bandHi', 3,
    'userId', '11111111-1111-4111-8111-111111111111', 'exclude', '[]'::jsonb,
    'blockedTopics', jsonb_build_array(31, 3101, 3102), 'blockedCreators', jsonb_build_array('UCblocked00000000000000b'),
    'followChannels', jsonb_build_array('UCfollowed0000000000000c'), 'followTopics', '[]'::jsonb,
    'interest', jsonb_build_array(jsonb_build_object('id', 12, 'a', 0.8), jsonb_build_object('id', 1203, 'a', 0.8)),
    'adjacent', jsonb_build_array(20), 'explore', jsonb_build_array(20), 'search', jsonb_build_array(1203),
    'learningLemmaIds', jsonb_build_array(512), 'starter', false, 'allowedVarieties', jsonb_build_array('standard-european'),
    'limits', jsonb_build_object('follows', 10, 'interest', 50, 'adjacent', 10, 'trending', 10, 'fresh', 10, 'explore', 10,
                                 'search', 10, 'vocab', 10, 'starter', 10),
    'seenDays', 30, 'metadataDays', 30, 'freshHours', 72, 'trendingHours', 48, 'trialImpressions', 50, 'halfLifeHours', 168,
    'undatedFreshness', 0.25, 'k', 20, 'priorComplete', jsonb_build_object('short', 0.45, 'clip', 0.35), 'seed', 42) || p_extra;
$$;

do $$
declare l text; ids text[];
begin
  foreach l in array array['fr', 'xx'] loop
    ids := array(select id from public.feed_v2_eligible(pg_temp.params(l)) order by id);
    perform pg_temp.expect(l || ' eligible: in window and allowed', ids,
      array['FO' || l || 'A200001', 'MU' || l || 'A200001', 'NB' || l || '0000001', 'OK' || l || 'A200001',
            'SB' || l || 'A200001', 'SO' || l || 'A200001', 'VO' || l || 'A200001']);
    perform pg_temp.expect(l || ' eligible: an anonymous request still sees seen items',
      (select count(*) from public.feed_v2_eligible(pg_temp.params(l, '{"userId": null}'::jsonb)) where id ~ ('^S[NOC]' || l))::int, 3);
    perform pg_temp.expect(l || ' eligible: exclude ids drop out',
      (select count(*) from public.feed_v2_eligible(pg_temp.params(l, jsonb_build_object('exclude', jsonb_build_array('OK' || l || 'A200001'))))
        where id = 'OK' || l || 'A200001')::int, 0);
    perform pg_temp.expect(l || ' eligible: stretch widens the window',
      (select count(*) from public.feed_v2_eligible(pg_temp.params(l, '{"bandHi": 6}'::jsonb)) where id = 'HI' || l || 'C200001')::int, 1);
    perform pg_temp.expect(l || ' eligible: only the language asked for',
      (select count(*) from public.feed_v2_eligible(pg_temp.params(l)) where language <> l)::int, 0);

    perform pg_temp.expect(l || ' follows: the followed channel', array(select id from public.feed_candidates_v2(pg_temp.params(l)) where source = 'follows'),
      array['FO' || l || 'A200001']);
    perform pg_temp.expect(l || ' vocab: the lemma overlap', array(select id from public.feed_candidates_v2(pg_temp.params(l)) where source = 'vocab'),
      array['VO' || l || 'A200001']);
    perform pg_temp.expect(l || ' trending: the item with hourly stats', array(select id from public.feed_candidates_v2(pg_temp.params(l)) where source = 'trending'),
      array['OK' || l || 'A200001']);
    perform pg_temp.expect(l || ' search: tagged with the searched node', array(select id from public.feed_candidates_v2(pg_temp.params(l)) where source = 'search'),
      array['MU' || l || 'A200001']);
    perform pg_temp.expect(l || ' adjacent: tagged with an adjacent node', array(select id from public.feed_candidates_v2(pg_temp.params(l)) where source = 'adjacent'),
      array['MU' || l || 'A200001']);
    perform pg_temp.expect(l || ' starter: off unless asked', (select count(*) from public.feed_candidates_v2(pg_temp.params(l)) where source = 'starter')::int, 0);
    perform pg_temp.expect(l || ' starter: the band''s starter set', array(select id from public.feed_candidates_v2(pg_temp.params(l, '{"starter": true}'::jsonb)) where source = 'starter'),
      array['SB' || l || 'A200001']);
    perform pg_temp.expect(l || ' fresh: approved channels only', (select count(*) from public.feed_candidates_v2(pg_temp.params(l)) where source = 'fresh' and channel_id <> 'UCapproved0000000000000a')::int, 0);
    perform pg_temp.expect(l || ' interest: sports items, highest completion first',
      (select id from public.feed_candidates_v2(pg_temp.params(l)) where source = 'interest' order by source_score desc limit 1), 'OK' || l || 'A200001');
    perform pg_temp.expect(l || ' interest: a limit of 0 returns nothing',
      (select count(*) from public.feed_candidates_v2(pg_temp.params(l, '{"limits": {"interest": 0}}'::jsonb)) where source = 'interest')::int, 0);
    perform pg_temp.expect(l || ' rows carry topics and band counts',
      (select (topics @> '[{"id": 12}]'::jsonb) and (item_counts ->> 'impressions')::int = 100
       from public.feed_candidates_v2(pg_temp.params(l)) where id = 'OK' || l || 'A200001' and source = 'interest'), true);
    perform pg_temp.expect(l || ' no blocked, seen or ineligible row from any source',
      (select count(*) from public.feed_candidates_v2(pg_temp.params(l)) where id ~ '^(BC|BT|SN|SC|ST|AR|NA|CA|HI)')::int, 0);
  end loop;
end $$;

-- News: stories from search, level versions, demand, outlets.
insert into public.originals (id, kind, language, headline, body, provenance, outlet_id, canonical_url, published_at, expires_at, countries, topic_ids)
values
  ('00000000-0000-4000-8000-000000000001', 'news', 'en', 'Story one', 'facts', '{"origin":"web_search","outletName":"Outlet One","url":"https://one.example.com/a"}',
   'one.example.com', 'https://one.example.com/a', now() - interval '2 hours', now() + interval '6 days', '{US}', '{1203}'),
  ('00000000-0000-4000-8000-000000000002', 'news', 'en', 'Story two', 'facts', '{"origin":"web_search","outletName":"Outlet Two","url":"https://two.example.com/b"}',
   'two.example.com', 'https://two.example.com/b', now() - interval '1 hours', now() + interval '6 days', '{}', '{3601}'),
  ('00000000-0000-4000-8000-000000000003', 'news', 'en', 'Story three', 'facts', '{"origin":"web_search","outletName":"Outlet Two","url":"https://two.example.com/c"}',
   'two.example.com', 'https://two.example.com/c', now() - interval '3 hours', now() - interval '1 hour', '{}', '{3601}');

do $$
declare l text; n int;
begin
  foreach l in array array['fr', 'xx'] loop
    n := public.queue_level_versions(l, 'A2', array['00000000-0000-4000-8000-000000000001', '00000000-0000-4000-8000-000000000002']::uuid[]);
    perform pg_temp.expect(l || ' queue: two versions queued', n, 2);
    n := public.queue_level_versions(l, 'A2', array['00000000-0000-4000-8000-000000000001']::uuid[]);
    perform pg_temp.expect(l || ' queue: a second request counts, no duplicate',
      (select requested from public.original_level_versions where original_id = '00000000-0000-4000-8000-000000000001' and language = l), 2);
    perform pg_temp.expect(l || ' queue: most requested first',
      (select original_id::text from public.level_version_queue(10, 3) where language = l limit 1), '00000000-0000-4000-8000-000000000001');
    update public.original_level_versions set status = 'ready', headline = 'V', paragraphs = '["p1","p2"]'
      where original_id = '00000000-0000-4000-8000-000000000001' and language = l;
    perform pg_temp.expect(l || ' news: country bucket, with its version',
      (select version_headline from public.news_candidates_v2(jsonb_build_object('language', l, 'level', 'A2', 'countryCode', 'US',
         'outlets', '[]'::jsonb, 'interestTopics', '[]'::jsonb, 'limits', '{"country": 5}'::jsonb)) where bucket = 'country'), 'V');
    perform pg_temp.expect(l || ' news: intl bucket, learner outlet first, expired story out',
      array(select original_id from public.news_candidates_v2(jsonb_build_object('language', l, 'level', 'A2', 'countryCode', null,
         'outlets', '["two.example.com"]'::jsonb, 'interestTopics', '[]'::jsonb, 'limits', '{"intl": 5}'::jsonb)) where bucket = 'intl'),
      array['00000000-0000-4000-8000-000000000002']);
    perform pg_temp.expect(l || ' news: interests bucket by tree node',
      (select count(*) from public.news_candidates_v2(jsonb_build_object('language', l, 'level', 'A2', 'interestTopics', '[1203]'::jsonb,
         'limits', '{"interests": 5}'::jsonb)) where bucket = 'interests')::int, 1);
    perform pg_temp.expect(l || ' news: a blocked outlet drops out',
      (select count(*) from public.news_candidates_v2(jsonb_build_object('language', l, 'level', 'A2', 'blockedOutlets', '["two.example.com"]'::jsonb,
         'limits', '{"intl": 5}'::jsonb)))::int, 0);
  end loop;
end $$;
select pg_temp.expect('queue: the version of an expired story is never drained',
  (select count(*) from public.level_version_queue(10, 3) where original_id = '00000000-0000-4000-8000-000000000003')::int, 0);
delete from public.originals where id = '00000000-0000-4000-8000-000000000002';
select pg_temp.expect('versions: cascade', (select count(*) from public.original_level_versions where original_id = '00000000-0000-4000-8000-000000000002')::int, 0);

select public.record_news_demand('fr', 'US', array['cnn.com', 'BAD DOMAIN'], array[12, 20]);
select public.record_news_demand('fr', 'US', array['cnn.com'], array[12]);
select pg_temp.expect('demand: counted per day, bad refs dropped', (select hits from public.news_demand where kind = 'outlet' and ref = 'cnn.com'), 2);
select pg_temp.expect('demand: no malformed ref', (select count(*) from public.news_demand where ref = 'BAD DOMAIN')::int, 0);
select pg_temp.expect('demand: top countries', (select ref from public.news_demand_top(3, 'country', 5) limit 1), 'US');
select public.record_news_source('cnn.com', 'CNN');
select public.record_news_source('cnn.com', 'CNN');
select pg_temp.expect('sources: one row per domain, counted', (select stories from public.news_sources where id = 'cnn.com'), 2);

select pg_temp.expect('entitlement: guest without a user', public.entitlement_tier(null), 'guest');
select pg_temp.expect('entitlement: free by default', public.entitlement_tier('11111111-1111-4111-8111-111111111111'), 'free');
insert into public.user_entitlements (user_id, tier, expires_at) values ('11111111-1111-4111-8111-111111111111', 'paid', now() + interval '1 day');
select pg_temp.expect('entitlement: paid while it lasts', public.entitlement_tier('11111111-1111-4111-8111-111111111111'), 'paid');
update public.user_entitlements set expires_at = now() - interval '1 minute';
select pg_temp.expect('entitlement: expired reads as free', public.entitlement_tier('11111111-1111-4111-8111-111111111111'), 'free');

do $$ begin
  insert into public.rewrite_usage (subject, day, rewrites) values ('i:11111111-1111-4111-8111-111111111111', current_date, 1);
  raise exception 'FAIL rewrite_usage accepted an install subject';
exception when check_violation then raise notice 'ok   rewrite_usage: no anonymous subjects';
end $$;

insert into public.judge_verdicts (task, target_language, level, supported, issues) values
  ('level_version', 'fr', 'A2', true, '[]'), ('level_version', 'fr', 'A2', false, '["x"]');
select pg_temp.expect('judge: pass rate view', (select pass_rate from public.judge_pass_rate where task = 'level_version')::numeric(3, 2), 0.50::numeric(3, 2));

-- Grants: nothing here is reachable by a client role, except own rows of the profile and entitlements.
select pg_temp.expect('grants: anon cannot run the candidates', has_function_privilege('anon', 'public.feed_candidates_v2(jsonb)', 'execute'), false);
select pg_temp.expect('grants: authenticated cannot run the candidates', has_function_privilege('authenticated', 'public.feed_candidates_v2(jsonb)', 'execute'), false);
select pg_temp.expect('grants: authenticated cannot read level versions', has_table_privilege('authenticated', 'public.original_level_versions', 'select'), false);
select pg_temp.expect('grants: authenticated cannot read verdicts', has_table_privilege('authenticated', 'public.judge_verdicts', 'select'), false);
select pg_temp.expect('grants: anon cannot read demand', has_table_privilege('anon', 'public.news_demand', 'select'), false);
select pg_temp.expect('grants: authenticated may upsert its profile', has_function_privilege('authenticated', 'public.upsert_user_feed_profile(text, jsonb, integer)', 'execute'), true);
select pg_temp.expect('grants: anon may not', has_function_privilege('anon', 'public.upsert_user_feed_profile(text, jsonb, integer)', 'execute'), false);
select pg_temp.expect('grants: authenticated cannot write entitlements', has_table_privilege('authenticated', 'public.user_entitlements', 'insert'), false);

-- The profile RPC writes the caller's own row only.
set role authenticated;
select set_config('request.jwt.claim.sub', '11111111-1111-4111-8111-111111111111', false);
select public.upsert_user_feed_profile('fr', '{"topics": {}}'::jsonb, 1);
reset role;
select set_config('request.jwt.claim.sub', '', false);
select pg_temp.expect('profile: written for the caller', (select count(*) from public.user_feed_profile where user_id = '11111111-1111-4111-8111-111111111111')::int, 1);

-- Latency (acceptance: p95 ≤ 300 ms on 5,000 rows). 5,000 synthetic ready videos in fr, tagged and with stats.
insert into public.videos (id, title, language, audio_match, duration_seconds, is_short, kind, topic, source, pool_status, band_rank,
                           estimated_band, channel_id, channel_title, published_at, transcript_status, lemma_ids, lemma_counts, lemma_bands, lexicon_version)
select 'L' || lpad(i::text, 10, '0'), 'T', 'fr', 'target', 60 + i % 500, i % 3 = 0, case when i % 3 = 0 then 'short' else 'clip' end,
       (array['sports','music','travel','gaming','comedy','science'])[1 + i % 6], 'channel', 'ready', 1 + i % 6,
       (array['A1','A2','B1','B2','C1','C2'])[1 + i % 6], 'UCapproved0000000000000a', 'Ch', now() - (i % 400) * interval '1 hour', 'native',
       array[1 + i % 900, 1000 + i % 700, 512], array[1, 1, 1]::smallint[], array[1, 2, 2]::smallint[], 1
from generate_series(1, 5000) i;
insert into public.item_topics (item_id, topic_id, weight, source, language)
select 'L' || lpad(i::text, 10, '0'), (array[1201, 1203, 2001, 5101, 1301, 3001])[1 + i % 6], 0.5, 'llm', 'fr'
from generate_series(1, 5000) i on conflict do nothing;
insert into public.item_stats (item_id, language, level_band, kind, impressions, exits, completions)
select 'yt:L' || lpad(i::text, 10, '0'), 'fr', 'A2', 'clip', i % 300, i % 300, (i % 300) / 2 from generate_series(1, 5000) i;
insert into public.item_stats_hourly (item_id, language, level_band, hour, kind, impressions, completions, shares, saves)
select 'yt:L' || lpad(i::text, 10, '0'), 'fr', 'A2', date_trunc('hour', now()) - (i % 40) * interval '1 hour', 'clip', 10, 5, 1, 1
from generate_series(1, 5000, 3) i;
analyze;

create temp table timings (ms double precision);
do $$
declare t0 timestamptz; i int; n int;
begin
  for i in 1..20 loop
    t0 := clock_timestamp();
    select count(*) into n from public.feed_candidates_v2(pg_temp.params('fr', jsonb_build_object('seed', i,
      'interest', '[{"id": 12, "a": 0.8}, {"id": 1201, "a": 0.8}, {"id": 1203, "a": 0.8}, {"id": 20, "a": 0.4}, {"id": 2001, "a": 0.4}]'::jsonb,
      'limits', '{"follows": 135, "interest": 450, "adjacent": 30, "trending": 30, "fresh": 30, "explore": 30, "search": 15, "vocab": 15}'::jsonb)));
    insert into timings values (extract(epoch from clock_timestamp() - t0) * 1000);
  end loop;
  raise notice 'feed_candidates_v2 on 5,000 rows: % rows, p50 % ms, p95 % ms', n,
    (select round(percentile_cont(0.5) within group (order by ms)::numeric, 1) from timings),
    (select round(percentile_cont(0.95) within group (order by ms)::numeric, 1) from timings);
end $$;
select pg_temp.expect('latency: p95 within 300 ms on 5,000 rows',
  (select percentile_cont(0.95) within group (order by ms) from timings) <= 300, true);
