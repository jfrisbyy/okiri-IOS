-- Aggregate inventory for one exact YouTube ID. Run against a local copy.
-- Requires -v video_id=... -v reported_at=YYYY-MM-DDTHH:MM:SSZ. See README.
\set ON_ERROR_STOP on
begin isolation level repeatable read read only;
set local search_path = pg_catalog;
set local row_security = off; -- an RLS-filtered inventory would be misleading
set local timezone = 'UTC';
set local statement_timeout = '60s';

-- Quoted variables only. Invalid input yields no row, so \gset stops psql.
select :'video_id' as vid, 'yt:' || :'video_id' as item,
       :'reported_at'::timestamptz as notice
where :'video_id' ~ '^[A-Za-z0-9_-]{11}$'
  and :'reported_at' ~ '^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}Z$'
  and to_char(:'reported_at'::timestamptz, 'YYYY-MM-DD"T"HH24:MI:SS"Z"') = :'reported_at'
  and :'reported_at'::timestamptz <= now()
\gset

-- Optional deployments. An absent relation is reported as null, never zero.
select to_regclass('public.video_embeddings') is not null as has_embeddings,
       to_regclass('public.item_prior') is not null as has_prior,
       to_regclass('public.item_feature_snapshot') is not null as has_features,
       to_regclass('public.feed_serve_log') is not null as has_log,
       to_regclass('public.feed_training_rows') is not null as has_training
\gset
\set embeddings null
\set priors null
\set snapshots null
\set responses null
\set decisions null
\if :has_embeddings
select count(*) as embeddings from public.video_embeddings where video_id = :'vid' \gset
\endif
\if :has_prior
select count(*) as priors from public.item_prior where item_id = :'item' \gset
\endif
\if :has_features
select count(*) as snapshots from public.item_feature_snapshot where item_id = :'item' \gset
\endif
\if :has_log
select count(*) as responses from public.feed_serve_log
where exists (select from jsonb_array_elements(items) entry where entry->>'id' in (:'item', :'vid')) \gset
\endif
\if :has_training
select count(*) as decisions from public.feed_training_rows where item_id = :'item' \gset
\endif

-- Look up each table independently. Several copies survive loss of the pool row.
with
pool as (select * from public.videos where id = :'vid'),
official as (select * from public.official_items where video_id = :'vid'),
native as (select * from public.video_captions where video_id = :'vid'),
reverse_tracks as (select * from public.video_ai_subtitles where video_id = :'vid'),
proxy as (select * from public.transcript_cache where video_id = :'vid'),
clips as (
  select status from public.lesson_library
  where starts_with(source_ref, 'clip:' || :'vid' || ':')
),
-- The id may appear in a URL rather than a structured key. These are leads
-- for review. Matching a URL alone cannot establish authorship or lineage.
pattern as (select '(^|[^A-Za-z0-9_-])' || :'vid' || '([^A-Za-z0-9_-]|$)' as token),
linked as (
  select id from public.originals cross join pattern
  where canonical_url ~ token or provenance::text ~ token or images::text ~ token
)
select json_build_object(
  'observedAt', now(), 'reportedAt', :'notice'::timestamptz,
  'deadline', :'notice'::timestamptz + interval '48 hours',
  'pastDeadline', now() > :'notice'::timestamptz + interval '48 hours',
  'videoIdSha256', encode(sha256(convert_to(:'vid', 'UTF8')), 'hex'),
  'readOnly', current_setting('transaction_read_only')::boolean,
  'catalogue', json_build_object(
    'poolRows', (select count(*) from pool),
    'poolRole', (select pool_role from pool),
    'poolStatus', (select pool_status from pool),
    'madeForKids', (select made_for_kids from pool),
    'metadataDue27d', (select metadata_refreshed_at <= now() - interval '27 days' from pool),
    'metadataExpired30d', (select metadata_refreshed_at <= now() - interval '30 days' from pool),
    'officialRows', (select count(*) from official),
    'officialMarkedLiveInApp', (select count(*) from official where status = 'live' and in_app),
    'officialWithdrawn', (select count(*) from official where status = 'withdrawn'),
    'rejectionRows', (select count(*) from public.rejected_videos where id = :'vid')
  ),
  'copies', json_build_object(
    'nativeTracks', (select count(*) from native),
    'nativeTracksAtLeast30d', (select count(*) from native where fetched_at <= now() - interval '30 days'),
    'reverseTracks', (select count(*) from reverse_tracks),
    'reverseMarkedReady', (select count(*) from reverse_tracks where status = 'ready'),
    'reverseTracksAtLeast30d', (select count(*) from reverse_tracks where updated_at <= now() - interval '30 days'),
    'transcriptCache', (select count(*) from proxy),
    'transcriptTranslations', (select count(*) from proxy where endpoint = 'transcript/translate'),
    'transcriptCacheAtLeast30d', (select count(*) from proxy where fetched_at <= now() - interval '30 days'),
    'sourcePagesWithUpload', (select count(*) from public.source_pages
      where uploads @> jsonb_build_array(jsonb_build_object('id', :'vid'::text))),
    'sourcePagesWithStaleId', (select count(*) from public.source_pages
      where profile->'staleUploadIds' ? :'vid'),
    'searchCache', (select count(*) from public.search_cache where :'vid' = any(video_ids)),
    'clipLessons', (select count(*) from clips),
    'clipLessonsUnretired', (select count(*) from clips where status <> 'retired'),
    'topicTags', (select count(*) from public.item_topics where item_id = :'vid'),
    'embeddings', :embeddings, 'priors', :priors, 'featureSnapshots', :snapshots
  ),
  'possibleLinks', json_build_object(
    'webResults', (select count(*) from public.web_search_cache cross join pattern where payload::text ~ token),
    'originals', (select count(*) from linked),
    'levelVersions', (select count(*) from public.original_level_versions where original_id in (select id from linked)),
    'headlineLines', (select count(*) from public.original_lines where original_id in (select id from linked)),
    'judgments', (select count(*) from public.judge_verdicts where original_id in (select id from linked)),
    'rewrites', (select count(*) from public.rewrite_cache where payload->>'originalId' in (select id::text from linked)),
    'articleLessons', (select count(*) from public.lesson_library where source_ref in (select 'article:' || id from linked))
  ),
  'references', json_build_object(
    'playbackReports', (select count(*) from public.unplayable_reports where video_id = :'vid'),
    'seen', (select count(*) from public.user_seen where item_id = :'item'),
    'stats', (select count(*) from public.item_stats where item_id = :'item'),
    'hourlyStats', (select count(*) from public.item_stats_hourly where item_id = :'item'),
    'events', (select count(*) from public.events where properties->>'itemId' = :'item' or properties->>'videoId' = :'vid'),
    'feedResponses', :responses, 'trainingDecisions', :decisions
  )
);
rollback;
