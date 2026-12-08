-- 0019_lesson_rejections_retention.sql
--
-- FOR REVIEW ONLY — not applied by any automation. Apply after 0016.
--
-- The lesson generator's rejection log (`lesson_rejections`, 0016) is kept six months,
-- like the fact-check records (owner, 8 December 2026, night: "Lesson rejection log is
-- kept 6 months"; CONFIG.retention.lessonRejectionsDays = 180, pinned by
-- backend/supabase/functions/tests/guardrails_test.ts).
--
-- 0016 was deployed on 8 December 2026 with a 365-day purge function that nothing
-- scheduled. This migration:
--  1. re-states `purge_lesson_rejections()` at 180 days (the same definition 0016 now
--     carries for fresh databases);
--  2. schedules it daily at 05:31 UTC (SQL only: no Vault secret needed), after the
--     05:23 feed-v2 housekeeping job.
--
-- Not destructive on apply: it defines a function and a schedule. The table was created
-- on 8 December 2026, so the first rows the job can delete are six months away.

begin;

create or replace function public.purge_lesson_rejections()
returns integer
language plpgsql
set search_path = public
as $$
declare
  v_count integer;
begin
  delete from public.lesson_rejections where created_at < now() - interval '180 days';   -- CONFIG.retention.lessonRejectionsDays
  get diagnostics v_count = row_count;
  return v_count;
end;
$$;

revoke all on function public.purge_lesson_rejections() from public, anon, authenticated;

select cron.unschedule(jobname) from cron.job where jobname = 'lesson-rejections-purge';

select cron.schedule('lesson-rejections-purge', '31 5 * * *', $$ select public.purge_lesson_rejections(); $$);

commit;
