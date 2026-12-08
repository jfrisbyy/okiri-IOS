-- 0018_follows.sql
--
-- FOR REVIEW ONLY — not applied by any automation. Apply after 0014 (it redefines
-- three of its functions) and after 0017, once the `follows` Edge Function and the
-- FE-22 versions of `feed`, `ingest` and `news_ingest` are ready to deploy.
--
-- FE-22 (docs/feed-engine-build-plan.md §2.13, FE-22; pass-3 notes, 7 December 2026
-- evening, "Follow what you like"; 8 December 2026, "Following an outlet narrows
-- searches to that outlet's domain"). Learners follow YouTube channels (which covers
-- artists), news outlets (their domains) and topic nodes. Follows are Okiri's own,
-- private list: never a YouTube subscription, never shown to anyone.
--
--  1. `user_follows`: one row per (user, target language, kind, ref), with an
--     unfollow kept as a tombstone (`removed_at`) so every device of the account
--     learns of it. Own-row RLS for reads and deletes; writes go through the
--     `follows` function (`apply_user_follows`, newest change wins).
--  2. `channels.follower_count` (kept by a trigger, used for curation priority and
--     to poll followed channels), `discovered_via = 'follow'`, and the review
--     queue ordered by followers first.
--  3. `videos.visibility` ('all' | 'followers'): a video polled from a followed
--     channel that the owner has not approved is admitted for its followers only;
--     approving the channel opens its videos to everyone. The client read policy,
--     the v1 `feed_candidates` and `search_pool` serve 'all' only; `feed_v2_eligible`
--     serves follower-only items to requests that follow the channel.
--  4. `followed_channels`: channels learners follow, outside the approved pool,
--     which `ingest` polls like approved ones.
--  5. `channel_language_links` (owner-curated): a creator's channel in another
--     language → their channel in a target language, offered when a learner tries
--     to follow the other-language one.
--  6. `feed_candidates_v2`: the `follows` source goes round-robin across followed
--     entities (each channel, each followed topic node), newest first.
--  7. `news_demand_top('outlet')` also counts followed outlets (one hit per follower
--     per day of the window), so news search narrows to them as domain filters even
--     when no recent request asked for news.
--
-- Access: `user_follows` own rows (select, delete); everything else is service role
-- only (the Edge Functions).
--
-- Rollback (nothing outside FE-22 depends on it): drop `apply_user_follows`,
-- `followed_channels`, `channel_language_links`, `user_follows` and its trigger
-- function, the two channel/video triggers, `videos.visibility` and
-- `channels.follower_count`; re-apply 0003's read policy, 0002's `feed_candidates`
-- and `search_pool`, and 0014's `feed_v2_eligible`, `feed_candidates_v2` and
-- `news_demand_top`; restore the `discovered_via` check without 'follow'.

begin;

-- ---------------------------------------------------------------------------
-- 1. user_follows (§2.13): keyed by user and target language.
create table if not exists public.user_follows (
  user_id    uuid not null references auth.users (id) on delete cascade,
  language   text not null references public.languages (code),
  kind       text not null check (kind in ('channel', 'outlet', 'topic')),
  ref        text not null,
  label      text not null default '' check (length(label) <= 80),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  removed_at timestamptz,                                   -- set: an unfollow (tombstone)
  primary key (user_id, language, kind, ref),
  constraint user_follows_ref_check check (
       (kind = 'channel' and ref ~ '^UC[A-Za-z0-9_-]{22}$')
    or (kind = 'outlet'  and ref ~ '^[a-z0-9][a-z0-9.-]{0,98}[a-z0-9]$' and position('.' in ref) > 0)
    or (kind = 'topic'   and ref ~ '^[1-9][0-9]{0,8}$'))
);
create index if not exists user_follows_active_idx on public.user_follows (kind, ref) where removed_at is null;

