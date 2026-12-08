-- 0030 — Reverse videos (wave 5; pass 3 notes, 8 December 2026: "Native-language help: decided",
-- "Reverse videos: how they work").
-- FOR REVIEW: applied only by the lead / owner. Additive and re-runnable: no column, row or table is
-- dropped, no existing function is redefined. Depends on 0002 (videos, chart_state), 0007 (languages),
-- 0008 (user_seen), 0011 (daily_counters) and 0026 (videos.region_*, unplayable_reports).
--
-- A reverse video is familiar content in the learner's NATIVE language (trending charts and searches of
-- that language's own region; never songs) with TARGET-language subtitles made once per video by the
-- `reverse` job, checked line by line, and shared by every learner (`_shared/reverse*.ts`).
--
--   1. `languages` row per reverse native language (English today), NOT enabled: `videos.language`
--      references `languages(code)`, and a reverse video's `language` is its audio's (native) language,
--      so one row serves every target language. `enabled = false` keeps it out of every request path.
--   2. `videos.pool_role` ('target' | 'reverse', default 'target'): every existing row stays 'target'.
--      Target-language pools filter on their own `language` and never see a reverse row.
--   3. `video_ai_subtitles` (video, target language, variant simple|natural): the checked lines with
--      their timings (`segments`, seconds, like `video_captions`), or a failed attempt with its reason.
--      Rows go with their video (on delete cascade: the monthly refresh and its deletions cover them).
--      NO learner or install data: account and install deletion are unchanged.
--      RLS on with no client policy: only the service role (the `captions`, `feed` and `reverse`
--      functions) reads or writes it.
--   4. `reverse_candidates(p jsonb)`: the feed's `reverse` source — the native language's reverse videos
--      with a ready subtitle version for the target (the requested variant, or the listed fallbacks),
--      minus excluded, blocked, seen, region-blocked and reported-unplayable videos (the same rules as
--      `feed_v2_eligible`), in a seeded order. Service role only.
--   5. `reverse_subtitle_work(p jsonb)`: the job's queue — (video, target, variant) with no ready version
--      and no failure younger than `retryDays`, newest videos first. Service role only.
--   6. `ingest_runs.job` also accepts 'reverse' (the check as 0016 left it, widened).
--   7. `reverse_invoke()` and the hourly schedule `reverse-videos` (minute 37), when pg_cron exists.
--
-- Rollback: unschedule 'reverse-videos'; drop functions reverse_invoke, reverse_subtitle_work,
-- reverse_candidates; drop table video_ai_subtitles; delete from videos where pool_role = 'reverse';
-- alter table videos drop column pool_role; delete the 'en' languages row if nothing else references it.
-- (Destructive: the owner runs it by hand, never this file.)

begin;

-- ---------------------------------------------------------------------------
-- 1. The reverse native languages (REVERSE_CONFIG.natives), never enabled as targets here.
insert into public.languages (code, display_name_en, enabled, feed_ready, text_search_config, tokenizer_id, chart_region_codes)
values ('en', 'English', false, false, 'english', 'reverse-native', '{US,GB}')
on conflict (code) do nothing;

-- ---------------------------------------------------------------------------
-- 2. The pool role of a video.
alter table public.videos add column if not exists pool_role text not null default 'target';
do $$
begin
  if not exists (select 1 from pg_constraint where conname = 'videos_pool_role_check') then
    alter table public.videos add constraint videos_pool_role_check check (pool_role in ('target', 'reverse'));
  end if;
end
$$;
create index if not exists videos_reverse_idx on public.videos (language, fetched_at desc) where pool_role = 'reverse';

-- The run log learns the reverse job (the list as 0016 left it, plus 'reverse': a wider check, nothing dropped).
alter table public.ingest_runs drop constraint if exists ingest_runs_job_check;
alter table public.ingest_runs add constraint ingest_runs_job_check
  check (job in ('ingest', 'enrich', 'refresh', 'news_ingest', 'discover_agent', 'level_versions', 'lesson_starter', 'reverse'));

-- ---------------------------------------------------------------------------
-- 3. AI subtitles of reverse videos.
create table if not exists public.video_ai_subtitles (
  video_id      text not null references public.videos (id) on delete cascade,
  lang          text not null check (lang ~ '^[a-z]{2,3}$'),          -- the target language of the lines
  variant       text not null check (variant in ('simple', 'natural')),
  native_lang   text not null check (native_lang ~ '^[a-z]{2,3}$'),   -- the audio's language
  status        text not null check (status in ('ready', 'failed')),
  segments      jsonb not null default '[]'::jsonb check (jsonb_typeof(segments) = 'array'),
  lines_total   integer not null default 0 check (lines_total >= 0),
  lines_dropped integer not null default 0 check (lines_dropped >= 0),
  llm_calls     integer not null default 0 check (llm_calls >= 0),
  reason        text,                                                -- why a version failed
  created_at    timestamptz not null default now(),
  updated_at    timestamptz not null default now(),
  primary key (video_id, lang, variant),
  check (status <> 'ready' or jsonb_array_length(segments) > 0)
);
create index if not exists video_ai_subtitles_ready_idx on public.video_ai_subtitles (lang, variant) where status = 'ready';

