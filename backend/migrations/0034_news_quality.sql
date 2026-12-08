-- 0034 — News quality, images and first-open content seeding (wave 5, task #39; docs/news-quality.md).
-- FOR REVIEW: applied only by the lead / owner. Additive and re-runnable: columns are added with
-- `if not exists`, functions are created or replaced with their existing signatures, one table is
-- created. Nothing is dropped and no data is deleted. Depends on 0011, 0012/0015 (originals_invoke),
-- 0014 (news_candidates_v2, news_sources, original_level_versions), 0020 (news_sources.approved),
-- 0029 (original_tone_flags reads `originals.tone_ok`, added here) and 0030 (the ingest_runs job list).
--
-- No new table holds learner or install data: `original_lines` is shared content keyed by original,
-- so account and install deletion (0021/0028) are unchanged.
--
--   1. originals: the classifier's verdict (`tone_ok` + `tone_reason`, `relevance`, `page_kind`,
--      `quality_ok` + `quality_reason`, `classified_at`, `classifier_version`) and `image_checked_at`.
--   2. news_sources: the owner's block switch (`blocked`, `blocked_reason`, `blocked_at`) next to
--      0020's `approved`.
--   3. original_lines: the headline sandwich's shared lines (`native_headline` per native language,
--      `target_line` per target language). Service role only.
--   4. news_candidates_v2 (same signature and columns as 0014): judged stories only (unless the
--      request allows unjudged ones), gentle requests (A1, first sessions) get `tone_ok` stories only,
--      blocked outlets never; ranked by freshness and relevance with a bonus for approved outlets;
--      at most `topicCap` stories per primary topic (followed outlets exempt).
--   5. The `news_quality` job's helpers: save_news_verdicts, news_needing_image, first_open_seed_ids,
--      headline_lines_queue, fail_headline_line. Service role only.
--   6. The scheduler learns `news_quality` (every 10 minutes) and the run log learns `news_quality`
--      and `pack_pregen`.
--
-- Rollback: `drop table original_lines`, drop the five helper functions, re-create news_candidates_v2
-- from 0014, `select cron.unschedule('news-quality')`. The added columns are harmless if left.

begin;

-- ---------------------------------------------------------------------------
-- 1. The verdict on each news original.
alter table public.originals add column if not exists tone_ok            boolean;
alter table public.originals add column if not exists tone_reason        text;
alter table public.originals add column if not exists relevance          real;
alter table public.originals add column if not exists page_kind          text;
alter table public.originals add column if not exists quality_ok         boolean;
alter table public.originals add column if not exists quality_reason     text;
alter table public.originals add column if not exists classified_at      timestamptz;
alter table public.originals add column if not exists classifier_version smallint;
alter table public.originals add column if not exists image_checked_at   timestamptz;

alter table public.originals drop constraint if exists originals_quality_check;
alter table public.originals add constraint originals_quality_check check (
  (tone_reason is null or tone_reason ~ '^[a-z_]{1,24}$')
  and (relevance is null or (relevance >= 0 and relevance <= 1))
  and (page_kind is null or page_kind ~ '^[a-z_]{1,24}$')
  and (quality_reason is null or length(quality_reason) <= 120)
);

create index if not exists originals_unjudged_idx on public.originals (fetched_at)
  where kind = 'news' and classified_at is null;

-- ---------------------------------------------------------------------------
-- 2. The owner's outlet switches. `approved` (0020) lets a news search narrow to the outlet and,
-- with this migration, ranks its stories a little higher; `blocked` keeps the outlet out entirely.
alter table public.news_sources add column if not exists blocked        boolean not null default false;
alter table public.news_sources add column if not exists blocked_reason text check (blocked_reason is null or length(blocked_reason) <= 200);
alter table public.news_sources add column if not exists blocked_at     timestamptz;

-- ---------------------------------------------------------------------------
-- 3. The headline sandwich's lines (shared content; no learner data).
create table if not exists public.original_lines (
  original_id    uuid not null references public.originals (id) on delete cascade,
  kind           text not null check (kind in ('native_headline', 'target_line')),
  language       text not null check (language ~ '^[a-z]{2,3}$'),
  status         text not null default 'ready' check (status in ('ready', 'failed')),
  text           text check (text is null or length(text) between 1 and 200),
  model          text,
  prompt_version smallint,
  judged         boolean,
  attempts       smallint not null default 0,
  last_error     text check (last_error is null or length(last_error) <= 300),
  created_at     timestamptz not null default now(),
  updated_at     timestamptz not null default now(),
  primary key (original_id, kind, language),
  check (status <> 'ready' or text is not null)
);
alter table public.original_lines enable row level security;
revoke all on public.original_lines from anon, authenticated;

