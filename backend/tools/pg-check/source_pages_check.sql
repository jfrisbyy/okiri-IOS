-- Wave 5 (source pages): assertions on migration 0031 (run by run_source_pages_check.sh).
-- Synthetic data only: placeholder titles and lines, no target-language text.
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

-- A pool video of channel A unless told otherwise; each breaks at most one rule.
create or replace function pg_temp.video(p_id text, p_lang text, p_channel text default 'UCaaaaaaaaaaaaaaaaaaaaaa',
  p_status text default 'ready', p_kids boolean default false, p_age boolean default false, p_blocked text[] default null,
  p_role text default 'target', p_audio text default 'target', p_refreshed interval default interval '1 day',
  p_published timestamptz default now() - interval '3 days', p_band text default 'A2') returns void
language sql as $$
  insert into public.videos (id, title, language, audio_match, duration_seconds, is_short, kind, topic, source, pool_status,
                             channel_id, channel_title, view_count, made_for_kids, is_age_restricted, metadata_refreshed_at,
                             transcript_status, region_blocked, pool_role, published_at, clip_start, clip_end, estimated_band, privacy_status)
  values (p_id, 'Video ' || p_id, p_lang, p_audio, 1200, false, 'clip', 'entertainment', 'channel', p_status, p_channel, 'Ch',
          1000, p_kids, p_age, now() - p_refreshed, 'pending', p_blocked, p_role, p_published, 100, 160, p_band, 'public');
$$;

create or replace function pg_temp.params(p_lang text, p_extra jsonb default '{}'::jsonb) returns jsonb language sql as $$
  select jsonb_build_object('channelId', 'UCaaaaaaaaaaaaaaaaaaaaaa', 'language', p_lang, 'native', 'en', 'country', 'FR',
    'limit', 50, 'metadataDays', 30, 'unplayableMinInstalls', 2, 'unplayableDays', 30, 'unplayableGlobalCodes', '[100]'::jsonb,
    'unplayableCountryCodes', '[2,100,101,150]'::jsonb, 'variants', '["simple","natural"]'::jsonb) || p_extra;
$$;

do $$
declare l text;
begin
  foreach l in array array['fr', 'xx'] loop
    perform pg_temp.video(l || '_ok_00001', l);                                        -- ready, shown
    perform pg_temp.video(l || '_cand_001', l, p_status => 'candidate', p_band => null); -- queued, shown (level pending)
    perform pg_temp.video(l || '_kids_001', l, p_kids => true);                          -- made for kids
    perform pg_temp.video(l || '_age__001', l, p_age => true);                           -- age-restricted
    perform pg_temp.video(l || '_blck_001', l, p_blocked => '{FR}');                     -- region-blocked in FR
    perform pg_temp.video(l || '_othr_001', l, p_channel => 'UCbbbbbbbbbbbbbbbbbbbbbb'); -- another channel
    perform pg_temp.video(l || '_old__001', l, p_refreshed => interval '40 days');        -- stale metadata
    perform pg_temp.video(l || '_unk__001', l, p_audio => 'unknown');                    -- audio not known, no captions
    perform pg_temp.video(l || '_rprt_001', l);                                         -- reported unplayable
    insert into public.unplayable_reports (video_id, install_id, country, code)
    values (l || '_rprt_001', gen_random_uuid(), '', 100), (l || '_rprt_001', gen_random_uuid(), '', 100);
  end loop;
  -- Reverse videos of channel A (English audio): one with ready French and xx subtitles, one without.
  perform pg_temp.video('en_rev__001', 'en', p_role => 'reverse');
  perform pg_temp.video('en_rev__002', 'en', p_role => 'reverse');
  insert into public.video_ai_subtitles (video_id, lang, variant, native_lang, status, segments)
  values ('en_rev__001', 'fr', 'simple', 'en', 'ready', '[{"start":1,"dur":2,"text":"TGT"}]'::jsonb),
         ('en_rev__001', 'xx', 'natural', 'en', 'ready', '[{"start":1,"dur":2,"text":"TGT"}]'::jsonb);
end $$;

-- 4. A channel's checked pool videos.
select pg_temp.expect('fr: checked videos, newest first, reverse with ready subtitles',
  (select string_agg(id, ',' order by id) from public.source_videos(pg_temp.params('fr'))),
  'en_rev__001,fr_cand_001,fr_ok_00001');
select pg_temp.expect('xx: the same rules', (select string_agg(id, ',' order by id) from public.source_videos(pg_temp.params('xx'))),
  'en_rev__001,xx_cand_001,xx_ok_00001');
select pg_temp.expect('no native: no reverse videos',
  (select count(*) from public.source_videos(pg_temp.params('fr', '{"native": null}'::jsonb)) where pool_role = 'reverse'), 0::bigint);