alter table public.user_follows enable row level security;
drop policy if exists user_follows_own_read on public.user_follows;
create policy user_follows_own_read on public.user_follows for select to authenticated using (user_id = auth.uid());
drop policy if exists user_follows_own_delete on public.user_follows;
create policy user_follows_own_delete on public.user_follows for delete to authenticated using (user_id = auth.uid());
revoke all on public.user_follows from anon, authenticated;
grant select, delete on public.user_follows to authenticated;

-- ---------------------------------------------------------------------------
-- 2. channels: follower counts and follow discovery.
alter table public.channels add column if not exists follower_count integer not null default 0 check (follower_count >= 0);
alter table public.channels drop constraint if exists channels_discovered_via_check;
alter table public.channels add constraint channels_discovered_via_check
  check (discovered_via in ('chart', 'channel', 'search_bank', 'user_search', 'owner', 'follow'));
create index if not exists channels_followed_poll_idx
  on public.channels (language, last_polled_at nulls first)
  where follower_count > 0 and status = 'pending';

-- The follower count of every channel a follow row touches (active follows only).
create or replace function public.user_follows_count_channels()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  refs text[] := '{}';
  r text;
begin
  if tg_op in ('UPDATE', 'DELETE') and old.kind = 'channel' then refs := refs || old.ref; end if;
  if tg_op in ('INSERT', 'UPDATE') and new.kind = 'channel' then refs := refs || new.ref; end if;
  foreach r in array refs loop
    update public.channels c
       set follower_count = (select count(distinct f.user_id) from public.user_follows f
                             where f.kind = 'channel' and f.ref = r and f.removed_at is null)
     where c.id = r;
  end loop;
  return null;
end;
$$;
drop trigger if exists user_follows_count_channels on public.user_follows;
create trigger user_follows_count_channels
  after insert or update or delete on public.user_follows
  for each row execute function public.user_follows_count_channels();

-- Owner review: followed channels first (curation priority), then as before.
create or replace view public.channel_review_queue
with (security_invoker = true) as
select c.id,
       c.title,
       c.custom_url,
       'https://www.youtube.com/channel/' || c.id as url,
       c.country,
       c.default_language,
       c.subscriber_count,
       c.video_count,
       c.discovered_via,
       c.created_at,
       count(v.id) as pool_videos,
       count(v.id) filter (where v.audio_match = 'target') as pool_videos_french_audio,
       mode() within group (order by v.estimated_band) as typical_band,
       array_agg(distinct v.topic) filter (where v.topic is not null) as pool_topics,
       c.follower_count
from public.channels c
left join public.videos v on v.channel_id = c.id
where c.status = 'pending'
group by c.id
order by c.follower_count desc, count(v.id) desc, c.subscriber_count desc nulls last;
revoke all on public.channel_review_queue from anon, authenticated;

-- ---------------------------------------------------------------------------
-- 3. videos.visibility: follower-only items from followed, unapproved channels.
alter table public.videos add column if not exists visibility text not null default 'all'
  check (visibility in ('all', 'followers'));
create index if not exists videos_followers_idx on public.videos (channel_id) where visibility = 'followers';

-- Polled uploads (`source = 'channel'`) of a channel the owner has not approved
-- arrive only because learners follow it: they are for its followers until approval.
create or replace function public.videos_follow_visibility()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  if new.source = 'channel' and new.channel_id is not null
     and not exists (select 1 from public.channels c where c.id = new.channel_id and c.status = 'approved') then
    new.visibility := 'followers';
  end if;
  return new;
end;
$$;
drop trigger if exists videos_follow_visibility on public.videos;
create trigger videos_follow_visibility
  before insert on public.videos
  for each row execute function public.videos_follow_visibility();

-- Approving a channel opens its follower-only videos to everyone.
create or replace function public.channels_open_follower_videos()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  if new.status = 'approved' and old.status is distinct from 'approved' then
    update public.videos set visibility = 'all' where channel_id = new.id and visibility = 'followers';
  end if;
  return null;
