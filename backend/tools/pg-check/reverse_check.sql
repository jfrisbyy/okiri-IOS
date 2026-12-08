-- Wave 5 (reverse videos): assertions on migration 0030 (run by run_reverse_check.sh).
-- Synthetic data only: placeholder titles and subtitle lines, no target-language text.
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
insert into auth.users (id) values ('11111111-1111-4111-8111-111111111111') on conflict do nothing;

select pg_temp.expect('en is a row, not enabled', (select enabled from public.languages where code = 'en'), false);
select pg_temp.expect('fr untouched', (select enabled from public.languages where code = 'fr'), true);

-- A reverse video (English audio) or an ordinary one; each breaks at most one rule.
create or replace function pg_temp.video(p_id text, p_lang text default 'en', p_role text default 'reverse',
  p_channel text default 'UCrev000000000000000000a', p_kids boolean default false, p_allowed text[] default null,
  p_blocked text[] default null, p_status text default 'pending') returns void
language sql as $$
  insert into public.videos (id, title, language, audio_match, duration_seconds, is_short, kind, topic, source, pool_status,
                             channel_id, channel_title, view_count, made_for_kids, metadata_refreshed_at, transcript_status,
                             region_allowed, region_blocked, pool_role)
  values (p_id, 'Clip ' || p_id, p_lang, 'target', 90, true, 'short', 'film', 'chart', 'ready', p_channel, 'Ch', 1000000,
          p_kids, now() - interval '1 day', p_status, p_allowed, p_blocked, p_role);
$$;