select pg_temp.expect('another country: the region-blocked video plays',
  (select count(*) from public.source_videos(pg_temp.params('fr', '{"country": "DE"}'::jsonb)) where id = 'fr_blck_001'), 1::bigint);
select pg_temp.expect('a queued video carries its pool state',
  (select pool_status from public.source_videos(pg_temp.params('fr')) where id = 'fr_cand_001'), 'candidate');
select pg_temp.expect('moments come with the row',
  (select clip_end from public.source_videos(pg_temp.params('fr')) where id = 'fr_ok_00001'), 160::double precision);
select pg_temp.expect('limit', (select count(*) from public.source_videos(pg_temp.params('fr', '{"limit": 1}'::jsonb))), 1::bigint);

-- 5. Upload exclusions: rejected or reported ids only.
insert into public.rejected_videos (id, reason) values ('rejected001', 'made_for_kids') on conflict do nothing;
select pg_temp.expect('exclusions', (select string_agg(id, ',' order by id) from public.source_upload_exclusions(
  jsonb_build_object('ids', '["rejected001","fr_rprt_001","fr_ok_00001","unknown0001"]'::jsonb, 'country', null,
                     'unplayableMinInstalls', 2, 'unplayableDays', 30, 'unplayableGlobalCodes', '[100]'::jsonb,
                     'unplayableCountryCodes', '[2,100,101,150]'::jsonb))), 'fr_rprt_001,rejected001');

-- 6. An outlet's stories at the learner's level.
insert into public.originals (id, kind, language, headline, provenance, outlet_id, published_at, expires_at)
values ('00000000-0000-4000-8000-000000000001', 'news', 'en', 'H1', '{"outletName":"Outlet","url":"https://outlet.example/1"}', 'outlet.example', now() - interval '2 hours', now() + interval '6 days'),
       ('00000000-0000-4000-8000-000000000002', 'news', 'en', 'H2', '{"outletName":"Outlet","url":"https://outlet.example/2"}', 'outlet.example', now() - interval '1 hour', now() + interval '6 days'),
       ('00000000-0000-4000-8000-000000000003', 'news', 'en', 'H3', '{"outletName":"Outlet","url":"https://outlet.example/3"}', 'outlet.example', now() - interval '9 days', now() - interval '2 days');
insert into public.original_level_versions (original_id, language, level, status, headline, paragraphs)
values ('00000000-0000-4000-8000-000000000001', 'fr', 'B1', 'ready', 'L1', '["P1"]'::jsonb),
       ('00000000-0000-4000-8000-000000000001', 'xx', 'B1', 'ready', 'L1', '["P1"]'::jsonb);
select pg_temp.expect('outlet: live stories newest first',
  (select string_agg(original_id, ',' order by published_at desc) from public.source_news_items('{"outletId":"outlet.example","language":"fr","level":"B1","limit":10}')),
  '00000000-0000-4000-8000-000000000002,00000000-0000-4000-8000-000000000001');
select pg_temp.expect('outlet: the level version joins (xx)',
  (select version_headline from public.source_news_items('{"outletId":"outlet.example","language":"xx","level":"B1"}') where original_id like '%1'), 'L1');
select pg_temp.expect('outlet: no version at another level',
  (select count(version_headline) from public.source_news_items('{"outletId":"outlet.example","language":"fr","level":"A1"}')), 0::bigint);

-- 2–3. First play and the enrich queue.
select pg_temp.expect('first_played_at exists and is null by default',
  (select count(*) from public.videos where first_played_at is not null), 0::bigint);
update public.videos set first_played_at = now(), published_at = now() - interval '300 days' where id = 'fr_cand_001';
update public.videos set pool_status = 'candidate', transcript_status = 'pending' where id = 'xx_ok_00001';
select pg_temp.expect('played videos are enriched first',
  (select id from public.enrich_queue(10, true) limit 1), 'fr_cand_001');
select pg_temp.expect('the rest keeps its order', (select count(*) from public.enrich_queue(10, true)), 3::bigint);

-- 1. The cache.
insert into public.source_pages (kind, source_id, profile, uploads, fetched_at, opened_at)
values ('video', 'UCaaaaaaaaaaaaaaaaaaaaaa', '{"title":"Ch"}', '[]', now(), now()),
       ('video', 'UCbbbbbbbbbbbbbbbbbbbbbb', '{}', '[]', now() - interval '40 days', now() - interval '40 days');