alter table public.video_ai_subtitles enable row level security;
revoke all on public.video_ai_subtitles from anon, authenticated;
grant select, insert, update, delete on public.video_ai_subtitles to service_role;

-- ---------------------------------------------------------------------------
-- 4. The feed's reverse source.
--
-- p: { native, language, variants: [text…] (the requested variant first), userId, exclude: [videoId…],
--      blockedCreators: [channelId…], seenDays, metadataDays, seed, limit, country,
--      unplayableMinInstalls, unplayableDays, unplayableGlobalCodes, unplayableCountryCodes }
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
  where v.pool_role = 'reverse'
    and v.language = p ->> 'native'
    and v.language is distinct from p ->> 'language'
    and v.metadata_refreshed_at > now() - make_interval(days => coalesce((p ->> 'metadataDays')::int, 30))
    and v.is_embeddable
    and not v.is_age_restricted
    and coalesce(v.made_for_kids, false) = false
    and exists (
      select 1 from public.video_ai_subtitles s
      where s.video_id = v.id
        and s.lang = p ->> 'language'
        and s.status = 'ready'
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

-- ---------------------------------------------------------------------------
-- 5. The subtitle job's queue.
--
-- p: { native, targets: [text…], variants: [text…], retryDays, limit }
-- One row per (video, target, variant) still to make: no ready version and no failure within retryDays.
-- Videos whose native captions are known to be missing ('none', 'failed') are never queued.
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
  where v.pool_role = 'reverse'
    and v.language = p ->> 'native'
    and t.lang <> v.language
    and v.transcript_status not in ('none', 'failed', 'skipped')
    and not exists (
      select 1 from public.video_ai_subtitles s
      where s.video_id = v.id and s.lang = t.lang and s.variant = w.variant
        and (s.status = 'ready' or s.updated_at > now() - make_interval(days => coalesce((p ->> 'retryDays')::int, 7)))
    )
  order by v.fetched_at desc, v.id, t.lang, w.variant
  limit least(greatest(coalesce((p ->> 'limit')::int, 50), 0), 500);
$$;

revoke execute on function public.reverse_candidates(jsonb) from public, anon, authenticated;
revoke execute on function public.reverse_subtitle_work(jsonb) from public, anon, authenticated;
grant execute on function public.reverse_candidates(jsonb) to service_role;
grant execute on function public.reverse_subtitle_work(jsonb) to service_role;

commit;

-- ---------------------------------------------------------------------------
-- 7. The schedule (Supabase only: skipped where pg_cron, pg_net or Vault are absent, e.g. pg-check).
do $outer$
begin
  if not exists (select 1 from pg_namespace where nspname = 'cron')
     or not exists (select 1 from pg_namespace where nspname = 'net')
     or not exists (select 1 from pg_namespace where nspname = 'vault') then
    raise notice '0030: pg_cron / pg_net / Vault not present: reverse-videos not scheduled';
    return;
  end if;
  execute $fn$
    create or replace function public.reverse_invoke()
    returns bigint
    language plpgsql
    security definer
    set search_path = ''
    as $body$
    declare
      v_url text;
      v_secret text;
    begin
      select decrypted_secret into v_url from vault.decrypted_secrets where name = 'project_url';
      select decrypted_secret into v_secret from vault.decrypted_secrets where name = 'clip_pool_cron_secret';
      if v_url is null or v_secret is null then
        raise exception 'reverse_invoke: Vault secrets project_url / clip_pool_cron_secret are missing';
      end if;
      return net.http_post(
        url := v_url || '/functions/v1/reverse',
        headers := jsonb_build_object('Content-Type', 'application/json', 'x-okiri-cron-secret', v_secret),
        body := jsonb_build_object('trigger', 'pg_cron', 'at', now()),
        timeout_milliseconds := 10000
      );
    end;
    $body$;
  $fn$;
  execute 'revoke execute on function public.reverse_invoke() from public, anon, authenticated';
  perform cron.unschedule(jobname) from cron.job where jobname = 'reverse-videos';
  perform cron.schedule('reverse-videos', '37 * * * *', 'select public.reverse_invoke();');
end
$outer$;

-- Verification (run manually):
--   select code, enabled from public.languages order by code;                         -- en | f, fr | t
--   select pool_role, count(*) from public.videos group by 1;                          -- target only right after apply
--   select relrowsecurity from pg_class where oid = 'public.video_ai_subtitles'::regclass;   -- true
--   select count(*) from pg_policies where tablename = 'video_ai_subtitles';            -- 0 (service role only)
--   select jobname, schedule from cron.job where jobname = 'reverse-videos';           -- 37 * * * *
-- After the first runs:
--   select v.language, count(*) filter (where v.transcript_status = 'native') as captioned, count(*)
--   from public.videos v where v.pool_role = 'reverse' group by 1;
--   select lang, variant, status, count(*), sum(lines_dropped) from public.video_ai_subtitles group by 1, 2, 3;
--   select * from public.daily_counters where kind like 'reverse_%' order by day desc limit 10;
