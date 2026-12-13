-- 0073. One hard eligibility floor for old inventory as well as fresh admissions.
-- No row is deleted here. This is independent of the held 0024 cleanup and 0036 paging.
-- 0018, 0026, 0030 and 0031 RPCs keep their signatures, caller privileges and sort order.
-- Service-role calls bypass RLS, so they need the same checks as direct client reads.
begin;

create or replace function public.video_publicly_playable(v public.videos)
returns boolean language sql stable as $$
  select (v.privacy_status = 'public') is true
     and v.is_embeddable
     and not v.is_age_restricted
     and v.made_for_kids is not true
     and (v.region_allowed is null or cardinality(v.region_allowed) > 0)
     and v.metadata_refreshed_at <= now()
     and v.metadata_refreshed_at > now() - interval '30 days';
$$;
revoke execute on function public.video_publicly_playable(public.videos) from public;
grant execute on function public.video_publicly_playable(public.videos) to anon, authenticated, service_role;

-- The signed-in transcript route must check live eligibility too, including on a cache hit.
-- Unlike the public player-mode setting, a positive answer is never cached per instance.
create or replace function public.can_serve_video_transcript(p_video_id text)
returns boolean language sql stable set search_path = public as $$
  select exists (
    select 1 from public.videos v
    where v.id = p_video_id and v.pool_role = 'target' and v.pool_status in ('candidate','ready')
      and public.video_publicly_playable(v)
      and public.store_mode_allows_captions(v.id)
  );
$$;
revoke execute on function public.can_serve_video_transcript(text) from public, anon, authenticated;
grant execute on function public.can_serve_video_transcript(text) to service_role;

alter policy "Clients read the ready pool" on public.videos
  using (pool_status = 'ready' and visibility = 'all' and public.video_publicly_playable(videos));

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
    where public.video_publicly_playable(v)
      and v.pool_status = 'ready'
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
  where public.video_publicly_playable(v)
    and v.pool_status = 'ready'
    and v.language = p_language
    and v.visibility = 'all'   -- FE-22: follower-only items are not searchable
    and v.search_tsv @@ websearch_to_tsquery('french'::regconfig, p_query)
  order by ts_rank(v.search_tsv, websearch_to_tsquery('french'::regconfig, p_query)) desc,
           v.published_at desc nulls last
  limit greatest(least(p_limit, 50), 0);
$$;

create or replace function public.feed_v2_eligible(p jsonb)
returns setof public.videos
language sql
stable
set search_path = public
as $$
  select v.*
  from public.videos v
  where public.video_publicly_playable(v)
    and v.pool_status = 'ready'
    and v.language = p ->> 'language'
    and v.kind = any (array(select jsonb_array_elements_text(coalesce(p -> 'kinds', '[]'::jsonb))))
    and v.metadata_refreshed_at > now() - make_interval(days => coalesce((p ->> 'metadataDays')::int, 30))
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
    ))
    -- 0026: never a video YouTube will not play for this learner. An empty allow-list plays
    -- nowhere; otherwise, with a known country, the blocked list must not name it and an
    -- allow-list must. No country (old apps, no header) = no region filtering.
    and (p ->> 'country' is null
         or ((v.region_blocked is null or not ((p ->> 'country') = any (v.region_blocked)))
             and (v.region_allowed is null or (p ->> 'country') = any (v.region_allowed))))
    -- 0026: nor a video learners reported unplayable: `unplayableMinInstalls` distinct installs
    -- within `unplayableDays` with a global code (any country), or with a country code from
    -- this learner's country (CONFIG.availability; defaults 2, 30, {100,101,150}, {2,100,101,150}).
    and not exists (
      select 1
      from public.unplayable_reports r
      where r.video_id = v.id
        and r.last_at > now() - make_interval(days => coalesce((p ->> 'unplayableDays')::int, 30))
      having count(distinct r.install_id) filter (
               where r.code = any (array(select (jsonb_array_elements_text(coalesce(p -> 'unplayableGlobalCodes', '[100,101,150]'::jsonb)))::int))
             ) >= coalesce((p ->> 'unplayableMinInstalls')::int, 2)
          or count(distinct r.install_id) filter (
               where p ->> 'country' is not null
                 and r.country = p ->> 'country'
                 and r.code = any (array(select (jsonb_array_elements_text(coalesce(p -> 'unplayableCountryCodes', '[2,100,101,150]'::jsonb)))::int))
             ) >= coalesce((p ->> 'unplayableMinInstalls')::int, 2)
    );
$$;

