-- FE-3: assertions on migration 0008 (run by run_measurement_check.sh after the migrations).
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

-- The synthetic second language (FE-21: every keyed table runs for fr and xx).
insert into public.languages (code, display_name_en, enabled, tokenizer_id)
values ('xx', 'Synthetic', true, 'neutral') on conflict do nothing;
insert into auth.users (id) values ('11111111-1111-4111-8111-111111111111');

insert into public.videos (id, channel_id, title, audio_match, duration_seconds, is_short, kind, topic, source,
                           pool_status, estimated_band, fetched_at)
values ('AAAAAAAAA01', 'UCaaaaaaaaaaaaaaaaaaaaaa', 't1', 'target', 600, false, 'clip', 'sports', 'channel', 'ready', 'A2', now() - interval '3 days'),
       ('AAAAAAAAA02', 'UCaaaaaaaaaaaaaaaaaaaaaa', 't2', 'target', 600, false, 'clip', 'sports', 'channel', 'ready', 'A2', now() - interval '3 days'),
       ('AAAAAAAAA03', 'UCbbbbbbbbbbbbbbbbbbbbbb', 't3', 'target', 50, true, 'short', 'music', 'chart', 'ready', 'A1', now() - interval '3 days');

-- Events, received 10 minutes ago (settled). Session s1 (fr, A2): two clips, actions, taps,
-- learning cards, a request in the personalised arm. Session x1 (xx): one Short.
create temp table seed (n int, name text, session text, lang text, props jsonb, ts timestamptz);
insert into seed values
  (1,  'feed_request',     'session-fr-0001', 'fr', '{"countsBySource":{"follows":1,"interest":1},"rankerConfigVersion":1,"latencyMs":300,"fallback":"pool","arms":{"holdout":false},"learnerBand":"A2"}', timestamptz '2026-12-07 10:00:00+00' - interval '20 minutes'),
  (2,  'feed_card_view',   'session-fr-0001', 'fr', '{"kind":"clip","itemId":"yt:AAAAAAAAA01","position":1,"source":"follows","propensity":0.3,"coverageClass":"comfort","explore":false,"topicL1":"sports","topicL2":1203,"slotType":"content","learnerBand":"A2"}', timestamptz '2026-12-07 10:00:00+00' - interval '19 minutes'),
  (3,  'word_tap',         'session-fr-0001', 'fr', '{"itemId":"yt:AAAAAAAAA01","band":3,"knownBefore":false,"tMs":1000,"learnerBand":"A2"}', timestamptz '2026-12-07 10:00:00+00' - interval '19 minutes'),
  (4,  'word_tap',         'session-fr-0001', 'fr', '{"itemId":"yt:AAAAAAAAA01","band":4,"knownBefore":false,"tMs":2000,"learnerBand":"A2"}', timestamptz '2026-12-07 10:00:00+00' - interval '19 minutes'),
  (5,  'feed_card_exit',   'session-fr-0001', 'fr', '{"itemId":"yt:AAAAAAAAA01","dwellMs":42000,"watchedMs":60000,"completion":0.95,"fastSkip":false,"learnerBand":"A2"}', timestamptz '2026-12-07 10:00:00+00' - interval '18 minutes'),
  (6,  'feed_card_action', 'session-fr-0001', 'fr', '{"action":"like","itemId":"yt:AAAAAAAAA01","learnerBand":"A2"}', timestamptz '2026-12-07 10:00:00+00' - interval '18 minutes'),
  (7,  'feed_card_action', 'session-fr-0001', 'fr', '{"action":"share","itemId":"yt:AAAAAAAAA01","learnerBand":"A2"}', timestamptz '2026-12-07 10:00:00+00' - interval '18 minutes'),
  (8,  'feed_card_view',   'session-fr-0001', 'fr', '{"kind":"clip","itemId":"yt:AAAAAAAAA02","position":2,"source":"explore","propensity":0.1,"coverageClass":"stretch","explore":true,"topicL1":"sports","topicL2":1204,"slotType":"explore","learnerBand":"A2"}', timestamptz '2026-12-07 10:00:00+00' - interval '17 minutes'),
  (9,  'feed_card_exit',   'session-fr-0001', 'fr', '{"itemId":"yt:AAAAAAAAA02","dwellMs":900,"watchedMs":800,"completion":0.02,"fastSkip":true,"learnerBand":"A2"}', timestamptz '2026-12-07 10:00:00+00' - interval '17 minutes'),
  (10, 'feed_card_action', 'session-fr-0001', 'fr', '{"action":"not_interested","itemId":"yt:AAAAAAAAA02","reason":"too_hard","learnerBand":"A2"}', timestamptz '2026-12-07 10:00:00+00' - interval '17 minutes'),
  (11, 'feed_difficulty',  'session-fr-0001', 'fr', '{"answer":"too_hard","itemId":"yt:AAAAAAAAA02","learnerBand":"A2"}', timestamptz '2026-12-07 10:00:00+00' - interval '17 minutes'),
  (12, 'learning_card_view',   'session-fr-0001', 'fr', '{"kind":"microLesson","cardId":"micro:c1","learnerBand":"A2"}', timestamptz '2026-12-07 10:00:00+00' - interval '16 minutes'),
  (13, 'feed_card_view',   'session-fr-0001', 'fr', '{"kind":"microLesson","itemId":"micro:c1","position":3,"slotType":"learning","learnerBand":"A2"}', timestamptz '2026-12-07 10:00:00+00' - interval '16 minutes'),
  (14, 'learning_card_answer', 'session-fr-0001', 'fr', '{"kind":"microLesson","correct":true,"cardId":"micro:c1","evidenceKind":"recall","learnerBand":"A2"}', timestamptz '2026-12-07 10:00:00+00' - interval '16 minutes'),
  (15, 'learning_card_skip',   'session-fr-0001', 'fr', '{"kind":"quickCheck","cardId":"qc:g1","dwellMs":700,"learnerBand":"A2"}', timestamptz '2026-12-07 10:00:00+00' - interval '15 minutes'),
  (16, 'news_open',        'session-fr-0001', 'fr', '{"itemId":"news:s1:fr:A2","outlet":"outlet-1","bucket":"country","summaryLevel":"A2","readMs":30000,"openedOriginal":true}', timestamptz '2026-12-07 10:00:00+00' - interval '15 minutes'),
  (17, 'follow',           'session-fr-0001', 'fr', '{"kind":"channel","ref":"UCaaaaaaaaaaaaaaaaaaaaaa","surface":"card"}', timestamptz '2026-12-07 10:00:00+00' - interval '15 minutes'),
  (18, 'profile_ask_shown',    'session-fr-0001', 'fr', '{"askId":"moreLikeThis","trigger":"longWatch","dayIndex":1}', timestamptz '2026-12-07 10:00:00+00' - interval '15 minutes'),
  (19, 'profile_ask_answered', 'session-fr-0001', 'fr', '{"askId":"moreLikeThis","trigger":"longWatch","dayIndex":1,"answer":"follow"}', timestamptz '2026-12-07 10:00:00+00' - interval '15 minutes'),
  (20, 'pack_answer',      'session-fr-0001', 'fr', '{"packId":"pack-1","itemIndex":0,"correct":true,"band":"A2","learnerBand":"A2"}', timestamptz '2026-12-07 10:00:00+00' - interval '14 minutes'),
  (21, 'level_up',         'session-fr-0001', 'fr', '{"level":"A2","path":"feed"}', timestamptz '2026-12-07 10:00:00+00' - interval '14 minutes'),
  (22, 'feed_card_view',   'session-xx-0001', 'xx', '{"kind":"short","itemId":"yt:AAAAAAAAA03","position":1,"source":"starter","slotType":"content"}', timestamptz '2026-12-07 10:00:00+00' - interval '13 minutes'),
  (23, 'feed_card_exit',   'session-xx-0001', 'xx', '{"itemId":"yt:AAAAAAAAA03","dwellMs":50000,"watchedMs":50000,"completion":1.0}', timestamptz '2026-12-07 10:00:00+00' - interval '13 minutes'),
  -- Hostile or legacy rows the rollup and views must survive and ignore:
  (24, 'feed_card_exit',   'session-fr-0001', 'fr', '{"itemId":"yt:AAAAAAAAA02","dwellMs":"x","watchedMs":1,"completion":"abc","learnerBand":"Z9"}', timestamptz '2026-12-07 10:00:00+00' - interval '12 minutes'),
  (25, 'feed_card_view',   'session-zz-0001', 'zz', '{"kind":"clip","itemId":"yt:AAAAAAAAA01","position":1}', timestamptz '2026-12-07 10:00:00+00' - interval '12 minutes'),
  (26, 'feed_card_view',   'session-fr-0001', 'fr', '{"kind":"clip","itemId":"bad id with spaces","position":9}', timestamptz '2026-12-07 10:00:00+00' - interval '12 minutes');

