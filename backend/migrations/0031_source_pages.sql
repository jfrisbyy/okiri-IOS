-- 0031 — Source pages (wave 5; pass 3 notes, 8 December 2026: "Source pages", "Moments inside episodes",
-- "On demand, not mirrored", "Every source gets a page; only checked content shows").
-- FOR REVIEW: applied only by the lead / owner. Additive and re-runnable: no column, row or table is
-- dropped. One existing function is redefined, behaviour-preserving (`enrich_queue`, which only gains a
-- first ordering key). Depends on 0002 (videos, channels, rejected_videos, quota_ledger), 0009
-- (item_topics), 0011 (originals, daily_counters), 0014 (original_level_versions, starter_band,
-- learner_friendly), 0026 (videos.region_*, unplayable_reports) and 0030 (videos.pool_role,
-- video_ai_subtitles): apply after 0030.
--
-- A source's page (the `source` function, `_shared/source_page*.ts`) is created only when someone opens
-- it. Nothing here holds learner or install data: no user id, no install id, no IP. Account and install
-- deletion (delete_user_data / delete_install_data) are unchanged.
--
--   1. `source_pages`: the on-demand cache of a YouTube channel's page — its profile (name, picture,
--      subscriber count, description) and its uploads as YouTube returned them (only the fields the
--      feed's checks read), the next page's token, when it was fetched (fresh 24 h; refreshed on open
--      when stale) and last opened. RLS on, no client policy: only the service role reads or writes it.
--      Rows not opened for 30 days are pruned daily.
--   2. `videos.first_played_at`: when a page video was first played. A page video enters the shared
--      pool only on its first play (`upsert_pool_videos`, source 'channel'); this column tells enrich to
--      do its paid work (transcript, level, moments) on played videos first.
--   3. `enrich_queue` (0002) re-created with `first_played_at is not null` as its first ordering key;
--      everything else as before.
--   4. `source_videos(p jsonb)`: a channel's videos in the checked pool for one target language — ready
--      or queued, target audio (or native captions), embeddable, not age-restricted, not made for kids,
--      fresh metadata, playable in the learner's country and not reported unplayable (the rules of
--      `feed_v2_eligible`, 0026) — plus the channel's reverse videos with a ready subtitle version in the
--      target (0030). No seen filter and no follower-only filter: a page shows the source's checked
--      content. Service role only.
--   5. `source_upload_exclusions(p jsonb)`: of a list of video ids, those the pool rejected
--      (`rejected_videos`) or learners reported unplayable (the same thresholds). Service role only.
--   6. `source_news_items(p jsonb)`: an outlet's live stories with their level version at the learner's
--      level (the row shape of `news_candidates_v2`, so the feed's item builder reads it). Service role only.
--
-- Spend: YouTube units are booked under ledger kind 'source_page' by `try_reserve_youtube_units` (0002)
-- with the source pages' own daily cap; the ingest function leaves the unspent reserve alone. Per-install
-- and per-IP caps use `consume_anon_allowance` (0027); the global first-play cap `consume_daily_counter` (0011).
--
-- Rollback: unschedule 'okiri-prune-source-pages'; drop functions source_news_items, source_upload_exclusions,
-- source_videos, prune_source_pages; drop table source_pages; re-create enrich_queue as 0002 left it;
-- alter table videos drop column first_played_at. (Destructive: the owner runs it by hand, never this file.)

begin;

-- ---------------------------------------------------------------------------
-- 1. The on-demand cache.
create table if not exists public.source_pages (
  kind             text not null check (kind in ('video')),
  source_id        text not null check (source_id ~ '^UC[A-Za-z0-9_-]{22}$'),
  -- { title, pictureUrl, subscriberCount, description }
  profile          jsonb not null default '{}'::jsonb
                   check (jsonb_typeof(profile) = 'object' and pg_column_size(profile) <= 8192),
  -- The uploads as YouTube returned them (snippet subset, contentDetails, statistics.viewCount, status,
  -- topicDetails), newest first; re-judged by the feed's checks on every open, per target language.
  uploads          jsonb not null default '[]'::jsonb
                   check (jsonb_typeof(uploads) = 'array' and jsonb_array_length(uploads) <= 400),
  next_page_token  text check (next_page_token is null or length(next_page_token) <= 200),
  fetched_at       timestamptz,
  opened_at        timestamptz not null default now(),
  created_at       timestamptz not null default now(),
  primary key (kind, source_id)
);
create index if not exists source_pages_opened_idx on public.source_pages (opened_at);

alter table public.source_pages enable row level security;
revoke all on public.source_pages from anon, authenticated;

create or replace function public.prune_source_pages(p_older_than interval default interval '30 days')
returns integer
language sql
set search_path = public
as $$
  with d as (delete from public.source_pages where opened_at < now() - p_older_than returning 1)
  select count(*)::integer from d;
$$;

-- ---------------------------------------------------------------------------
-- 2. First play.
alter table public.videos add column if not exists first_played_at timestamptz;
create index if not exists videos_first_played_idx on public.videos (first_played_at)
  where first_played_at is not null and pool_status = 'candidate';

-- ---------------------------------------------------------------------------
-- 3. enrich_queue: played page videos first, then exactly 0002's order.
create or replace function public.enrich_queue(p_limit integer, p_include_shorts boolean)
returns setof public.videos
language sql
stable
set search_path = public
as $$
  select v.*
  from public.videos v
  left join public.channels c on c.id = v.channel_id
  where v.pool_status = 'candidate'
    and v.transcript_status in ('pending', 'retry')
    and (v.next_transcript_attempt_at is null or v.next_transcript_attempt_at <= now())
    and (p_include_shorts or v.kind = 'clip')
  order by (v.first_played_at is not null) desc,
           (c.status = 'approved') desc nulls last,
           (v.audio_match = 'target') desc,
           (v.source = 'user_search') desc,
           v.published_at desc nulls last
  limit greatest(p_limit, 0);
$$;

-- ---------------------------------------------------------------------------
-- 4. A channel's checked pool videos for one target language.
create or replace function public.source_videos(p jsonb)
returns table (
  id text, kind text, topic text, title text, channel_id text, channel_title text, duration_seconds integer,
  thumbnail_url text, published_at timestamptz, view_count bigint, audio_match text, requires_target_transcript boolean,
  clip_start double precision, clip_end double precision, estimated_band text, difficulty_score real,
  words_per_second real, starter_band text, learner_friendly boolean, topics jsonb, pool_status text, pool_role text
)
language sql
stable
set search_path = public
as $$
  select v.id, v.kind, v.topic, v.title, v.channel_id, v.channel_title, v.duration_seconds, v.thumbnail_url,
         v.published_at, v.view_count, v.audio_match, v.requires_target_transcript, v.clip_start, v.clip_end,
         v.estimated_band, v.difficulty_score, v.words_per_second, v.starter_band, v.learner_friendly,
         coalesce((select jsonb_agg(jsonb_build_object('id', t.topic_id, 'w', t.weight) order by t.weight desc)
                   from public.item_topics t where t.item_id = v.id), '[]'::jsonb),
         v.pool_status, v.pool_role
  from public.videos v
  where v.channel_id = p ->> 'channelId'
    and v.pool_status in ('ready', 'candidate')
    and (
      (v.pool_role = 'target'
       and v.language = p ->> 'language'
       and (v.audio_match = 'target' or v.transcript_status = 'native'))
      or
      (v.pool_role = 'reverse'
       and p ->> 'native' is not null
       and v.language = p ->> 'native'
       and v.language is distinct from p ->> 'language'
       and exists (
         select 1 from public.video_ai_subtitles s
         where s.video_id = v.id and s.lang = p ->> 'language' and s.status = 'ready'
           and s.variant = any (array(select jsonb_array_elements_text(coalesce(p -> 'variants', '["simple","natural"]'::jsonb))))
       ))
    )
    and v.metadata_refreshed_at > now() - make_interval(days => coalesce((p ->> 'metadataDays')::int, 30))
    and v.is_embeddable
    and not v.is_age_restricted
    and coalesce(v.made_for_kids, false) = false
    and not (v.region_allowed is not null and cardinality(v.region_allowed) = 0)
    and (p ->> 'country' is null
         or ((v.region_blocked is null or not ((p ->> 'country') = any (v.region_blocked)))
             and (v.region_allowed is null or (p ->> 'country') = any (v.region_allowed))))
    and not exists (
      select 1
      from public.unplayable_reports r
      where r.video_id = v.id
        and r.last_at > now() - make_interval(days => coalesce((p ->> 'unplayableDays')::int, 30))
      having count(distinct r.install_id) filter (
               where r.code = any (array(select (jsonb_array_elements_text(coalesce(p -> 'unplayableGlobalCodes', '[100]'::jsonb)))::int))
             ) >= coalesce((p ->> 'unplayableMinInstalls')::int, 2)
          or count(distinct r.install_id) filter (
               where p ->> 'country' is not null
                 and r.country = p ->> 'country'
                 and r.code = any (array(select (jsonb_array_elements_text(coalesce(p -> 'unplayableCountryCodes', '[2,100,101,150]'::jsonb)))::int))
             ) >= coalesce((p ->> 'unplayableMinInstalls')::int, 2)
    )
  order by v.published_at desc nulls last, v.id
  limit least(greatest(coalesce((p ->> 'limit')::int, 200), 0), 400);
$$;

-- ---------------------------------------------------------------------------
-- 5. Uploads a page must not list: rejected by the pool, or reported unplayable.
create or replace function public.source_upload_exclusions(p jsonb)
returns table (id text)
language sql
stable
set search_path = public
as $$
  with ids as (
    select distinct x as id from jsonb_array_elements_text(coalesce(p -> 'ids', '[]'::jsonb)) x limit 400
  )
  select i.id
  from ids i
  where exists (select 1 from public.rejected_videos rv where rv.id = i.id)
     or exists (
       select 1
       from public.unplayable_reports r
       where r.video_id = i.id
         and r.last_at > now() - make_interval(days => coalesce((p ->> 'unplayableDays')::int, 30))
       having count(distinct r.install_id) filter (
                where r.code = any (array(select (jsonb_array_elements_text(coalesce(p -> 'unplayableGlobalCodes', '[100]'::jsonb)))::int))
              ) >= coalesce((p ->> 'unplayableMinInstalls')::int, 2)
           or count(distinct r.install_id) filter (
                where p ->> 'country' is not null
                  and r.country = p ->> 'country'
                  and r.code = any (array(select (jsonb_array_elements_text(coalesce(p -> 'unplayableCountryCodes', '[2,100,101,150]'::jsonb)))::int))
              ) >= coalesce((p ->> 'unplayableMinInstalls')::int, 2)
     );
$$;

-- ---------------------------------------------------------------------------
-- 6. An outlet's live stories at the learner's level (news_candidates_v2's row shape, bucket 'intl').
create or replace function public.source_news_items(p jsonb)
returns table (
  bucket text, source_score double precision, original_id text, source_language text, source_headline text,
  published_at timestamptz, countries text[], topic_ids integer[], outlet_id text, outlet_name text, url text,
  images jsonb, version_headline text, version_paragraphs jsonb, version_lex jsonb
)
language sql
stable
set search_path = public
as $$
  select 'intl'::text,
         case when o.published_at is null then 0.25
              else exp(-ln(2) * extract(epoch from (now() - o.published_at)) / 3600.0 / 36.0) end,
         o.id::text, o.language, o.headline, o.published_at, o.countries, o.topic_ids, o.outlet_id,
         o.provenance ->> 'outletName', o.provenance ->> 'url', o.images,
         v.headline, v.paragraphs, v.lex
  from public.originals o
  left join public.original_level_versions v
    on v.original_id = o.id and v.language = p ->> 'language' and v.level = p ->> 'level' and v.status = 'ready'
  where o.kind = 'news'
    and o.outlet_id = p ->> 'outletId'
    and (o.expires_at is null or o.expires_at > now())
  order by o.published_at desc nulls last, o.id
  limit least(greatest(coalesce((p ->> 'limit')::int, 30), 0), 100);
$$;

revoke execute on function public.source_videos(jsonb) from public, anon, authenticated;
revoke execute on function public.source_upload_exclusions(jsonb) from public, anon, authenticated;
revoke execute on function public.source_news_items(jsonb) from public, anon, authenticated;
revoke execute on function public.prune_source_pages(interval) from public, anon, authenticated;
revoke execute on function public.enrich_queue(integer, boolean) from public, anon, authenticated;
grant execute on function public.source_videos(jsonb) to service_role;
grant execute on function public.source_upload_exclusions(jsonb) to service_role;
grant execute on function public.source_news_items(jsonb) to service_role;
grant execute on function public.prune_source_pages(interval) to service_role;
grant execute on function public.enrich_queue(integer, boolean) to service_role;

-- Daily housekeeping (pg_cron is enabled by 0005). Unscheduled first so re-running is safe.
do $$
begin
  if exists (select 1 from pg_extension where extname = 'pg_cron') then
    perform cron.unschedule(jobid) from cron.job where jobname = 'okiri-prune-source-pages';
    perform cron.schedule('okiri-prune-source-pages', '41 3 * * *', $c$select public.prune_source_pages()$c$);
  end if;
end;
$$;

commit;
