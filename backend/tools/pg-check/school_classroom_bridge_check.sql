insert into auth.users (id) values
 ('10000000-0000-4000-8000-000000000001'), ('10000000-0000-4000-8000-000000000002');
insert into school.orgs (id, kind) values ('20000000-0000-4000-8000-000000000001', 'school');
insert into public.classrooms (id, organization_id, name, target_language, target_level, grade,
 term_starts_at, term_ends_at, lifecycle_state)
select id, '20000000-0000-4000-8000-000000000001', name, 'fr', 'A1', grade,
       now() - interval '1 day', now() + interval '30 days', 'active'
from (values
 ('30000000-0000-4000-8000-000000000001'::uuid, 'Class A', 'higher_ed'),
 ('30000000-0000-4000-8000-000000000002'::uuid, 'Class B', 'higher_ed'),
 ('30000000-0000-4000-8000-000000000003'::uuid, 'School only', '10')
) fixtures(id, name, grade);

insert into school.class_memberships(class_id, actor_id, role, age_band)
select c.id, '10000000-0000-4000-8000-000000000001', 'student', '18_plus' from public.classrooms c;
insert into school.class_memberships(class_id, actor_id, role, age_band)
values ('30000000-0000-4000-8000-000000000002', '10000000-0000-4000-8000-000000000002', 'student', '13_17');

set role authenticated;
select set_config('request.jwt.claim.sub','10000000-0000-4000-8000-000000000001',false);
do $$
begin
 if (select count(*) from public.school_workspace_grants() where target_language = 'fr' and age_band = '18_plus') <> 2 then
   raise exception 'expected adult A/B only';
 end if;
end $$;
select set_config('request.jwt.claim.sub','10000000-0000-4000-8000-000000000002',false);
do $$
begin
 if (select array_agg(class_id) from public.school_workspace_grants()) is distinct from array['30000000-0000-4000-8000-000000000002'::uuid]
    or (select age_band from public.school_workspace_grants()) is distinct from '13_17' then
   raise exception 'expected teen B only';
 end if;
end $$;
reset role;

update public.classrooms set lifecycle_state = 'archiving' where id = '30000000-0000-4000-8000-000000000001';
set role authenticated;
select set_config('request.jwt.claim.sub','10000000-0000-4000-8000-000000000001',false);
do $$
begin
 if (select array_agg(class_id) from public.school_workspace_grants()) is distinct from array['30000000-0000-4000-8000-000000000002'::uuid] then
   raise exception 'active B should survive in-progress archive of A';
 end if;
end $$;
reset role;

do $$
begin
 begin
   insert into school.class_memberships (class_id, actor_id, role, age_band)
   values ('30000000-0000-4000-8000-000000000004', '10000000-0000-4000-8000-000000000001', 'student', '18_plus');
   raise exception 'expected class foreign key rejection';
 exception when foreign_key_violation then
   null;
 end;
end $$;
