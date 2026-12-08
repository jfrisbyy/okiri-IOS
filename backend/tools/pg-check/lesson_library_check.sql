-- Wave 2: assertions for migration 0016 (run by run_lesson_library_check.sh). Placeholder data only.
\set ON_ERROR_STOP 1
insert into public.lesson_library (id, type, language, native_language, level, concept_id, targets, item, prompt_version, judge_score)
values ('6f1c2d3e-0000-4000-8000-000000000001', 'micro_lesson', 'fr', 'en', 'A2', 'passe-compose-avoir', '{}', '{"v":1}', 1, 0.9),
       ('6f1c2d3e-0000-4000-8000-000000000002', 'word_pack', 'xx', 'en', 'A1', null, '{tgt-a,tgt-b}', '{"v":1}', 1, 0.8);
insert into public.lesson_library (id, type, language, native_language, level, source_ref, source_hash, item, prompt_version, judge_score)
values ('6f1c2d3e-0000-4000-8000-000000000003', 'comprehension_check', 'xx', null, 'B2', 'clip:vid:0-60', repeat('a', 64), '{"v":1}', 1, 0.8);
do $$
declare k int;
begin
  select count(*) into k from public.lesson_candidates('fr', 'micro_lesson', '{A1,A2,B1}', 'passe-compose-avoir', '{}', null, 60);
  if k <> 1 then raise exception 'concept lookup %', k; end if;
  select count(*) into k from public.lesson_candidates('xx', 'word_pack', '{A1,A2}', null, '{tgt-b,tgt-z}', null, 60);
  if k <> 1 then raise exception 'target lookup %', k; end if;
  select count(*) into k from public.lesson_candidates('xx', 'word_pack', '{A1,A2}', null, '{tgt-z}', null, 60);
  if k <> 0 then raise exception 'target miss %', k; end if;
  select count(*) into k from public.lesson_candidates('xx', 'comprehension_check', '{B1,B2,C1}', null, '{}', 'clip:vid:0-60', 60);
  if k <> 1 then raise exception 'source lookup %', k; end if;
  select count(*) into k from public.lesson_candidates('fr', 'micro_lesson', '{C1}', 'passe-compose-avoir', '{}', null, 60);
  if k <> 0 then raise exception 'level filter %', k; end if;
  perform public.record_lesson_outcome('6f1c2d3e-0000-4000-8000-000000000001', true, 4, 3, 1, null, false);
  perform public.record_lesson_outcome('6f1c2d3e-0000-4000-8000-000000000001', false, 2, 0, 0, true, true);
  perform public.mark_lesson_served('6f1c2d3e-0000-4000-8000-000000000001');
  select l.n into k from public.lesson_library l where id = '6f1c2d3e-0000-4000-8000-000000000001';
  if k <> 2 then raise exception 'outcomes %', k; end if;
  if (select (completed, answered, correct, close_enough, retention_checks, retained, reports, served) from public.lesson_library where id = '6f1c2d3e-0000-4000-8000-000000000001')
     is distinct from (1, 6, 3, 1, 1, 1, 1, 1) then raise exception 'counts wrong'; end if;
  update public.lesson_library set status = 'retired' where id = '6f1c2d3e-0000-4000-8000-000000000001';
  select count(*) into k from public.lesson_candidates('fr', 'micro_lesson', '{A2}', 'passe-compose-avoir', '{}', null, 60);
  if k <> 0 then raise exception 'retired served %', k; end if;
  begin
    insert into public.lesson_library (id, type, language, level, item, prompt_version, judge_score)
    values ('6f1c2d3e-0000-4000-8000-000000000009', 'comprehension_check', 'fr', 'A2', '{}', 1, 0.5);
    raise exception 'a comprehension check without a source was accepted';
  exception when check_violation then null;
  end;
  insert into public.lesson_rejections (type, language, level, stage, problems) values ('micro_lesson', 'xx', 'A1', 'rules', '["q1:mc_no_key"]');
  insert into public.ingest_runs (job) values ('lesson_starter');
  if has_table_privilege('anon', 'public.lesson_library', 'select') then raise exception 'anon can read the library'; end if;
  if has_function_privilege('anon', 'public.record_lesson_outcome(uuid, boolean, integer, integer, integer, boolean, boolean)', 'execute') then raise exception 'anon can record'; end if;
end $$;
select 'lesson library check: ok';
