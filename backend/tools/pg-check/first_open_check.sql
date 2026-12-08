-- Wave 5 (first open): assertions on migration 0029 (run by run_first_open_check.sh).
-- Synthetic data only: placeholder headlines and ids, no target-language text.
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

-- Originals: discover pieces and a story, each breaking at most one rule; one news story.
create or replace function pg_temp.original(p_id text, p_kind text, p_topics int[], p_expires timestamptz default null,
                                            p_url text default 'https://en.example.org/page') returns void
language sql as $$
  insert into public.originals (id, kind, language, headline, body, provenance, topic_ids, expires_at)
  values (p_id::uuid, p_kind, 'en', 'Headline ' || right(p_id, 2), 'notes',
          jsonb_build_object('origin', 'web_research', 'url', p_url,
                             'sources', jsonb_build_array(jsonb_build_object('url', p_url, 'host', 'en.example.org', 'title', null, 'shareAlike', false))),
          p_topics, p_expires);
$$;

select pg_temp.original('00000000-0000-4000-8000-0000000000d1', 'discover', '{44}');               -- ready, interesting
select pg_temp.original('00000000-0000-4000-8000-0000000000d2', 'discover', '{22}');               -- ready
select pg_temp.original('00000000-0000-4000-8000-0000000000d3', 'discover', '{45}');               -- no version yet
select pg_temp.original('00000000-0000-4000-8000-0000000000d4', 'discover', '{31}');               -- blocked topic
select pg_temp.original('00000000-0000-4000-8000-0000000000d5', 'discover', '{44}', now() - interval '1 day');  -- expired
select pg_temp.original('00000000-0000-4000-8000-0000000000d6', 'discover', '{21}');               -- excluded by the request
select pg_temp.original('00000000-0000-4000-8000-0000000000d7', 'discover', '{21}');               -- seen recently
select pg_temp.original('00000000-0000-4000-8000-0000000000d8', 'story', '{21}', null, 'https://okiri.example.org/s');  -- a story
select pg_temp.original('00000000-0000-4000-8000-0000000000e1', 'news', '{44}');                   -- news: never this source

create or replace function pg_temp.params(p_lang text, p_extra jsonb default '{}'::jsonb) returns jsonb language sql as $$
  select jsonb_build_object('language', p_lang, 'level', 'A1', 'kinds', '["discover","story"]'::jsonb,
    'userId', '11111111-1111-4111-8111-111111111111', 'exclude', '["00000000-0000-4000-8000-0000000000d6"]'::jsonb,
    'interestTopics', '[44]'::jsonb, 'blockedTopics', '[31]'::jsonb, 'seenDays', 30, 'seed', 7, 'limit', 20) || p_extra;
$$;

do $$
declare l text;
begin
  foreach l in array array['fr', 'xx'] loop
    insert into public.original_level_versions (original_id, language, level, status, headline, paragraphs)
    select id::uuid, l, 'A1', 'ready', 'V ' || right(id, 2), '["p1","p2"]'::jsonb
    from unnest(array['00000000-0000-4000-8000-0000000000d1', '00000000-0000-4000-8000-0000000000d2',
                      '00000000-0000-4000-8000-0000000000d6', '00000000-0000-4000-8000-0000000000d7',
                      '00000000-0000-4000-8000-0000000000d8', '00000000-0000-4000-8000-0000000000e1']) as id
    on conflict do nothing;
    -- A version at another level is not this request's.
    insert into public.original_level_versions (original_id, language, level, status, headline, paragraphs)
    values ('00000000-0000-4000-8000-0000000000d3', l, 'B1', 'ready', 'V B1', '["p"]'::jsonb) on conflict do nothing;
    insert into public.user_seen (user_id, language, item_id, first_seen, last_seen, times, completed)
    values ('11111111-1111-4111-8111-111111111111', l, 'news:00000000-0000-4000-8000-0000000000d7:' || l || ':A1', now(), now(), 1, false)
    on conflict do nothing;

    perform pg_temp.expect(l || ' discover: eligible pieces only (no news, blocked, expired, excluded or seen)',
      array(select right(original_id, 2) from public.discover_candidates_v2(pg_temp.params(l)) order by original_id),
      array['d1', 'd2', 'd3', 'd8']);
    perform pg_temp.expect(l || ' discover: ready versions first, the interesting one leading; unready last',
      (select array_agg(right(original_id, 2)) from public.discover_candidates_v2(pg_temp.params(l)))[1],
      'd1');
    perform pg_temp.expect(l || ' discover: the unready piece comes after every ready one',
      (select array_agg(right(original_id, 2)) from public.discover_candidates_v2(pg_temp.params(l)))[4],
      'd3');
    perform pg_temp.expect(l || ' discover: a version at another level is not served',
      (select version_headline from public.discover_candidates_v2(pg_temp.params(l)) where right(original_id, 2) = 'd3'), null::text);
    perform pg_temp.expect(l || ' discover: the row carries its version, source page and host',
      (select version_headline || '|' || source_url || '|' || source_host from public.discover_candidates_v2(pg_temp.params(l))
       where right(original_id, 2) = 'd1'), 'V d1|https://en.example.org/page|en.example.org');
    perform pg_temp.expect(l || ' discover: kinds narrow the source',
      (select count(*) from public.discover_candidates_v2(pg_temp.params(l, '{"kinds": ["discover"]}')) where kind = 'story')::int, 0);
    perform pg_temp.expect(l || ' discover: the limit holds',
      (select count(*) from public.discover_candidates_v2(pg_temp.params(l, '{"limit": 2}')))::int, 2);
    perform pg_temp.expect(l || ' discover: a guest (no user) is not filtered by anyone''s seen list',
      (select count(*) from public.discover_candidates_v2(pg_temp.params(l, '{"userId": null}')) where right(original_id, 2) = 'd7')::int, 1);
    perform pg_temp.expect(l || ' discover: the order is stable for a seed',
      array(select original_id from public.discover_candidates_v2(pg_temp.params(l))),
      array(select original_id from public.discover_candidates_v2(pg_temp.params(l))));
  end loop;
