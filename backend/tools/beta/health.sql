-- Run as an operator with read access to all 0037 reliability data. No identifiers, key values,
-- message text, payloads or learner records leave the database. Each row is an observation,
-- not authorisation to deploy. Missing optional RPCs are listed even when a feature is held.
with clock as (
  select date_trunc('hour', now(), 'UTC') as this_hour
), required as (
  select array['openrouter_key_primary','elevenlabs_key_primary','probe_remote-config',
               'runs_open','runs_error','cron_failures','provider_failures','llm_settle'] as names
), runs as (
  select run_id, date_trunc('hour', min(at), 'UTC') as bucket,
         array_agg(distinct name) @> (select names from required) as complete,
         count(*) filter (where not ok) as failures,
         count(*) filter (where (name like 'openrouter_key_%' and detail ->> 'limitRemaining' is null)
                           or (name like 'elevenlabs_key_%' and detail ->> 'charactersLeft' is null)) as unknown_balance
  from public.health_checks cross join clock
  where at >= this_hour - interval '48 hours' and at <= now()
  group by run_id
), hours as (
  select h, count(r.bucket) = 0 as missing,
         bool_and(r.complete and r.failures = 0) as green
  from clock cross join lateral generate_series(this_hour - interval '48 hours',
      this_hour - interval '1 hour', interval '1 hour') h
  left join runs r on r.bucket = h
  group by h
), expected(signature) as (values
  ('consume_proxy_allowance(uuid,text,timestamptz,integer,integer)'),
  ('consume_anon_allowance(text,text,timestamptz,integer,integer)'),
  ('store_mode_allows_captions(text)'), ('can_serve_video_transcript(text)'), ('ops_health_snapshot(integer)'),
  ('feed_v2_eligible(jsonb)'), ('source_video_catalogue(jsonb)'), ('source_news_catalogue(jsonb)'),
  ('source_official_catalogue(jsonb)'), ('source_article_catalogue(jsonb)'), ('hq_alert_outbox(text)')
), functions as (
  select signature, to_regprocedure('public.' || signature) as fn from expected
), switches as (
  -- Include only public release controls. Preserve missing or malformed settings as JSON null.
  select k.key, case
    when k.key = 'player_identity' and c.value in ('"honest"'::jsonb,'"legacy_origin"'::jsonb) then c.value
    when k.key <> 'player_identity' and jsonb_typeof(c.value) = 'boolean' then c.value
  end as value
  from (values ('player_identity'),('store_mode'),('captions_overlay'),('reverse_videos'),
               ('kiri_chat'),('speech'),('smart_search'),('news')) k(key)
  left join public.remote_config c using (key)
)
select now() as captured_at,
       (select jsonb_object_agg(key,value) from switches) as release_switches,
       count(*) filter (where green) as green_hours,
       count(*) filter (where missing) as missing_hours,
       (select coalesce(sum(failures),0) from runs) as failed_checks,
       (select count(*) from runs where not complete) as incomplete_runs,
       (select coalesce(sum(unknown_balance),0) from runs) as unverified_balance_checks,
       (select count(*) from public.ops_alerts where resolved_at is null) as open_alerts,
       (select count(*) from public.ingest_runs where status is null and started_at < now() - interval '90 minutes') as stale_jobs,
       (select count(*) from public.video_captions where source = 'native'
          and fetched_at <= now() - interval '30 days') as expired_native_tracks,
       (select count(*) from public.video_ai_subtitles where status = 'ready'
          and updated_at <= now() - interval '30 days') as expired_reverse_tracks,
       (select count(*) from public.transcript_cache where fetched_at <= now() - interval '30 days') as expired_proxy_tracks,
       (select count(*) from public.video_captions where source <> 'native'
          and fetched_at <= now() - interval '30 days') as expired_caption_markers,
       (select count(*) from public.video_ai_subtitles where status <> 'ready'
          and updated_at <= now() - interval '30 days') as expired_reverse_markers,
       array(select signature from functions where fn is null
          or has_function_privilege('anon',fn,'execute') or has_function_privilege('authenticated',fn,'execute')
          or not has_function_privilege('service_role',fn,'execute') order by signature) as rpc_problems,
       to_regprocedure('public.video_publicly_playable(public.videos)') is not null as has_video_guard,
       to_regprocedure('public.hq_set_config(text,jsonb,text,timestamptz)') is not null as has_hq_writer,
       to_regclass('public.fn_code') is not null as loader_table_present,
       exists (select 1 from (values ('anon'), ('authenticated')) roles(role_name)
               where has_table_privilege(role_name, to_regclass('public.translation_cache'),
                                         'select,insert,update,delete')) as legacy_cache_exposed
from hours;
