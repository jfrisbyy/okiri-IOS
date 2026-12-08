-- FE-22: assertions on migration 0018 (run by run_follows_check.sh).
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
insert into auth.users (id) values
  ('11111111-1111-4111-8111-111111111111'), ('22222222-2222-4222-8222-222222222222')
on conflict do nothing;
insert into public.channels (id, title, language, status) values
  ('UCapproved0000000000000a', 'Approved', 'fr', 'approved')
on conflict do nothing;

-- One follow row as the `follows` function sends it.
create or replace function pg_temp.row(p_kind text, p_ref text, p_updated timestamptz, p_removed boolean default false,
                                       p_label text default 'Label') returns jsonb language sql as $$
  select jsonb_build_object('kind', p_kind, 'ref', p_ref, 'label', p_label, 'created_at', p_updated,
                            'updated_at', p_updated, 'removed_at', case when p_removed then p_updated else null end);
$$;

create or replace function pg_temp.apply(p_user text, p_language text, p_rows jsonb) returns setof public.user_follows
language sql as $$
  select p_user::uuid, p_language, a.kind, a.ref, a.label, a.created_at, a.updated_at, a.removed_at
  from public.apply_user_follows(p_user::uuid, p_language, p_rows, 90) a;
$$;

create or replace function pg_temp.video(p_id text, p_language text, p_channel text, p_source text,
                                         p_published timestamptz) returns void language sql as $$
  insert into public.videos (id, title, language, audio_match, duration_seconds, is_short, kind, topic, source, pool_status,
                             band_rank, estimated_band, channel_id, channel_title, published_at, metadata_refreshed_at,
                             transcript_status, is_age_restricted, is_embeddable)
  values (p_id, 'T ' || p_id, p_language, 'target', 300, false, 'clip', 'sports', p_source, 'ready',
          2, 'A2', p_channel, 'Ch', p_published, now() - interval '1 day', 'native', false, true);
$$;

create or replace function pg_temp.params(p_language text, p_extra jsonb default '{}'::jsonb) returns jsonb language sql as $$
  select jsonb_build_object(
    'language', p_language, 'kinds', jsonb_build_array('short', 'clip'), 'band', 'A2', 'bandLo', 1, 'bandHi', 3,
    'userId', null, 'exclude', '[]'::jsonb, 'blockedTopics', '[]'::jsonb, 'blockedCreators', '[]'::jsonb,
    'followChannels', '[]'::jsonb, 'followTopics', '[]'::jsonb, 'interest', '[]'::jsonb,
    'adjacent', '[]'::jsonb, 'explore', '[]'::jsonb, 'search', '[]'::jsonb, 'learningLemmaIds', '[]'::jsonb,
    'starter', false, 'allowedVarieties', '[]'::jsonb,
    'limits', jsonb_build_object('follows', 10),
    'seenDays', 30, 'metadataDays', 30, 'freshHours', 72, 'trendingHours', 48, 'trialImpressions', 50, 'halfLifeHours', 168,
    'undatedFreshness', 0.25, 'k', 20, 'priorComplete', jsonb_build_object('short', 0.45, 'clip', 0.35), 'seed', 42) || p_extra;
$$;

do $$
declare
  l text;
  u1 text := '11111111-1111-4111-8111-111111111111';
  u2 text := '22222222-2222-4222-8222-222222222222';
  ch_a text;
  ch_b text;
  t0 timestamptz := now() - interval '1 hour';
  n integer;
  ids text[];
  i integer;