end $$;

-- A completed piece is never served again, however long ago.
update public.user_seen set last_seen = now() - interval '90 days', completed = true
  where item_id like 'news:00000000-0000-4000-8000-0000000000d7:%';
select pg_temp.expect('discover: a completed piece stays out',
  (select count(*) from public.discover_candidates_v2(pg_temp.params('fr')) where right(original_id, 2) = 'd7')::int, 0);
update public.user_seen set completed = false
  where item_id like 'news:00000000-0000-4000-8000-0000000000d7:%';
select pg_temp.expect('discover: seen long ago and not completed comes back',
  (select count(*) from public.discover_candidates_v2(pg_temp.params('fr')) where right(original_id, 2) = 'd7')::int, 1);

-- Tone flags: before the news package's column exists every flag reads true.
select pg_temp.expect('tone: no column yet → true',
  (select bool_and(tone_ok) from public.original_tone_flags(array['00000000-0000-4000-8000-0000000000e1', '00000000-0000-4000-8000-0000000000d1'])), true);
select pg_temp.expect('tone: unknown ids return nothing',
  (select count(*) from public.original_tone_flags(array['not-an-id']))::int, 0);
alter table public.originals add column if not exists tone_ok boolean;
update public.originals set tone_ok = false where id = '00000000-0000-4000-8000-0000000000e1';
select pg_temp.expect('tone: the column, once there, is read',
  (select tone_ok from public.original_tone_flags(array['00000000-0000-4000-8000-0000000000e1'])), false);
select pg_temp.expect('tone: null reads as true',
  (select tone_ok from public.original_tone_flags(array['00000000-0000-4000-8000-0000000000d1'])), true);

-- The starter review view.
insert into public.videos (id, title, language, audio_match, duration_seconds, is_short, kind, topic, source, pool_status,
                           estimated_band, metadata_refreshed_at, transcript_status, starter_band, is_age_restricted, is_embeddable)
values ('STARTERa1xx', 'T a1', 'fr', 'target', 30, true, 'short', 'music', 'channel', 'ready', 'A1', now(), 'native', null, false, true),
       ('STARTERtag1', 'T tag', 'fr', 'target', 40, true, 'short', 'music', 'channel', 'ready', 'B1', now(), 'native', 'A2', false, true),
       ('STARTERlong', 'T long', 'fr', 'target', 400, false, 'clip', 'music', 'channel', 'ready', 'A1', now(), 'native', null, false, true),
       ('STARTERhard', 'T hard', 'fr', 'target', 30, true, 'short', 'music', 'channel', 'ready', 'B2', now(), 'native', null, false, true)
on conflict do nothing;
select pg_temp.expect('starter view: short easy or tagged videos only',
  array(select id from public.starter_review_queue order by id), array['STARTERa1xx', 'STARTERtag1']);

-- Grants: service role only.
select pg_temp.expect('grants: anon cannot run discover_candidates_v2',
  has_function_privilege('anon', 'public.discover_candidates_v2(jsonb)', 'execute'), false);
select pg_temp.expect('grants: authenticated cannot run discover_candidates_v2',
  has_function_privilege('authenticated', 'public.discover_candidates_v2(jsonb)', 'execute'), false);
select pg_temp.expect('grants: service role runs discover_candidates_v2',
  has_function_privilege('service_role', 'public.discover_candidates_v2(jsonb)', 'execute'), true);
select pg_temp.expect('grants: authenticated cannot run original_tone_flags',
  has_function_privilege('authenticated', 'public.original_tone_flags(text[])', 'execute'), false);
select pg_temp.expect('grants: anon cannot read the starter view',
  has_table_privilege('anon', 'public.starter_review_queue', 'select'), false);
select pg_temp.expect('grants: authenticated cannot read the starter view',
  has_table_privilege('authenticated', 'public.starter_review_queue', 'select'), false);
select pg_temp.expect('grants: service role reads the starter view',
  has_table_privilege('service_role', 'public.starter_review_queue', 'select'), true);
