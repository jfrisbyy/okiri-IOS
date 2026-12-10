-- Engine v3 item 2: assertions on migration 0072 (run by run_item_prior_check.sh).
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
  ('UCpriorbig0000000000000a', 'Big', 'xx', 'approved'),
  ('UCpriorone0000000000000b', 'One', 'xx', 'pending')
on conflict do nothing;

-- A pool video: views, age in days when its statistics were read (the refresh was one day ago), likes per view.
create or replace function pg_temp.video(p_id text, p_channel text, p_views bigint, p_age_days numeric,
  p_extra jsonb default '{}'::jsonb) returns void language sql as $$
  insert into public.videos (id, title, language, audio_match, duration_seconds, is_short, kind, topic, source, pool_status,
                             band_rank, estimated_band, channel_id, channel_title, view_count, published_at, metadata_refreshed_at,
                             transcript_status, starter_band, learner_friendly)
  values (p_id, 'T ' || p_id, 'xx', 'target', 300, false, 'clip', 'sports', 'channel', 'ready', 2, 'A2', p_channel, 'Ch',
          p_views, now() - interval '1 day' - make_interval(secs => (p_age_days * 86400)::double precision), now() - interval '1 day',
          'native', p_extra ->> 'starter', coalesce((p_extra ->> 'friendly')::boolean, false));
$$;

-- Five videos in one channel, all ten days old when read: popularity = ln(views + 1) − 0.65·ln(11).
select pg_temp.video('PRIORxx0001', 'UCpriorbig0000000000000a', 100, 10);
select pg_temp.video('PRIORxx0002', 'UCpriorbig0000000000000a', 1000, 10);
select pg_temp.video('PRIORxx0003', 'UCpriorbig0000000000000a', 10000, 10);
select pg_temp.video('PRIORxx0004', 'UCpriorbig0000000000000a', 100000, 10, '{"starter":"A2"}');
select pg_temp.video('PRIORxx0005', 'UCpriorbig0000000000000a', 1000000, 10, '{"friendly":true}');
-- A channel with one video, and a video with no statistics.
select pg_temp.video('PRIORxx0006', 'UCpriorone0000000000000b', 5000000, 10);
select pg_temp.video('PRIORxx0007', 'UCpriorbig0000000000000a', null, 10);

-- ---------------------------------------------------------------------------
-- Likes per view.
select pg_temp.expect('like ratios: three rows written',
  public.record_video_like_ratios('[{"id":"PRIORxx0001","like_ratio":0.01},{"id":"PRIORxx0003","like_ratio":0.03},{"id":"PRIORxx0005","like_ratio":0.05},{"id":"NOSUCHVIDEO","like_ratio":0.5}]'::jsonb), 3);
select pg_temp.expect('like ratios: stored', (select like_ratio from public.videos where id = 'PRIORxx0003'), 0.03::real);
select pg_temp.expect('like ratios: the same value again writes nothing',
  public.record_video_like_ratios('[{"id":"PRIORxx0003","like_ratio":0.03}]'::jsonb), 0);
select pg_temp.expect('like ratios: an out-of-range value is not written',
  public.record_video_like_ratios('[{"id":"PRIORxx0002","like_ratio":1.5}]'::jsonb), 0);
select pg_temp.expect('like ratios: null clears (likes hidden at the refresh)',
  public.record_video_like_ratios('[{"id":"PRIORxx0001","like_ratio":null}]'::jsonb), 1);
select pg_temp.expect('like ratios: cleared', (select like_ratio from public.videos where id = 'PRIORxx0001'), null::real);
select public.record_video_like_ratios('[{"id":"PRIORxx0001","like_ratio":0.01}]'::jsonb);

-- ---------------------------------------------------------------------------
-- The queue: every video without a prior is due, with its own channel's medians.
create temp table q as select * from public.item_prior_queue('{"language":"xx","version":1,"ageExponent":0.65,"recomputeDays":7,"limit":100}'::jsonb);
select pg_temp.expect('queue: all seven videos are due', (select count(*)::int from q), 7);
select pg_temp.expect('queue: popularity is ln(views + 1) − 0.65·ln(age + 1)',
  (select round(popularity::numeric, 4) from q where id = 'PRIORxx0003'), round((ln(10001::float8) - 0.65 * ln(11::float8))::numeric, 4));
select pg_temp.expect('queue: the channel median is the middle video''s popularity',
  (select round(channel_median_popularity::numeric, 4) from q where id = 'PRIORxx0001'), round((ln(10001::float8) - 0.65 * ln(11::float8))::numeric, 4));
select pg_temp.expect('queue: five videos of the channel have a view count', (select channel_videos from q where id = 'PRIORxx0001'), 5);
select pg_temp.expect('queue: the channel''s median like ratio', (select round(channel_median_like_ratio::numeric, 4) from q where id = 'PRIORxx0001'), 0.03::numeric);
select pg_temp.expect('queue: three videos of the channel have a like ratio', (select channel_like_videos from q where id = 'PRIORxx0001'), 3);
select pg_temp.expect('queue: a one-video channel is its own median, over one video',
  (select channel_videos from q where id = 'PRIORxx0006'), 1);