create or replace function public.reverse_candidates(p jsonb)
returns table (
  id text, title text, topic text, channel_id text, channel_title text, duration_seconds integer,
  thumbnail_url text, published_at timestamptz, source_score double precision
)
language sql
stable
set search_path = public
as $$
  select v.id, v.title, v.topic, v.channel_id, v.channel_title, v.duration_seconds, v.thumbnail_url, v.published_at,
         least(1.0, ln(1.0 + greatest(coalesce(v.view_count, 0), 0)::double precision) / 20.0) as source_score
  from public.videos v
  where public.video_publicly_playable(v)
    and v.pool_role = 'reverse' and v.pool_status = 'ready'
    and v.language = p ->> 'native'
    and v.language is distinct from p ->> 'language'
    and v.metadata_refreshed_at > now() - make_interval(days => coalesce((p ->> 'metadataDays')::int, 30))
    and exists (
      select 1 from public.video_ai_subtitles s
      where s.video_id = v.id
        and s.lang = p ->> 'language'
        and s.status = 'ready'
        and s.updated_at > now() - interval '30 days' and s.updated_at <= now()
        and s.variant = any (array(select jsonb_array_elements_text(coalesce(p -> 'variants', '[]'::jsonb))))
    )
    and not (v.id = any (array(select jsonb_array_elements_text(coalesce(p -> 'exclude', '[]'::jsonb)))))
    and not (coalesce(v.channel_id, '') = any (array(select jsonb_array_elements_text(coalesce(p -> 'blockedCreators', '[]'::jsonb)))))
    and (p ->> 'userId' is null or not exists (
      select 1 from public.user_seen s
      where s.user_id = (p ->> 'userId')::uuid
        and s.language = p ->> 'language'
        and s.item_id = 'yt:' || v.id
        and (s.completed or s.last_seen > now() - make_interval(days => coalesce((p ->> 'seenDays')::int, 30)))
    ))
    and (p ->> 'country' is null
         or ((v.region_blocked is null or not ((p ->> 'country') = any (v.region_blocked)))
             and (v.region_allowed is null or (p ->> 'country') = any (v.region_allowed))))
    and not exists (
      select 1
      from public.unplayable_reports r
      where r.video_id = v.id
        and r.last_at > now() - make_interval(days => coalesce((p ->> 'unplayableDays')::int, 30))
      having count(distinct r.install_id) filter (
               where r.code = any (array(select (jsonb_array_elements_text(coalesce(p -> 'unplayableGlobalCodes', '[100,101,150]'::jsonb)))::int))
             ) >= coalesce((p ->> 'unplayableMinInstalls')::int, 2)
          or count(distinct r.install_id) filter (
               where p ->> 'country' is not null
                 and r.country = p ->> 'country'
                 and r.code = any (array(select (jsonb_array_elements_text(coalesce(p -> 'unplayableCountryCodes', '[2,100,101,150]'::jsonb)))::int))
             ) >= coalesce((p ->> 'unplayableMinInstalls')::int, 2)
    )
  order by md5(v.id || ':' || coalesce(p ->> 'seed', '0')), v.id
  limit least(greatest(coalesce((p ->> 'limit')::int, 30), 0), 200);
$$;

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
  where public.video_publicly_playable(v)
    and v.channel_id = p ->> 'channelId'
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
           and s.updated_at > now() - interval '30 days' and s.updated_at <= now()
           and s.variant = any (array(select jsonb_array_elements_text(coalesce(p -> 'variants', '["simple","natural"]'::jsonb))))
       ))
    )
    and v.metadata_refreshed_at > now() - make_interval(days => coalesce((p ->> 'metadataDays')::int, 30))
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

-- An expired translation leaves the feed until the job checks a new version.
create or replace function public.reverse_subtitle_work(p jsonb)
returns table (video_id text, lang text, variant text, transcript_status text, fetched_at timestamptz)
language sql
stable
set search_path = public
as $$
  select v.id, t.lang, w.variant, v.transcript_status, v.fetched_at
  from public.videos v
  cross join lateral (select jsonb_array_elements_text(coalesce(p -> 'targets', '[]'::jsonb)) as lang) t
  cross join lateral (select jsonb_array_elements_text(coalesce(p -> 'variants', '[]'::jsonb)) as variant) w
  where v.pool_role = 'reverse' and v.pool_status = 'ready'
    and public.video_publicly_playable(v)
    and v.language = p ->> 'native'
    and t.lang <> v.language
    and v.transcript_status not in ('none', 'failed', 'skipped')
    and not exists (
      select 1 from public.video_ai_subtitles s
      where s.video_id = v.id and s.lang = t.lang and s.variant = w.variant
        and ((s.status = 'ready' and s.updated_at > now() - interval '30 days' and s.updated_at <= now())
          or (s.status = 'failed' and s.updated_at > now() - make_interval(days => coalesce((p ->> 'retryDays')::int, 7))))
    )
  order by v.fetched_at desc, v.id, t.lang, w.variant
  limit least(greatest(coalesce((p ->> 'limit')::int, 50), 0), 500);
$$;

commit;
