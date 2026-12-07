-- 0009_topics.sql
--
-- FOR REVIEW ONLY — not applied by any automation. Apply manually after review,
-- after 0002–0004, 0007 (languages) and 0008, then apply backend/seed/topics_v1.sql.
-- FE-4 (topic hierarchy), build plan §2.3, §2.4 and FE-4.
--
-- Why: one flat FeedTopic per item cannot tell basketball from football, so
-- taste cannot generalise ("more sports, since you like basketball") or go
-- sideways by exploration. Items get up to three nodes of a 3-level tree
-- (domain → topic → niche) with weights summing to 1.
--
-- What it does
--   1. `topics`: the tree. Language-neutral, English labels only (the UI's own
--      language; never target-language text). Rows come from the seed file,
--      generated from supabase/functions/_shared/topic_tree_v1.json — the same
--      file the app bundles as FeedTopicTree.json. Ids are stable forever: a
--      node is retired (`retired_at`), never renumbered or reused. Clients may
--      read it (the app refreshes its bundled copy from here).
--   2. `item_topics`: up to three nodes per pool item, with the weight and the
--      most trusted source that named the node (owner > channel > YouTube topics
--      > LLM > category > legacy backfill). Keyed by target language like every
--      engine table. Derived from YouTube data, so it is kept separable: it can
--      be dropped without touching `videos` (build plan §5.1, derived data).
--      Service role only.
--   3. `channels.topic_ids`: a channel's default nodes (owner curation, or
--      derived from its tagged items). Backfilled from the legacy `topics`
--      (FeedTopic raw values → level-1 ids).
--   4. `videos.topic_tagger_version`: which tagger version tagged the item; the
--      enrich job re-tags items below CONFIG.topics.taggerVersion.
--   5. Every new video gets its level-1 node at once (trigger, from the legacy
--      `videos.topic`), so 100% of ready items carry at least a domain before the
--      tagger refines them; deleting a video deletes its tags.
--   6. `quota_ledger` accepts provider 'openrouter' (kind 'topic_classifier':
--      the classifier's daily cap, CONFIG.topics.classifierDailyCap). No live
--      classifier is wired yet (owner decision 11).
--   7. Functions for the enrich job: topic_tag_queue, set_item_topics and
--      topics_backfill_level1 (also called by the seed). Service role only.
--
-- Rollback: drop the triggers and functions below, drop table item_topics,
-- drop table topics, drop columns channels.topic_ids and
-- videos.topic_tagger_version, and restore quota_ledger's provider check to
-- ('youtube', 'supadata').

begin;

-- ---------------------------------------------------------------------------
-- 1. topics
create table if not exists public.topics (
  id              integer primary key check (id > 0),
  parent_id       integer references public.topics (id),
  depth           smallint not null check (depth between 1 and 3),
  slug            text not null unique check (slug ~ '^[a-z0-9]+(_[a-z0-9]+)*$'),
  label_en        text not null check (btrim(label_en) <> ''),
  description_en  text,
  wikipedia_urls  text[] not null default '{}',          -- YouTube topicDetails URLs meaning this node
  feed_topic      text,                                   -- level 1 only: the app's FeedTopic raw value
  sensitive       boolean not null default false,         -- applies to the node and its descendants
  taste           boolean not null default true,          -- false: Okiri's practice node, never on media
  tree_version    smallint not null,
  retired_at      timestamptz,                            -- a retired node keeps its id forever
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  check ((depth = 1) = (parent_id is null)),
  check ((depth = 1) = (feed_topic is not null))
);
create index if not exists topics_parent_idx on public.topics (parent_id);

drop trigger if exists topics_set_updated_at on public.topics;
create trigger topics_set_updated_at before update on public.topics
  for each row execute function public.clip_pool_set_updated_at();

-- ---------------------------------------------------------------------------
-- 2. item_topics
create table if not exists public.item_topics (
  item_id         text not null,                          -- videos.id (news stories: FE-14's own id, never 11 chars)
  topic_id        integer not null references public.topics (id),
  weight          real not null check (weight > 0 and weight <= 1),
  source          text not null check (source in ('owner', 'channel', 'youtube_topics', 'llm', 'category', 'legacy')),
  language        text not null references public.languages (code),
  tagger_version  smallint not null default 0,
  tagged_at       timestamptz not null default now(),
  primary key (item_id, topic_id)
);
-- Candidate generation (FE-7): items of a node, heaviest first.
create index if not exists item_topics_topic_idx on public.item_topics (language, topic_id, weight desc);

-- ---------------------------------------------------------------------------
-- 3–4. channels.topic_ids, videos.topic_tagger_version
alter table public.channels add column if not exists topic_ids integer[] not null default '{}';
create index if not exists channels_topic_ids_idx on public.channels using gin (topic_ids);

alter table public.videos add column if not exists topic_tagger_version smallint;
create index if not exists videos_topic_tag_idx
  on public.videos (language, (coalesce(topic_tagger_version, 0)));

-- ---------------------------------------------------------------------------
-- 5. A new video's level-1 node at once; a deleted video's tags go with it.
create or replace function public.videos_seed_level1_topic()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  insert into public.item_topics (item_id, topic_id, weight, source, language, tagger_version)
  select new.id, t.id, 1, 'legacy', new.language, 0
  from public.topics t
  where t.depth = 1 and t.slug = new.topic and t.taste and t.retired_at is null
  on conflict do nothing;
  return new;
end;
$$;

drop trigger if exists videos_seed_level1_topic on public.videos;
create trigger videos_seed_level1_topic after insert on public.videos
  for each row execute function public.videos_seed_level1_topic();

create or replace function public.videos_delete_item_topics()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  delete from public.item_topics where item_id = old.id;
  return old;
end;
$$;

drop trigger if exists videos_delete_item_topics on public.videos;
create trigger videos_delete_item_topics after delete on public.videos
  for each row execute function public.videos_delete_item_topics();

-- ---------------------------------------------------------------------------
-- 6. The classifier's spend in the existing ledger.
alter table public.quota_ledger drop constraint if exists quota_ledger_provider_check;
alter table public.quota_ledger add constraint quota_ledger_provider_check
  check (provider in ('youtube', 'supadata', 'openrouter'));

-- ---------------------------------------------------------------------------
-- 7. Functions for the enrich job.

-- Level-1 tags for items that have none, and channel defaults from the legacy
-- FeedTopic tags. Idempotent; returns the number of item tags added.
create or replace function public.topics_backfill_level1()
returns integer
language plpgsql
set search_path = public
as $$
declare
  added integer;
begin
  insert into public.item_topics (item_id, topic_id, weight, source, language, tagger_version)
  select v.id, t.id, 1, 'legacy', v.language, 0
  from public.videos v
  join public.topics t on t.depth = 1 and t.slug = v.topic and t.taste and t.retired_at is null
  where not exists (select 1 from public.item_topics i where i.item_id = v.id)
  on conflict do nothing;
  get diagnostics added = row_count;

  update public.channels c
     set topic_ids = coalesce((select array_agg(t.id order by t.id)
                               from public.topics t
                               where t.depth = 1 and t.slug = any (c.topics) and t.taste and t.retired_at is null), '{}')
   where c.topic_ids = '{}' and c.topics <> '{}';
  return added;
end;
$$;

-- Items of one language whose tags predate tagger version p_version: the ids in
-- p_prefer first (enriched this run), then ready items, newest first.
create or replace function public.topic_tag_queue(p_language text, p_version smallint, p_prefer text[], p_limit integer)
returns table (
  id text, channel_id text, title text, description text, category_id text, topic_categories text[], topic text
)
language sql
stable
set search_path = public
as $$
  select v.id, v.channel_id, v.title, v.description, v.category_id, v.topic_categories, v.topic
  from public.videos v
  where v.language = p_language
    and coalesce(v.topic_tagger_version, 0) < p_version
  order by (v.id = any (coalesce(p_prefer, '{}'))) desc,
           (v.pool_status = 'ready') desc,
           v.published_at desc nulls last
  limit greatest(p_limit, 0);
$$;

-- Replaces an item's tags in one transaction and stamps the tagger version.
-- p_tags: [{"id": 1203, "w": 0.7, "source": "channel"}, …] (weights sum to 1).
-- An item the owner corrected (any 'owner' row) keeps its tags untouched.
-- Returns the number of tags written. An unknown node id fails the call (the
-- seed is behind the tree file): nothing is written and the item stays queued.
create or replace function public.set_item_topics(p_item_id text, p_language text, p_tags jsonb, p_version smallint)
returns integer
language plpgsql
set search_path = public
as $$
declare
  written integer := 0;
begin
  if not exists (select 1 from public.item_topics where item_id = p_item_id and source = 'owner') then
    delete from public.item_topics where item_id = p_item_id;
    insert into public.item_topics (item_id, topic_id, weight, source, language, tagger_version)
    select p_item_id, (t ->> 'id')::integer, (t ->> 'w')::real, t ->> 'source', p_language, p_version
    from jsonb_array_elements(coalesce(p_tags, '[]'::jsonb)) as t
    where (t ->> 'w')::real > 0;
    get diagnostics written = row_count;
  end if;
  update public.videos set topic_tagger_version = p_version where id = p_item_id;
  return written;
end;
$$;

-- ---------------------------------------------------------------------------
-- Access. The tree is public reference data (English labels, also bundled in
-- the app); item tags and the functions are service role only, like the pool.
alter table public.topics enable row level security;
alter table public.item_topics enable row level security;
revoke all on public.topics, public.item_topics from anon, authenticated;
grant select on public.topics to anon, authenticated;
drop policy if exists "Clients read the live topic tree" on public.topics;
create policy "Clients read the live topic tree"
  on public.topics for select to anon, authenticated
  using (retired_at is null);

revoke execute on function public.topics_backfill_level1() from public, anon, authenticated;
revoke execute on function public.topic_tag_queue(text, smallint, text[], integer) from public, anon, authenticated;
revoke execute on function public.set_item_topics(text, text, jsonb, smallint) from public, anon, authenticated;
revoke execute on function public.videos_seed_level1_topic() from public, anon, authenticated;
revoke execute on function public.videos_delete_item_topics() from public, anon, authenticated;
grant execute on function public.topics_backfill_level1() to service_role;
grant execute on function public.topic_tag_queue(text, smallint, text[], integer) to service_role;
grant execute on function public.set_item_topics(text, text, jsonb, smallint) to service_role;

-- Items that already exist get their level-1 node (a no-op until the seed has run;
-- the seed calls it again).
select public.topics_backfill_level1();

commit;
