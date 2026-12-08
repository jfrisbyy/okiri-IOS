-- Task #35: assertions on migration 0023 (run by run_official_check.sh).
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
insert into auth.users (id) values ('11111111-1111-4111-8111-111111111111') on conflict do nothing;

-- One item as the marketing publisher sends it.
create or replace function pg_temp.item(p_lang text, p_id text, p_account text, p_video text, p_short boolean,
                                        p_level text, p_rights text, p_in_app boolean, p_published timestamptz,
                                        p_status text default 'live', p_expires timestamptz default null) returns void
language sql as $$
  select public.upsert_official_item(jsonb_build_object(
    'language', p_lang, 'marketingItemId', p_id, 'account', p_account, 'marketingType', 'viral',
    'videoId', p_video, 'channelId', 'UCofficial000000000000aa', 'durationSeconds', case when p_short then 30 else 420 end,
    'isShort', p_short, 'title', 'Title ' || p_id, 'level', p_level, 'topics', '[{"id": 1, "w": 1}]'::jsonb,
    'rightsTier', p_rights, 'inApp', p_in_app, 'status', p_status, 'publishedAt', p_published, 'expiresAt', p_expires));
$$;

-- The request shape `_shared/official_accounts.ts` plans.
create or replace function pg_temp.params(p_lang text, p_followed text[] default '{}', p_exclude text[] default '{}',
                                          p_user text default null, p_kinds text[] default array['short', 'clip'])
returns jsonb language sql as $$
  select jsonb_build_object('language', p_lang, 'levels', jsonb_build_array('A1', 'A2', 'B1'),
    'kinds', to_jsonb(p_kinds), 'accounts', jsonb_build_array('okiri', 'news', 'sports', 'stories'),
    'followed', to_jsonb(p_followed), 'rights', jsonb_build_array('original', 'licensed', 'clip_commentary'),
    'exclude', to_jsonb(p_exclude), 'userId', p_user, 'seenDays', 30, 'limit', 50);
$$;

do $$
declare lang text;
begin
  foreach lang in array array['fr', 'xx'] loop
    perform pg_temp.item(lang, 'a1', 'okiri', 'vidOkiri001', true, 'A2', 'original', true, now() - interval '3 hours');
    perform pg_temp.item(lang, 'a2', 'news', 'vidNews0001', true, 'B1', 'clip_commentary', true, now() - interval '2 hours');
    perform pg_temp.item(lang, 'a3', 'sports', 'vidSport001', false, null, 'licensed', true, now() - interval '1 hour');
    -- Each of these breaks exactly one rule.
    perform pg_temp.item(lang, 'b1', 'okiri', 'vidNotInApp', true, 'A2', 'original', false, now() - interval '1 hour');
    perform pg_temp.item(lang, 'b2', 'okiri', 'vidMusic001', true, 'A2', 'copyrighted_music', true, now() - interval '1 hour');
    perform pg_temp.item(lang, 'b3', 'okiri', 'vidTooHard1', true, 'C1', 'original', true, now() - interval '1 hour');
    perform pg_temp.item(lang, 'b4', 'okiri', 'vidExpired1', true, 'A2', 'original', true, now() - interval '9 days', 'live', now() - interval '1 day');
    perform pg_temp.item(lang, 'b5', 'okiri', 'vidWithdrwn', true, 'A2', 'original', true, now() - interval '1 hour', 'withdrawn');
    perform pg_temp.item(lang, 'b6', 'unknown', 'vidUnknown1', true, 'A2', 'original', true, now() - interval '1 hour');
    perform pg_temp.item(lang, 'b7', 'okiri', 'vidFuture01', true, 'A2', 'original', true, now() + interval '1 day');
  end loop;
end $$;

select pg_temp.expect('fr: eligible rows, newest first',
  (select string_agg(video_id, ',' order by ord) from (
     select video_id, row_number() over () as ord from public.official_candidates(pg_temp.params('fr'))) t),
  'vidSport001,vidNews0001,vidOkiri001');
select pg_temp.expect('xx: the same rules in the synthetic language',
  (select count(*) from public.official_candidates(pg_temp.params('xx')))::int, 3);
