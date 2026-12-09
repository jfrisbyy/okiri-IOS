-- 0070 — a story or discover piece seen at one level counts as seen at every level (engine accuracy audit D16,
-- 9 December 2026).
--
-- `news_candidates_v2` (0034) and `discover_candidates_v2` (0029) matched the learner's `user_seen` row on the
-- exact item id `news:<original>:<language>:<level>`, so a learner who completed story X at A2 and was then placed
-- at B1 could be served X again inside the seen window (only the device's capped `exclude` list stopped it). Both
-- functions now match on the `news:<original>:<language>:` prefix. Everything else is the previous definition
-- unchanged (0034 for news, 0029 for discover).
--
-- Rollback: re-run the two functions' definitions from 0034 and 0029.

begin;

create or replace function public.news_candidates_v2(p jsonb)
returns table (
  bucket text, source_score double precision, original_id text, source_language text, source_headline text,
  published_at timestamptz, countries text[], topic_ids integer[], outlet_id text, outlet_name text, url text,
  images jsonb, version_headline text, version_paragraphs jsonb, version_lex jsonb
)
language sql
stable
set search_path = public
as $$
  with
  prm as (
    select
      p ->> 'language' as language,
      p ->> 'level'    as level,
      p ->> 'countryCode' as country,
      array(select jsonb_array_elements_text(coalesce(p -> 'outlets', '[]'::jsonb)))                    as outlets,
      array(select (jsonb_array_elements_text(coalesce(p -> 'interestTopics', '[]'::jsonb)))::int)      as interest,
      array(select (jsonb_array_elements_text(coalesce(p -> 'blockedTopics', '[]'::jsonb)))::int)       as blocked_topics,
      array(select jsonb_array_elements_text(coalesce(p -> 'blockedOutlets', '[]'::jsonb)))             as blocked_outlets,
      array(select jsonb_array_elements_text(coalesce(p -> 'exclude', '[]'::jsonb)))                    as exclude,
      array(select jsonb_array_elements_text(coalesce(p -> 'preferredOutlets', '[]'::jsonb)))           as preferred,
      coalesce((p ->> 'gentle')::boolean, false)                                                        as gentle,
      coalesce((p ->> 'allowUnclassified')::boolean, false)                                             as allow_unjudged,
      greatest(1, coalesce((p ->> 'topicCap')::int, 2))                                                 as topic_cap,
      coalesce((p ->> 'freshnessWeight')::double precision, 0.6)                                        as w_fresh,
      coalesce((p ->> 'relevanceWeight')::double precision, 0.4)                                        as w_rel,
      coalesce((p ->> 'approvedBonus')::double precision, 0.15)                                         as w_approved
  ),
  judged as materialized (
    select o.id::text as original_id, o.language as source_language, o.headline as source_headline, o.published_at,
           o.countries, o.topic_ids, o.outlet_id, o.provenance ->> 'outletName' as outlet_name, o.provenance ->> 'url' as url,
           o.images, v.headline as version_headline, v.paragraphs as version_paragraphs, v.lex as version_lex,
           (o.outlet_id = any (prm.outlets)) as learner_outlet,
           case when o.published_at is null then 0.25
                else exp(-ln(2) * extract(epoch from (now() - o.published_at)) / 3600.0 / 36.0) end as fresh,
           coalesce(o.relevance, 0.5) as relevance,
           (coalesce(ns.approved, false) or o.outlet_id = any (prm.preferred)) as approved,
           coalesce(o.topic_ids[1], 0) as primary_topic,
           prm.w_fresh, prm.w_rel, prm.w_approved, prm.topic_cap
    from public.originals o
    cross join prm
    left join public.news_sources ns on ns.id = o.outlet_id
    left join public.original_level_versions v
      on v.original_id = o.id and v.language = prm.language and v.level = prm.level and v.status = 'ready'
    where o.kind = 'news'
      and (o.expires_at is null or o.expires_at > now())
      and not (o.id::text = any (prm.exclude))
      and not (coalesce(o.outlet_id, '') = any (prm.blocked_outlets))
      and not (o.topic_ids && prm.blocked_topics)
      and coalesce(ns.blocked, false) = false
      and o.quality_ok is not false
      and (o.classified_at is not null or prm.allow_unjudged)
      and (not prm.gentle or o.tone_ok is true)
      and (p ->> 'userId' is null or not exists (
        select 1 from public.user_seen s
        where s.user_id = (p ->> 'userId')::uuid
          and s.language = prm.language
          and starts_with(s.item_id, 'news:' || o.id::text || ':' || prm.language || ':')   -- 0070 (D16): any level
          and (s.completed or s.last_seen > now() - make_interval(days => coalesce((p ->> 'seenDays')::int, 30)))
      ))
  ),
  scored as (
    select j.*, j.w_fresh * j.fresh + j.w_rel * j.relevance + case when j.approved then j.w_approved else 0 end as score
    from judged j
  ),
  -- Variety: at most topic_cap stories per primary topic (a ready version ranks first so the cap keeps servable ones).
  base as materialized (
    select s.* from (
      select s.*, row_number() over (
        partition by s.primary_topic
        order by (s.version_headline is not null) desc, s.score desc, s.original_id
      ) as topic_rank
      from scored s
    ) s
    where s.learner_outlet or s.topic_rank <= s.topic_cap
  ),
  b_country as (
    select 'country'::text as bucket, b.*
    from base b, prm
    where prm.country is not null and b.countries @> array[prm.country]
    order by b.learner_outlet desc, (b.version_headline is not null) desc, b.score desc, b.original_id
    limit coalesce((p -> 'limits' ->> 'country')::int, 0)
  ),
  b_interests as (
    select 'interests'::text, b.*
    from base b, prm
    where b.topic_ids && prm.interest
    order by b.learner_outlet desc, (b.version_headline is not null) desc, b.score desc, b.original_id
    limit coalesce((p -> 'limits' ->> 'interests')::int, 0)
  ),
  b_intl as (
    select 'intl'::text, b.*
    from base b
    where cardinality(b.countries) <> 1
    order by b.learner_outlet desc, (b.version_headline is not null) desc, b.score desc, b.original_id
    limit coalesce((p -> 'limits' ->> 'intl')::int, 0)
  ),
  picked as (
    select * from b_country union all select * from b_interests union all select * from b_intl
  )
  select x.bucket, x.score + case when x.learner_outlet then 1 else 0 end, x.original_id, x.source_language, x.source_headline,
         x.published_at, x.countries, x.topic_ids, x.outlet_id, x.outlet_name, x.url, x.images,
         x.version_headline, x.version_paragraphs, x.version_lex
  from picked x;
$$;

revoke execute on function public.news_candidates_v2(jsonb) from public, anon, authenticated;
grant execute on function public.news_candidates_v2(jsonb) to service_role;

create or replace function public.discover_candidates_v2(p jsonb)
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
      coalesce((p ->> 'seed')::bigint, 0)                                                                as seed,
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
           (o.topic_ids && prm.interest) as interesting,
           md5(o.id::text || ':' || prm.seed::text) as shuffle
    from public.originals o
    cross join prm
    left join public.original_level_versions v
      on v.original_id = o.id and v.language = prm.language and v.level = prm.level and v.status = 'ready'
    where o.kind = any (prm.kinds)
      and o.kind <> 'news'
      and (o.expires_at is null or o.expires_at > now())
      and not (o.id::text = any (prm.exclude))
      and not (coalesce(o.topic_ids, '{}') && prm.blocked_topics)
      and (p ->> 'userId' is null or not exists (
        select 1 from public.user_seen s
        where s.user_id = (p ->> 'userId')::uuid
          and s.language = prm.language
          and starts_with(s.item_id, 'news:' || o.id::text || ':' || prm.language || ':')   -- 0070 (D16): any level
          and (s.completed or s.last_seen > now() - make_interval(days => coalesce((p ->> 'seenDays')::int, 30)))
      ))
  )
  select (case when b.version_headline is not null then 1.0 else 0.0 end) + (case when b.interesting then 0.5 else 0.0 end)
           as source_score,
         b.original_id, b.kind, b.source_language, b.source_headline, b.published_at, b.topic_ids,
         b.source_url, b.source_host, b.images, b.version_headline, b.version_paragraphs, b.version_lex
  from base b, prm
  order by (b.version_headline is not null) desc, b.interesting desc, b.shuffle
  limit (select lim from prm);
$$;

revoke execute on function public.discover_candidates_v2(jsonb) from public, anon, authenticated;
grant execute on function public.discover_candidates_v2(jsonb) to service_role;

commit;
