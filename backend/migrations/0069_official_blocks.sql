-- 0069 — official items honour the learner's blocks (engine accuracy audit D7, 9 December 2026).
--
-- `official_candidates` (0023) ignored `blocked.topics` and `blocked.creators`: a learner who blocked a
-- topic, or an Okiri channel, was still served its official items. `_shared/official_accounts.ts`
-- (`officialParams`) now sends `blockedTopics` (expanded to every node below a blocked one, as
-- `planRequest` does for the pool) and `blockedCreators`; this re-creates the function with the two
-- filters. Everything else is 0023's definition unchanged. The merge (`withOfficialItems`) checks the
-- same in TypeScript, so a database still on 0023 serves no blocked item either.
--
-- {language, levels[], kinds[], accounts[], followed[], rights[], exclude[], userId, seenDays, limit,
--   blockedTopics[], blockedCreators[]}.

begin;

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
      least(greatest(coalesce((p ->> 'limit')::integer, 0), 0), 200) as lim,
      array(select jsonb_array_elements_text(coalesce(p -> 'blockedTopics', '[]'::jsonb))) as blocked_topics,
      array(select jsonb_array_elements_text(coalesce(p -> 'blockedCreators', '[]'::jsonb))) as blocked_creators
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
    -- 0069 (D7): the learner's blocked creators and topic nodes (already expanded to descendants by the caller).
    and not (o.channel_id is not null and o.channel_id = any (prm.blocked_creators))
    and not exists (
      select 1 from jsonb_array_elements(case when jsonb_typeof(o.topics) = 'array' then o.topics else '[]'::jsonb end) t
      where (t ->> 'id') = any (prm.blocked_topics))
    and not exists (
      select 1 from public.user_seen s
      where prm.user_id is not null and s.user_id = prm.user_id and s.language = o.language
        and s.item_id = 'yt:' || o.video_id
        and (s.completed or s.last_seen > now() - make_interval(days => prm.seen_days)))
  order by (o.account = any (prm.followed)) desc, o.published_at desc, o.video_id
  limit (select lim from prm);
$$;

revoke execute on function public.official_candidates(jsonb) from public, anon, authenticated;
grant execute on function public.official_candidates(jsonb) to service_role;

commit;
