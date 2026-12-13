-- 0036: source catalogue keyset reads, for review only.
-- Apply after 0034 with 0023, 0029 and 0031 installed. The source service uses
-- these dedicated RPCs with an optional after key or exact entryId.
-- The legacy source and feed RPCs keep their request and response contracts.
--
-- The cursor's timestamp is the exact database timestamp. NULL dates sort last,
-- and the typed ID compares bytewise to break ties across account inventory.

begin;

create or replace function public.source_catalogue_after(published_at timestamptz, item_id text, after_key jsonb)
returns boolean
language sql
stable
set search_path = public
as $$
  select case
    when after_key ->> 'id' is null then true
    when after_key ->> 'publishedAt' is null
      then published_at is null and (item_id collate "C") > (after_key ->> 'id')
    else published_at is null
      or published_at < (after_key ->> 'publishedAt')::timestamptz
      or (published_at = (after_key ->> 'publishedAt')::timestamptz
          and (item_id collate "C") > (after_key ->> 'id'))
  end;
$$;

revoke execute on function public.source_catalogue_after(timestamptz, text, jsonb) from public, anon, authenticated;
grant execute on function public.source_catalogue_after(timestamptz, text, jsonb) to service_role;


create or replace function public.source_video_catalogue(p jsonb)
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
    and v.visibility = 'all'
    and v.privacy_status = 'public'
    and not exists (select 1 from public.rejected_videos r where r.id = v.id)
    and (p ->> 'country' is not null or (
      v.region_allowed is null and coalesce(cardinality(v.region_blocked), 0) = 0
    ))
    and (p ->> 'entryId' is null or v.id = p ->> 'entryId')
    and public.source_catalogue_after(v.published_at, v.id, p -> 'after')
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
    and v.metadata_refreshed_at <= now()
    and v.metadata_refreshed_at > now() - make_interval(days => least((p ->> 'metadataDays')::int, 30))
    and v.is_embeddable
    and not v.is_age_restricted
    and v.made_for_kids is not true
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
  order by v.published_at desc nulls last, v.id collate "C"
  limit least(greatest(coalesce((p ->> 'limit')::int, 200), 0), 400);
$$;

create or replace function public.source_news_catalogue(p jsonb)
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
  left join public.news_sources ns on ns.id = o.outlet_id
  left join public.original_level_versions v
    on v.original_id = o.id and v.language = p ->> 'language' and v.level = p ->> 'level' and v.status = 'ready'
  where o.kind = 'news'
    and o.outlet_id = p ->> 'outletId'
    and coalesce(ns.blocked, false) = false
    and o.quality_ok is not false
    and not (o.outlet_id = any (array(select jsonb_array_elements_text(coalesce(p -> 'blockedOutlets', '[]'::jsonb)))))
    and (o.expires_at is null or o.expires_at > now())
    and (o.published_at is null or o.published_at <= now())
    and (p ->> 'entryId' is null or p ->> 'entryId' =
      'news:' || o.id || ':' || (p ->> 'language') || ':' || (p ->> 'level'))
    and public.source_catalogue_after(o.published_at, 'article:news:' || o.id || ':' ||
      (p ->> 'language') || ':' || (p ->> 'level'), p -> 'after')
    and ((v.headline is not null and coalesce(jsonb_array_length(v.paragraphs), 0) > 0)
      is distinct from coalesce(p ->> 'pending' = 'true', false))
  order by o.published_at desc nulls last, o.id
  limit least(greatest(coalesce((p ->> 'limit')::int, 30), 0), 100);
$$;

create or replace function public.source_official_catalogue(p jsonb)
returns table (
  account text, video_id text, channel_id text, duration_seconds integer, is_short boolean, title text,
  thumbnail_url text, level text, topics jsonb, target_language_audio boolean, published_at timestamptz,
  source_score double precision)
language sql
stable
set search_path = public
as $$
  with prm as (
    select
      p ->> 'language' as language,
      array(select jsonb_array_elements_text(coalesce(p -> 'levels', '[]'::jsonb))) as levels,
      array(select jsonb_array_elements_text(coalesce(p -> 'kinds', '[]'::jsonb))) as kinds,
      array(select jsonb_array_elements_text(coalesce(p -> 'accounts', '[]'::jsonb))) as accounts,
      array(select jsonb_array_elements_text(coalesce(p -> 'rights', '[]'::jsonb))) as rights,
      array(select jsonb_array_elements_text(coalesce(p -> 'exclude', '[]'::jsonb))) as exclude,
      nullif(p ->> 'userId', '')::uuid as user_id,
      greatest(coalesce((p ->> 'seenDays')::integer, 30), 0) as seen_days,
      least(greatest(coalesce((p ->> 'limit')::integer, 0), 0), 200) as lim
  )
  select o.account, o.video_id, o.channel_id, o.duration_seconds, o.is_short, o.title, o.thumbnail_url, o.level,
         o.topics, o.target_language_audio, o.published_at,
         extract(epoch from o.published_at)::double precision / 86400.0 as source_score
  from public.official_items o, prm
  where o.language = prm.language
    and o.status = 'live' and o.in_app
    and (o.expires_at is null or o.expires_at > now())
    and o.published_at <= now()
    and (p ->> 'entryId' is null or o.video_id = p ->> 'entryId')
    and public.source_catalogue_after(o.published_at, 'episode:' || o.video_id, p -> 'after')
    and o.account = any (prm.accounts)
    and o.rights_tier = any (prm.rights)
    and ((o.is_short and 'short' = any (prm.kinds)) or (not o.is_short and 'clip' = any (prm.kinds)))
    and (o.level is null or o.level = any (prm.levels))
    and not (('yt:' || o.video_id) = any (prm.exclude))
    and not exists (
      select 1 from public.user_seen s
      where prm.user_id is not null and s.user_id = prm.user_id and s.language = o.language
        and s.item_id = 'yt:' || o.video_id
        and (s.completed or s.last_seen > now() - make_interval(days => prm.seen_days)))
  order by o.published_at desc, o.video_id collate "C"
  limit (select lim from prm);
