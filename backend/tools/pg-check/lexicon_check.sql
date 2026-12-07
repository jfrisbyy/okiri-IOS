-- FE-5: assertions on migration 0010 and the loader (run by run_lexicon_check.sh after the loads).
-- Synthetic data only: placeholder lemmas from ios/tools/frequency/fixtures, no target-language text.
-- Loaded before this file: fr v1 (fr band edges), xx v1 then xx v2 (tiny edges {1,2,4,6,8,10,12};
-- bb is teaching_hold, hh vulgar; v2 drops jj); public.check_ids holds the ids after the v1 loads.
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

-- ---------------------------------------------------------------- bands
select pg_temp.expect('fr edges mirror CONFIG.languages.fr.bandEdges',
  (select band_edges from public.languages where code = 'fr'), '{500,1000,2000,3000,5000,8000,12000}'::integer[]);
select pg_temp.expect('band at the first edge', public.lexicon_band(500, '{500,1000,2000,3000,5000,8000,12000}'), 1::smallint);
select pg_temp.expect('band just past the first edge', public.lexicon_band(501, '{500,1000,2000,3000,5000,8000,12000}'), 2::smallint);
select pg_temp.expect('band at the last edge', public.lexicon_band(12000, '{500,1000,2000,3000,5000,8000,12000}'), 7::smallint);
select pg_temp.expect('band beyond the last edge', public.lexicon_band(12001, '{500,1000,2000,3000,5000,8000,12000}'), 8::smallint);
select pg_temp.expect('band of rank 1', public.lexicon_band(1, '{300,900}'), 1::smallint);
select pg_temp.expect('unordered edges are refused', public.lexicon_edges_ok('{5,3}'), false);
select pg_temp.expect('eight edges are refused (bands stop at 8)', public.lexicon_edges_ok('{1,2,3,4,5,6,7,8}'), false);

-- ---------------------------------------------------------------- loaded lemmas
select pg_temp.expect('fr lemmas loaded', (select count(*) from public.lemmas where language = 'fr'), 11::bigint);
select pg_temp.expect('xx lemmas loaded (one retired)', (select count(*) from public.lemmas where language = 'xx' and retired_at is null), 10::bigint);
select pg_temp.expect('xx coverage ranks by repaired frequency',
  (select string_agg(lemma || ':' || rank, ',' order by rank) from public.lemmas where language = 'xx' and retired_at is null and rank <= 4),
  'aa:1,aax:2,bb:3,cc:4');
select pg_temp.expect('xx bands under its edges',
  (select string_agg(lemma || ':' || band, ',' order by rank) from public.lemmas where language = 'xx' and retired_at is null),
  'aa:1,aax:2,bb:3,cc:3,hh:4,g:4,ee ff:5,kk-ll:5,dd:6,ddx:6');
select pg_temp.expect('fr: every ranked synthetic lemma is band 1 under the fr edges',
  (select count(*) from public.lemmas where language = 'fr' and rank is not null and band <> 1), 0::bigint);
select pg_temp.expect('fr: a single-letter artefact is unranked, band 8, never taught',
  (select rank is null and band = 8 and teaching_rank is null and flags = '{artefact}' from public.lemmas where language = 'fr' and lemma = 'g'), true);
select pg_temp.expect('parts of speech are universal tags',
  (select string_agg(lemma || ':' || pos, ',' order by lemma) from public.lemmas where language = 'xx' and lemma in ('aa', 'bb', 'cc', 'hh')),
  'aa:DET,bb:VERB,cc:PRON,hh:DET');
select pg_temp.expect('languages.lexicon_version stamped', (select string_agg(code || ':' || lexicon_version, ',' order by code) from public.languages), 'fr:1,xx:2');
select pg_temp.expect('lexicon_loaded_version', public.lexicon_loaded_version('xx'), 2::smallint);
select pg_temp.expect('no lexicon, no version', public.lexicon_loaded_version('zz'), null::smallint);
select pg_temp.expect('staging is emptied by the apply', (select count(*) from public.lexicon_stage_lemmas) + (select count(*) from public.lexicon_stage_forms), 0::bigint);

-- ---------------------------------------------------------------- ids are for ever
select pg_temp.expect('a reload keeps every id',
  (select count(*) from public.check_ids c join public.lemmas l using (language, lemma) where l.id <> c.id), 0::bigint);
select pg_temp.expect('a dropped lemma is retired, not deleted, and loses its forms',
  (select retired_at is not null and teaching_rank is null and lexicon_version = 1
          and not exists (select 1 from public.lemma_forms f where f.lemma_id = l.id)
     from public.lemmas l where language = 'xx' and lemma = 'jj'), true);
