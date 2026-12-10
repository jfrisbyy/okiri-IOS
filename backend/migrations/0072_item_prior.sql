-- 0072 — content-derived item priors (engine v3 backlog item 2; docs/engine-v3-design.md §2.3 C2;
-- owner decision D3 of 10 December 2026, docs/decisions/engine-v3-2026-12-10.md).
--
-- With no users, `item_stats` is empty: every item of a kind starts from the same completion rate and
-- the server's orders (starter, interest, trending, fresh) cannot tell items apart. This migration lets
-- each item carry a prior computed from its CONTENT before anyone has watched it, counted as a few
-- pseudo-impressions so real impressions take over by themselves.
--
--   1. videos.like_ratio: likes per view at the last YouTube fetch (D3). The like count is never stored.
--      The ratio sits on the video row, so it is refreshed or deleted on the row's 30-day clock.
--      `record_video_like_ratios` writes it (called by `ingest` and `refresh`).
--   2. item_prior: one derived number per item (`prior_complete`) and the derived logit terms behind it.
--      Keyed by the wire item id (`yt:<video id>` today; Okiri's own items may follow). A pool video's
--      prior is deleted with the video (trigger), so nothing derived from YouTube outlives its row here.
--      Service role only. No learner or install data: account and install deletion are unchanged.
--   3. item_prior_queue / upsert_item_priors: the `enrich` job's read and write
--      (`_shared/item_prior_store.ts`). A video is compared only with its own channel's pool videos.
--   4. feed_candidates_v2: 0018's definition with the prior joined in. `contentPriorN` (the request
--      plan's pseudo-impression count) enters the smoothed completion that starter, interest, adjacent,
--      search and explore already order by; `trending` ranks an item that has a prior before it has
--      impressions; `fresh` orders by freshness × smoothed completion. With `contentPriorN` absent or 0
--      every source's rows and order are exactly 0018's. One new result column, `content_prior`, so
--      the function is dropped and created again (a return type cannot be replaced); grants re-issued.
--
-- Additive: one nullable column, one new table, new functions, one function re-created. Deploy order
-- with the Edge Functions is free: the old `feed` ignores the new column and sends no `contentPriorN`
-- (old orders); the new `feed` against the old function sends a parameter the old function ignores.
--
-- Rollback: re-run `feed_candidates_v2` from 0018 (drop first); `drop table item_prior`; drop
-- `record_video_like_ratios`, `item_prior_queue`, `upsert_item_priors`, `item_prior_drop_video` and its
-- trigger; `alter table videos drop column like_ratio`.

begin;

-- ---------------------------------------------------------------------------
-- 1. Likes per view on the video row (the YouTube-terms clock is the row's own).
alter table public.videos add column if not exists like_ratio real;
alter table public.videos drop constraint if exists videos_like_ratio_check;
alter table public.videos add constraint videos_like_ratio_check check (like_ratio is null or (like_ratio >= 0 and like_ratio <= 1));

-- p_rows = [{ id, like_ratio }]; a null ratio clears the stored one (likes hidden, too few views).
create or replace function public.record_video_like_ratios(p_rows jsonb)
returns integer
language sql
set search_path = public
as $$
  with u as (
    update public.videos v
       set like_ratio = r.like_ratio
      from jsonb_to_recordset(coalesce(p_rows, '[]'::jsonb)) as r(id text, like_ratio real)
     where v.id = r.id
       and v.like_ratio is distinct from r.like_ratio
       and (r.like_ratio is null or (r.like_ratio >= 0 and r.like_ratio <= 1))
    returning 1
  )
  select count(*)::int from u;
$$;

-- ---------------------------------------------------------------------------
-- 2. The derived prior.
create table if not exists public.item_prior (
  item_id        text primary key check (item_id ~ '^[a-z]{2,12}:[A-Za-z0-9:._-]{1,120}$'),
  language       text not null check (language ~ '^[a-z]{2,3}$'),
  kind           text not null check (kind ~ '^[a-z_]{1,24}$'),
  prior_complete real not null check (prior_complete > 0 and prior_complete < 1),
  -- Derived logit terms ({youtube, curation, judge}); never a count copied from a provider.
  terms          jsonb not null default '{}'::jsonb check (jsonb_typeof(terms) = 'object'),
  version        integer not null check (version > 0),
  computed_at    timestamptz not null default now()
);
create index if not exists item_prior_language_computed_idx on public.item_prior (language, computed_at);
alter table public.item_prior enable row level security;   -- no policy: service role only
revoke all on public.item_prior from public, anon, authenticated;
grant select, insert, update, delete on public.item_prior to service_role;

-- A pool video's prior goes when the video goes (refresh, enrich and the hard limit all delete rows).
create or replace function public.item_prior_drop_video()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  delete from public.item_prior where item_id = 'yt:' || old.id;
  return old;
end;
$$;
drop trigger if exists videos_drop_item_prior on public.videos;
create trigger videos_drop_item_prior
after delete on public.videos
for each row execute function public.item_prior_drop_video();

-- ---------------------------------------------------------------------------
-- 3. The enrich job's queue and write.
-- p = { language, version, ageExponent, recomputeDays, limit }.
-- Popularity is ln(views + 1) − ageExponent · ln(ageDays + 1), the age being the video's age WHEN ITS
-- STATISTICS WERE READ (`metadata_refreshed_at`), the same expression as `_shared/item_prior.ts`
-- `agePopularity`. The channel's medians are taken over its pool videos in the same language.
create or replace function public.item_prior_queue(p jsonb)
returns table (
  id text, kind text, language text, popularity double precision, like_ratio real,
  channel_videos integer, channel_median_popularity double precision,
  channel_like_videos integer, channel_median_like_ratio double precision,
  approved_channel boolean, learner_friendly boolean, starter boolean
)
language sql
stable
set search_path = public
as $$
  with
  prm as (
    select p ->> 'language'                                          as language,
           greatest(1, coalesce((p ->> 'version')::int, 1))          as version,
           coalesce((p ->> 'ageExponent')::float8, 0.65)             as age_exp,
           greatest(1, coalesce((p ->> 'recomputeDays')::int, 7))    as recompute_days,
           least(2000, greatest(0, coalesce((p ->> 'limit')::int, 200))) as lim
  ),
  due as (
    select v.id, v.channel_id
    from public.videos v
    cross join prm
    left join public.item_prior ip on ip.item_id = 'yt:' || v.id
    where v.language = prm.language
      and (ip.item_id is null
           or ip.version < prm.version
           or ip.computed_at < v.metadata_refreshed_at
           or ip.computed_at < now() - make_interval(days => prm.recompute_days))
    order by (ip.item_id is null) desc, (v.pool_status = 'ready') desc, ip.computed_at nulls first, v.id
    limit (select lim from prm)
  ),
  pop as (
    select v.id, v.channel_id, v.like_ratio,
           case when v.view_count is not null and v.view_count >= 0 and v.published_at is not null
                then ln(v.view_count + 1)
                     - prm.age_exp * ln(greatest(extract(epoch from (v.metadata_refreshed_at - v.published_at)) / 86400.0, 0) + 1)
           end as popularity
    from public.videos v
    cross join prm
    where v.language = prm.language
      and (v.id in (select d.id from due d)
           or v.channel_id in (select d.channel_id from due d where d.channel_id is not null))
  ),
  ch as (
    select x.channel_id,
           count(x.popularity)::int                                                                  as n_pop,
           percentile_cont(0.5) within group (order by x.popularity) filter (where x.popularity is not null) as med_pop,
           count(x.like_ratio)::int                                                                  as n_like,
           percentile_cont(0.5) within group (order by x.like_ratio) filter (where x.like_ratio is not null) as med_like
    from pop x
    where x.channel_id is not null
    group by x.channel_id
  )
  select v.id, v.kind, v.language, x.popularity, v.like_ratio,
         coalesce(ch.n_pop, 0), ch.med_pop, coalesce(ch.n_like, 0), ch.med_like,
         coalesce(c.status = 'approved', false), v.learner_friendly, v.starter_band is not null
  from due d
  join public.videos v on v.id = d.id
  join pop x on x.id = d.id
  left join ch on ch.channel_id = v.channel_id
  left join public.channels c on c.id = v.channel_id
  order by v.id;
$$;

-- p_rows = [{ item_id, language, kind, prior_complete, terms, version }]. Returns the rows written.
-- A row for a pool video that no longer exists is not written (it was deleted between read and write).
create or replace function public.upsert_item_priors(p_rows jsonb)
returns integer
language sql
set search_path = public
as $$
  with w as (
    insert into public.item_prior as ip (item_id, language, kind, prior_complete, terms, version, computed_at)
    select r.item_id, r.language, r.kind, r.prior_complete, coalesce(r.terms, '{}'::jsonb), r.version, now()
    from jsonb_to_recordset(coalesce(p_rows, '[]'::jsonb))
           as r(item_id text, language text, kind text, prior_complete real, terms jsonb, version integer)
    where r.item_id is not null
      and (r.item_id not like 'yt:%' or exists (select 1 from public.videos v where 'yt:' || v.id = r.item_id))
    on conflict (item_id) do update
      set language = excluded.language, kind = excluded.kind, prior_complete = excluded.prior_complete,
          terms = excluded.terms, version = excluded.version, computed_at = excluded.computed_at
    returning 1
  )
  select count(*)::int from w;
$$;

-- ---------------------------------------------------------------------------
-- 4. feed_candidates_v2 (0018's, with the content prior). The return type gains a column, so the
--    function is dropped and created again inside this transaction.
drop function if exists public.feed_candidates_v2(jsonb);
create function public.feed_candidates_v2(p jsonb)
returns table (
  source text, source_score double precision,
  id text, kind text, topic text, title text, channel_id text, channel_title text,
  duration_seconds integer, thumbnail_url text, published_at timestamptz, audio_match text,
  requires_target_transcript boolean, clip_start double precision, clip_end double precision,
  estimated_band text, difficulty_score real, words_per_second real,
  lemma_ids integer[], lemma_counts smallint[], lemma_bands smallint[], form_map jsonb,
  syllables_per_second real, lex_stats jsonb, starter_band text, learner_friendly boolean,
  topics jsonb, item_counts jsonb, channel_counts jsonb,
  content_prior real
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
      greatest(0, coalesce((p ->> 'contentPriorN')::float8, 0))      as prior_n,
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
           -- 0072: the content prior counts as `prior_m` impressions at `prior_c` (0 without a prior or with the switch off).
           case when pr.item_id is null then 0 else prm.prior_n end                    as prior_m,
           coalesce(pr.prior_complete, 0)::float8                                      as prior_c,
           (coalesce(st.completions, 0)
              + case when pr.item_id is null then 0 else prm.prior_n end * coalesce(pr.prior_complete, 0)
              + prm.k * coalesce((p -> 'priorComplete' ->> e.kind)::float8, 0.35))
             / (coalesce(st.impressions, 0) + case when pr.item_id is null then 0 else prm.prior_n end + prm.k) as completion,
           case when e.published_at is null then prm.undated
                else greatest(prm.undated * 0.5,
                              exp(-ln(2) * extract(epoch from (now() - e.published_at)) / 3600.0 / prm.half_life)) end as fresh
    from el e
    cross join prm
    left join public.item_stats st
      on st.item_id = 'yt:' || e.id and st.language = e.language and st.level_band = prm.band
    left join public.item_prior pr
      on pr.item_id = 'yt:' || e.id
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
  -- 0072: an item with a content prior is ranked from the first day (the prior as pseudo-impressions of the
  -- window); real impressions in the window outweigh it as they arrive. Without a prior: `w.n > 0`, as before.
  s_trending as (
    select 'trending'::text, sc.id,
           (coalesce(w.c, 0) + sc.prior_m * sc.prior_c + prm.k * coalesce((p -> 'priorComplete' ->> sc.kind)::float8, 0.35))
             / (coalesce(w.n, 0) + sc.prior_m + prm.k)
           + 2.0 * (coalesce(w.sh, 0) + prm.k * 0.01) / (coalesce(w.n, 0) + prm.k)
           + 1.5 * (coalesce(w.sv, 0) + prm.k * 0.02) / (coalesce(w.n, 0) + prm.k) as score
    from sc
    cross join prm
    left join window_stats w on w.item_id = 'yt:' || sc.id
    where coalesce(w.n, 0) > 0 or sc.prior_m > 0
    order by score desc, sc.id
    limit (select trending from lim)
  ),
  -- 0072: inside the fresh window, freshness times the smoothed completion (which carries the prior);
  -- with the switch off the order is newest first, as before.
  s_fresh as (
    select 'fresh'::text, sc.id, case when prm.prior_n > 0 then sc.fresh * sc.completion else sc.fresh end
    from sc
    cross join prm
    join public.channels c on c.id = sc.channel_id and c.status = 'approved'
    where sc.published_at > now() - make_interval(hours => prm.fresh_hours)
    order by case when prm.prior_n > 0 then sc.fresh * sc.completion end desc nulls last, sc.published_at desc, sc.id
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
            where cs.channel_id = v.channel_id and cs.language = v.language and cs.level_band = p ->> 'band'),
         (select pr.prior_complete from public.item_prior pr
            where pr.item_id = 'yt:' || v.id and coalesce((p ->> 'contentPriorN')::float8, 0) > 0)
  from nominated n
  join el v on v.id = n.id
  left join item_topic_json tj on tj.item_id = v.id;
$$;

-- ---------------------------------------------------------------------------
-- Grants: service role only.
revoke execute on function public.record_video_like_ratios(jsonb) from public, anon, authenticated;
revoke execute on function public.item_prior_drop_video() from public, anon, authenticated;
revoke execute on function public.item_prior_queue(jsonb) from public, anon, authenticated;
revoke execute on function public.upsert_item_priors(jsonb) from public, anon, authenticated;
revoke execute on function public.feed_candidates_v2(jsonb) from public, anon, authenticated;
grant execute on function public.record_video_like_ratios(jsonb) to service_role;
grant execute on function public.item_prior_queue(jsonb) to service_role;
grant execute on function public.upsert_item_priors(jsonb) to service_role;
grant execute on function public.feed_candidates_v2(jsonb) to service_role;

commit;