begin
  foreach l in array array['fr', 'xx'] loop
    ch_a := 'UCfollowA' || l || '0000000000000';
    -- 1. A first follow: stored, and the unknown channel is proposed for review.
    perform pg_temp.expect(l || ' follow: one active row',
      (select count(*) from pg_temp.apply(u1, l, jsonb_build_array(pg_temp.row('channel', ch_a, t0, false, 'Chan A')))
        where removed_at is null)::int, 1);
    perform pg_temp.expect(l || ' follow: unknown channel proposed as pending from a follow',
      (select status || '/' || discovered_via from public.channels where id = ch_a), 'pending/follow');
    perform pg_temp.expect(l || ' follow: the follower is counted',
      (select follower_count from public.channels where id = ch_a), 1);
    perform pg_temp.apply(u2, l, jsonb_build_array(pg_temp.row('channel', ch_a, t0)));
    perform pg_temp.expect(l || ' follow: a second learner raises the count',
      (select follower_count from public.channels where id = ch_a), 2);

    -- 2. Newest change wins; a tie goes to the unfollow; tombstones stay for other devices.
    perform pg_temp.apply(u1, l, jsonb_build_array(pg_temp.row('channel', ch_a, t0 - interval '1 minute', true)));
    perform pg_temp.expect(l || ' merge: an older unfollow is ignored',
      (select removed_at is null from public.user_follows where user_id = u1::uuid and language = l and ref = ch_a), true);
    perform pg_temp.apply(u2, l, jsonb_build_array(pg_temp.row('channel', ch_a, t0, true)));
    perform pg_temp.expect(l || ' merge: an unfollow at the same instant wins',
      (select removed_at is not null from public.user_follows where user_id = u2::uuid and language = l and ref = ch_a), true);
    perform pg_temp.expect(l || ' count: the unfollow lowers the count at once',
      (select follower_count from public.channels where id = ch_a), 1);
    perform pg_temp.apply(u2, l, jsonb_build_array(pg_temp.row('channel', ch_a, t0 + interval '1 minute')));
    perform pg_temp.expect(l || ' merge: a newer re-follow wins over the tombstone',
      (select removed_at is null from public.user_follows where user_id = u2::uuid and language = l and ref = ch_a), true);

    -- 3. Outlets and topics; refs are checked.
    perform pg_temp.apply(u1, l, jsonb_build_array(pg_temp.row('outlet', 'news.example', t0), pg_temp.row('topic', '1203', t0)));
    perform pg_temp.expect(l || ' kinds: channel, outlet and topic rows',
      (select count(*) from public.user_follows where user_id = u1::uuid and language = l and removed_at is null)::int, 3);
    begin
      perform pg_temp.apply(u1, l, jsonb_build_array(pg_temp.row('outlet', 'no-dot', t0)));
      raise exception 'FAIL % refs: an outlet without a domain was stored', l;
    exception when check_violation then raise notice 'ok   % refs: an outlet must be a domain', l;
    end;
    begin
      perform pg_temp.apply(u1, l, jsonb_build_array(pg_temp.row('topic', '0', t0)));
      raise exception 'FAIL % refs: topic 0 was stored', l;
    exception when check_violation then raise notice 'ok   % refs: a topic must be a positive node id', l;
    end;

    -- 4. Expired tombstones go on the next write.
    insert into public.user_follows (user_id, language, kind, ref, label, created_at, updated_at, removed_at)
    values (u1::uuid, l, 'topic', '12', '', now() - interval '200 days', now() - interval '100 days', now() - interval '100 days');
    perform pg_temp.apply(u1, l, '[]'::jsonb);
    perform pg_temp.expect(l || ' tombstones: older than the window are purged',
      (select count(*) from public.user_follows where user_id = u1::uuid and language = l and ref = '12')::int, 0);
  end loop;

  -- 4b. One learner following a channel in two target languages is one follower.
  perform pg_temp.apply(u1, 'xx', jsonb_build_array(pg_temp.row('channel', 'UCfollowAfr0000000000000', t0)));
  perform pg_temp.expect('count: a learner is one follower across languages',
    (select follower_count from public.channels where id = 'UCfollowAfr0000000000000'), 2);

  -- 5. Follower-only visibility (per language).
  foreach l in array array['fr', 'xx'] loop
    ch_a := 'UCfollowA' || l || '0000000000000';
    perform pg_temp.video('FA' || l || '0000001', l, ch_a, 'channel', now() - interval '3 days');      -- polled: followers only
    perform pg_temp.video('FS' || l || '0000001', l, ch_a, 'search_bank', now() - interval '3 days');  -- found by search: everyone
    perform pg_temp.video('AP' || l || '0000001', l, 'UCapproved0000000000000a', 'channel', now() - interval '3 days');
    perform pg_temp.expect(l || ' visibility: polled from a followed, unapproved channel',
      (select visibility from public.videos where id = 'FA' || l || '0000001'), 'followers');
    perform pg_temp.expect(l || ' visibility: found by search stays public',
      (select visibility from public.videos where id = 'FS' || l || '0000001'), 'all');
    perform pg_temp.expect(l || ' visibility: an approved channel''s uploads are public',
      (select visibility from public.videos where id = 'AP' || l || '0000001'), 'all');
    perform pg_temp.expect(l || ' eligible: a non-follower never gets the follower-only item',
      (select count(*) from public.feed_v2_eligible(pg_temp.params(l)) where id = 'FA' || l || '0000001')::int, 0);
    perform pg_temp.expect(l || ' eligible: a follower gets it',
      (select count(*) from public.feed_v2_eligible(pg_temp.params(l, jsonb_build_object('followChannels', jsonb_build_array(ch_a))))
        where id = 'FA' || l || '0000001')::int, 1);
    perform pg_temp.expect(l || ' v1: follower-only items never reach the v1 path',
      (select count(*) from public.feed_candidates(l, array['clip'], 1::smallint, 3::smallint, '{}', '{}', 50)
        where id = 'FA' || l || '0000001')::int, 0);
    perform pg_temp.expect(l || ' v1: public items still do',
      (select count(*) from public.feed_candidates(l, array['clip'], 1::smallint, 3::smallint, '{}', '{}', 50)
        where id = 'FS' || l || '0000001')::int, 1);
  end loop;

  -- 6. Round-robin across follows: B has five newer uploads, A one older; two slots give one each.
  foreach l in array array['fr', 'xx'] loop
    ch_a := 'UCfollowA' || l || '0000000000000';
    ch_b := 'UCfollowB' || l || '0000000000000';
    perform pg_temp.apply(u1, l, jsonb_build_array(pg_temp.row('channel', ch_b, now())));
    for i in 1..5 loop
      perform pg_temp.video('FB' || l || lpad(i::text, 7, '0'), l, ch_b, 'search_bank', now() - make_interval(hours => i));
    end loop;
    ids := array(select c.id from public.feed_candidates_v2(pg_temp.params(l, jsonb_build_object(
             'followChannels', jsonb_build_array(ch_a, ch_b), 'limits', jsonb_build_object('follows', 2)))) c
           where c.source = 'follows' order by c.source_score desc, c.id);
    perform pg_temp.expect(l || ' follows: round-robin, one per followed channel', ids,
      array['FB' || l || '0000001', 'FA' || l || '0000001']);
    perform pg_temp.expect(l || ' follows: the second round scores below the first',
      (select max(c.source_score) < 1 from public.feed_candidates_v2(pg_temp.params(l, jsonb_build_object(
         'followChannels', jsonb_build_array(ch_a, ch_b), 'limits', jsonb_build_object('follows', 6)))) c
       where c.source = 'follows' and c.channel_id = ch_b and c.id <> 'FB' || l || '0000001'), true);
  end loop;

  -- 7. Followed outlets feed news search planning.
  perform pg_temp.expect('news: a followed outlet is in the outlet demand',
    (select hits from public.news_demand_top(7, 'outlet', 10) where ref = 'news.example'), 7::bigint);
  perform pg_temp.expect('news: country demand is unchanged by follows',
    (select count(*) from public.news_demand_top(7, 'country', 10))::int, 0);
