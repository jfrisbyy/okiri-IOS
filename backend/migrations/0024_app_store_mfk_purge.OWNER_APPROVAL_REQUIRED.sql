-- 0024_app_store_mfk_purge.OWNER_APPROVAL_REQUIRED.sql
--
-- OWNER APPROVAL REQUIRED — destructive (deletes rows). Not applied by the lead without the owner's go-ahead.
--
-- YouTube Developer Policies III.E.4.j (kit §7 Y9): made-for-kids videos are excluded from the pool.
-- From this wave, `admit()` turns them away at ingest and in live search, and `stillAllowed()` drops them at
-- the daily refresh (`_shared/youtube.ts`, reason `made_for_kids`). Without this file, the made-for-kids
-- videos already in the pool leave as the refresh reaches them (oldest metadata first, within the 30-day
-- refresh limit). This file removes them at once and records their ids in `rejected_videos` so ingest does
-- not fetch them again. Only cached YouTube metadata is deleted (re-fetchable; the refresh deletes the same
-- rows on its own); no learner data is touched. `user_seen` rows that name these ids stay (history only).

begin;

insert into public.rejected_videos (id, reason, source)
select id, 'made_for_kids', 'owner_purge'
  from public.videos
 where made_for_kids is true
on conflict (id) do nothing;

delete from public.videos where made_for_kids is true;

commit;

-- Check after apply:
--   select count(*) from public.videos where made_for_kids is true;   -- 0