do $$
begin
  begin
    insert into public.source_pages (kind, source_id) values ('video', 'not-a-channel');
    raise exception 'FAIL a bad channel id was accepted';
  exception when check_violation then raise notice 'ok   bad channel id refused';
  end;
  begin
    insert into public.source_pages (kind, source_id) values ('news', 'UCcccccccccccccccccccccc');
    raise exception 'FAIL a non-channel kind was accepted';
  exception when check_violation then raise notice 'ok   only channels are cached';
  end;
end $$;
select pg_temp.expect('prune drops pages not opened for 30 days', public.prune_source_pages(), 1);
select pg_temp.expect('the opened page stays', (select count(*) from public.source_pages), 1::bigint);
select pg_temp.expect('no learner column on the cache', (select count(*) from information_schema.columns
  where table_name = 'source_pages' and column_name in ('user_id', 'install_id')), 0::bigint);

-- Service role only.
select pg_temp.expect('rls on', (select relrowsecurity from pg_class where oid = 'public.source_pages'::regclass), true);
select pg_temp.expect('no client policy', (select count(*) from pg_policies where tablename = 'source_pages'), 0::bigint);
select pg_temp.expect('anon cannot read the cache', has_table_privilege('anon', 'public.source_pages', 'select'), false);
select pg_temp.expect('anon cannot call source_videos', has_function_privilege('anon', 'public.source_videos(jsonb)', 'execute'), false);
select pg_temp.expect('authenticated cannot call source_news_items', has_function_privilege('authenticated', 'public.source_news_items(jsonb)', 'execute'), false);
select pg_temp.expect('anon cannot call the exclusions', has_function_privilege('anon', 'public.source_upload_exclusions(jsonb)', 'execute'), false);
select pg_temp.expect('anon cannot call the enrich queue', has_function_privilege('anon', 'public.enrich_queue(integer, boolean)', 'execute'), false);
select pg_temp.expect('service role calls source_videos', has_function_privilege('service_role', 'public.source_videos(jsonb)', 'execute'), true);
select pg_temp.expect('service role calls the enrich queue', has_function_privilege('service_role', 'public.enrich_queue(integer, boolean)', 'execute'), true);

-- PostgREST resolves the argument by its name. Client grants and definer privileges are unnecessary.
select pg_temp.expect('catalogue RPCs take p jsonb, service role only, invoker rights',
  (select count(*) from pg_proc
   where pronamespace = 'public'::regnamespace
     and proname in ('source_video_catalogue', 'source_news_catalogue', 'source_official_catalogue', 'source_article_catalogue')
     and pronargs = 1 and proargnames[1] = 'p' and proargtypes[0] = 'jsonb'::regtype and not prosecdef
     and has_function_privilege('service_role', oid, 'execute')
     and not has_function_privilege('anon', oid, 'execute')
     and not has_function_privilege('authenticated', oid, 'execute')), 4::bigint);

-- V2 checks exact database boundary values before LIMIT. Keep these fixture mutations local.
begin;
insert into public.channels (id, title, status)
values ('UCaaaaaaaaaaaaaaaaaaaaaa', 'Fixture creator A', 'pending') on conflict do nothing;
update public.channels set status = 'approved' where id = 'UCaaaaaaaaaaaaaaaaaaaaaa';
update public.videos set published_at = '2026-11-30T12:00:00.000001Z'
where id in ('fr_cand_001', 'fr_ok_00001');
update public.videos set published_at = null where id = 'en_rev__001';
select pg_temp.video('fr_prvt_001', 'fr', p_published => now());
update public.videos set privacy_status = 'private' where id = 'fr_prvt_001';
select pg_temp.video('fr_null_001', 'fr', p_published => now());
update public.videos set privacy_status = null where id = 'fr_null_001';
select pg_temp.video('fr_embd_001', 'fr', p_published => now());
update public.videos set is_embeddable = false where id = 'fr_embd_001';

set local role service_role;
select pg_temp.expect('keyset: no private, unknown, stale, restricted, kids or non-embeddable exact opens',
  (select count(*) from unnest(array['fr_prvt_001','fr_null_001','fr_old__001','fr_age__001','fr_kids_001','fr_embd_001']) as t(id)
   cross join lateral public.source_video_catalogue(p => pg_temp.params('fr', jsonb_build_object('entryId', t.id, 'metadataDays', 90)))),
  0::bigint);
select pg_temp.expect('keyset: visible rows fill the cap ahead of a null date',
  (select array_agg(id) from public.source_video_catalogue(pg_temp.params('fr', '{"catalogue":true,"limit":2}'))),
  array['fr_cand_001','fr_ok_00001']);
reset role;
select pg_temp.expect('keyset: tied timestamp advances by ID',
  (select array_agg(id) from public.source_video_catalogue(pg_temp.params('fr',
    '{"catalogue":true,"limit":2,"after":{"id":"fr_cand_001","publishedAt":"2026-11-30T12:00:00.000001Z"}}'))),
  array['fr_ok_00001','en_rev__001']);
