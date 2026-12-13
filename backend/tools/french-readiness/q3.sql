-- Run only on an approved staging snapshot. Keep the result private.
-- Keep the whole eligible population, including old versions and low scores.
-- Neither writer nor judge can select which rows the reviewer sees.
\set ON_ERROR_STOP on
begin isolation level repeatable read read only;
set local row_security = off;
set local timezone = 'UTC';
set local statement_timeout = '60s';
with population as (
  select id, writer_model, judge_model,
         case when item->'personal' = 'false'::jsonb then item end as item,
         type, level, native_language
  from public.lesson_library
  where language = 'fr' and (native_language = 'en' or native_language is null)
    and status in ('active','promoted') and not personal
    and level in ('A1','A2','B1')
)
select json_build_object(
  'at', now(), 'seed', gen_random_uuid(), 'count', (select count(*) from population),
  'rows', array(select p from population p order by id)
);
rollback;
