-- 0023_official_items.sql
--
-- FOR REVIEW ONLY — not applied by any automation. Additive: one new table, one
-- read function and one write function; nothing existing is changed. Apply after
-- 0018 (it reads `user_seen` from 0008 and the languages of 0007), before the
-- task #35 version of the `feed` function is deployed (until then `feed` logs
-- "official_candidates failed" and serves the page without official items).
--
-- Task #35 (marketing plan §13, owner, 8 December 2026): finished marketing content
-- surfaces in the app from the official Okiri accounts (Okiri, Okiri News, Okiri
-- Sports, Okiri Stories), shown in the feed like any creator, clearly labelled as
-- Okiri's own, and on a small share cap. This is the content contract the marketing
-- pipeline writes to (documented for the marketing side in
-- docs/feed-engine-build-plan.md, "Appendix (task #35)"):
--
--  1. `official_items`: one row per finished, checked, PUBLISHED per-language video
--     (a YouTube upload on Okiri's channel), keyed by (language, marketing item id).
--     The writer is the marketing publisher (service role) through
--     `upsert_official_item(p)`; a takedown sets `status = 'withdrawn'`.
--  2. `official_candidates(p)`: the rows one feed request may see — live, in-app,
--     not expired, an allowed rights tier, a kind and level the request accepts,
--     not excluded, not seen by this learner within the window (never once
--     completed); followed accounts first, then the newest.
--
-- Access: service role only (the `feed` function and the marketing publisher).
--
-- Rollback (nothing else depends on it): drop the two functions and the table.

begin;

create table if not exists public.official_items (
  language              text not null references public.languages (code),
  -- The marketing check report id (`published-item.schema.json` `item_id`).
  marketing_item_id     text not null check (marketing_item_id ~ '^[A-Za-z0-9:._-]{1,128}$'),
  -- okiri | news | sports | stories today; the server serves only accounts in OFFICIAL_CONFIG.accounts.
  account               text not null check (account ~ '^[a-z][a-z0-9_]{1,23}$'),
  -- The marketing type (news, sports, story, viral, phrase, song, understand, series, …): kept for reporting.
  marketing_type        text not null check (marketing_type ~ '^[a-z][a-z0-9_-]{0,31}$'),
  -- Only video today: a YouTube upload on Okiri's own channel.
  format                text not null default 'video' check (format in ('video')),
  video_id              text not null check (video_id ~ '^[A-Za-z0-9_-]{11}$'),
  channel_id            text check (channel_id is null or channel_id ~ '^UC[A-Za-z0-9_-]{22}$'),
  duration_seconds      integer not null check (duration_seconds > 0 and duration_seconds <= 3600),
  is_short              boolean not null,
  -- The item's own reviewed title (target language), as published.
  title                 text not null check (length(btrim(title)) between 1 and 200),
  thumbnail_url         text check (thumbnail_url is null or thumbnail_url ~ '^https://'),
  -- The level the item was made for; null when it has none.
  level                 text check (level is null or level in ('A1', 'A2', 'B1', 'B2', 'C1', 'C2')),
  -- Topic-tree nodes [{id, w}] (FE-4); [] when untagged.
  topics                jsonb not null default '[]'::jsonb check (jsonb_typeof(topics) = 'array'),
  target_language_audio boolean not null default true,
  -- The check report's rights tier (original | licensed | clip_commentary | copyrighted_music).
  rights_tier           text not null check (rights_tier ~ '^[a-z_]{1,32}$'),
  -- The marketing side's own gate: the item passed every check and may appear in the app.
  in_app                boolean not null default false,
  status                text not null default 'live' check (status in ('live', 'withdrawn')),
  published_at          timestamptz not null,
  expires_at            timestamptz,
  withdrawn_at          timestamptz,
  created_at            timestamptz not null default now(),
  updated_at            timestamptz not null default now(),
  primary key (language, marketing_item_id),
  unique (language, video_id),
  check ((status = 'withdrawn') = (withdrawn_at is not null))
);

create index if not exists official_items_live_idx
  on public.official_items (language, published_at desc) where status = 'live' and in_app;

alter table public.official_items enable row level security;
revoke all on public.official_items from anon, authenticated;

-- The marketing publisher's write: insert or update one item (a re-publish updates it in place).
create or replace function public.upsert_official_item(p jsonb)
returns void
language sql
security definer
set search_path = public
as $$
  insert into public.official_items as o (
    language, marketing_item_id, account, marketing_type, format, video_id, channel_id, duration_seconds, is_short,
    title, thumbnail_url, level, topics, target_language_audio, rights_tier, in_app, status, published_at, expires_at,
    withdrawn_at, updated_at)
  values (
    p ->> 'language', p ->> 'marketingItemId', p ->> 'account', p ->> 'marketingType', coalesce(p ->> 'format', 'video'),
    p ->> 'videoId', p ->> 'channelId', (p ->> 'durationSeconds')::integer, (p ->> 'isShort')::boolean,
    p ->> 'title', p ->> 'thumbnailUrl', p ->> 'level', coalesce(p -> 'topics', '[]'::jsonb),
    coalesce((p ->> 'targetLanguageAudio')::boolean, true), p ->> 'rightsTier', coalesce((p ->> 'inApp')::boolean, false),
    coalesce(p ->> 'status', 'live'), (p ->> 'publishedAt')::timestamptz, (p ->> 'expiresAt')::timestamptz,
    case when coalesce(p ->> 'status', 'live') = 'withdrawn' then now() end, now())
  on conflict (language, marketing_item_id) do update set
    account = excluded.account, marketing_type = excluded.marketing_type, format = excluded.format,
    video_id = excluded.video_id, channel_id = excluded.channel_id, duration_seconds = excluded.duration_seconds,
    is_short = excluded.is_short, title = excluded.title, thumbnail_url = excluded.thumbnail_url, level = excluded.level,
    topics = excluded.topics, target_language_audio = excluded.target_language_audio, rights_tier = excluded.rights_tier,
    in_app = excluded.in_app, status = excluded.status, published_at = excluded.published_at,
    expires_at = excluded.expires_at,
    withdrawn_at = case when excluded.status = 'withdrawn' then coalesce(o.withdrawn_at, now()) end,
    updated_at = now();
$$;

-- One feed request's official candidates (task #35; `_shared/official_accounts.ts` plans `p`):
-- {language, levels[], kinds[], accounts[], followed[], rights[], exclude[], userId, seenDays, limit}.
create or replace function public.official_candidates(p jsonb)
returns table (
  account text, video_id text, channel_id text, duration_seconds integer, is_short boolean, title text,
  thumbnail_url text, level text, topics jsonb, target_language_audio boolean, published_at timestamptz,
  source_score double precision)
language sql
stable
security definer
set search_path = public
as $$
  with prm as (
    select
      p ->> 'language' as language,
      array(select jsonb_array_elements_text(coalesce(p -> 'levels', '[]'::jsonb))) as levels,
      array(select jsonb_array_elements_text(coalesce(p -> 'kinds', '[]'::jsonb))) as kinds,
      array(select jsonb_array_elements_text(coalesce(p -> 'accounts', '[]'::jsonb))) as accounts,
      array(select jsonb_array_elements_text(coalesce(p -> 'followed', '[]'::jsonb))) as followed,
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
  order by (o.account = any (prm.followed)) desc, o.published_at desc, o.video_id
  limit (select lim from prm);
$$;

revoke execute on function public.upsert_official_item(jsonb) from public, anon, authenticated;
revoke execute on function public.official_candidates(jsonb) from public, anon, authenticated;
grant execute on function public.upsert_official_item(jsonb) to service_role;
grant execute on function public.official_candidates(jsonb) to service_role;

commit;
