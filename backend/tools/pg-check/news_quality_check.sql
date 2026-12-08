-- Wave 5 (task #39): assertions on migration 0034 (run by run_news_quality_check.sh).
-- Synthetic data only: placeholder headlines, .test domains, no target-language text.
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

-- n<k>: a news story on topic node p_topic from outlet p_outlet.
create or replace function pg_temp.news(p_n int, p_topic int, p_outlet text default 'harbour.test', p_hours int default 2) returns uuid
language sql as $$
  insert into public.originals (id, kind, language, headline, body, provenance, topic_ids, outlet_id, published_at, expires_at)
  values (('00000000-0000-4000-8000-0000000000' || lpad(p_n::text, 2, '0'))::uuid, 'news', 'en', 'Placeholder ' || p_n, 'notes ' || p_n,
          jsonb_build_object('origin', 'web_search', 'outletId', p_outlet, 'outletName', 'Outlet ' || p_outlet,
                             'url', 'https://www.' || p_outlet || '/a/story-' || p_n, 'sources', '[]'::jsonb),
          array[p_topic], p_outlet, now() - make_interval(hours => p_hours), now() + interval '6 days')
  returning id;
$$;
create or replace function pg_temp.id(p_n int) returns uuid language sql as $$
  select ('00000000-0000-4000-8000-0000000000' || lpad(p_n::text, 2, '0'))::uuid $$;

select pg_temp.news(1, 30);                    -- served, calm, very relevant
select pg_temp.news(2, 31);                    -- served, grim
select pg_temp.news(3, 32);                    -- not judged yet
select pg_temp.news(4, 33);                    -- a roundup: not served
select pg_temp.news(5, 34, 'blocked.test');    -- the owner blocked its outlet
select pg_temp.news(6, 30, 'harbour.test', 1); -- topic 30 again (fresher)
select pg_temp.news(7, 30, 'harbour.test', 3); -- topic 30 a third time: over the cap
select pg_temp.news(8, 35, 'approved.test', 30); -- old, but an approved outlet
insert into public.news_sources (id, name, blocked) values ('blocked.test', 'Blocked', true);
insert into public.news_sources (id, name, approved) values ('approved.test', 'Approved', true);

-- 1. Verdicts in one call; a story that is not served expires at once.
select pg_temp.expect('save_news_verdicts updates judged news only', public.save_news_verdicts(jsonb_build_array(
  jsonb_build_object('id', pg_temp.id(1), 'kind', 'article', 'toneOk', true, 'toneReason', 'none', 'relevance', 0.9, 'qualityOk', true, 'qualityReason', null),
  jsonb_build_object('id', pg_temp.id(2), 'kind', 'article', 'toneOk', false, 'toneReason', 'war', 'relevance', 0.8, 'qualityOk', true, 'qualityReason', null),
  jsonb_build_object('id', pg_temp.id(4), 'kind', 'roundup', 'toneOk', true, 'toneReason', 'none', 'relevance', 0.9, 'qualityOk', false, 'qualityReason', 'kind:roundup'),
  jsonb_build_object('id', pg_temp.id(5), 'kind', 'article', 'toneOk', true, 'toneReason', 'none', 'relevance', 0.9, 'qualityOk', true, 'qualityReason', null),
  jsonb_build_object('id', pg_temp.id(6), 'kind', 'article', 'toneOk', true, 'toneReason', 'none', 'relevance', 0.5, 'qualityOk', true, 'qualityReason', null),
  jsonb_build_object('id', pg_temp.id(7), 'kind', 'article', 'toneOk', true, 'toneReason', 'none', 'relevance', 0.4, 'qualityOk', true, 'qualityReason', null),
  jsonb_build_object('id', pg_temp.id(8), 'kind', 'article', 'toneOk', true, 'toneReason', 'none', 'relevance', 0.5, 'qualityOk', true, 'qualityReason', null)
), 1::smallint), 7);
select pg_temp.expect('the roundup expired', (select expires_at <= now() from public.originals where id = pg_temp.id(4)), true);
select pg_temp.expect('a served story keeps its expiry', (select expires_at > now() from public.originals where id = pg_temp.id(1)), true);
select pg_temp.expect('the verdict is stored', (select row(tone_ok, tone_reason, relevance, page_kind, quality_ok, classifier_version)::text
  from public.originals where id = pg_temp.id(2)), '(f,war,0.8,article,t,1)');
select pg_temp.expect('0029 reads the new tone flag', (select tone_ok from public.original_tone_flags(array[pg_temp.id(2)::text])), false);
select pg_temp.expect('relevance is bounded', (select count(*) from public.originals where relevance > 1 or relevance < 0)::int, 0);

-- 2. News candidates.
create or replace function pg_temp.cands(p jsonb) returns text language sql as $$
  select coalesce(string_agg(right(original_id, 2), ',' order by source_score desc, original_id), '')
  from public.news_candidates_v2(jsonb_build_object('language', 'fr', 'level', 'B1', 'limits', jsonb_build_object('intl', 20)) || p)
$$;
-- B1: judged, served, not blocked; topic 30 capped at 2 (01 and 06; 07 dropped); 02 grim but allowed.
select pg_temp.expect('B1: judged and served only, blocked outlet out, topic cap 2', pg_temp.cands('{}'), '01,02,06,08');
select pg_temp.expect('gentle (A1): no grim story', pg_temp.cands('{"level": "A1", "gentle": true}'), '01,06,08');
select pg_temp.expect('unjudged allowed on request', (select pg_temp.cands('{"allowUnclassified": true}') like '%03%'), true);
select pg_temp.expect('topicCap 3 brings back 07', (select pg_temp.cands('{"topicCap": 3}') like '%07%'), true);
select pg_temp.expect('a followed outlet is exempt from the cap',
  (select pg_temp.cands('{"outlets": ["harbour.test"]}') like '%07%'), true);
select pg_temp.expect('the blocked outlet never, even followed', (select pg_temp.cands('{"outlets": ["blocked.test"]}') like '%05%'), false);
select pg_temp.expect('an approved outlet ranks with its bonus',
  (select source_score from public.news_candidates_v2('{"language":"fr","level":"B1","limits":{"intl":20}}') where right(original_id, 2) = '08')
  > (select source_score from public.news_candidates_v2('{"language":"fr","level":"B1","limits":{"intl":20},"approvedBonus":0}') where right(original_id, 2) = '08'),
  true);
select pg_temp.expect('the synthetic language works the same', (select count(*) from public.news_candidates_v2(
  '{"language":"xx","level":"A1","gentle":true,"limits":{"intl":20}}'))::int, 3);

-- 3. Images: served stories with no image, not looked up within the retry window.
select pg_temp.expect('needing image: served and imageless', (select string_agg(right(id::text, 2), ',' order by id)
  from public.news_needing_image(10, now() - interval '24 hours')), '01,02,05,06,07,08');
update public.originals set image_checked_at = now() where id = pg_temp.id(1);
update public.originals set images = '[{"url":"https://img.test/x.jpg","lead":true}]'::jsonb where id = pg_temp.id(2);
select pg_temp.expect('a recent lookup and an image are skipped', (select string_agg(right(id::text, 2), ',' order by id)
  from public.news_needing_image(10, now() - interval '24 hours')), '05,06,07,08');

-- 4. First-open seeding: no version row at all; A1 news only when tone_ok; discover too.
insert into public.originals (id, kind, language, headline, body, provenance, topic_ids, expires_at)
values ('00000000-0000-4000-8000-0000000000d1', 'discover', 'en', 'Placeholder piece', 'body',
        '{"origin":"web_research","url":"https://en.example.test/p","sources":[]}', '{44}', now() + interval '300 days');
insert into public.original_level_versions (original_id, language, level) values (pg_temp.id(1), 'fr', 'A1');
select pg_temp.expect('A1 seeds: calm served news and discover, never grim/unjudged/rejected or already queued',
  (select string_agg(right(id::text, 2), ',' order by id) from public.first_open_seed_ids('fr', 'A1', '{news,discover,story}', 50)), '05,06,07,08,d1');
select pg_temp.expect('A2 seeds include the grim story', (select count(*) from public.first_open_seed_ids('fr', 'A2', '{news,discover,story}', 50)
  where right(id::text, 2) = '02')::int, 1);
select pg_temp.expect('xx is keyed separately', (select count(*) from public.first_open_seed_ids('xx', 'A1', '{news,discover,story}', 50))::int, 6);

-- 5. Lines: what is missing per (target, native); failures count; ready rows and exhausted failures are skipped.
select pg_temp.expect('lines queue: served news and discover', (select string_agg(right(id::text, 2), ',' order by id)
  from public.headline_lines_queue('fr', 'en', 50)), '01,02,05,06,07,08,d1');
insert into public.original_lines (original_id, kind, language, text) values (pg_temp.id(1), 'native_headline', 'en', 'Placeholder native');
select pg_temp.expect('one line left', (select missing::text from public.headline_lines_queue('fr', 'en', 50) where right(id::text, 2) = '01'), '{target_line}');
select public.fail_headline_line(pg_temp.id(1), 'target_line', 'fr', 'e1');
select public.fail_headline_line(pg_temp.id(1), 'target_line', 'fr', 'e2');
select pg_temp.expect('still queued after two failures', (select count(*) from public.headline_lines_queue('fr', 'en', 50) where right(id::text, 2) = '01')::int, 1);
select public.fail_headline_line(pg_temp.id(1), 'target_line', 'fr', 'e3');
select pg_temp.expect('given up after three', (select count(*) from public.headline_lines_queue('fr', 'en', 50) where right(id::text, 2) = '01')::int, 0);
select pg_temp.expect('another target still wants it', (select count(*) from public.headline_lines_queue('xx', 'en', 50) where right(id::text, 2) = '01')::int, 1);
do $$ begin
  insert into public.original_lines (original_id, kind, language, status, text) values (pg_temp.id(6), 'target_line', 'fr', 'ready', null);
  raise exception 'FAIL a ready line without text was accepted';
exception when check_violation then raise notice 'ok   a ready line needs text';
end $$;
delete from public.originals where id = pg_temp.id(1);
select pg_temp.expect('lines go with their original', (select count(*) from public.original_lines where original_id = pg_temp.id(1))::int, 0);

-- 6. Access: service role only.
select pg_temp.expect('anon cannot read lines', has_table_privilege('anon', 'public.original_lines', 'select'), false);
select pg_temp.expect('authenticated cannot read lines', has_table_privilege('authenticated', 'public.original_lines', 'select'), false);
select pg_temp.expect('anon cannot run the job helpers',
  has_function_privilege('anon', 'public.save_news_verdicts(jsonb, smallint)', 'execute')
  or has_function_privilege('anon', 'public.headline_lines_queue(text, text, integer)', 'execute')
  or has_function_privilege('authenticated', 'public.first_open_seed_ids(text, text, text[], integer)', 'execute')
  or has_function_privilege('authenticated', 'public.news_needing_image(integer, timestamptz)', 'execute')
  or has_function_privilege('authenticated', 'public.fail_headline_line(uuid, text, text, text)', 'execute')
  or has_function_privilege('anon', 'public.news_candidates_v2(jsonb)', 'execute'), false);
select pg_temp.expect('the service role can', has_function_privilege('service_role', 'public.headline_lines_queue(text, text, integer)', 'execute'), true);

-- 7. The scheduler and the run log.
select pg_temp.expect('news-quality is scheduled once', (select count(*) from cron.job where jobname = 'news-quality')::int, 1);
insert into public.ingest_runs (job) values ('news_quality'), ('pack_pregen'), ('reverse'), ('level_versions');
select pg_temp.expect('run log accepts the new jobs', (select count(*) from public.ingest_runs where job in ('news_quality', 'pack_pregen'))::int, 2);
do $$ begin
  perform public.originals_invoke('not_a_job');
  raise exception 'FAIL originals_invoke accepted an unknown job';
exception when raise_exception then
  if sqlerrm like 'FAIL%' then raise; end if;
  raise notice 'ok   originals_invoke refuses an unknown job';
end $$;
