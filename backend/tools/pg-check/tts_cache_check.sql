-- Wave 5 (task #41): assertions on migration 0033 (run by run_tts_cache_check.sh). Synthetic data only.
\set ON_ERROR_STOP 1
\pset tuples_only on
\pset format unaligned

create or replace function pg_temp.expect(label text, got anyelement, want anyelement) returns void
language plpgsql as $$
begin
  if got is distinct from want then
    raise exception 'FAIL %: got %, want %', label, got, want;
  end if;
  raise notice 'ok   %', label;
end $$;

select pg_temp.expect('one tts-cache bucket', (select count(*) from storage.buckets where id = 'tts-cache'), 1::bigint);
select pg_temp.expect('public for reading', (select public from storage.buckets where id = 'tts-cache'), true);
select pg_temp.expect('mp3 only', (select allowed_mime_types from storage.buckets where id = 'tts-cache'), array['audio/mpeg']);
-- The owner's later edit survived the second apply (run script sets it between the two).
select pg_temp.expect('owner edit kept on re-apply', (select file_size_limit from storage.buckets where id = 'tts-cache'), 3000000::bigint);

-- No policy on storage.objects: with RLS on, a client can neither list nor write the bucket (fr and xx paths).
select pg_temp.expect('no storage policy added', (select count(*) from pg_policies where schemaname = 'storage'), 0::bigint);
insert into storage.objects (bucket_id, name) values ('tts-cache', 'v1/fr/voice/aaaa.mp3'), ('tts-cache', 'v1/xx/voice/bbbb.mp3');

set role anon;
select pg_temp.expect('anon lists nothing', (select count(*) from storage.objects where bucket_id = 'tts-cache'), 0::bigint);
do $$ begin
  insert into storage.objects (bucket_id, name) values ('tts-cache', 'v1/fr/voice/cccc.mp3');
  raise exception 'FAIL anon wrote an object';
exception when insufficient_privilege then raise notice 'ok   anon cannot write';
end $$;
reset role;

set role authenticated;
select pg_temp.expect('authenticated lists nothing', (select count(*) from storage.objects where bucket_id = 'tts-cache'), 0::bigint);
do $$ begin
  insert into storage.objects (bucket_id, name) values ('tts-cache', 'v1/xx/voice/dddd.mp3');
  raise exception 'FAIL authenticated wrote an object';
exception when insufficient_privilege then raise notice 'ok   authenticated cannot write';
end $$;
reset role;

set role service_role;
select pg_temp.expect('the service role sees both', (select count(*) from storage.objects where bucket_id = 'tts-cache'), 2::bigint);
reset role;
