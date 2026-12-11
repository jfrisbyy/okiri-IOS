-- Engine v3 item 1: assertions on migration 0071 (run by run_feed_log_check.sh).
-- Synthetic data only: placeholder ids, no target-language text. The psql variable `with_prior` is 1 when
-- migration 0072 is applied as well.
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
insert into auth.users (id) values
  ('aaaaaaaa-0000-4000-8000-00000000000a'), ('bbbbbbbb-0000-4000-8000-00000000000b')
on conflict do nothing;

-- ---------------------------------------------------------------------------
-- 1. The serve log.
insert into public.feed_serve_log (request_id, served_at, user_id, language, level, first_open_stage, hints, source_counts, items, config_version, policy, arm) values
  ('10000000-0000-4000-8000-000000000001', now(), 'aaaaaaaa-0000-4000-8000-00000000000a', 'xx', 'A2', null,
   '{"counts":{"topics":2},"topics":[{"id":1203,"a":0.8}]}', '{"planned":{"interest":2},"filled":{"interest":2}}',
   '[{"id":"yt:LOGxx000001","source":"interest","score":0.5,"propensity":1}]', 1, '{"contract":2}', 'holdout=false'),
  ('10000000-0000-4000-8000-000000000002', now() - interval '200 days', null, 'xx', 'A1', 0,
   '{"counts":{}}', '{"planned":{},"filled":{}}', '[]', 1, '{}', null),
  ('10000000-0000-4000-8000-000000000003', now(), 'bbbbbbbb-0000-4000-8000-00000000000b', 'xx', 'B1', null,
   '{"counts":{}}', '{"planned":{},"filled":{}}', '[]', 1, '{}', null);
insert into public.feed_serve_log (request_id, language, level, hints, source_counts, items, config_version)
values ('10000000-0000-4000-8000-000000000001', 'xx', 'B2', '{}', '{}', '[]', 1)
on conflict (request_id) do nothing;
select pg_temp.expect('serve log: a request id is stored once (the first row stays)',
  (select level from public.feed_serve_log where request_id = '10000000-0000-4000-8000-000000000001'), 'A2');
select pg_temp.expect('serve log: rows older than 180 days are purged', public.purge_feed_serve_log(), 1::bigint);
select pg_temp.expect('serve log: the recent rows stay', (select count(*)::int from public.feed_serve_log), 2);
do $$
begin
  begin
    insert into public.feed_serve_log (request_id, language, level, hints, source_counts, items, config_version)
    values ('10000000-0000-4000-8000-000000000009', 'xx', 'Z9', '{}', '{}', '[]', 1);
    raise exception 'FAIL serve log: a bad level was stored';
  exception when check_violation then raise notice 'ok   serve log: a bad level is refused';
  end;
end $$;

-- ---------------------------------------------------------------------------
-- 2. Feature snapshots.
insert into public.videos (id, title, language, audio_match, duration_seconds, is_short, kind, topic, source, pool_status,
                           band_rank, estimated_band, channel_id, channel_title, transcript_status, clip_start, clip_end, lemma_ids, lemma_counts, lemma_bands, lexicon_version, form_map)
values
  ('LOGxx000001', 'T', 'xx', 'target', 300, false, 'clip', 'sports', 'channel', 'ready', 2, 'A2', 'UClog000000000000000000a', 'Ch', 'native',
   10, 52, array[1, 2, 3, 4], array[6, 2, 1, 1]::smallint[], array[1, 1, 2, 8]::smallint[], 1, '{}'::jsonb),
  ('LOGxx000002', 'T', 'xx', 'target', 12, true, 'short', 'music', 'channel', 'ready', null, null, 'UClog000000000000000000a', 'Ch', 'none',
   null, null, null, null, null, null, null),
  ('LOGxx000003', 'T', 'xx', 'target', 400, false, 'clip', 'sports', 'channel', 'candidate', 2, 'A2', 'UClog000000000000000000a', 'Ch', 'pending',
   null, null, null, null, null, null, null);
