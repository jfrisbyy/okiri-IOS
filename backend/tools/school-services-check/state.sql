-- Compare complete persisted application rows before and after migration replay.
do $$
begin
  if not exists (select from school.enrollment_receipts)
    or not exists (select from school.classroom_gradebook_delegations where snapshot is not null)
    or not exists (select from school.data_access_log where reason = 'gradebook')
    or not exists (select from storage.objects where bucket_id = 'class-export-private')
  then raise exception 'replay requires populated enrollment, delegation, audit and Storage'; end if;
end;
$$;
select format(
  'select %L, count(*), md5(coalesce(string_agg(to_jsonb(t)::text, chr(10) order by to_jsonb(t)::text), %L)) from %I.%I t',
  schemaname || '.' || tablename, '', schemaname, tablename
) from pg_tables
where schemaname = 'school' or (schemaname = 'public' and (tablename = 'classrooms' or tablename like 'classroom_%'))
order by schemaname, tablename
\gexec
select bucket_id, name, id from storage.objects where bucket_id = 'class-export-private' order by name;