end $$;

-- 8. Own-row access and the client read policy.
set role authenticated;
select set_config('request.jwt.claim.sub', '22222222-2222-4222-8222-222222222222', false);
do $$ begin
  perform pg_temp.expect('rls: a learner reads only their own follows',
    (select count(distinct user_id) from public.user_follows)::int, 1);
  perform pg_temp.expect('rls: clients never read follower-only items',
    (select count(*) from public.videos where visibility = 'followers')::int, 0);
end $$;
reset role;
select set_config('request.jwt.claim.sub', '', false);
set role anon;
do $$ begin
  perform pg_temp.expect('rls: anon reads no follows', (select count(*) from public.user_follows)::int, 0);
exception when insufficient_privilege then raise notice 'ok   rls: anon has no access to follows';
end $$;
reset role;

-- 9. Approval opens the channel's follower-only items to everyone.
update public.channels set status = 'approved' where id = 'UCfollowAfr0000000000000';
do $$ begin
  perform pg_temp.expect('approval: follower-only items become public',
    (select count(*) from public.videos where channel_id = 'UCfollowAfr0000000000000' and visibility = 'followers')::int, 0);
  perform pg_temp.expect('approval: the channel leaves followed_channels',
    (select count(*) from public.followed_channels where id = 'UCfollowAfr0000000000000')::int, 0);
  perform pg_temp.expect('followed_channels: a followed, pending channel is polled',
    (select count(*) from public.followed_channels where id = 'UCfollowBfr0000000000000')::int, 1);
end $$;