$$;

create or replace function public.source_article_catalogue(p jsonb)
returns table (
  source_score double precision, original_id text, kind text, source_language text, source_headline text,
  published_at timestamptz, topic_ids integer[], source_url text, source_host text, images jsonb,
  version_headline text, version_paragraphs jsonb, version_lex jsonb
)
language sql
stable
set search_path = public
as $$
  with prm as (
    select
      p ->> 'language' as language,
      p ->> 'level'    as level,
      array(select jsonb_array_elements_text(coalesce(p -> 'kinds', '["discover"]'::jsonb)))               as kinds,
      array(select jsonb_array_elements_text(coalesce(p -> 'exclude', '[]'::jsonb)))                     as exclude,
      array(select (jsonb_array_elements_text(coalesce(p -> 'interestTopics', '[]'::jsonb)))::int)       as interest,
      array(select (jsonb_array_elements_text(coalesce(p -> 'blockedTopics', '[]'::jsonb)))::int)        as blocked_topics,
      greatest(0, least(coalesce((p ->> 'limit')::int, 0), 200))                                        as lim
  ),
  base as (
    select o.id::text as original_id, o.kind, o.language as source_language, o.headline as source_headline,
           o.published_at, o.topic_ids,
           coalesce(o.provenance ->> 'url', o.provenance -> 'sources' -> 0 ->> 'url')   as source_url,
           coalesce(o.provenance -> 'sources' -> 0 ->> 'host',
                    substring(coalesce(o.provenance ->> 'url', '') from '^https://([^/:?#]+)'))   as source_host,
           o.images,
           v.headline as version_headline, v.paragraphs as version_paragraphs, v.lex as version_lex,
           (o.topic_ids && prm.interest) as interesting
    from public.originals o
    cross join prm
    left join public.original_level_versions v
      on v.original_id = o.id and v.language = prm.language and v.level = prm.level and v.status = 'ready'
    where o.kind = any (prm.kinds)
      and o.kind <> 'news'
      and (o.published_at is null or o.published_at <= now())
      and (p ->> 'entryId' is null or p ->> 'entryId' =
        'news:' || o.id || ':' || (p ->> 'language') || ':' || (p ->> 'level'))
      and public.source_catalogue_after(o.published_at, 'article:news:' || o.id || ':' ||
        (p ->> 'language') || ':' || (p ->> 'level'), p -> 'after')
      and ((v.headline is not null and coalesce(jsonb_array_length(v.paragraphs), 0) > 0)
        is distinct from coalesce(p ->> 'pending' = 'true', false))
      and (o.expires_at is null or o.expires_at > now())
      and not (o.id::text = any (prm.exclude))
      and not (coalesce(o.topic_ids, '{}') && prm.blocked_topics)
      and (p ->> 'userId' is null or not exists (
        select 1 from public.user_seen s
        where s.user_id = (p ->> 'userId')::uuid
          and s.language = prm.language
          and s.item_id = 'news:' || o.id::text || ':' || prm.language || ':' || prm.level
          and (s.completed or s.last_seen > now() - make_interval(days => coalesce((p ->> 'seenDays')::int, 30)))
      ))
  )
  select (case when b.version_headline is not null then 1.0 else 0.0 end) + (case when b.interesting then 0.5 else 0.0 end)
           as source_score,
         b.original_id, b.kind, b.source_language, b.source_headline, b.published_at, b.topic_ids,
         b.source_url, b.source_host, b.images, b.version_headline, b.version_paragraphs, b.version_lex
  from base b, prm
  order by b.published_at desc nulls last, b.original_id collate "C"
  limit (select lim from prm);
$$;

revoke execute on function public.source_video_catalogue(jsonb) from public, anon, authenticated;
grant execute on function public.source_video_catalogue(jsonb) to service_role;
revoke execute on function public.source_news_catalogue(jsonb) from public, anon, authenticated;
grant execute on function public.source_news_catalogue(jsonb) to service_role;
revoke execute on function public.source_official_catalogue(jsonb) from public, anon, authenticated;
grant execute on function public.source_official_catalogue(jsonb) to service_role;
revoke execute on function public.source_article_catalogue(jsonb) from public, anon, authenticated;
grant execute on function public.source_article_catalogue(jsonb) to service_role;

commit;
