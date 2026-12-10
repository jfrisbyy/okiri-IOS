-- 0045_kids_packs_bucket.sql — Okiri Kids weekly content packs: the private Storage bucket the `kids` function reads
-- pack files from (docs/okiri-kids-v1-build.md §4; KIDS_CONFIG.packs). Kids reserved range 0044–0047.
--
-- A pack is one KidsContent-<lang>.json (the schema the app bundles), uploaded by backend/tools/kids/publish_kids_pack.ts
-- with the service role and published as catalogue item `pack.<lang>` (0044's kids.pack_manifests). Devices never
-- touch Storage: they fetch bytes through the function's `device_asset` route, behind the pairing token and the s09
-- gate. The bucket is private and has no policies, so anon and authenticated clients cannot list, read or write it.
-- Additive; safe to re-apply. Needs the storage schema (every Supabase project has it).

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('kids-packs', 'kids-packs', false, 4000000, array['application/json'])
on conflict (id) do nothing;

-- Checks after apply (as the owner, in the SQL editor):
--   select id, public, file_size_limit, allowed_mime_types from storage.buckets where id = 'kids-packs';
--     → kids-packs | false | 4000000 | {application/json}
--   select count(*) from pg_policies where schemaname = 'storage' and tablename = 'objects' and policyname ilike '%kids%';
--     → 0  (no client policy: service role only)
