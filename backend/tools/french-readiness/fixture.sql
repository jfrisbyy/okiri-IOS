-- Synthetic rows for check.sh's disposable database only.
update public.remote_config set value = 'true' where key = 'store_mode';
insert into public.lemmas(language,lemma,band,lexicon_version) values ('fr','fixture',1,1);
insert into public.lemma_forms(language,form,lemma_id,share) select 'fr','fixture',id,1 from public.lemmas;
update public.languages set lexicon_version = 1 where code = 'fr';

insert into public.videos (id,title,language,audio_match,duration_seconds,is_short,kind,topic,source,
  pool_status,starter_band,band_rank,privacy_status,made_for_kids,is_embeddable,metadata_refreshed_at,region_blocked,visibility)
select 'fakevid' || lpad(i::text,4,'0'), 'fixture', case when i = 14 then 'en' else 'fr' end,
  'target', 45, true, 'short','music','channel',case when i = 13 then 'candidate' else 'ready' end,
  (array['A1','A2','B1'])[i], case when i = 3 then 6 else 1 end,
  case when i = 12 then 'private' else 'public' end, case when i <> 11 then i in (5,14) end,
  i <> 9, now() - make_interval(days => case i when 4 then 28 when 8 then 31 else 1 end),
  case when i = 6 then array['US'] end, case when i = 10 then 'followers' else 'all' end
from generate_series(1,14) i;
update public.videos set lemma_ids = '{1}', lemma_counts = '{1}', lemma_bands = '{1}', lexicon_version = 1
  where id = 'fakevid0001';
insert into public.unplayable_reports(video_id,install_id,country,code)
  select 'fakevid0007',gen_random_uuid(),'US',101 from generate_series(1,2);
insert into public.item_stats_hourly(item_id,language,level_band,hour,completions)
  values ('yt:fakevid0001','fr','A1',current_date - 1,1), ('yt:fakevid0001','fr','A2',current_date - 1,2);

insert into public.originals(kind,language,headline,provenance,classified_at,tone_ok,expires_at)
select case when i = 1 then 'news' else 'discover' end, 'en','fixture',
  jsonb_build_object('url',case when i = 4 then 'http://example.org' else 'https://example.org' end,
                     'outletName','Example'), now(), true, case when i = 3 then now() - interval '1 day' end
from generate_series(1,4) i;
insert into public.original_level_versions(original_id,language,level,status,headline,paragraphs)
  select id,'fr',level,'ready','fixture','["fixture"]' from public.originals cross join unnest(array['A1','A2']) level
  where kind = 'news' or level = 'A1';
insert into public.item_stats_hourly(item_id,language,level_band,hour,word_taps)
  select 'news:' || id || ':fr:A1','fr','A1',current_date - 1,1 from public.originals where kind='news';

insert into public.lesson_library(id,type,language,native_language,level,concept_id,personal,status,item,
                                  prompt_version,judge_model,judge_score,judge_issues)
select gen_random_uuid(), 'micro_lesson', 'fr', 'en', 'A1',concept,
  i = 2, case when i = 3 then 'retired' else 'active' end,
  jsonb_build_object('v',1,'language','fr','nativeLanguage','en','level','A1','type','micro_lesson',
                     'conceptId',concept,'personal',false,'questions',case when i = 8 then '[]'::jsonb else '[{}]'::jsonb end),
  case when i = 4 then 1 else 2 end,
  case when i <> 5 then 'fixture' end, case when i = 6 then 0.7 else 0.8 end,
  case when i = 7 then '[{"code":"wrong_key"}]' else '[]' end::jsonb
from (select i,case when i = 1 then 'definite-articles' else 'noun-gender' end as concept from generate_series(1,8) i) fixtures;
insert into public.health_checks(at,run_id,name,ok)
  values (now() - interval '1 hour','a','fixture',true),
         (now() - interval '2 hours','b','fixture',false),
         (now() - interval '2 hours','c','fixture',true);
