-- FE-4: assertions on migration 0009 and the topic seed (run by run_topics_check.sh).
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

-- The tree (the JSON has 23 domains, 248 topics, 39 niches).
select pg_temp.expect('topics: 310 nodes', (select count(*) from public.topics)::int, 310);
select pg_temp.expect('topics: 23 domains', (select count(*) from public.topics where depth = 1)::int, 23);
select pg_temp.expect('topics: depth follows the parent',
  (select count(*) from public.topics c join public.topics p on p.id = c.parent_id where c.depth <> p.depth + 1)::int, 0);
select pg_temp.expect('topics: every FeedTopic is a domain',
  (select count(*) from unnest(array['education','music','entertainment','comedy','film','gaming','sports','travel','lifestyle',
     'news','politics','culture','science','technology','economy','society','environment','learning']) s
   where not exists (select 1 from public.topics t where t.depth = 1 and t.slug = s))::int, 0);
select pg_temp.expect('topics: re-seeding kept one row per id', (select count(distinct id) from public.topics)::int, 310);

-- The pre-seed video got its domain from the seed's backfill.
select pg_temp.expect('backfill: pre-seed video tagged at level 1',
  (select t.slug from public.item_topics i join public.topics t on t.id = i.topic_id where i.item_id = 'PRESEED0001'), 'music');

-- New videos get their domain at insert (fr and xx), through the pool's own upsert.
select public.upsert_pool_videos(jsonb_build_array(
  jsonb_build_object('id','TOPICFR0001','title','t1','language','fr','audio_match','target','duration_seconds',600,
    'is_short',false,'kind','clip','topic','sports','source','channel','channel_id','UCaaaaaaaaaaaaaaaaaaaaaa'),
  jsonb_build_object('id','TOPICXX0001','title','t2','language','xx','audio_match','target','duration_seconds',40,
    'is_short',true,'kind','short','topic','music','source','chart')));
select pg_temp.expect('trigger: fr video tagged sports',
  (select topic_id from public.item_topics where item_id = 'TOPICFR0001'), 12);
select pg_temp.expect('trigger: xx video tagged music, keyed xx',
  (select language from public.item_topics where item_id = 'TOPICXX0001' and topic_id = 20), 'xx');

-- Channel defaults from the legacy FeedTopic tags.
insert into public.channels (id, topics) values ('UCaaaaaaaaaaaaaaaaaaaaaa', '{sports,comedy}');
select public.topics_backfill_level1();
select pg_temp.expect('backfill: channel defaults', (select topic_ids from public.channels where id = 'UCaaaaaaaaaaaaaaaaaaaaaa'), array[12, 14]);

-- The queue: preferred ids first, then ready, per language and version.
update public.videos set pool_status = 'ready' where id = 'TOPICFR0001';
select pg_temp.expect('queue: fr items below version 1',
  (select array_agg(id order by id) from public.topic_tag_queue('fr', 1::smallint, '{}', 10)), array['PRESEED0001', 'TOPICFR0001']);
select pg_temp.expect('queue: preferred id first',
  (select id from public.topic_tag_queue('fr', 1::smallint, array['TOPICFR0001'], 1)), 'TOPICFR0001');
select pg_temp.expect('queue: xx only', (select array_agg(id) from public.topic_tag_queue('xx', 1::smallint, '{}', 10)), array['TOPICXX0001']);

-- set_item_topics replaces machine tags and stamps the version.
select pg_temp.expect('set: two tags written', public.set_item_topics('TOPICFR0001', 'fr',
  '[{"id":1203,"w":0.75,"source":"channel"},{"id":20,"w":0.25,"source":"category"}]'::jsonb, 1::smallint), 2);
select pg_temp.expect('set: legacy row replaced',
  (select array_agg(topic_id order by topic_id) from public.item_topics where item_id = 'TOPICFR0001'), array[20, 1203]);
select pg_temp.expect('set: version stamped', (select topic_tagger_version from public.videos where id = 'TOPICFR0001'), 1::smallint);
select pg_temp.expect('queue: tagged item leaves the queue',
  (select count(*) from public.topic_tag_queue('fr', 1::smallint, '{}', 10) where id = 'TOPICFR0001')::int, 0);
select pg_temp.expect('queue: a version bump re-queues it',
  (select count(*) from public.topic_tag_queue('fr', 2::smallint, '{}', 10) where id = 'TOPICFR0001')::int, 1);

-- Owner corrections are never overwritten.
insert into public.item_topics (item_id, topic_id, weight, source, language) values ('TOPICXX0001', 2002, 1, 'owner', 'xx')
  on conflict (item_id, topic_id) do update set source = 'owner';
delete from public.item_topics where item_id = 'TOPICXX0001' and source <> 'owner';
select pg_temp.expect('set: owner item untouched', public.set_item_topics('TOPICXX0001', 'xx',
  '[{"id":20,"w":1,"source":"category"}]'::jsonb, 1::smallint), 0);
select pg_temp.expect('set: owner tag kept', (select array_agg(topic_id) from public.item_topics where item_id = 'TOPICXX0001'), array[2002]);

-- An unknown node fails the whole call; the previous tags survive.
do $$
begin
  perform public.set_item_topics('TOPICFR0001', 'fr', '[{"id":999999,"w":1,"source":"llm"}]'::jsonb, 1::smallint);
  raise exception 'FAIL set: unknown node accepted';
exception when foreign_key_violation then
  raise notice 'ok   set: unknown node refused';
end $$;
select pg_temp.expect('set: tags intact after the refusal', (select count(*) from public.item_topics where item_id = 'TOPICFR0001')::int, 2);

-- Weights and sources are checked.
do $$
begin
  insert into public.item_topics (item_id, topic_id, weight, source, language) values ('TOPICFR0001', 30, 1.5, 'llm', 'fr');
  raise exception 'FAIL item_topics: weight above 1 accepted';
exception when check_violation then
  raise notice 'ok   item_topics: weight above 1 refused';
end $$;
do $$
begin
  insert into public.item_topics (item_id, topic_id, weight, source, language) values ('TOPICFR0001', 30, 0.5, 'llm', 'zz');
  raise exception 'FAIL item_topics: unconfigured language accepted';
exception when foreign_key_violation then
  raise notice 'ok   item_topics: unconfigured language refused';
end $$;

-- Deleting a video deletes its tags.
delete from public.videos where id = 'TOPICFR0001';
select pg_temp.expect('cascade: tags of a deleted video removed',
  (select count(*) from public.item_topics where item_id = 'TOPICFR0001')::int, 0);

-- The classifier's ledger provider.
select public.record_quota_usage(current_date, 'openrouter', 'topic_classifier', 3, 3);
select pg_temp.expect('ledger: openrouter accepted',
  (select units from public.quota_ledger where provider = 'openrouter' and kind = 'topic_classifier'), 3);

-- Grants: clients read the tree, never the tags or the functions.
select pg_temp.expect('grants: anon reads topics', has_table_privilege('anon', 'public.topics', 'select'), true);
select pg_temp.expect('grants: anon cannot read item_topics', has_table_privilege('anon', 'public.item_topics', 'select'), false);
select pg_temp.expect('grants: authenticated cannot write topics', has_table_privilege('authenticated', 'public.topics', 'insert'), false);
select pg_temp.expect('grants: anon cannot run set_item_topics',
  has_function_privilege('anon', 'public.set_item_topics(text, text, jsonb, smallint)', 'execute'), false);
select pg_temp.expect('grants: service role runs the queue',
  has_function_privilege('service_role', 'public.topic_tag_queue(text, smallint, text[], integer)', 'execute'), true);