insert into public.item_topics (item_id, topic_id, weight, source, language) values ('LOGxx000001', 1203, 0.7, 'llm', 'xx') on conflict do nothing;
\if :with_prior
  insert into public.item_prior (item_id, language, kind, prior_complete, terms, version) values ('yt:LOGxx000001', 'xx', 'clip', 0.42, '{}', 1);
  select pg_temp.expect('snapshot: with requirePrior only the video whose prior exists is taken',
    public.snapshot_item_features('{"language":"xx","version":1,"limit":50,"requirePrior":true}'::jsonb), 1);
  select pg_temp.expect('snapshot: the prior is copied', (select quality_prior from public.item_feature_snapshot where item_id = 'yt:LOGxx000001' and feature_version = 1), 0.42::real);
  select pg_temp.expect('snapshot: without requirePrior the other ready video follows',
    public.snapshot_item_features('{"language":"xx","version":1,"limit":50}'::jsonb), 1);
\else
  select pg_temp.expect('snapshot: without item_prior (0072 not applied) both ready videos are taken, requirePrior or not',
    public.snapshot_item_features('{"language":"xx","version":1,"limit":50,"requirePrior":true}'::jsonb), 2);
  select pg_temp.expect('snapshot: no prior to copy', (select quality_prior from public.item_feature_snapshot where item_id = 'yt:LOGxx000001' and feature_version = 1), null::real);
\endif
select pg_temp.expect('snapshot: a candidate video is not snapshotted', (select count(*)::int from public.item_feature_snapshot where item_id = 'yt:LOGxx000003'), 0);
select pg_temp.expect('snapshot: band shares by token (8 of 10 in band 1, 1 in band 2, 1 in band 8)',
  (select band_shares from public.item_feature_snapshot where item_id = 'yt:LOGxx000001' and feature_version = 1), array[0.8, 0.1, 0, 0, 0, 0, 0, 0.1]::real[]);