select pg_temp.expect('pool_role defaults to target', (select column_default from information_schema.columns
  where table_name = 'videos' and column_name = 'pool_role'), '''target''::text');

select pg_temp.video('rev00000001');                                  -- ready simple + natural
select pg_temp.video('rev00000002');                                  -- ready simple only
select pg_temp.video('rev00000003');                                  -- natural only
select pg_temp.video('rev00000004');                                  -- excluded by the request
select pg_temp.video('rev00000005', p_channel => 'UCblocked0000000000000aa');   -- blocked creator
select pg_temp.video('rev00000006');                                  -- seen recently
select pg_temp.video('rev00000007', p_kids => true);                  -- made for kids
select pg_temp.video('rev00000008', p_blocked => '{FR,ZZ}');          -- region-blocked here
select pg_temp.video('rev00000009');                                  -- reported unplayable
select pg_temp.video('rev00000010');                                  -- failed version only
select pg_temp.video('tgt00000011', 'fr', 'target');                  -- an ordinary French video with "subtitles"
select pg_temp.video('rev00000012', p_status => 'none');              -- no native captions: never queued
select pg_temp.video('rev00000013', p_status => 'native');            -- captions, nothing made yet

do $$
declare l text;
begin
  foreach l in array array['fr', 'xx'] loop
    insert into public.video_ai_subtitles (video_id, lang, variant, native_lang, status, segments)
    select id, l, v, 'en', 'ready', '[{"start":1,"dur":2,"text":"TGT"}]'::jsonb
    from (values ('rev00000001', 'simple'), ('rev00000001', 'natural'), ('rev00000002', 'simple'), ('rev00000003', 'natural'),
                 ('rev00000004', 'simple'), ('rev00000005', 'simple'), ('rev00000006', 'simple'), ('rev00000007', 'simple'),
                 ('rev00000008', 'simple'), ('rev00000009', 'simple'), ('tgt00000011', 'simple')) as t(id, v)
    on conflict do nothing;
    insert into public.video_ai_subtitles (video_id, lang, variant, native_lang, status, reason)
    values ('rev00000010', l, 'simple', 'en', 'failed', 'checker_refused:3/4') on conflict do nothing;
    insert into public.user_seen (user_id, language, item_id, first_seen, last_seen, times, completed)
    values ('11111111-1111-4111-8111-111111111111', l, 'yt:rev00000006', now() - interval '2 days', now() - interval '1 day', 1, false)
    on conflict do nothing;
  end loop;
  insert into public.unplayable_reports (video_id, install_id, country, code)
  values ('rev00000009', gen_random_uuid(), '', 150), ('rev00000009', gen_random_uuid(), '', 150);
end $$;

select pg_temp.expect('a ready version cannot be empty', (select count(*) from (select 1) x where exists (
  select 1 from public.video_ai_subtitles where status = 'ready' and jsonb_array_length(segments) = 0)), 0::bigint);

create or replace function pg_temp.params(p_lang text, p_variants text[], p_extra jsonb default '{}'::jsonb) returns jsonb language sql as $$
  select jsonb_build_object('native', 'en', 'language', p_lang, 'variants', to_jsonb(p_variants),
    'userId', '11111111-1111-4111-8111-111111111111', 'exclude', '["rev00000004"]'::jsonb,
    'blockedCreators', '["UCblocked0000000000000aa"]'::jsonb, 'seenDays', 30, 'metadataDays', 30, 'seed', 7, 'limit', 50,
    'country', 'FR', 'unplayableMinInstalls', 2, 'unplayableDays', 30, 'unplayableGlobalCodes', '[100,101,150]'::jsonb,
    'unplayableCountryCodes', '[2,100,101,150]'::jsonb) || p_extra;
$$;

do $$
declare l text; got text;
begin
  foreach l in array array['fr', 'xx'] loop
    select string_agg(id, ',' order by id) into got from public.reverse_candidates(pg_temp.params(l, array['simple']));
    perform pg_temp.expect(l || ': simple', got, 'rev00000001,rev00000002');
    select string_agg(id, ',' order by id) into got from public.reverse_candidates(pg_temp.params(l, array['natural', 'simple']));
    perform pg_temp.expect(l || ': natural falls back to simple', got, 'rev00000001,rev00000002,rev00000003');
    select string_agg(id, ',' order by id) into got from public.reverse_candidates(pg_temp.params(l, array['simple'],
      '{"userId": null, "country": null, "exclude": [], "blockedCreators": []}'::jsonb));
    perform pg_temp.expect(l || ': without the learner filters', got,
      'rev00000001,rev00000002,rev00000004,rev00000005,rev00000006,rev00000008');
    select string_agg(id, ',' order by id) into got from public.reverse_candidates(pg_temp.params(l, array['simple'], '{"native": "fr"}'::jsonb));
    perform pg_temp.expect(l || ': only reverse rows of that native language', got, null::text);
    perform pg_temp.expect(l || ': the limit', (select count(*) from public.reverse_candidates(pg_temp.params(l, array['natural', 'simple'], '{"limit": 1}'::jsonb))), 1::bigint);
    perform pg_temp.expect(l || ': a stable seeded order',
      (select string_agg(id, ',') from public.reverse_candidates(pg_temp.params(l, array['natural', 'simple']))),
      (select string_agg(id, ',') from public.reverse_candidates(pg_temp.params(l, array['natural', 'simple']))));
  end loop;
end $$;

select pg_temp.expect('no subtitles in a language: nothing', (select count(*) from public.reverse_candidates(pg_temp.params('zz', array['simple']))), 0::bigint);

-- The queue.
do $$
declare got text;
begin
  select string_agg(video_id || '/' || lang || '/' || variant, ',' order by video_id, lang, variant) into got
  from public.reverse_subtitle_work('{"native":"en","targets":["fr"],"variants":["simple","natural"],"retryDays":7,"limit":100}'::jsonb)
  where video_id in ('rev00000001', 'rev00000002', 'rev00000010', 'rev00000012', 'rev00000013');
  perform pg_temp.expect('queue: missing versions only, recent failures wait, no captions never',
    got, 'rev00000002/fr/natural,rev00000010/fr/natural,rev00000013/fr/natural,rev00000013/fr/simple');
  update public.video_ai_subtitles set updated_at = now() - interval '8 days' where video_id = 'rev00000010';
  perform pg_temp.expect('queue: an old failure is tried again', (select count(*) from public.reverse_subtitle_work(
    '{"native":"en","targets":["fr"],"variants":["simple"],"retryDays":7,"limit":100}'::jsonb) where video_id = 'rev00000010'), 1::bigint);
  perform pg_temp.expect('queue: never the audio''s own language', (select count(*) from public.reverse_subtitle_work(
    '{"native":"en","targets":["en"],"variants":["simple"],"retryDays":7,"limit":100}'::jsonb)), 0::bigint);
end $$;

-- The video goes, its subtitles go with it.
delete from public.videos where id = 'rev00000003';
select pg_temp.expect('cascade', (select count(*) from public.video_ai_subtitles where video_id = 'rev00000003'), 0::bigint);

-- The run log accepts the job.
insert into public.ingest_runs (job) values ('reverse');
select pg_temp.expect('run log', (select count(*) from public.ingest_runs where job = 'reverse'), 1::bigint);

-- Service role only.
select pg_temp.expect('rls on', (select relrowsecurity from pg_class where oid = 'public.video_ai_subtitles'::regclass), true);
select pg_temp.expect('no client policy', (select count(*) from pg_policies where tablename = 'video_ai_subtitles'), 0::bigint);
select pg_temp.expect('anon cannot read', has_table_privilege('anon', 'public.video_ai_subtitles', 'select'), false);
select pg_temp.expect('authenticated cannot read', has_table_privilege('authenticated', 'public.video_ai_subtitles', 'select'), false);
select pg_temp.expect('anon cannot call the source', has_function_privilege('anon', 'public.reverse_candidates(jsonb)', 'execute'), false);
select pg_temp.expect('authenticated cannot call the queue', has_function_privilege('authenticated', 'public.reverse_subtitle_work(jsonb)', 'execute'), false);
select pg_temp.expect('service role calls the source', has_function_privilege('service_role', 'public.reverse_candidates(jsonb)', 'execute'), true);
