-- Run after the deployed video schema, with or without the held catalogue paging migration.
begin;
insert into public.videos (id, title, channel_id, language, audio_match, duration_seconds, is_short, kind, topic,
                           source, pool_status, privacy_status, is_embeddable, made_for_kids, is_age_restricted,
                           metadata_refreshed_at, region_allowed)
select 'safety0000' || n, 'eligibilityfixture', 'eligibilityfixture', 'fr', 'target', 150, false, 'clip',
       'music', 'chart', 'ready', case n when 1 then 'private' when 2 then 'unlisted' when 3 then null else 'public' end,
       n <> 4, case when n = 0 then null else n = 5 end, n = 6, now() - case n when 7 then interval '30 days' when 9 then interval '-1 day' else interval '1 day' end,
       case n when 8 then array[]::text[] else null end
from generate_series(0, 9) n;

create function pg_temp.only_safe(ids text[], surface text) returns void language plpgsql as $$
begin
  if ids is distinct from array['safety00000'] then
    raise exception '% expected only the confirmed public video, got %', surface, ids;
  end if;
end $$;

-- Service-role RPCs bypass RLS. Clients must not be able to extend the 30-day clock.
select pg_temp.only_safe(array(select id from public.feed_v2_eligible(
  '{"language":"fr","kinds":["clip"],"bandLo":1,"bandHi":6,"metadataDays":365}') where id like 'safety%'), 'v2');
select pg_temp.only_safe(array(select id from public.feed_candidates(
  'fr', array['clip'], 1::smallint, 6::smallint, '{}', '{}', 10000) where id like 'safety%'), 'v1');
select pg_temp.only_safe(array(select id from public.search_pool('fr', 'eligibilityfixture', 50)), 'search');
select pg_temp.only_safe(array(select id from public.source_videos(
  '{"language":"fr","channelId":"eligibilityfixture","metadataDays":365}')), 'source');

update public.remote_config set value = 'false' where key = 'store_mode';
select pg_temp.only_safe(array(select id from public.videos
  where id like 'safety%' and public.can_serve_video_transcript(id)), 'signed-in transcript proxy');
do $$
begin
  if public.can_serve_video_transcript('absent00001')
     or has_function_privilege('anon','public.can_serve_video_transcript(text)','execute')
     or has_function_privilege('authenticated','public.can_serve_video_transcript(text)','execute')
     or not has_function_privilege('service_role','public.can_serve_video_transcript(text)','execute')
    then raise exception 'transcript membership or role mismatch'; end if;
  update public.remote_config set value = 'true' where key = 'store_mode';
  if public.can_serve_video_transcript('safety00000') then raise exception 'store-mode refusal bypassed'; end if;
  update public.remote_config set value = 'false' where key = 'store_mode';
  update public.videos set privacy_status = 'private' where id = 'safety00000';
  if public.can_serve_video_transcript('safety00000') then raise exception 'withdrawal bypassed'; end if;
  update public.videos set privacy_status = 'public' where id = 'safety00000';
end $$;

set local role anon;
select pg_temp.only_safe(array(select id from public.videos where id like 'safety%'), 'guest');
reset role;
set local role authenticated;
select pg_temp.only_safe(array(select id from public.videos where id like 'safety%'), 'member');
reset role;

update public.videos set pool_role = 'reverse', language = 'en' where id like 'safety%';
insert into public.video_ai_subtitles(video_id,lang,variant,native_lang,status,segments)
select id, 'fr', 'simple', 'en', 'ready', '[{"start":1,"dur":2,"text":"fixture"}]'::jsonb
from public.videos where id like 'safety%';
select pg_temp.only_safe(array(select id from public.reverse_candidates(
  '{"native":"en","language":"fr","variants":["simple"],"metadataDays":365}') where id like 'safety%'), 'reverse');
update public.video_ai_subtitles set updated_at = now() - interval '30 days' where video_id like 'safety%';
do $$
begin
  if exists (select 1 from public.reverse_candidates(
    '{"native":"en","language":"fr","variants":["simple"]}') where id like 'safety%')
    then raise exception 'expired subtitles surfaced'; end if;
end $$;
select pg_temp.only_safe(array(select video_id from public.reverse_subtitle_work(
  '{"native":"en","targets":["fr"],"variants":["simple"]}') where video_id like 'safety%'), 'regenerate safe tracks only');
rollback;
