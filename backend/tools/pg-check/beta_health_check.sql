-- A view re-runs the release query as the synthetic evidence changes.
do $$
declare r record;
begin
  select * into strict r from beta_health;
  if r.green_hours <> 0 or r.missing_hours <> 48 or cardinality(r.rpc_problems) <> 0
    then raise exception 'empty history, or unexpected grants: %', r; end if;
  update public.remote_config set value = 'true' where key = 'store_mode';
  update public.remote_config set value = '"unrecognized"' where key in ('captions_overlay','player_identity');
  delete from public.remote_config where key = 'reverse_videos';
  select * into strict r from beta_health;
  if (r.release_switches @> '{"store_mode":true,"captions_overlay":null,"player_identity":null,"reverse_videos":null}') is not true
      or r.release_switches ? 'features'
    then raise exception 'release flags must be typed, filtered and explicit about missing data'; end if;
  insert into public.videos(id,title,channel_id,language,audio_match,duration_seconds,is_short,kind,topic,source)
  values ('expiry00001','expiry','expiry','en','target',150,false,'clip','music','chart');
  insert into public.video_captions(video_id,lang,source,fetched_at)
  values ('expiry00001','en','native',now() - interval '30 days');
  insert into public.video_ai_subtitles(video_id,lang,variant,native_lang,status,segments,updated_at)
  values ('expiry00001','fr','simple','en','ready','[{"text":"expiry"}]',now() - interval '30 days'),
         ('expiry00001','fr','natural','en','ready','[{"text":"recent"}]',now() - interval '29 days');
  insert into public.transcript_cache(endpoint,video_id,lang,status,fetched_at)
  values ('transcript','expiry00001','en',200,now() - interval '30 days'),
         ('transcript/translate','expiry00001','fr',200,now() - interval '29 days');
  insert into public.video_captions(video_id,lang,source,fetched_at)
  values ('expiry00001','fr','none',now() - interval '31 days');
  select * into strict r from beta_health;
  if r.expired_native_tracks <> 1 or r.expired_reverse_tracks <> 1 or r.expired_proxy_tracks <> 1
     or r.expired_caption_markers <> 1 or r.expired_reverse_markers <> 0
    then raise exception 'expired derivatives: %', r; end if;
  insert into public.health_checks(at,run_id,name,ok,detail)
  select date_trunc('hour',now(),'UTC') - make_interval(hours => i) + interval '5 minutes',
         'smoke-'||i, n, true, '{"limitRemaining":4,"charactersLeft":90000}'
  from generate_series(1,48) i cross join unnest(array[
    'openrouter_key_primary','elevenlabs_key_primary','probe_remote-config','runs_open',
    'runs_error','cron_failures','provider_failures','llm_settle']) n;
  select * into strict r from beta_health;
  if r.green_hours <> 48 or r.unverified_balance_checks <> 0 or r.missing_hours <> 0
    then raise exception 'full history: %', r; end if;
  update public.health_checks set ok = false where run_id = 'smoke-2' and name = 'provider_failures';
  delete from public.health_checks where run_id = 'smoke-3' and name = 'runs_open';
  update public.health_checks set detail = '{"usage":"not readable"}'
   where run_id = 'smoke-4' and name = 'elevenlabs_key_primary';
  delete from public.health_checks where run_id = 'smoke-5';
  insert into public.health_checks(at,run_id,name,ok)
  values (now(),'just-started','probe_remote-config',false);
  -- A safe service-only RPC must be flagged if exposed to a guest.
  grant execute on function public.source_video_catalogue(jsonb) to anon;
  select * into strict r from beta_health;
  if r.green_hours <> 45 or r.missing_hours <> 1 or r.unverified_balance_checks <> 1
     or r.failed_checks <> 2 or r.incomplete_runs <> 2
     or not ('source_video_catalogue(jsonb)' = any(r.rpc_problems))
    then raise exception 'warning, incomplete, missing and current run: %', r; end if;
end $$;
set local timezone = 'Pacific/Auckland';
do $$
declare r record;
        d date := (now() at time zone 'UTC')::date - 1;
begin
  insert into public.daily_counters(kind, day, used) values
    ('tts_chars',d,2001),('tts_chars:u1',d,1999),('tts_chars_premium',d,1000),('tts_chars',d-1,10);
  insert into public.llm_ledger(day,task,micro_usd) values (d,'news',2),(d,'lessons',5);
  insert into public.events(install_id,session_id,event_name,platform,properties,client_ts)
    select md5(i::text)::uuid,'fixture-usage','session_start','ios',
           jsonb_build_object('targetLanguage',case i when 1 then 'fr' else 'es' end),
           (d::timestamp + interval '23 hours') at time zone 'UTC' from unnest(array[1,1,2]) i;
  select * into strict r from beta_usage where day = d;
  if (r.observed_active_installs,r.observed_french_ios_installs,r.service_tts_chars,
      r.tts_chars_per_active_install,r.estimated_llm_micro_usd)
      is distinct from (2::bigint,1::bigint,2001,1000.50::numeric,7::numeric)
    then raise exception 'usage denominator or overlapping counters: %', r; end if;
  if (select count(*) from beta_usage) <> 30 or exists (
    select 1 from beta_usage where day <> d and tts_chars_per_active_install is not null)
    then raise exception 'usage windows or missing data'; end if;
end $$;
rollback;