select pg_temp.expect('queue: no statistics, no popularity', (select popularity from q where id = 'PRIORxx0007'), null::float8);
select pg_temp.expect('queue: approved channel', (select approved_channel from q where id = 'PRIORxx0001'), true);
select pg_temp.expect('queue: pending channel', (select approved_channel from q where id = 'PRIORxx0006'), false);
select pg_temp.expect('queue: starter', (select starter from q where id = 'PRIORxx0004'), true);
select pg_temp.expect('queue: learner friendly', (select learner_friendly from q where id = 'PRIORxx0005'), true);
select pg_temp.expect('queue: the limit', (select count(*)::int from public.item_prior_queue('{"language":"xx","limit":3}'::jsonb)), 3);
select pg_temp.expect('queue: another language sees none of these',
  (select count(*)::int from public.item_prior_queue('{"language":"fr","limit":100}'::jsonb) where id like 'PRIORxx%'), 0);

-- ---------------------------------------------------------------------------
-- The write.
select pg_temp.expect('upsert: seven priors written, a prior for a video that is gone is not',
  public.upsert_item_priors((select jsonb_agg(jsonb_build_object('item_id', 'yt:' || id, 'language', 'xx', 'kind', 'clip',
    'prior_complete', 0.2 + 0.05 * right(id, 1)::int, 'terms', '{"youtube":0,"curation":0,"judge":0}'::jsonb, 'version', 1)) from q)
    || '[{"item_id":"yt:GONEVIDEO01","language":"xx","kind":"clip","prior_complete":0.5,"terms":{},"version":1}]'::jsonb), 7);
select pg_temp.expect('upsert: the stored prior', (select prior_complete from public.item_prior where item_id = 'yt:PRIORxx0005'), 0.45::real);
select pg_temp.expect('queue: nothing is due once every prior is fresh',
  (select count(*)::int from public.item_prior_queue('{"language":"xx","version":1,"limit":100}'::jsonb)), 0);
select pg_temp.expect('queue: a newer formula version makes every prior due',
  (select count(*)::int from public.item_prior_queue('{"language":"xx","version":2,"limit":100}'::jsonb)), 7);
update public.videos set metadata_refreshed_at = now() + interval '1 minute' where id = 'PRIORxx0002';
select pg_temp.expect('queue: refreshed statistics make that prior due',
  array(select id from public.item_prior_queue('{"language":"xx","version":1,"limit":100}'::jsonb)), array['PRIORxx0002']);
update public.videos set metadata_refreshed_at = now() - interval '1 day' where id = 'PRIORxx0002';
update public.item_prior set computed_at = now() - interval '8 days' where item_id = 'yt:PRIORxx0003';
select pg_temp.expect('queue: a prior older than recomputeDays is due',
  array(select id from public.item_prior_queue('{"language":"xx","version":1,"recomputeDays":7,"limit":100}'::jsonb)), array['PRIORxx0003']);
update public.item_prior set computed_at = now() where item_id = 'yt:PRIORxx0003';
select pg_temp.expect('upsert: a second write replaces the first',
  public.upsert_item_priors('[{"item_id":"yt:PRIORxx0001","language":"xx","kind":"clip","prior_complete":0.25,"terms":{"youtube":-0.1,"curation":0.1,"judge":0},"version":1}]'::jsonb), 1);
select pg_temp.expect('upsert: one row per item', (select count(*)::int from public.item_prior where item_id like 'yt:PRIORxx%'), 7);

-- ---------------------------------------------------------------------------
-- The candidates. Priors: 0001 → 0.25, 0002 → 0.30, 0003 → 0.35, 0004 → 0.40, 0005 → 0.45, 0006 → 0.50, 0007 → 0.55.
create or replace function pg_temp.params(p_extra jsonb default '{}'::jsonb) returns jsonb language sql as $$
  select jsonb_build_object('language', 'xx', 'kinds', '["clip"]'::jsonb, 'band', 'A2', 'bandLo', 1, 'bandHi', 6,
    'k', 20, 'priorComplete', '{"clip":0.35,"short":0.45}'::jsonb, 'freshHours', 100000,
    'limits', jsonb_build_object('trending', 50, 'fresh', 50, 'starter', 50), 'starter', true) || p_extra;
$$;

-- Switch off (no contentPriorN): 0018's behaviour.
select pg_temp.expect('off: trending needs impressions, so it is empty',
  (select count(*)::int from public.feed_candidates_v2(pg_temp.params()) where source = 'trending'), 0);
select pg_temp.expect('off: no prior on the rows',
  (select count(*)::int from public.feed_candidates_v2(pg_temp.params()) where content_prior is not null), 0);
select pg_temp.expect('off: fresh scores are the freshness alone (all the same age here)',
  (select count(distinct round(source_score::numeric, 6))::int from public.feed_candidates_v2(pg_temp.params()) where source = 'fresh'), 1);