-- ---------------------------------------------------------------------------
-- 4. News candidates (0014's signature and columns). New params (all optional):
--   gentle (bool), allowUnclassified (bool), topicCap (int), freshnessWeight, relevanceWeight,
--   approvedBonus (numbers), preferredOutlets (text[]). Without them the defaults below apply.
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
          and s.item_id = 'news:' || o.id::text || ':' || prm.language || ':' || prm.level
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

-- ---------------------------------------------------------------------------
-- 5. The `news_quality` job's helpers.

-- Verdicts in one call: p = [{ id, kind, toneOk, toneReason, relevance, qualityOk, qualityReason }].
-- A story that is not served is expired at once, so no reader (feed, source pages, list) sees it.
create or replace function public.save_news_verdicts(p jsonb, p_version smallint)
returns integer
language plpgsql
set search_path = public
as $$
declare
  v_count integer;
begin
  update public.originals o
  set tone_ok            = (v ->> 'toneOk')::boolean,
      tone_reason        = left(v ->> 'toneReason', 24),
      relevance          = least(1, greatest(0, (v ->> 'relevance')::real)),
      page_kind          = left(v ->> 'kind', 24),
      quality_ok         = (v ->> 'qualityOk')::boolean,
      quality_reason     = left(v ->> 'qualityReason', 120),
      classified_at      = now(),
      classifier_version = p_version,
      expires_at         = case when (v ->> 'qualityOk')::boolean then o.expires_at else least(coalesce(o.expires_at, now()), now()) end
  from jsonb_array_elements(coalesce(p, '[]'::jsonb)) v
  where o.id = (v ->> 'id')::uuid and o.kind = 'news';
  get diagnostics v_count = row_count;
  return v_count;
end;
$$;

-- Served news stories with no image whose last lookup is older than p_retry_before (or never ran).
create or replace function public.news_needing_image(p_limit integer, p_retry_before timestamptz)
returns table (id uuid, url text, outlet_name text, topics text[])
language sql
stable
set search_path = public
as $$
  select o.id, o.provenance ->> 'url', coalesce(o.provenance ->> 'outletName', o.outlet_id), o.topics
  from public.originals o
  where o.kind = 'news'
    and o.quality_ok is true
    and (o.expires_at is null or o.expires_at > now())
    and jsonb_array_length(o.images) = 0
    and (o.image_checked_at is null or o.image_checked_at < p_retry_before)
    and o.provenance ->> 'url' like 'https://%'
  order by o.published_at desc nulls last, o.id
  limit greatest(0, p_limit);
$$;

-- First-open seeding: live originals of these kinds with no level-version row at all at (language,
-- level). News must be judged and served; at a gentle level (A1) it must also be `tone_ok`.
create or replace function public.first_open_seed_ids(p_language text, p_level text, p_kinds text[], p_limit integer)
returns table (id uuid)
language sql
stable
set search_path = public
as $$
  select o.id
  from public.originals o
  where o.kind = any (coalesce(p_kinds, '{}'))
    and (o.expires_at is null or o.expires_at > now())
    and (o.kind <> 'news' or (o.quality_ok is true and (p_level <> 'A1' or o.tone_ok is true)))
    and not exists (
      select 1 from public.original_level_versions v
      where v.original_id = o.id and v.language = p_language and v.level = p_level
    )
  order by (o.kind = 'news') desc, coalesce(o.published_at, o.fetched_at) desc, o.id
  limit greatest(0, p_limit);
$$;

-- Originals lacking a line for one (target, native) pair. Failed lines past 3 attempts are skipped.
create or replace function public.headline_lines_queue(p_target text, p_native text, p_limit integer)
returns table (id uuid, kind text, language text, headline text, body text, outlet_name text, missing text[])
language sql
stable
set search_path = public
as $$
  with live as (
    select o.id, o.kind, o.language, o.headline, o.body, o.provenance ->> 'outletName' as outlet_name, o.published_at, o.fetched_at
    from public.originals o
    where (o.expires_at is null or o.expires_at > now())
      and (o.kind in ('discover', 'story') or (o.kind = 'news' and o.quality_ok is true))
  ),
  need as (
    select l.*, array_remove(array[
      case when not exists (select 1 from public.original_lines x where x.original_id = l.id and x.kind = 'native_headline' and x.language = p_native
                              and (x.status = 'ready' or x.attempts >= 3)) then 'native_headline' end,
      case when not exists (select 1 from public.original_lines x where x.original_id = l.id and x.kind = 'target_line' and x.language = p_target
                              and (x.status = 'ready' or x.attempts >= 3)) then 'target_line' end
    ], null) as missing
    from live l
  )
  select n.id, n.kind, n.language, n.headline, n.body, n.outlet_name, n.missing
  from need n
  where cardinality(n.missing) > 0
  order by (n.kind = 'news') desc, coalesce(n.published_at, n.fetched_at) desc, n.id
  limit greatest(0, p_limit);
$$;

create or replace function public.fail_headline_line(p_original_id uuid, p_kind text, p_language text, p_error text)
returns void
language sql
set search_path = public
as $$
  insert into public.original_lines as l (original_id, kind, language, status, attempts, last_error)
  values (p_original_id, p_kind, p_language, 'failed', 1, left(p_error, 300))
  on conflict (original_id, kind, language) do update
    set attempts = l.attempts + 1, last_error = left(p_error, 300), updated_at = now()
    where l.status = 'failed';
$$;

revoke execute on function public.save_news_verdicts(jsonb, smallint) from public, anon, authenticated;
revoke execute on function public.news_needing_image(integer, timestamptz) from public, anon, authenticated;
revoke execute on function public.first_open_seed_ids(text, text, text[], integer) from public, anon, authenticated;
revoke execute on function public.headline_lines_queue(text, text, integer) from public, anon, authenticated;
revoke execute on function public.fail_headline_line(uuid, text, text, text) from public, anon, authenticated;
grant execute on function public.save_news_verdicts(jsonb, smallint) to service_role;
grant execute on function public.news_needing_image(integer, timestamptz) to service_role;
grant execute on function public.first_open_seed_ids(text, text, text[], integer) to service_role;
grant execute on function public.headline_lines_queue(text, text, integer) to service_role;
grant execute on function public.fail_headline_line(uuid, text, text, text) to service_role;

-- ---------------------------------------------------------------------------
-- 6. The scheduler and the run log. `originals_invoke` (0012/0015) learns `news_quality`; the run
-- log's job list is 0030's plus `news_quality` and `pack_pregen`. (A later migration that re-creates
-- either list must keep these names.)
alter table public.ingest_runs drop constraint if exists ingest_runs_job_check;
alter table public.ingest_runs add constraint ingest_runs_job_check
  check (job in ('ingest', 'enrich', 'refresh', 'news_ingest', 'discover_agent', 'level_versions', 'lesson_starter', 'reverse',
                 'news_quality', 'pack_pregen'));

create or replace function public.originals_invoke(p_function text)
returns bigint
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_url text;
  v_secret text;
begin
  if p_function not in ('news_ingest', 'discover_agent', 'level_versions', 'news_quality') then
    raise exception 'originals_invoke: unknown function %', p_function;
  end if;
  select decrypted_secret into v_url from vault.decrypted_secrets where name = 'project_url';
  select decrypted_secret into v_secret from vault.decrypted_secrets where name = 'clip_pool_cron_secret';
  if v_url is null or v_secret is null then
    raise exception 'originals_invoke: Vault secrets project_url / clip_pool_cron_secret are missing';
  end if;
  return net.http_post(
    url := v_url || '/functions/v1/' || p_function,
    headers := jsonb_build_object('Content-Type', 'application/json', 'x-okiri-cron-secret', v_secret),
    body := jsonb_build_object('trigger', 'pg_cron', 'at', now()),
    timeout_milliseconds := 10000
  );
end;
$$;

revoke execute on function public.originals_invoke(text) from public, anon, authenticated;

select cron.unschedule(jobname) from cron.job where jobname = 'news-quality';
-- NEWS_QUALITY_CONFIG.job.runEveryMinutes = 10, offset from level_versions (*/10) so the two alternate.
select cron.schedule('news-quality', '5-55/10 * * * *', $$ select public.originals_invoke('news_quality'); $$);

commit;
