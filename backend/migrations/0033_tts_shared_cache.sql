-- 0033_tts_shared_cache.sql — the shared audio cache for routed text-to-speech (wave 5, task #41;
-- docs/tts-routing.md, backend/supabase/functions/_shared/tts_routing.ts). FOR REVIEW: the lead applies it.
--
-- Additive and idempotent (re-applies cleanly; an owner's later edit of the bucket's settings is kept).
--
--   • Storage bucket `tts-cache`, PUBLIC for reading: a fixed line (lesson line, pack word, dialogue, story or news
--     line, hero moment) is voiced once by tts-proxy and stored at "<version>/<lang>/<voice>/<sha256>.mp3"; every app
--     reads it from /storage/v1/object/public/tts-cache/<path>, signed in or not, so the same sentence costs
--     characters once for everyone. Only tts-proxy writes (service role, which bypasses RLS). No policy is added on
--     storage.objects, so anon and authenticated can neither list, upload, overwrite nor delete objects; a public
--     bucket only serves an object to someone who already knows its path (the hash of its text).
--   • Objects are MP3 only, at most 2 MB (TTS_ROUTING_CONFIG.maxObjectBytes).
--
-- No learner or install data: the device's router sends only fixed content as `shared` (never a learner's own words,
-- Kiri's replies or scene lines), and an object records no user. Account deletion is unchanged.
-- The per-learner allowances (`tts_standard_chars:<user>`, `tts_premium_chars:<user>`) use 0011's `daily_counters`
-- exactly like 0020's `tts_chars:<user>`: pruned after 30 days by 0012's housekeeping.
--
-- Re-voice everything (a model or voice change): bump TTS_ROUTING_CONFIG.cacheVersion and Tuning.ttsSharedCacheVersion;
-- old objects are never read again and can be removed in the dashboard (Storage → tts-cache) at leisure.
-- Turn voicing of new shared lines off without a deploy: set the Edge Function secret TTS_SHARED_DAILY_CHARS to 0.

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('tts-cache', 'tts-cache', true, 2000000, array['audio/mpeg'])
on conflict (id) do nothing;

-- Checks after apply (as the owner, in the SQL editor):
--   select id, public, file_size_limit, allowed_mime_types from storage.buckets where id = 'tts-cache';
--     → tts-cache | true | 2000000 | {audio/mpeg}
--   select count(*) from pg_policies where schemaname = 'storage' and tablename = 'objects'
--     and (qual ilike '%tts-cache%' or with_check ilike '%tts-cache%');   → 0 (no client may write or list)
