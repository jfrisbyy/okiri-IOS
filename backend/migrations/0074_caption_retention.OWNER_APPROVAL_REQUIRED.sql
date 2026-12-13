-- HOLD for owner approval. Requires 0020, 0025 and 0030. Review the affected
-- counts in tools/beta/health.sql and the restoration plan before applying.
-- Replaces the bodies called by the existing daily jobs. No deletion on apply.
-- IMPORTANT: their NEXT run will permanently remove old rows, including legacy
-- tracks with no expiry. This is separate from client access and from 0024.
begin;

create or replace function public.prune_video_captions()
returns integer
language plpgsql
security invoker
set search_path = public
as $$
declare
  cutoff constant timestamptz := now() - interval '30 days';
  native_count integer;
  reverse_count integer;
  counter_count integer;
begin
  -- expires_at is a re-fetch hint. It must never extend a track's lifetime.
  delete from public.video_captions where fetched_at <= cutoff;
  get diagnostics native_count = row_count;
  delete from public.video_ai_subtitles where updated_at <= cutoff;
  get diagnostics reverse_count = row_count;
  delete from public.daily_counters where starts_with(kind, 'captions_ip:') and day < current_date - 1;
  get diagnostics counter_count = row_count;
  return native_count + reverse_count + counter_count;
end;
$$;
revoke all on function public.prune_video_captions() from public, anon, authenticated;
grant execute on function public.prune_video_captions() to service_role;

create or replace function public.purge_transcript_cache()
returns integer
language plpgsql
security invoker
set search_path = public
as $$
declare
  removed integer;
begin
  delete from public.transcript_cache where fetched_at <= now() - interval '30 days';
  get diagnostics removed = row_count;
  return removed;
end;
$$;
revoke all on function public.purge_transcript_cache() from public, anon, authenticated;
-- Keep 0020's scheduler-only caller. Do not add new grants or schedule jobs.

commit;