select pg_temp.expect('followed accounts first',
  (select video_id from public.official_candidates(pg_temp.params('fr', array['okiri'])) limit 1), 'vidOkiri001');
select pg_temp.expect('kinds: shorts only',
  (select count(*) from public.official_candidates(pg_temp.params('fr', '{}', '{}', null, array['short'])))::int, 2);
select pg_temp.expect('kinds: clips only',
  (select string_agg(video_id, ',') from public.official_candidates(pg_temp.params('fr', '{}', '{}', null, array['clip']))),
  'vidSport001');
select pg_temp.expect('excluded ids stay out',
  (select count(*) from public.official_candidates(pg_temp.params('fr', '{}', array['yt:vidNews0001'])))::int, 2);

-- Seen within the window, and completed long ago, both stay out for that learner only.
insert into public.user_seen (user_id, language, item_id, first_seen, last_seen, times, completed) values
  ('11111111-1111-4111-8111-111111111111', 'fr', 'yt:vidOkiri001', now() - interval '1 day', now() - interval '1 day', 1, false),
  ('11111111-1111-4111-8111-111111111111', 'fr', 'yt:vidSport001', now() - interval '90 days', now() - interval '90 days', 1, true),
  ('11111111-1111-4111-8111-111111111111', 'fr', 'yt:vidNews0001', now() - interval '60 days', now() - interval '60 days', 1, false);
select pg_temp.expect('seen recently and completed stay out; seen long ago comes back',
  (select string_agg(video_id, ',') from public.official_candidates(
     pg_temp.params('fr', '{}', '{}', '11111111-1111-4111-8111-111111111111'))), 'vidNews0001');
select pg_temp.expect('another learner is not affected',
  (select count(*) from public.official_candidates(pg_temp.params('fr')))::int, 3);

-- A re-publish updates in place; a withdrawal takes the item out and stamps the time.
select pg_temp.item('fr', 'a1', 'okiri', 'vidOkiri001', true, 'A1', 'original', true, now() - interval '3 hours');
select pg_temp.expect('re-publish keeps one row',
  (select count(*) from public.official_items where language = 'fr' and marketing_item_id = 'a1')::int, 1);
select pg_temp.expect('re-publish updates the level',
  (select level from public.official_items where language = 'fr' and marketing_item_id = 'a1'), 'A1');
select pg_temp.item('fr', 'a2', 'news', 'vidNews0001', true, 'B1', 'clip_commentary', true, now() - interval '2 hours', 'withdrawn');
select pg_temp.expect('withdrawn is stamped',
  (select withdrawn_at is not null from public.official_items where language = 'fr' and marketing_item_id = 'a2'), true);
select pg_temp.expect('withdrawn leaves the candidates',
  (select count(*) from public.official_candidates(pg_temp.params('fr')) where video_id = 'vidNews0001')::int, 0);
select pg_temp.expect('xx untouched by fr withdrawal',
  (select count(*) from public.official_candidates(pg_temp.params('xx')) where video_id = 'vidNews0001')::int, 1);

-- One video maps to one item per language.
do $$
begin
  perform pg_temp.item('fr', 'dup', 'okiri', 'vidOkiri001', true, 'A2', 'original', true, now());
  raise exception 'FAIL duplicate video accepted';
exception when unique_violation then raise notice 'ok   one item per video and language';
end $$;

-- Access: service role only.
select pg_temp.expect('anon cannot read the table', has_table_privilege('anon', 'public.official_items', 'select'), false);
select pg_temp.expect('authenticated cannot read the table', has_table_privilege('authenticated', 'public.official_items', 'select'), false);
select pg_temp.expect('anon cannot call candidates', has_function_privilege('anon', 'public.official_candidates(jsonb)', 'execute'), false);
select pg_temp.expect('authenticated cannot upsert', has_function_privilege('authenticated', 'public.upsert_official_item(jsonb)', 'execute'), false);
select pg_temp.expect('service role can call candidates', has_function_privilege('service_role', 'public.official_candidates(jsonb)', 'execute'), true);