-- Switch on.
create temp table c as select * from public.feed_candidates_v2(pg_temp.params('{"contentPriorN": 12}'::jsonb));
-- (0006 is a pending channel's video: 0018 serves it to that channel's followers only, so it is not eligible here.)
select pg_temp.expect('on: trending ranks every eligible item with a prior, best prior first',
  array(select id from c where source = 'trending' order by source_score desc, id),
  array['PRIORxx0007','PRIORxx0005','PRIORxx0004','PRIORxx0003','PRIORxx0002','PRIORxx0001']);
select pg_temp.expect('on: the trending completion term is (12·prior + 20·0.35) / 32',
  (select round(source_score::numeric, 4) from c where source = 'trending' and id = 'PRIORxx0005'),
  round(((12 * 0.45 + 20 * 0.35) / 32.0 + 2.0 * 0.01 + 1.5 * 0.02)::numeric, 4));
select pg_temp.expect('on: fresh (approved channels) orders by freshness × smoothed completion',
  array(select id from c where source = 'fresh' order by source_score desc, id),
  array['PRIORxx0007','PRIORxx0005','PRIORxx0004','PRIORxx0003','PRIORxx0002','PRIORxx0001']);
select pg_temp.expect('on: the starter row''s score is its smoothed completion',
  (select round(source_score::numeric, 4) from c where source = 'starter' and id = 'PRIORxx0004'), round(((12 * 0.40 + 20 * 0.35) / 32.0)::numeric, 4));
select pg_temp.expect('on: the prior travels on the row',
  (select content_prior from c where id = 'PRIORxx0005' limit 1), 0.45::real);

-- Real data outweighs the prior: the item with the worst prior, after 40 impressions of which 32 completed,
-- ranks above the item with the best prior and no impressions.
insert into public.item_stats (item_id, language, level_band, kind, impressions, exits, completions)
values ('yt:PRIORxx0001', 'xx', 'A2', 'clip', 40, 40, 32);
insert into public.item_stats_hourly (item_id, language, level_band, kind, hour, impressions, exits, completions)
values ('yt:PRIORxx0001', 'xx', 'A2', 'clip', date_trunc('hour', now()), 40, 40, 32);
create temp table c2 as select * from public.feed_candidates_v2(pg_temp.params('{"contentPriorN": 12}'::jsonb));
select pg_temp.expect('40 impressions: the worst prior with good data now leads trending',
  (select id from c2 where source = 'trending' order by source_score desc, id limit 1), 'PRIORxx0001');
select pg_temp.expect('40 impressions: its completion term is (32 + 12·0.25 + 20·0.35) / 72',
  (select round(source_score::numeric, 4) from c2 where source = 'trending' and id = 'PRIORxx0001'),
  round(((32 + 12 * 0.25 + 20 * 0.35) / 72.0 + 2.0 * (20 * 0.01) / 60.0 + 1.5 * (20 * 0.02) / 60.0)::numeric, 4));
select pg_temp.expect('40 impressions: and fresh',
  (select id from c2 where source = 'fresh' order by source_score desc, id limit 1), 'PRIORxx0001');

-- ---------------------------------------------------------------------------
-- A deleted video takes its prior with it.
delete from public.videos where id = 'PRIORxx0006';
select pg_temp.expect('delete: the prior goes with the video', (select count(*)::int from public.item_prior where item_id = 'yt:PRIORxx0006'), 0);
select pg_temp.expect('delete: the others stay', (select count(*)::int from public.item_prior where item_id like 'yt:PRIORxx%'), 6);

-- Grants.
select pg_temp.expect('grants: anon cannot read priors', has_table_privilege('anon', 'public.item_prior', 'select'), false);
select pg_temp.expect('grants: authenticated cannot read priors', has_table_privilege('authenticated', 'public.item_prior', 'select'), false);
select pg_temp.expect('grants: authenticated cannot write priors', has_function_privilege('authenticated', 'public.upsert_item_priors(jsonb)', 'execute'), false);
select pg_temp.expect('grants: anon cannot write like ratios', has_function_privilege('anon', 'public.record_video_like_ratios(jsonb)', 'execute'), false);
select pg_temp.expect('grants: anon cannot read the queue', has_function_privilege('anon', 'public.item_prior_queue(jsonb)', 'execute'), false);
select pg_temp.expect('grants: anon cannot run the candidates', has_function_privilege('anon', 'public.feed_candidates_v2(jsonb)', 'execute'), false);
select pg_temp.expect('grants: authenticated cannot run the candidates', has_function_privilege('authenticated', 'public.feed_candidates_v2(jsonb)', 'execute'), false);
select pg_temp.expect('grants: the service role can', has_function_privilege('service_role', 'public.feed_candidates_v2(jsonb)', 'execute'), true);
select pg_temp.expect('rls: on', (select relrowsecurity from pg_class where oid = 'public.item_prior'::regclass), true);