insert into public.events (event_id, install_id, session_id, event_name, properties, client_ts, received_at, app_version, platform)
select ('e0000000-0000-4000-8000-' || lpad(n::text, 12, '0'))::uuid,
       case when lang = 'xx' then '99999999-8888-4777-8666-555555555555'::uuid else '11111111-2222-4333-8444-555555555555'::uuid end,
       session, name,
       case when lang is null then props else jsonb_build_object('targetLanguage', lang) || props end,
       ts, now() - interval '10 minutes', '1.0 (1)', 'ios'
from seed order by n;
-- A v1 event (no event id, no language): kept, never counted by the v2 rollup.
insert into public.events (install_id, session_id, event_name, properties, client_ts, received_at)
values ('11111111-2222-4333-8444-555555555555', 'session-fr-0001', 'feed_card_view',
        '{"kind":"clip","itemId":"yt:AAAAAAAAA01","position":1}', timestamptz '2026-12-07 09:48:00+00', now() - interval '10 minutes');

-- Idempotency: the same event id again is ignored (the events function's ON CONFLICT path).
insert into public.events (event_id, install_id, session_id, event_name, properties, client_ts, received_at)
values ('e0000000-0000-4000-8000-000000000002', '11111111-2222-4333-8444-555555555555', 'session-fr-0001',
        'feed_card_view', '{"targetLanguage":"fr","kind":"clip","itemId":"yt:AAAAAAAAA01","position":1}', now(), now() - interval '10 minutes')
on conflict (event_id) do nothing;
select pg_temp.expect('a repeated event id is stored once',
  (select count(*) from public.events where event_id = 'e0000000-0000-4000-8000-000000000002'), 1::bigint);

-- ---------------------------------------------------------------- rollup
select pg_temp.expect('rollup reads the settled v2 item events (fr and xx, a learning card impression included; v1, zz and bad ids skipped)',
  public.rollup_item_stats(), 13::bigint);
select pg_temp.expect('item 01 (fr, A2): impressions, exits, completions',
  (select (impressions, exits, completions)::text from public.item_stats where item_id = 'yt:AAAAAAAAA01' and language = 'fr' and level_band = 'A2'),
  '(1,1,1)');
select pg_temp.expect('item 01 (fr, A2): likes, shares, word taps, completion sum',
  (select (likes, shares, word_taps, completion_sum)::text from public.item_stats where item_id = 'yt:AAAAAAAAA01' and language = 'fr' and level_band = 'A2'),
  '(1,1,2,0.95)');
select pg_temp.expect('item 02 (fr, A2): fast skip and not interested',
  (select (impressions, exits, completions, fast_skips, not_interested)::text from public.item_stats where item_id = 'yt:AAAAAAAAA02' and level_band = 'A2'),
  '(1,1,0,1,1)');
select pg_temp.expect('a mistyped exit counts as an exit in the unknown band, never as a completion',
  (select (exits, completions, completion_sum)::text from public.item_stats where item_id = 'yt:AAAAAAAAA02' and level_band = 'unknown'),
  '(1,0,0)');
select pg_temp.expect('xx is its own row (keyed by language)',
  (select (impressions, completions, kind)::text from public.item_stats where item_id = 'yt:AAAAAAAAA03' and language = 'xx'),
  '(1,1,short)');
select pg_temp.expect('no row for the unknown language or the bad item id',
  (select count(*) from public.item_stats where language = 'zz' or item_id like 'bad%'), 0::bigint);
select pg_temp.expect('channel stats roll items up to their channel',
  (select (impressions, completions, fast_skips)::text from public.channel_stats where channel_id = 'UCaaaaaaaaaaaaaaaaaaaaaa' and level_band = 'A2'),
  '(2,1,1)');
select pg_temp.expect('a second rollup reads nothing new', public.rollup_item_stats(), 0::bigint);
select pg_temp.expect('and counts nothing twice',
  (select impressions from public.item_stats where item_id = 'yt:AAAAAAAAA01' and language = 'fr' and level_band = 'A2'), 1::bigint);

-- An unsettled event waits for the next run; a settled one an hour later lands in a new hourly bucket.
insert into public.events (event_id, install_id, session_id, event_name, properties, client_ts, received_at)
values ('e0000000-0000-4000-8000-000000000101', '11111111-2222-4333-8444-555555555555', 'session-fr-0002', 'feed_card_view',
        '{"targetLanguage":"fr","kind":"clip","itemId":"yt:AAAAAAAAA01","position":1,"learnerBand":"A2"}', timestamptz '2026-12-07 13:30:00+00', now());
select pg_temp.expect('an unsettled event is left for the next run', public.rollup_item_stats(), 0::bigint);
select pg_temp.expect('it is read once settled', public.rollup_item_stats(p_settle_minutes => 0), 1::bigint);
select pg_temp.expect('two hourly buckets for item 01',
  (select count(*) from public.item_stats_hourly where item_id = 'yt:AAAAAAAAA01' and language = 'fr' and level_band = 'A2'), 2::bigint);
select pg_temp.expect('cumulative impressions add up',
  (select impressions from public.item_stats where item_id = 'yt:AAAAAAAAA01' and language = 'fr' and level_band = 'A2'), 2::bigint);

-- ---------------------------------------------------------------- user_seen
select pg_temp.expect('record_user_seen applies known languages and well-formed ids only',
  public.record_user_seen('11111111-1111-4111-8111-111111111111', '[
    {"language":"fr","item_id":"yt:AAAAAAAAA01","views":1,"completed":false,"first_seen":"2026-12-07T10:00:00Z","last_seen":"2026-12-07T10:00:40Z"},
    {"language":"xx","item_id":"yt:AAAAAAAAA01","views":1,"completed":true,"first_seen":"2026-12-07T10:00:00Z","last_seen":"2026-12-07T10:00:40Z"},
    {"language":"zz","item_id":"yt:AAAAAAAAA01","views":1,"completed":true,"first_seen":"2026-12-07T10:00:00Z","last_seen":"2026-12-07T10:00:40Z"},
    {"language":"fr","item_id":"bad id","views":1,"completed":true,"first_seen":"2026-12-07T10:00:00Z","last_seen":"2026-12-07T10:00:40Z"}
  ]'::jsonb), 2);
select public.record_user_seen('11111111-1111-4111-8111-111111111111',
  '[{"language":"fr","item_id":"yt:AAAAAAAAA01","views":2,"completed":true,"first_seen":"2026-12-06T09:00:00Z","last_seen":"2026-12-08T09:00:00Z"}]');
select public.record_user_seen('11111111-1111-4111-8111-111111111111',
  '[{"language":"fr","item_id":"yt:AAAAAAAAA01","views":1,"completed":false,"first_seen":"2026-12-07T09:00:00Z","last_seen":"2026-12-07T09:00:00Z"}]');
select pg_temp.expect('times add, the window widens, completed latches',
  (select (times, completed, first_seen = '2026-12-06T09:00:00Z', last_seen = '2026-12-08T09:00:00Z')::text
   from public.user_seen where language = 'fr' and item_id = 'yt:AAAAAAAAA01'), '(4,t,t,t)');
select pg_temp.expect('a non-array payload is a no-op', public.record_user_seen('11111111-1111-4111-8111-111111111111', '{}'), 0);

-- ---------------------------------------------------------------- views
do $$
declare
  v text;
  n bigint;
begin
  foreach v in array array['measurement_feed_impressions', 'measurement_media_share', 'measurement_feed_quality',
    'measurement_source_performance', 'measurement_exploration', 'measurement_comprehensible_minutes',
    'measurement_difficulty', 'measurement_learning_engagement', 'measurement_evidence_progress',
    'measurement_core_words', 'measurement_diversity', 'measurement_personalisation_lift', 'measurement_news',
    'measurement_follows', 'measurement_profiling', 'measurement_pool_health',
    -- 0004's four views keep working over v2 events.
    'measurement_first_session_completion', 'measurement_retention', 'measurement_cards_per_session',
    'measurement_learning_card_engagement'] loop
    execute format('select count(*) from public.%I', v) into n;
    if n = 0 and v not in ('measurement_first_session_completion') then
      raise exception 'FAIL view % returned no rows', v;
    end if;
    raise notice 'ok   view % (% rows)', v, n;
  end loop;
end $$;

select pg_temp.expect('feed quality: fr A2 clips, 1 of 2 completed (the fr session, v1 and zz excluded)',
  (select (impressions, completion_rate, fast_skip_rate, shares_per_100)::text from (
     select sum(impressions) as impressions,
            round(sum(completion_rate * impressions) / sum(impressions), 3) as completion_rate,
            round(sum(fast_skip_rate * impressions) / sum(impressions), 3) as fast_skip_rate,
            round(sum(shares_per_100 * impressions) / sum(impressions), 2) as shares_per_100
     from public.measurement_feed_quality
     where language = 'fr' and level_band = 'A2' and kind = 'clip' and source in ('follows', 'explore')) q),
  '(2,0.500,0.500,50.00)');
select pg_temp.expect('media share: 2 content cards of 3 in the fr session',
  (select media_share from public.measurement_media_share where language = 'fr' and level_band = 'A2'
     and day = date '2026-12-07' and app_version = '1.0 (1)'), 0.667);
select pg_temp.expect('exploration: the explore slot was a miss',
  (select hit_rate from public.measurement_exploration where language = 'fr' and explore), 0.000);
select pg_temp.expect('difficulty: the stretch card was too hard',
  (select too_hard_rate from public.measurement_difficulty where language = 'fr' and coverage_class = 'stretch'), 1.000);
select pg_temp.expect('learning engagement: one micro lesson view, one answer',
  (select (views, answers, correct)::text from public.measurement_learning_engagement where language = 'fr' and card_kind = 'microLesson'),
  '(1,1,1)');
select pg_temp.expect('the source performance IPW estimate on follows is its completion rate',
  (select ipw_completion_rate from public.measurement_source_performance where language = 'fr' and source = 'follows'), 1.000);
select pg_temp.expect('personalisation lift: the fr install is personalised',
  (select (installs, holdout)::text from public.measurement_personalisation_lift where language = 'fr'), '(1,f)');

-- ---------------------------------------------------------------- grants
do $$
begin
  set local role authenticated;
  begin
    perform 1 from public.item_stats;
    raise exception 'FAIL clients can read item_stats';
  exception when insufficient_privilege then raise notice 'ok   clients cannot read item_stats';
  end;
  begin
    perform 1 from public.measurement_feed_quality;
    raise exception 'FAIL clients can read the dashboard';
  exception when insufficient_privilege then raise notice 'ok   clients cannot read the dashboard';
  end;
  begin
    perform public.rollup_item_stats();
    raise exception 'FAIL clients can run the rollup';
  exception when insufficient_privilege then raise notice 'ok   clients cannot run the rollup';
  end;
  perform set_config('request.jwt.claim.sub', '11111111-1111-4111-8111-111111111111', true);
  if (select count(*) from public.user_seen) <> 2 then raise exception 'FAIL a learner reads their own seen rows'; end if;
  perform set_config('request.jwt.claim.sub', '22222222-2222-4222-8222-222222222222', true);
  if (select count(*) from public.user_seen) <> 0 then raise exception 'FAIL a learner reads someone else''s seen rows'; end if;
  raise notice 'ok   user_seen is own-row only';
  reset role;
end $$;

-- ---------------------------------------------------------------- retention
insert into public.events (event_id, install_id, session_id, event_name, properties, client_ts, received_at)
values ('e0000000-0000-4000-8000-000000000201', '11111111-2222-4333-8444-555555555555', 'session-fr-0000', 'app_open',
        '{"targetLanguage":"fr"}', now() - interval '200 days', now() - interval '200 days');
select pg_temp.expect('an old event is kept until the rollup has read it', public.purge_events(), 0::bigint);
select public.rollup_item_stats();
select pg_temp.expect('then purged', public.purge_events(), 1::bigint);
insert into public.item_stats_hourly (item_id, language, level_band, hour, impressions)
values ('yt:AAAAAAAAA03', 'fr', 'A1', now() - interval '30 days', 1);
insert into public.user_seen (user_id, language, item_id, first_seen, last_seen, times, completed)
values ('11111111-1111-4111-8111-111111111111', 'fr', 'yt:AAAAAAAAA02', now() - interval '40 days', now() - interval '40 days', 1, false);
select pg_temp.expect('stale hourly rows and stale uncompleted seen rows go',
  public.purge_feed_measurement(), '{"user_seen": 1, "item_stats_hourly": 1}'::jsonb);
select pg_temp.expect('completed seen rows stay',
  (select count(*) from public.user_seen where completed), 2::bigint);
