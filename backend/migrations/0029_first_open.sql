-- 0029 — First open: a full, live, easy feed (wave 5; pass 3 notes, 8 December 2026).
-- FOR REVIEW: applied only by the lead / owner. Additive and re-runnable; nothing is dropped and no
-- table is created (so nothing new holds learner or install data: account deletion is unchanged).
-- Depends on 0011 (originals), 0014 (original_level_versions, user_seen use, videos.starter_band)
-- and 0026 (videos.region_*; not read here).
--
--   discover_candidates_v2(p jsonb)  Okiri's researched discover pieces (and stories) at the
--                                     request's language and level, with their shared level version
--                                     when one is ready — a v2 feed source (`_shared/first_open.ts`).
--                                     Service role only (the `feed` function).
--   original_tone_flags(p_ids text[]) the news package's `tone_ok` flag per original, read through
--                                     to_jsonb so it works before and after that column exists
--                                     (absent or null → true). Service role only.
--   starter_review_queue             the owner's curation view for `videos.starter_band` (FE-15
--                                     backend item, never numbered until now): ready, embeddable,
--                                     short videos at A1–A2 with their current tag. Service role only.
--
-- Rollback: drop the two functions and the view. Nothing else depends on them.

begin;

-- ---------------------------------------------------------------------------
-- 1. Discover pieces as a feed source.
--
-- p: { language, level, kinds: ["discover","story"], userId, exclude: [uuid…], interestTopics: [int…],
--      blockedTopics: [int…], seenDays, seed, limit }
-- Order: a ready version first (unready ones are returned after, for the request to queue), then
-- the learner's interests, then a seeded shuffle (variety across learners, stable per request).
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
          and s.item_id = 'news:' || o.id::text || ':' || prm.language || ':' || prm.level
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

-- ---------------------------------------------------------------------------
-- 2. The tone flag of news originals, whether or not the column exists yet.
create or replace function public.original_tone_flags(p_ids text[])
returns table (original_id text, tone_ok boolean)
language sql
stable
set search_path = public
as $$
  select o.id::text, coalesce((to_jsonb(o) ->> 'tone_ok')::boolean, true)
  from public.originals o
  where o.id::text = any (coalesce(p_ids, '{}'))
$$;

revoke execute on function public.original_tone_flags(text[]) from public, anon, authenticated;
grant execute on function public.original_tone_flags(text[]) to service_role;

-- ---------------------------------------------------------------------------
-- 3. The owner's starter curation view (FE-15 §2.8: about 36 items per starter band, ≤ 45 s,
-- slow and clear, genuinely entertaining). Read with the service role (SQL editor or MCP); the
-- owner tags with `update videos set starter_band = 'A1' where id = …`.
create or replace view public.starter_review_queue
with (security_invoker = true)
as
select v.language, v.id, v.kind, v.title, v.channel_title, v.duration_seconds, v.estimated_band, v.words_per_second,
       v.topic, v.learner_friendly, v.starter_band, v.view_count, v.published_at,
       'https://www.youtube.com/watch?v=' || v.id as watch_url
from public.videos v
where v.pool_status = 'ready'
  and v.is_embeddable is not false
  and v.is_age_restricted is not true
  and v.made_for_kids is not true
  and v.duration_seconds <= 60
  and (v.starter_band is not null or v.estimated_band in ('A1', 'A2'));

revoke all on public.starter_review_queue from public, anon, authenticated;
grant select on public.starter_review_queue to service_role;

commit;