end;
$$;
drop trigger if exists channels_open_follower_videos on public.channels;
create trigger channels_open_follower_videos
  after update of status on public.channels
  for each row execute function public.channels_open_follower_videos();

-- Clients read the ready pool, minus follower-only items (0003 + FE-22).
drop policy if exists "Clients read the ready pool" on public.videos;
create policy "Clients read the ready pool"
  on public.videos
  for select
  to anon, authenticated
  using (pool_status = 'ready' and visibility = 'all');

-- ---------------------------------------------------------------------------
-- 4. Followed channels outside the approved pool, for `ingest` to poll.
create or replace view public.followed_channels
with (security_invoker = true) as
select c.id, c.language, c.status, c.follower_count, c.uploads_playlist_id, c.last_polled_at, c.newest_upload_at
from public.channels c
where c.follower_count > 0 and c.status = 'pending';
revoke all on public.followed_channels from anon, authenticated;

-- ---------------------------------------------------------------------------
-- 5. Owner-curated links: a creator's channel → their channel in a target language.
create table if not exists public.channel_language_links (
  channel_id        text not null check (channel_id ~ '^UC[A-Za-z0-9_-]{22}$'),
  language          text not null references public.languages (code),
  linked_channel_id text not null check (linked_channel_id ~ '^UC[A-Za-z0-9_-]{22}$'),
  linked_title      text check (linked_title is null or length(linked_title) <= 100),
  created_at        timestamptz not null default now(),
  primary key (channel_id, language),
  check (linked_channel_id <> channel_id)
);
alter table public.channel_language_links enable row level security;
revoke all on public.channel_language_links from anon, authenticated;

-- ---------------------------------------------------------------------------
-- 1b. The `follows` function's write: newest change wins per follow, unfollows are
-- tombstones, expired tombstones go, and a newly followed channel the pool does not
-- know yet is proposed as 'pending' (discovered_via 'follow') so ingest polls it.
-- Returns the caller's whole list for the language. Keyed by the verified user id
-- the function passes (service role only).
create or replace function public.apply_user_follows(p_user_id uuid, p_language text, p_rows jsonb, p_tombstone_days integer)
returns table (kind text, ref text, label text, created_at timestamptz, updated_at timestamptz, removed_at timestamptz)
language plpgsql
security definer
set search_path = public
as $$
#variable_conflict use_column
begin
  insert into public.channels as c (id, title, language, status, discovered_via)
  select r.ref, nullif(left(coalesce(r.label, ''), 100), ''), p_language, 'pending', 'follow'
  from jsonb_to_recordset(coalesce(p_rows, '[]'::jsonb)) as r(kind text, ref text, label text, removed_at timestamptz)
  where r.kind = 'channel' and r.removed_at is null and r.ref ~ '^UC[A-Za-z0-9_-]{22}$'
  on conflict (id) do nothing;

  insert into public.user_follows as f (user_id, language, kind, ref, label, created_at, updated_at, removed_at)
  select p_user_id, p_language, r.kind, r.ref, left(coalesce(r.label, ''), 80), r.created_at, r.updated_at, r.removed_at
  from jsonb_to_recordset(coalesce(p_rows, '[]'::jsonb))
       as r(kind text, ref text, label text, created_at timestamptz, updated_at timestamptz, removed_at timestamptz)
  on conflict (user_id, language, kind, ref) do update
    set label      = case when excluded.label <> '' then excluded.label else f.label end,
        created_at = least(f.created_at, excluded.created_at),
        updated_at = excluded.updated_at,
        removed_at = excluded.removed_at
    where f.updated_at < excluded.updated_at
       or (f.updated_at = excluded.updated_at and excluded.removed_at is not null and f.removed_at is null);

  delete from public.user_follows d
   where d.user_id = p_user_id and d.language = p_language
     and d.removed_at is not null and d.removed_at < now() - make_interval(days => greatest(p_tombstone_days, 1));

  return query
    select f.kind, f.ref, f.label, f.created_at, f.updated_at, f.removed_at
    from public.user_follows f
    where f.user_id = p_user_id and f.language = p_language
    order by f.created_at, f.kind, f.ref;