select pg_temp.expect('the same lemma in two languages has two ids',
  (select count(distinct id) from public.lemmas where lemma = 'aa'), 2::bigint);

-- ---------------------------------------------------------------- teaching order
select pg_temp.expect('teaching order: vulgar out, teaching_hold one band down',
  (select string_agg(lemma, ',' order by teaching_rank) from public.lemmas where language = 'xx' and teaching_rank is not null),
  'aa,aax,cc,bb,g,ee ff,kk-ll,dd,ddx');
select pg_temp.expect('a vulgar lemma still resolves (it is only never taught)',
  (select count(*) from public.lexicon_lookup('xx', '{hh}')), 1::bigint);

-- ---------------------------------------------------------------- lookups
select pg_temp.expect('lookup: both readings of a form, a second form, nothing for unknown or retired forms',
  (select string_agg(r.form || '>' || l.lemma || '@' || r.share, ',' order by r.form, l.lemma)
     from public.lexicon_lookup('xx', '{aa,bbs,zz,jj}') r join public.lemmas l on l.id = r.lemma_id),
  'aa>aa@0.5,aa>aax@0.5,bbs>bb@1');
select pg_temp.expect('lookup carries bands and syllables',
  (select band || '/' || syllables from public.lexicon_lookup('xx', '{bbs}')), '3/1');
select pg_temp.expect('lookup is per language',
  (select count(*) from public.lexicon_lookup('fr', '{bbs}') r join public.lemmas l on l.id = r.lemma_id where l.language <> 'fr'), 0::bigint);
select pg_temp.expect('lookup returns no rank column',
  (select 'rank' = any (proargnames) or 'teaching_rank' = any (proargnames) or 'book_rank' = any (proargnames)
     from pg_proc where proname = 'lexicon_lookup'), false);

-- ---------------------------------------------------------------- refusals
do $$ begin
  insert into public.lexicon_stage_lemmas (language, lemma, rank) values ('xx', 'qq', 1);
  insert into public.lexicon_stage_forms (language, form, lemma, share) values ('xx', 'qq', 'not-staged', 1);
  perform public.lexicon_apply('xx', 3::smallint, 1);
  raise exception 'FAIL an orphan form was applied';
exception when raise_exception then
  if sqlerrm like 'FAIL%' then raise; end if;
  raise notice 'ok   a staged form naming no staged lemma is refused (%)', sqlerrm;
end $$;
delete from public.lexicon_stage_forms; delete from public.lexicon_stage_lemmas;
do $$ begin
  insert into public.lexicon_stage_lemmas (language, lemma, rank, flags) values ('xx', 'qq', 1, 'made_up');
  perform public.lexicon_apply('xx', 3::smallint, 1);
  raise exception 'FAIL an unknown flag was applied';
exception when check_violation then
  raise notice 'ok   an unknown flag is refused';
end $$;
delete from public.lexicon_stage_lemmas;
do $$ begin
  perform public.lexicon_apply('zz', 1::smallint, 1);
  raise exception 'FAIL an unknown language was applied';
exception when raise_exception then
  if sqlerrm like 'FAIL%' then raise; end if;
  raise notice 'ok   an unknown language is refused';
end $$;
select pg_temp.expect('the refused loads changed nothing', (select lexicon_version from public.languages where code = 'xx'), 2::smallint);

-- ---------------------------------------------------------------- videos: the profile columns
insert into public.videos (id, title, audio_match, duration_seconds, is_short, kind, topic, source, pool_status,
                           transcript_status, language, published_at)
values ('LEXCHECK001', 't1', 'target', 600, false, 'clip', 'music', 'channel', 'ready', 'native', 'xx', now() - interval '1 day'),
       ('LEXCHECK002', 't2', 'target', 600, false, 'clip', 'music', 'channel', 'ready', 'native', 'xx', now() - interval '2 days'),
       ('LEXCHECK003', 't3', 'target', 60, true, 'short', 'music', 'channel', 'ready', 'native', 'xx', now() - interval '3 days'),
       ('LEXCHECK004', 't4', 'target', 600, false, 'clip', 'music', 'channel', 'ready', 'none', 'xx', now()),
       ('LEXCHECK005', 't5', 'target', 600, false, 'clip', 'music', 'channel', 'ready', 'native', 'fr', now()),
       ('LEXCHECK006', 't6', 'target', 600, false, 'clip', 'music', 'channel', 'candidate', 'native', 'xx', now());