select pg_temp.expect('snapshot: no lexical profile, no band shares', (select band_shares from public.item_feature_snapshot where item_id = 'yt:LOGxx000002' and feature_version = 1), null::real[]);
select pg_temp.expect('snapshot: a 42-second window is bucket 2', (select duration_bucket from public.item_feature_snapshot where item_id = 'yt:LOGxx000001' and feature_version = 1), 2::smallint);
select pg_temp.expect('snapshot: a 12-second Short is bucket 0', (select duration_bucket from public.item_feature_snapshot where item_id = 'yt:LOGxx000002' and feature_version = 1), 0::smallint);
select pg_temp.expect('snapshot: level and its estimate flag', (select level || ':' || level_is_estimate from public.item_feature_snapshot where item_id = 'yt:LOGxx000001' and feature_version = 1), 'A2:true');
-- (0009's trigger also tags a new video with its level-1 topic, source "legacy".)
select pg_temp.expect('snapshot: topics with their weight and tagging source, heaviest first',
  (select topics from public.item_feature_snapshot where item_id = 'yt:LOGxx000001' and feature_version = 1),
  '[{"node":12,"w":1,"source":"legacy"},{"node":1203,"w":0.7,"source":"llm"}]'::jsonb);
select pg_temp.expect('snapshot: a second run writes nothing', public.snapshot_item_features('{"language":"xx","version":1,"limit":50}'::jsonb), 0);
select pg_temp.expect('snapshot: a new feature version snapshots again', public.snapshot_item_features('{"language":"xx","version":2,"limit":50}'::jsonb), 2);
delete from public.videos where id = 'LOGxx000001';
select pg_temp.expect('snapshot: outlives its video', (select count(*)::int from public.item_feature_snapshot where item_id = 'yt:LOGxx000001'), 2);

-- ---------------------------------------------------------------------------
-- 3. Training rows. Day D is five days ago; the day after carries one late exit.
create or replace function pg_temp.ev(p_user uuid, p_install uuid, p_session text, p_name text, p_ts timestamptz, p_props jsonb,
  p_platform text default 'ios') returns void language sql as $$
  insert into public.events (user_id, install_id, session_id, event_name, client_ts, properties, platform, app_version)
  values (p_user, p_install, p_session, p_name, p_ts, p_props || '{"targetLanguage":"xx"}'::jsonb, p_platform, '1.0 (1)');
$$;
create or replace function pg_temp.decision(p_id text, p_item text, p_extra jsonb default '{}'::jsonb) returns jsonb language sql as $$
  select jsonb_build_object('decisionId', p_id, 'itemId', p_item, 'kind', 'clip', 'position', 1, 'slotType', 'content',
    'propensity', 0.9, 'candidates', 40, 'requestId', '10000000-0000-4000-8000-000000000001',
    'policy', '{"build":"1.0.1","rankerConfigVersion":1,"arm":"control"}'::jsonb,
    'item', '{"kind":"clip","level":"A2","windowSec":42,"source":"interest","hasLex":true}'::jsonb,
    'value', 1.4, 'terms', '{"engagement":0.6,"taste":0.3}'::jsonb, 'pred', '{"complete":0.5,"fastSkip":0.2}'::jsonb) || p_extra;
$$;
\set day '((now() at time zone ''UTC'')::date - 5)'
do $$
declare
  d  timestamptz := (((now() at time zone 'UTC')::date - 5)::timestamp at time zone 'UTC');
  ua uuid := 'aaaaaaaa-0000-4000-8000-00000000000a';
  ub uuid := 'bbbbbbbb-0000-4000-8000-00000000000b';
  ia uuid := 'a1a1a1a1-0000-4000-8000-0000000000a1';
  ib uuid := 'b1b1b1b1-0000-4000-8000-0000000000b1';
  ig uuid := 'c1c1c1c1-0000-4000-8000-0000000000c1';   -- a guest
  ik uuid := 'd1d1d1d1-0000-4000-8000-0000000000d1';   -- a Kids build (must never be read)
begin
  -- Learner A, two sessions; card 1 completed and liked, card 2 skipped fast, card 3 seen but never left.
  perform pg_temp.ev(ua, ia, 'session-a-0001', 'feed_decision', d + interval '10 hours', pg_temp.decision('d0000000-0000-4000-8000-0000000000a1', 'yt:LOGxx000001',
    '{"alternativesSampled":true,"altItemIds":["yt:LOGxx000002","yt:LOGxx000003"],"altValues":[1.2,1.1],"altPropensities":[0.07,0.03],"topicNodes":[1203],"topicWeights":[1],"bandShares":[0.8,0.1,0,0,0,0,0,0.1],"reason":"interest"}'));
  perform pg_temp.ev(ua, ia, 'session-a-0001', 'feed_card_exit', d + interval '10 hours 1 minute',
    '{"decisionId":"d0000000-0000-4000-8000-0000000000a1","itemId":"yt:LOGxx000001","dwellMs":43000,"watchedMs":42000,"completion":1,"fastSkip":false,"pauses":1,"deliberateReplay":true,"backgroundMs":0,"loops":0,"maxProgress":1}');
  perform pg_temp.ev(ua, ia, 'session-a-0001', 'feed_card_action', d + interval '10 hours 1 minute', '{"decisionId":"d0000000-0000-4000-8000-0000000000a1","itemId":"yt:LOGxx000001","action":"like"}');
  perform pg_temp.ev(ua, ia, 'session-a-0001', 'feed_card_action', d + interval '10 hours 1 minute', '{"decisionId":"d0000000-0000-4000-8000-0000000000a1","itemId":"yt:LOGxx000001","action":"save"}');
  perform pg_temp.ev(ua, ia, 'session-a-0001', 'feed_card_action', d + interval '10 hours 2 minutes', '{"decisionId":"d0000000-0000-4000-8000-0000000000a1","itemId":"yt:LOGxx000001","action":"unsave"}');
  perform pg_temp.ev(ua, ia, 'session-a-0001', 'word_tap', d + interval '10 hours 1 minute', '{"decisionId":"d0000000-0000-4000-8000-0000000000a1","itemId":"yt:LOGxx000001","band":2,"knownBefore":false,"tMs":900}');
  perform pg_temp.ev(ua, ia, 'session-a-0001', 'word_tap', d + interval '10 hours 1 minute', '{"decisionId":"d0000000-0000-4000-8000-0000000000a1","itemId":"yt:LOGxx000001","band":3,"knownBefore":false,"tMs":1900}');
  perform pg_temp.ev(ua, ia, 'session-a-0001', 'feed_difficulty', d + interval '10 hours 1 minute', '{"decisionId":"d0000000-0000-4000-8000-0000000000a1","itemId":"yt:LOGxx000001","answer":"fine"}');
  perform pg_temp.ev(ua, ia, 'session-a-0001', 'subtitle_toggle', d + interval '10 hours 1 minute', '{"decisionId":"d0000000-0000-4000-8000-0000000000a1","itemId":"yt:LOGxx000001","on":true}');
  perform pg_temp.ev(ua, ia, 'session-a-0001', 'feed_decision', d + interval '10 hours 3 minutes', pg_temp.decision('d0000000-0000-4000-8000-0000000000a2', 'yt:LOGxx000002'));
  perform pg_temp.ev(ua, ia, 'session-a-0001', 'feed_card_exit', d + interval '10 hours 3 minutes',
    '{"decisionId":"d0000000-0000-4000-8000-0000000000a2","itemId":"yt:LOGxx000002","dwellMs":900,"watchedMs":600,"completion":0.05,"fastSkip":true}');
  perform pg_temp.ev(ua, ia, 'session-a-0002', 'feed_decision', d + interval '23 hours 59 minutes', pg_temp.decision('d0000000-0000-4000-8000-0000000000a3', 'yt:LOGxx000003'));
  -- its exit arrives after midnight (the next UTC day)
  perform pg_temp.ev(ua, ia, 'session-a-0002', 'feed_card_exit', d + interval '24 hours 1 minute',
    '{"decisionId":"d0000000-0000-4000-8000-0000000000a3","itemId":"yt:LOGxx000003","dwellMs":120000,"watchedMs":100000,"completion":0.9}');
  -- the same decision sent twice (a retried batch stored through another path): counted once
  perform pg_temp.ev(ua, ia, 'session-a-0001', 'feed_decision', d + interval '10 hours 3 minutes', pg_temp.decision('d0000000-0000-4000-8000-0000000000a2', 'yt:LOGxx000002'));
  -- Learner B, one card.
  perform pg_temp.ev(ub, ib, 'session-b-0001', 'feed_decision', d + interval '12 hours', pg_temp.decision('d0000000-0000-4000-8000-0000000000b1', 'yt:LOGxx000001'));
  -- A guest, two cards; and the same guest the day after.
  perform pg_temp.ev(null, ig, 'session-g-0001', 'feed_decision', d + interval '9 hours', pg_temp.decision('d0000000-0000-4000-8000-0000000000c1', 'yt:LOGxx000001'));
  perform pg_temp.ev(null, ig, 'session-g-0001', 'feed_decision', d + interval '9 hours 1 minute', pg_temp.decision('d0000000-0000-4000-8000-0000000000c2', 'yt:LOGxx000002'));
  perform pg_temp.ev(null, ig, 'session-g-0002', 'feed_decision', d + interval '33 hours', pg_temp.decision('d0000000-0000-4000-8000-0000000000c3', 'yt:LOGxx000001'));
  -- A Kids build's event (the events function refuses these; here it reached the table another way).
  perform pg_temp.ev(null, ik, 'session-k-0001', 'feed_decision', d + interval '9 hours', pg_temp.decision('d0000000-0000-4000-8000-0000000000d1', 'yt:LOGxx000001'), 'ios-kids');
  -- Events the function never validated: free text in a map, a propensity outside (0, 1], a malformed id.
  perform pg_temp.ev(null, ig, 'session-g-0001', 'feed_decision', d + interval '9 hours 2 minutes', pg_temp.decision('d0000000-0000-4000-8000-0000000000c4', 'yt:LOGxx000003',
    '{"item":{"kind":"clip","title":"FREE TEXT THAT MUST NOT BE KEPT","level":"a long free sentence with spaces","windowSec":42},"learner":{"band":"A2","email":"x@y.z"},"reason":"not a token!","altItemIds":["has spaces"],"altValues":["x"],"topicNodes":["x"],"query":"search text"}'));
  perform pg_temp.ev(null, ig, 'session-g-0001', 'feed_decision', d + interval '9 hours 3 minutes', pg_temp.decision('d0000000-0000-4000-8000-0000000000c5', 'yt:LOGxx000003', '{"propensity":1.7}'));
  perform pg_temp.ev(null, ig, 'session-g-0001', 'feed_decision', d + interval '9 hours 4 minutes', pg_temp.decision('not-a-uuid', 'yt:LOGxx000003'));
end $$;

select pg_temp.expect('build: the lagged job builds the days that are due (D and D+1)', public.build_feed_training_days() > 0, true);
select pg_temp.expect('build: day D has 3 + 1 + 3 rows (A, B, the guest; the Kids event and the two malformed ones are skipped)',
  (select count(*)::int from public.feed_training_rows where day = :day), 7);
select pg_temp.expect('build: the day is marked built with its count', (select row_count from public.feed_training_state where day = :day), 7);
select pg_temp.expect('build: days inside the lag are not built',
  (select count(*)::int from public.feed_training_state where day > (now() at time zone 'UTC')::date - 3), 0);
select pg_temp.expect('build: a second nightly run has nothing to do', public.build_feed_training_days(), 0);

-- De-identification.
select pg_temp.expect('rows: no column can carry a learner, an install, a session, a request, an event or an exact time',
  array(select column_name::text from information_schema.columns where table_schema = 'public' and table_name = 'feed_training_rows' order by 1),
  array['background_ms','built_at','candidates','card_seq','completion','day','decision','deliberate_replay','difficulty','dwell_ms','exited',
        'fast_skip','hour_utc','id','item_id','key','kind','language','liked','loops','max_progress','not_interested','opened_full','pauses',
        'position','propensity','pseudonym','saved','session_seq','shared','slot_type','subtitle_toggles','watched_ms','word_taps']);
select pg_temp.expect('rows: nothing in a row repeats a user id, an install id, a session id, a request id or a decision id',
  (select count(*)::int from public.feed_training_rows r
    where r::text ~ 'aaaaaaaa-0000|bbbbbbbb-0000|a1a1a1a1|b1b1b1b1|c1c1c1c1|session-|10000000-0000-4000|d0000000-0000-4000'), 0);
select pg_temp.expect('rows: learner A is one pseudonym on the day, learner B another, the guest a third',
  (select count(distinct pseudonym)::int from public.feed_training_rows where day = :day), 3);
select pg_temp.expect('rows: a signed-in learner''s rows hang on a key; a guest''s on none',
  (select count(*) filter (where key is not null)::int || '/' || count(*) filter (where key is null)::int from public.feed_training_rows where day = :day), '4/3');
select pg_temp.expect('rows: the key is the learner''s pseudonym for the month',
  (select count(*)::int from public.feed_training_rows r join public.feed_training_keys k on k.pseudonym = r.key
    where k.user_id = 'aaaaaaaa-0000-4000-8000-00000000000a' and k.period = date_trunc('month', :day)::date and r.pseudonym = k.pseudonym), 3);
select pg_temp.expect('rows: the guest has a new pseudonym the next day',
  (select count(distinct pseudonym)::int from public.feed_training_rows where key is null), 2);
select pg_temp.expect('rows: sessions and cards are numbered within the pseudonym''s day',
  (select string_agg(session_seq || '.' || card_seq, ' ' order by card_seq) from public.feed_training_rows r
     join public.feed_training_keys k on k.pseudonym = r.key where k.user_id = 'aaaaaaaa-0000-4000-8000-00000000000a' and r.day = :day), '1.1 1.2 2.3');

-- The join with outcomes.
create temp table a1 as select r.* from public.feed_training_rows r where r.day = :day and r.item_id = 'yt:LOGxx000001' and r.key is not null and r.card_seq = 1 and r.word_taps = 2;
select pg_temp.expect('outcomes: card 1 found', (select count(*)::int from a1), 1);
select pg_temp.expect('outcomes: exit', (select exited || ' ' || dwell_ms || ' ' || watched_ms || ' ' || completion || ' ' || fast_skip || ' ' || pauses || ' ' || deliberate_replay from a1), 'true 43000 42000 1 false 1 true');
select pg_temp.expect('outcomes: liked; saved then unsaved is not saved', (select liked || ' ' || saved || ' ' || shared || ' ' || not_interested from a1), 'true false false false');
select pg_temp.expect('outcomes: taps, difficulty, subtitles', (select word_taps || ' ' || difficulty || ' ' || subtitle_toggles from a1), '2 fine 1');
select pg_temp.expect('outcomes: hour of day only', (select hour_utc from a1), 10::smallint);
select pg_temp.expect('decision: the alternatives and their probabilities are kept',
  (select decision -> 'altItemIds' = '["yt:LOGxx000002","yt:LOGxx000003"]'::jsonb and decision -> 'altPropensities' = '[0.07,0.03]'::jsonb and (decision ->> 'alternativesSampled')::boolean from a1), true);
select pg_temp.expect('decision: features, value, terms and predictions are kept',
  (select decision -> 'item' ->> 'level' = 'A2' and (decision ->> 'value')::float8 = 1.4 and decision -> 'pred' ->> 'complete' = '0.5'
          and decision -> 'terms' ->> 'taste' = '0.3' and decision -> 'policy' ->> 'arm' = 'control' and decision ->> 'reason' = 'interest'
          and decision -> 'bandShares' -> 0 = '0.8'::jsonb from a1), true);
select pg_temp.expect('outcomes: a fast skip',
  (select fast_skip from public.feed_training_rows where day = :day and key is not null and card_seq = 2), true);
select pg_temp.expect('outcomes: an exit after midnight still joins its decision',
  (select exited || ' ' || completion from public.feed_training_rows where day = :day and key is not null and card_seq = 3), 'true 0.9');
select pg_temp.expect('outcomes: a card with no exit event is a row all the same',
  (select exited from public.feed_training_rows r join public.feed_training_keys k on k.pseudonym = r.key where k.user_id = 'bbbbbbbb-0000-4000-8000-00000000000b'), false);

-- The allow-list.
create temp table junk as select r.* from public.feed_training_rows r where r.day = :day and r.key is null and r.item_id = 'yt:LOGxx000003';
select pg_temp.expect('allow-list: the unvalidated decision is one row', (select count(*)::int from junk), 1);
select pg_temp.expect('allow-list: no free text, no unknown key, no search text survives',
  (select decision::text ~* 'free text|sentence|email|x@y|not a token|has spaces|search' from junk), false);
select pg_temp.expect('allow-list: what is clean in the same maps is kept',
  (select decision -> 'item' = '{"kind":"clip","windowSec":42}'::jsonb and decision -> 'learner' = '{"band":"A2"}'::jsonb from junk), true);
select pg_temp.expect('allow-list: a list with anything but numbers or ids is dropped whole',
  (select decision ? 'altItemIds' or decision ? 'altValues' or decision ? 'topicNodes' from junk), false);
select pg_temp.expect('never Kids: no row came from the Kids build''s event',
  (select count(*)::int from public.feed_training_rows where day = :day and key is null), 3);
select pg_temp.expect('rebuild: a day is replaced, not doubled', public.build_feed_training_rows(:day), 7);
select pg_temp.expect('rebuild: still 7 rows', (select count(*)::int from public.feed_training_rows where day = :day), 7);

-- ---------------------------------------------------------------------------
-- 4. The account's deletion removes its serve log, its key and every training row of that key.
select pg_temp.expect('coverage: no learner column is uncovered',
  (select count(*)::int from public.user_data_coverage() where not covered), 0);
create temp table answer as select public.delete_user_data('aaaaaaaa-0000-4000-8000-00000000000a') as v;
select pg_temp.expect('deletion: the serve log rows are gone', (select count(*)::int from public.feed_serve_log where user_id = 'aaaaaaaa-0000-4000-8000-00000000000a'), 0);
select pg_temp.expect('deletion: the key is gone', (select count(*)::int from public.feed_training_keys where user_id = 'aaaaaaaa-0000-4000-8000-00000000000a'), 0);
select pg_temp.expect('deletion: the training rows of that key went with it (4 keyed rows were A''s 3 and B''s 1)',
  (select count(*)::int from public.feed_training_rows where key is not null), 1);
select pg_temp.expect('deletion: another learner''s rows and the guest''s stay',
  (select count(*)::int from public.feed_training_rows), 5);
select pg_temp.expect('deletion: another learner''s serve log stays', (select count(*)::int from public.feed_serve_log), 1);
-- Deleted inside the lag: no training row is ever built.
select pg_temp.ev('bbbbbbbb-0000-4000-8000-00000000000b', 'b1b1b1b1-0000-4000-8000-0000000000b1', 'session-b-0002', 'feed_decision',
  now() - interval '1 day', pg_temp.decision('d0000000-0000-4000-8000-0000000000b9', 'yt:LOGxx000001'));
create temp table answer_b as select public.delete_user_data('bbbbbbbb-0000-4000-8000-00000000000b') as v;
select pg_temp.expect('deletion inside the lag: yesterday''s decision is gone before any build',
  (select count(*)::int from public.events where properties ->> 'decisionId' = 'd0000000-0000-4000-8000-0000000000b9'), 0);
select pg_temp.expect('deletion: B''s older training row went with the key', (select count(*)::int from public.feed_training_rows where key is not null), 0);

-- ---------------------------------------------------------------------------
-- 5. Retention: 24 months.
insert into public.feed_training_rows (day, pseudonym, language, session_seq, card_seq, hour_utc, item_id, kind, slot_type, propensity, decision)
values ((now() at time zone 'UTC')::date - 800, gen_random_uuid(), 'xx', 1, 1, 0, 'yt:OLDxx000001', 'clip', 'content', 1, '{}'),
       ((now() at time zone 'UTC')::date - 700, gen_random_uuid(), 'xx', 1, 1, 0, 'yt:OLDxx000002', 'clip', 'content', 1, '{}');
select pg_temp.expect('retention: rows older than 24 months are purged', public.purge_feed_training_rows(), 1::bigint);
select pg_temp.expect('retention: a row 700 days old stays', (select count(*)::int from public.feed_training_rows where item_id = 'yt:OLDxx000002'), 1);

-- Schedules and grants.
select pg_temp.expect('cron: the nightly build', (select command from cron.job where jobname = 'feed-training-build'), 'select public.build_feed_training_days();');
select pg_temp.expect('cron: the purges', (select command from cron.job where jobname = 'feed-log-purge'),
  'select public.purge_feed_serve_log(); select public.purge_feed_training_rows();');
select pg_temp.expect('grants: nobody but the service role reads any of the five tables',
  (select bool_or(has_table_privilege(r, t, 'select'))
     from unnest(array['anon', 'authenticated']) r,
          unnest(array['public.feed_serve_log', 'public.item_feature_snapshot', 'public.feed_training_keys', 'public.feed_training_rows', 'public.feed_training_state']) t), false);
select pg_temp.expect('grants: row level security is on for all five',
  (select bool_and(relrowsecurity) from pg_class where oid in ('public.feed_serve_log'::regclass, 'public.item_feature_snapshot'::regclass,
     'public.feed_training_keys'::regclass, 'public.feed_training_rows'::regclass, 'public.feed_training_state'::regclass)), true);
select pg_temp.expect('grants: clients cannot build or purge',
  (select bool_or(has_function_privilege(r, f, 'execute'))
     from unnest(array['anon', 'authenticated']) r,
          unnest(array['public.build_feed_training_rows(date, text)', 'public.build_feed_training_days(integer, integer)',
                       'public.purge_feed_training_rows(integer)', 'public.purge_feed_serve_log(integer)', 'public.snapshot_item_features(jsonb)']) f), false);
select pg_temp.expect('index: the decision id join key exists', (select count(*)::int from pg_indexes where indexname = 'events_decision_idx'), 1);
