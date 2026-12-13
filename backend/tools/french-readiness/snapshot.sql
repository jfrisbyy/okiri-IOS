-- Stream the single result to audit.ts --snapshot. Never publish this intermediate
-- result (it includes learner-facing text). No functions that queue or serve items.
\set ON_ERROR_STOP on
begin isolation level repeatable read read only;
set local row_security = off; -- fail instead of silently counting an RLS-filtered subset
set local timezone = 'UTC';
set local statement_timeout = '60s';
with
params as (select :'params'::jsonb as p),
cfg as (
  select p, (select value from public.remote_config where key = 'store_mode') as store_mode,
         (select value from public.remote_config where key = 'news') as news,
         public.lexicon_loaded_version('fr') as lexicon
  from params
),
-- Keep every route visible here, including candidates, follows-only and reverse.
inventory as (
  select language, pool_role, source, pool_status, count(*) as total,
         count(*) filter (where made_for_kids) as made_for_kids,
         count(*) filter (where made_for_kids is null) as unknown_kids_flag,
         count(*) filter (where privacy_status is distinct from 'public') as not_confirmed_public,
         count(*) filter (where not is_embeddable or is_age_restricted) as restricted,
         count(*) filter (where metadata_refreshed_at <= now() - make_interval(days => (p->>'refreshDays')::int)) as due,
         count(*) filter (where metadata_refreshed_at <= now() - make_interval(days => (p->>'expiryDays')::int)) as expired
  from public.videos cross join cfg
  where language = 'fr' or exists (select from public.video_ai_subtitles s where s.video_id = videos.id and s.lang = 'fr')
  group by 1,2,3,4 order by 1,2,3,4
),
-- Use the actual RPC for country, blocked reports, visibility, audio, age,
-- embedding, freshness and variety. A guest has no blocks, history or follows.
eligible as materialized (
  select v.id, v.pool_role, v.topic, v.band_rank, v.starter_band, v.made_for_kids,
         v.privacy_status, v.audio_match, v.requires_target_transcript,
         case when v.kind = 'short' then v.duration_seconds
              when v.clip_end > v.duration_seconds then null
              else coalesce(v.clip_end - v.clip_start, v.duration_seconds) end as seconds,
         v.lexicon_version = cfg.lexicon and cardinality(v.lemma_ids) > 0
           and 0 < all(v.lemma_counts) and 1 <= all(v.lemma_bands) and 8 >= all(v.lemma_bands)
           and cardinality(v.lemma_ids) = (select count(distinct x) from unnest(v.lemma_ids) x) as profiled,
         exists (select from public.official_items o where o.video_id = v.id and o.language = 'fr'
                 and o.status = 'live' and o.in_app and o.rights_tier in ('original','licensed','public_domain')
                 and (o.expires_at is null or o.expires_at > now())) as caption_rights
  from cfg cross join lateral public.feed_v2_eligible(cfg.p) v
),
-- A completion is historical support only. The hourly counters have no country.
week as (
  select right(item_id, 11) as id, array_agg(distinct hour::date) as completed,
         array_agg(distinct hour::date) filter (where level_band = 'A1') as a1_completed
  from public.item_stats_hourly
  where language = 'fr' and item_id ~ '^yt:[A-Za-z0-9_-]{11}$' and completions > 0
    and hour >= current_date - 7 and hour < current_date
  group by 1
),
videos as (
  select e.*, w.completed, w.a1_completed from eligible e left join week w using (id)
),
-- Same columns and filters as 0070 before ranking, quotas or sampling. Reuse
-- the feed's TypeScript builders to validate links, attribution and wire shape.
texts as (
  select o.id::text as original_id, o.kind, o.language as source_language, o.headline as source_headline,
         o.published_at, o.countries, o.topic_ids, o.outlet_id, o.provenance->>'outletName' as outlet_name,
         o.provenance->>'url' as url, o.images,
         coalesce(o.provenance->>'url', o.provenance->'sources'->0->>'url') as source_url,
         coalesce(o.provenance->'sources'->0->>'host', substring(o.provenance->>'url' from '^https://([^/:?#]+)')) as source_host,
         v.level, v.headline as version_headline, v.paragraphs as version_paragraphs, v.lex as version_lex,
         v.lexicon_version, v.judged, 1 as source_score, 'intl' as bucket,
         exists (select from public.item_stats_hourly h where h.language = 'fr' and h.word_taps > 0
                 and h.item_id = 'news:' || o.id || ':fr:' || v.level
                 and h.hour >= current_date - 7 and h.hour < current_date) as tapped
  from public.originals o join public.original_level_versions v on v.original_id = o.id
  left join public.news_sources ns on ns.id = o.outlet_id
  cross join cfg
  where v.language = 'fr' and v.status = 'ready' and (o.expires_at is null or o.expires_at > now())
    and (o.kind <> 'news' or (cfg.news = 'true'::jsonb and not coalesce(ns.blocked,false)
         and o.quality_ok is not false and o.classified_at is not null and (v.level <> 'A1' or o.tone_ok)))
),
-- Shared French for English speakers. Count library evidence separately
-- from the file plan. Personal requests and individual answers never leave SQL.
teaching as (
  select l.level, l.type, l.concept_id, l.item->>'packId' as pack_id, count(*) as items
  from public.lesson_library l cross join cfg
  where l.language = 'fr' and l.native_language = 'en' and not l.personal and l.status <> 'retired'
    and l.type in ('word_pack','micro_lesson','lesson_set') and l.level in ('A1','A2')
    and l.prompt_version = (p->>'promptVersion')::int and l.item->>'v' = p->>'contractVersion'
    and l.item->>'language' = l.language and l.item->>'nativeLanguage' = l.native_language
    and l.item->>'type' = l.type and l.item->>'level' = l.level
    and l.item->>'conceptId' is not distinct from l.concept_id
    and l.item->'personal' = 'false'::jsonb and jsonb_typeof(l.item->'questions') = 'array'
    and l.item->'questions' <> '[]'::jsonb
    and l.judge_score >= (p->>'minScore')::real and length(trim(l.judge_model)) > 0
    and not exists (select from jsonb_array_elements(l.judge_issues) i where (p->'blockingIssues') ? (i->>'code'))
  group by 1,2,3,4 order by 1,2,3,4
),
-- Complete UTC hours, including gaps. A failed run cannot be hidden by a retry.
hours as (
  select h, count(c.id) as checks, bool_and(c.ok) as green
  from generate_series(date_trunc('hour',now()) - interval '48 hours',
                       date_trunc('hour',now()) - interval '1 hour', interval '1 hour') h
  left join public.health_checks c on c.at >= h and c.at < h + interval '1 hour'
  group by 1
)
select json_build_object(
  'at', now(), 'params', p, 'store_mode', store_mode, 'news', news, 'lexicon', lexicon,
  'inventory', array(select inventory from inventory),
  'allLanguagesMadeForKids', (select count(*) from public.videos where made_for_kids),
  'officialLiveInApp', (select count(*) from public.official_items where language = 'fr' and status = 'live'
                         and in_app and (expires_at is null or expires_at > now())),
  'videos', array(select videos from videos),
  'texts', array(select texts from texts),
  'teaching', array(select teaching from teaching),
  'globalSmoke', json_build_object('hoursWithAllRecordedChecksGreen', (select count(*) from hours where green),
      'failed', array(select h from hours where green is false order by h),
      'missing', array(select h from hours where checks = 0 order by h))
) from cfg;
rollback;