update public.videos set lemma_ids = '{1,2}', lemma_counts = '{3,1}', lemma_bands = '{1,8}', form_map = '{"f1": 1}',
                         freq_profile = '{0.75,0,0,0,0,0,0,0.25}', lex_stats = '{"words": 4}', lexicon_version = 2,
                         rarity_proxy = 'lexicon_bands'
 where id = 'LEXCHECK002';
update public.videos set lexicon_backfill_at = now() - interval '1 day' where id = 'LEXCHECK003';
select pg_temp.expect('backfill queue: ready native items of the language without a current profile, newest first',
  (select string_agg(id, ',') from public.lexicon_backfill_queue('xx', 2::smallint, 10, true, 7)), 'LEXCHECK001');
update public.videos set lexicon_backfill_at = now() - interval '8 days' where id = 'LEXCHECK003';
select pg_temp.expect('backfill queue: an attempt older than the retry days is due again; Shorts can be left out',
  (select string_agg(id, ',') from public.lexicon_backfill_queue('xx', 2::smallint, 10, true, 7)) || '|' ||
  (select string_agg(id, ',') from public.lexicon_backfill_queue('xx', 2::smallint, 10, false, 7)), 'LEXCHECK001,LEXCHECK003|LEXCHECK001');
select pg_temp.expect('backfill queue: an older version is due', (select count(*) from public.lexicon_backfill_queue('xx', 3::smallint, 10, true, 7)), 3::bigint);
select pg_temp.expect('the vocab source finds items by lemma id (GIN overlap)',
  (select string_agg(id, ',') from public.videos where lemma_ids && '{2,99}'::integer[]), 'LEXCHECK002');
select pg_temp.expect('the GIN index exists', (select count(*) from pg_indexes where indexname = 'videos_lemma_ids_gin'), 1::bigint);
do $$ begin
  update public.videos set lemma_ids = '{1,2,3}' where id = 'LEXCHECK002';
  raise exception 'FAIL parallel arrays of different lengths were stored';
exception when check_violation then
  raise notice 'ok   parallel lemma arrays must match in length';
end $$;
do $$ begin
  update public.videos set lemma_ids = '{1}', lemma_counts = '{1}', lemma_bands = '{1}', lexicon_version = null where id = 'LEXCHECK001';
  raise exception 'FAIL a profile without a lexicon version was stored';
exception when check_violation then
  raise notice 'ok   a profile names its lexicon version';
end $$;

-- ---------------------------------------------------------------- no client role reads the lexicon
set role anon;
do $$ begin
  perform 1 from public.lemmas limit 1;
  raise exception 'FAIL anon read lemmas';
exception when insufficient_privilege then raise notice 'ok   anon cannot read lemmas';
end $$;
do $$ begin
  perform 1 from public.lemma_forms limit 1;
  raise exception 'FAIL anon read lemma_forms';
exception when insufficient_privilege then raise notice 'ok   anon cannot read lemma_forms';
end $$;
do $$ begin
  perform * from public.lexicon_lookup('xx', '{aa}');
  raise exception 'FAIL anon ran lexicon_lookup';
exception when insufficient_privilege then raise notice 'ok   anon cannot run lexicon_lookup';
end $$;
reset role;
set role authenticated;
do $$ begin
  perform 1 from public.lemmas limit 1;
  raise exception 'FAIL authenticated read lemmas';
exception when insufficient_privilege then raise notice 'ok   authenticated cannot read lemmas';
end $$;
do $$ begin
  perform 1 from public.lexicon_stage_lemmas limit 1;
  raise exception 'FAIL authenticated read the staging table';
exception when insufficient_privilege then raise notice 'ok   authenticated cannot read staging';
end $$;
do $$ begin
  perform public.lexicon_apply('xx', 9::smallint, 1);
  raise exception 'FAIL authenticated ran lexicon_apply';
exception when insufficient_privilege then raise notice 'ok   authenticated cannot run lexicon_apply';
end $$;
do $$ begin
  perform * from public.lexicon_backfill_queue('xx', 2::smallint, 10, true, 7);
  raise exception 'FAIL authenticated ran lexicon_backfill_queue';
exception when insufficient_privilege then raise notice 'ok   authenticated cannot run lexicon_backfill_queue';
end $$;
select pg_temp.expect('clients still read the ready pool, whose lexical columns are ids and bands only',
  (select count(*) from public.videos where id = 'LEXCHECK002' and lemma_bands = '{1,8}'), 1::bigint);
reset role;
set role service_role;
select pg_temp.expect('the service role reads the lexicon', (select count(*) > 0 from public.lexicon_lookup('xx', '{aa}')), true);
reset role;