end;
$$;

-- ---------------------------------------------------------------------------
-- 3b. Eligibility with the follower-only rule (0014's, plus the visibility clause).
create or replace function public.feed_v2_eligible(p jsonb)
returns setof public.videos
language sql
stable
set search_path = public
as $$
  select v.*
  from public.videos v
  where v.pool_status = 'ready'
    and v.language = p ->> 'language'
    and v.kind = any (array(select jsonb_array_elements_text(coalesce(p -> 'kinds', '[]'::jsonb))))
    and v.metadata_refreshed_at > now() - make_interval(days => coalesce((p ->> 'metadataDays')::int, 30))
    and v.is_embeddable
    and not v.is_age_restricted
    and (v.audio_match = 'target' or v.transcript_status = 'native')
    and (v.band_rank is null or v.band_rank between (p ->> 'bandLo')::int and (p ->> 'bandHi')::int)
    and (v.variety is null
         or v.variety = any (array(select jsonb_array_elements_text(coalesce(p -> 'allowedVarieties', '[]'::jsonb)))))
    and not (v.id = any (array(select jsonb_array_elements_text(coalesce(p -> 'exclude', '[]'::jsonb)))))
    and not (coalesce(v.channel_id, '') = any (array(select jsonb_array_elements_text(coalesce(p -> 'blockedCreators', '[]'::jsonb)))))
    and not exists (
      select 1 from public.item_topics it
      where it.item_id = v.id
        and it.topic_id = any (array(select (jsonb_array_elements_text(coalesce(p -> 'blockedTopics', '[]'::jsonb)))::int))
    )
    -- FE-22: an item admitted only because a learner follows its channel (a channel
    -- outside the approved pool) is served to that channel's followers only.
    and (v.visibility = 'all'
         or coalesce(v.channel_id, '') = any (array(select jsonb_array_elements_text(coalesce(p -> 'followChannels', '[]'::jsonb)))))
    and (p ->> 'userId' is null or not exists (
      select 1 from public.user_seen s
      where s.user_id = (p ->> 'userId')::uuid
        and s.language = v.language
        and s.item_id = 'yt:' || v.id
        and (s.completed or s.last_seen > now() - make_interval(days => coalesce((p ->> 'seenDays')::int, 30)))
    ));
$$;

-- ---------------------------------------------------------------------------
-- 6. feed_candidates_v2 (0014's, with the round-robin `follows` source).
create or replace function public.feed_candidates_v2(p jsonb)
returns table (
  source text, source_score double precision,
  id text, kind text, topic text, title text, channel_id text, channel_title text,
  duration_seconds integer, thumbnail_url text, published_at timestamptz, audio_match text,
  requires_target_transcript boolean, clip_start double precision, clip_end double precision,
  estimated_band text, difficulty_score real, words_per_second real,
  lemma_ids integer[], lemma_counts smallint[], lemma_bands smallint[], form_map jsonb,
  syllables_per_second real, lex_stats jsonb, starter_band text, learner_friendly boolean,
  topics jsonb, item_counts jsonb, channel_counts jsonb
)
language sql
stable
set search_path = public
as $$
  with
  prm as (
    select
      p ->> 'band'                                                   as band,
      coalesce((p ->> 'k')::float8, 20)                              as k,
      coalesce((p ->> 'halfLifeHours')::float8, 168)                 as half_life,
      coalesce((p ->> 'undatedFreshness')::float8, 0.25)             as undated,
      coalesce((p ->> 'seed')::bigint, 0)                            as seed,
      coalesce((p ->> 'trialImpressions')::int, 50)                  as trial,
      coalesce((p ->> 'freshHours')::int, 72)                        as fresh_hours,
      coalesce((p ->> 'trendingHours')::int, 48)                     as trending_hours,
      coalesce((p ->> 'starter')::boolean, false)                    as starter,
      array(select jsonb_array_elements_text(coalesce(p -> 'followChannels', '[]'::jsonb)))        as follow_channels,
      array(select (jsonb_array_elements_text(coalesce(p -> 'followTopics', '[]'::jsonb)))::int)  as follow_topics,
      array(select (jsonb_array_elements_text(coalesce(p -> 'adjacent', '[]'::jsonb)))::int)      as adjacent,
      array(select (jsonb_array_elements_text(coalesce(p -> 'explore', '[]'::jsonb)))::int)       as explore,
      array(select (jsonb_array_elements_text(coalesce(p -> 'search', '[]'::jsonb)))::int)        as search,
      array(select (jsonb_array_elements_text(coalesce(p -> 'learningLemmaIds', '[]'::jsonb)))::int) as lemmas
  ),
  lim as (
    select
      coalesce((p -> 'limits' ->> 'follows')::int, 0)  as follows,
      coalesce((p -> 'limits' ->> 'starter')::int, 0)  as starter,
      coalesce((p -> 'limits' ->> 'interest')::int, 0) as interest,
      coalesce((p -> 'limits' ->> 'adjacent')::int, 0) as adjacent,
      coalesce((p -> 'limits' ->> 'trending')::int, 0) as trending,
      coalesce((p -> 'limits' ->> 'fresh')::int, 0)    as fresh,
      coalesce((p -> 'limits' ->> 'explore')::int, 0)  as explore,
      coalesce((p -> 'limits' ->> 'search')::int, 0)   as search,
      coalesce((p -> 'limits' ->> 'vocab')::int, 0)    as vocab
  ),
  interest_nodes as (
    select (e ->> 'id')::int as topic_id, (e ->> 'a')::float8 as a
    from jsonb_array_elements(coalesce(p -> 'interest', '[]'::jsonb)) e
  ),
  el as materialized (
    select * from public.feed_v2_eligible(p)
  ),
  sc as materialized (
    select e.id, e.kind, e.channel_id, e.published_at, e.starter_band, e.lemma_ids,
           coalesce(st.impressions, 0) as n_imp,
           (coalesce(st.completions, 0) + prm.k * coalesce((p -> 'priorComplete' ->> e.kind)::float8, 0.35))
             / (coalesce(st.impressions, 0) + prm.k)                                  as completion,
           case when e.published_at is null then prm.undated
                else greatest(prm.undated * 0.5,
                              exp(-ln(2) * extract(epoch from (now() - e.published_at)) / 3600.0 / prm.half_life)) end as fresh
    from el e
    cross join prm
    left join public.item_stats st
      on st.item_id = 'yt:' || e.id and st.language = e.language and st.level_band = prm.band
  ),
  tagged as materialized (
    select it.item_id, it.topic_id, it.weight from public.item_topics it where it.item_id in (select sc.id from sc)
  ),
  followed as (
    select distinct t.item_id from tagged t cross join prm where t.topic_id = any (prm.follow_topics)
  ),
  item_topic_json as (
    select t.item_id, jsonb_agg(jsonb_build_object('id', t.topic_id, 'w', t.weight) order by t.weight desc) as topics
    from tagged t group by t.item_id
  ),
  -- FE-22: round-robin across the followed entities (each channel, each followed
  -- topic node), newest first within each, so one prolific follow never fills the
  -- quota. The score is the round (1, 1/2, 1/3, …) plus a little freshness, so the
  -- caller can restore this order (`_shared/follows.ts` orderFollowRows).
  follow_topic_of as (
    select t.item_id, min(t.topic_id) as topic_id
    from tagged t cross join prm
    where t.topic_id = any (prm.follow_topics)
    group by t.item_id
  ),
  follow_hits as (
    select sc.id, sc.fresh, sc.published_at, sc.completion,
           case when sc.channel_id = any (prm.follow_channels) then 'c:' || sc.channel_id
                else 't:' || ft.topic_id::text end as entity
    from sc
    cross join prm
    left join follow_topic_of ft on ft.item_id = sc.id
    where sc.channel_id = any (prm.follow_channels) or ft.item_id is not null
  ),
  follow_ranked as (
    select h.*, row_number() over (partition by h.entity order by h.published_at desc nulls last, h.completion desc, h.id) as rn
    from follow_hits h
  ),
  s_follows as (
    select 'follows'::text as source, r.id, 1.0 / r.rn + 0.001 * r.fresh as score
    from follow_ranked r
    order by r.rn, r.published_at desc nulls last, r.completion desc, r.id
    limit (select follows from lim)
  ),
  s_starter as (
    select 'starter'::text, sc.id, sc.completion
    from sc, prm
    where prm.starter and sc.starter_band = prm.band
    order by sc.completion desc, public.feed_v2_hash01(sc.id, prm.seed)
    limit (select starter from lim)
  ),
  s_interest as (
    select 'interest'::text, sc.id, max(t.weight * i.a) * sc.completion * (0.5 + 0.5 * sc.fresh) as score
    from sc
    join tagged t on t.item_id = sc.id
    join interest_nodes i on i.topic_id = t.topic_id
    group by sc.id, sc.completion, sc.fresh
    order by score desc, sc.id
    limit (select interest from lim)
  ),
  s_adjacent as (
    select 'adjacent'::text, sc.id, max(t.weight) * sc.completion as score
    from sc
    join tagged t on t.item_id = sc.id
    cross join prm
    where t.topic_id = any (prm.adjacent)
    group by sc.id, sc.completion
    order by score desc, sc.id
    limit (select adjacent from lim)
  ),
  window_stats as (
    select h.item_id,
           sum(h.impressions) as n, sum(h.completions) as c, sum(h.shares) as sh, sum(h.saves) as sv
    from public.item_stats_hourly h, prm
    where h.language = p ->> 'language'
      and h.level_band = prm.band
      and h.hour >= now() - make_interval(hours => prm.trending_hours)
    group by h.item_id
  ),
  s_trending as (
    select 'trending'::text, sc.id,
           (w.c + prm.k * coalesce((p -> 'priorComplete' ->> sc.kind)::float8, 0.35)) / (w.n + prm.k)
           + 2.0 * (w.sh + prm.k * 0.01) / (w.n + prm.k)
           + 1.5 * (w.sv + prm.k * 0.02) / (w.n + prm.k) as score
    from sc
    cross join prm
    join window_stats w on w.item_id = 'yt:' || sc.id
    where w.n > 0
    order by score desc, sc.id
    limit (select trending from lim)
  ),
  s_fresh as (
    select 'fresh'::text, sc.id, sc.fresh
    from sc
    cross join prm
    join public.channels c on c.id = sc.channel_id and c.status = 'approved'
    where sc.published_at > now() - make_interval(hours => prm.fresh_hours)
    order by sc.published_at desc, sc.id
    limit (select fresh from lim)
  ),
  explore_items as (
    select distinct sc.id, sc.n_imp, sc.completion
    from sc
    join tagged t on t.item_id = sc.id
    cross join prm
    where t.topic_id = any (prm.explore)
  ),
  explore_median as (
    select coalesce(percentile_cont(0.5) within group (order by completion), 0) as m from explore_items
  ),
  s_explore as (
    select 'explore'::text, x.id,
           case when x.n_imp < prm.trial then public.feed_v2_hash01(x.id, prm.seed) else x.completion end as score
    from explore_items x, prm, explore_median em
    where x.n_imp < prm.trial or x.completion >= em.m
    order by (x.n_imp < prm.trial) desc, score desc, x.id
    limit (select explore from lim)
  ),
  s_search as (
    select 'search'::text, sc.id, max(t.weight) * sc.completion as score
    from sc
    join tagged t on t.item_id = sc.id
    cross join prm
    where t.topic_id = any (prm.search)
    group by sc.id, sc.completion
    order by score desc, sc.id
    limit (select search from lim)
  ),
  s_vocab as (
    select 'vocab'::text, sc.id,
           (select count(*) from unnest(sc.lemma_ids) x where x = any (prm.lemmas))::float8 as score
    from sc, prm
    where cardinality(prm.lemmas) > 0 and sc.lemma_ids && prm.lemmas
    order by score desc, sc.completion desc, sc.id
    limit (select vocab from lim)
  ),
  nominated as (
    select * from s_follows
    union all select * from s_starter
    union all select * from s_interest
    union all select * from s_adjacent
    union all select * from s_trending
    union all select * from s_fresh
    union all select * from s_explore
    union all select * from s_search
    union all select * from s_vocab
  )
  select n.source, n.score,
         v.id, v.kind, v.topic, v.title, v.channel_id, v.channel_title, v.duration_seconds, v.thumbnail_url,
         v.published_at, v.audio_match, v.requires_target_transcript, v.clip_start, v.clip_end,
         v.estimated_band, v.difficulty_score, v.words_per_second,
         v.lemma_ids, v.lemma_counts, v.lemma_bands, v.form_map, v.syllables_per_second, v.lex_stats,
         v.starter_band, v.learner_friendly,
         coalesce(tj.topics, '[]'::jsonb),
         (select jsonb_build_object('impressions', st.impressions, 'completions', st.completions, 'fastSkips', st.fast_skips,
                                    'likes', st.likes, 'saves', st.saves, 'shares', st.shares, 'notInterested', st.not_interested)
            from public.item_stats st
            where st.item_id = 'yt:' || v.id and st.language = v.language and st.level_band = p ->> 'band'),
         (select jsonb_build_object('impressions', cs.impressions, 'completions', cs.completions, 'fastSkips', cs.fast_skips,
                                    'likes', cs.likes, 'saves', cs.saves, 'shares', cs.shares, 'notInterested', cs.not_interested)
            from public.channel_stats cs
            where cs.channel_id = v.channel_id and cs.language = v.language and cs.level_band = p ->> 'band')
  from nominated n
  join el v on v.id = n.id
  left join item_topic_json tj on tj.item_id = v.id;
$$;

-- ---------------------------------------------------------------------------
-- 3c. The v1 path and pool search never serve follower-only items (0002's, plus one clause each).
create or replace function public.feed_candidates(
  p_language text, p_kinds text[], p_band_lo smallint, p_band_hi smallint,
  p_exclude text[], p_muted_topics text[], p_limit integer
) returns table (
  id text, kind text, topic text, title text, channel_id text, channel_title text,
  duration_seconds integer, thumbnail_url text, published_at timestamptz, audio_match text,
  requires_target_transcript boolean, clip_start double precision, clip_end double precision,
  clip_method text, estimated_band text, band_rank smallint, difficulty_score real,
  words_per_second real
)
language sql
volatile -- random() sampling
set search_path = public
as $$
  with eligible as (
    select v.*
    from public.videos v
    where v.pool_status = 'ready'
      and v.language = p_language
      and v.kind = any (p_kinds)
      and v.visibility = 'all'   -- FE-22: follower-only items never reach the v1 path
      and (v.band_rank is null or v.band_rank between p_band_lo and p_band_hi)
      and not (v.id = any (coalesce(p_exclude, '{}')))
      and not (v.topic = any (coalesce(p_muted_topics, '{}')))
  ),
  fresh as (
    select * from eligible order by published_at desc nulls last limit greatest(p_limit / 2, 1)
  ),
  sampled as (
    select * from eligible e
    where e.id not in (select f.id from fresh f)
    order by random()
    limit greatest(p_limit - (select count(*) from fresh), 0)
  ),
  chosen as (select * from fresh union all select * from sampled)
  select c.id, c.kind, c.topic, c.title, c.channel_id, c.channel_title, c.duration_seconds,
         c.thumbnail_url, c.published_at, c.audio_match, c.requires_target_transcript,
         c.clip_start, c.clip_end, c.clip_method, c.estimated_band, c.band_rank,
         c.difficulty_score, c.words_per_second
  from chosen c;
$$;

create or replace function public.search_pool(p_language text, p_query text, p_limit integer)
returns table (
  id text, kind text, topic text, title text, channel_id text, channel_title text,
  duration_seconds integer, thumbnail_url text, published_at timestamptz, audio_match text,
  requires_target_transcript boolean, clip_start double precision, clip_end double precision,
  clip_method text, estimated_band text, band_rank smallint, difficulty_score real,
  words_per_second real
)
language sql
stable
set search_path = public
as $$
  select v.id, v.kind, v.topic, v.title, v.channel_id, v.channel_title, v.duration_seconds,
         v.thumbnail_url, v.published_at, v.audio_match, v.requires_target_transcript,
         v.clip_start, v.clip_end, v.clip_method, v.estimated_band, v.band_rank,
         v.difficulty_score, v.words_per_second
  from public.videos v
  where v.pool_status = 'ready'
    and v.language = p_language
    and v.visibility = 'all'   -- FE-22: follower-only items are not searchable
    and v.search_tsv @@ websearch_to_tsquery('french'::regconfig, p_query)
  order by ts_rank(v.search_tsv, websearch_to_tsquery('french'::regconfig, p_query)) desc,
           v.published_at desc nulls last
  limit greatest(least(p_limit, 50), 0);
$$;

-- ---------------------------------------------------------------------------
-- 7. News demand: followed outlets count too (one hit per follower per day of the window).
create or replace function public.news_demand_top(p_since_days integer, p_kind text, p_limit integer)
returns table (ref text, hits bigint)
language sql
stable
set search_path = public
as $$
  select x.ref, sum(x.hits)::bigint
  from (
    select d.ref, d.hits::bigint as hits
    from public.news_demand d
    where d.kind = p_kind and d.day >= current_date - p_since_days
    union all
    select f.ref, count(distinct f.user_id)::bigint * greatest(p_since_days, 1)
    from public.user_follows f
    where p_kind = 'outlet' and f.kind = 'outlet' and f.removed_at is null
    group by f.ref
  ) x
  group by x.ref
  order by 2 desc, 1
  limit p_limit;
$$;

-- ---------------------------------------------------------------------------
-- Grants: service role only, except the learner's own follow rows (above).
revoke execute on function public.user_follows_count_channels() from public, anon, authenticated;
revoke execute on function public.videos_follow_visibility() from public, anon, authenticated;
revoke execute on function public.channels_open_follower_videos() from public, anon, authenticated;
revoke execute on function public.apply_user_follows(uuid, text, jsonb, integer) from public, anon, authenticated;
revoke execute on function public.feed_v2_eligible(jsonb) from public, anon, authenticated;
revoke execute on function public.feed_candidates_v2(jsonb) from public, anon, authenticated;
revoke execute on function public.feed_candidates(text, text[], smallint, smallint, text[], text[], integer) from public, anon, authenticated;
revoke execute on function public.search_pool(text, text, integer) from public, anon, authenticated;
revoke execute on function public.news_demand_top(integer, text, integer) from public, anon, authenticated;
grant execute on function public.apply_user_follows(uuid, text, jsonb, integer) to service_role;
grant execute on function public.feed_v2_eligible(jsonb) to service_role;
grant execute on function public.feed_candidates_v2(jsonb) to service_role;
grant execute on function public.feed_candidates(text, text[], smallint, smallint, text[], text[], integer) to service_role;
grant execute on function public.search_pool(text, text, integer) to service_role;
grant execute on function public.news_demand_top(integer, text, integer) to service_role;
grant select, insert, update, delete on public.user_follows, public.channel_language_links to service_role;
grant select on public.followed_channels to service_role;

commit;
