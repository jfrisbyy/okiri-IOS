-- Disposable test database only. A stable transaction clock tests the exact boundary.
begin;
insert into public.videos (id,title,channel_id,language,audio_match,duration_seconds,is_short,kind,
                           topic,source,pool_status,privacy_status,is_embeddable,made_for_kids,
                           is_age_restricted,metadata_refreshed_at)
select 'agecheck00' || n,'agefixture','agefixture','fr','target',150,false,'clip',
       'music','chart','ready','public',true,false,false,now()
from generate_series(0,2) n;

insert into public.video_captions(video_id,lang,source,fetched_at,expires_at)
values ('agecheck000','fr','native',now()-interval '30 days',null),
       ('agecheck001','fr','none',now()-interval '40 days',now()+interval '2 days'),
       ('agecheck002','fr','native',now()-interval '30 days'+interval '1 second',now()-interval '1 day');
insert into public.video_ai_subtitles(video_id,lang,variant,native_lang,status,segments,updated_at)
select video_id,'fr','simple','en','ready','[{"start":1,"dur":2,"text":"fixture"}]',fetched_at
from public.video_captions where video_id like 'agecheck%';
insert into public.transcript_cache(endpoint,video_id,lang,status,fetched_at)
select 'transcript',video_id,lang,200,fetched_at from public.video_captions where video_id like 'agecheck%';

insert into public.daily_counters(kind,day)
values ('captions_ip:fixture',current_date-2),('captions_ip:fixture',current_date-1),
       ('unrelated:fixture',current_date-2),('captionsXip:fixture',current_date-2);

do $$
begin
  if has_function_privilege('anon','public.prune_video_captions()','execute')
     or has_function_privilege('authenticated','public.prune_video_captions()','execute')
     or has_function_privilege('anon','public.purge_transcript_cache()','execute')
     or has_function_privilege('authenticated','public.purge_transcript_cache()','execute')
    then raise exception 'client can prune captions'; end if;
end $$;

set local role service_role;
select public.prune_video_captions();
reset role;
-- The existing transcript job runs as the scheduling database role.
select public.purge_transcript_cache();
do $$
begin
  if array(select video_id from public.video_captions where video_id like 'agecheck%') <> array['agecheck002']
     or array(select video_id from public.video_ai_subtitles where video_id like 'agecheck%') <> array['agecheck002']
     or array(select video_id from public.transcript_cache where video_id like 'agecheck%') <> array['agecheck002']
    then raise exception 'wrong captions retained at the 30-day boundary'; end if;
  if (select count(*) from public.videos where id like 'agecheck%') <> 3
     or (select count(*) from public.daily_counters where kind like '%:fixture') <> 3
     or exists (select from public.daily_counters where kind='captions_ip:fixture' and day=current_date-2)
    then raise exception 'unexpected video or counter removal'; end if;
  if public.prune_video_captions() <> 0 or public.purge_transcript_cache() <> 0
    then raise exception 'cleanup should be repeatable'; end if;
end $$;
rollback;