select pg_temp.expect('keyset: final page reaches the row beyond the first cap',
  (select array_agg(id) from public.source_video_catalogue(pg_temp.params('fr',
    '{"catalogue":true,"limit":2,"after":{"id":"fr_ok_00001","publishedAt":"2026-11-30T12:00:00.000001Z"}}'))),
  array['en_rev__001']);
select pg_temp.expect('keyset: an exhausted null boundary has no rows',
  (select count(*) from public.source_video_catalogue(pg_temp.params('fr',
    '{"catalogue":true,"limit":2,"after":{"id":"en_rev__001","publishedAt":null}}'))), 0::bigint);
select pg_temp.expect('keyset: exact entry can recheck outside the first capped read',
  (select id from public.source_video_catalogue(pg_temp.params('fr', '{"catalogue":true,"limit":1,"entryId":"en_rev__001"}'))),
  'en_rev__001');
insert into public.rejected_videos (id, reason) values ('fr_ok_00001', 'fixture withdrawal after first page');
select pg_temp.expect('keyset: continuation uses current eligibility after withdrawal',
  (select array_agg(id) from public.source_video_catalogue(pg_temp.params('fr',
    '{"catalogue":true,"limit":2,"after":{"id":"fr_cand_001","publishedAt":"2026-11-30T12:00:00.000001Z"}}'))),
  array['en_rev__001']);
select pg_temp.expect('keyset: previously eligible item cannot reopen after withdrawal',
  (select count(*) from public.source_video_catalogue(pg_temp.params('fr', '{"catalogue":true,"limit":1,"entryId":"fr_ok_00001"}'))),
  0::bigint);
select pg_temp.expect('keyset: publisher ready selection precedes the read cap',
  (select original_id from public.source_news_catalogue('{"catalogue":true,"outletId":"outlet.example","language":"fr","level":"B1","limit":1}')),
  '00000000-0000-4000-8000-000000000001');
select pg_temp.expect('keyset: pending publisher version is queried separately',
  (select original_id from public.source_news_catalogue('{"catalogue":true,"pending":true,"outletId":"outlet.example","language":"fr","level":"B1","limit":1}')),
  '00000000-0000-4000-8000-000000000002');
update public.originals set quality_ok = false where id = '00000000-0000-4000-8000-000000000001';
select pg_temp.expect('keyset: exact original rechecks the current negative quality verdict',
  (select count(*) from public.source_news_catalogue('{"outletId":"outlet.example","language":"fr","level":"B1","limit":1,
    "entryId":"news:00000000-0000-4000-8000-000000000001:fr:B1"}')), 0::bigint);
update public.originals set quality_ok = null where id = '00000000-0000-4000-8000-000000000001';
insert into public.news_sources (id, name, blocked) values ('outlet.example', 'Outlet', true);
select pg_temp.expect('keyset: a newly blocked publisher has no eligible ready or pending source entries',
  (select count(*) from public.source_news_catalogue('{"outletId":"outlet.example","language":"fr","level":"B1","limit":1}')) +
  (select count(*) from public.source_news_catalogue('{"pending":true,"outletId":"outlet.example","language":"fr","level":"B1","limit":1}')), 0::bigint);
update public.news_sources set blocked = false where id = 'outlet.example';
select pg_temp.expect('keyset: configured outlet blocks apply before the read cap',
  (select count(*) from public.source_news_catalogue('{"outletId":"outlet.example","language":"fr","level":"B1","limit":1,
    "blockedOutlets":["outlet.example"]}')), 0::bigint);
select pg_temp.expect('legacy source contract retains its existing publisher eligibility',
  (select count(*) from public.source_news_items('{"outletId":"outlet.example","language":"fr","level":"B1","limit":10}')), 2::bigint);
select pg_temp.expect('keyset: earlier fractional-microsecond article sorts after a video',
  public.source_catalogue_after('2026-11-30T12:00:00.000001Z', 'article:news:a',
    '{"id":"episode:b","publishedAt":"2026-11-30T12:00:00.000002Z"}'), true);
select pg_temp.expect('keyset: tied article sorts before a video',
  public.source_catalogue_after('2026-11-30T12:00:00.000002Z', 'article:news:a',
    '{"id":"episode:b","publishedAt":"2026-11-30T12:00:00.000002Z"}'), false);
select pg_temp.expect('keyset: anon cannot call the cursor helper',
  has_function_privilege('anon', 'public.source_catalogue_after(timestamptz,text,jsonb)', 'execute'), false);
rollback;
