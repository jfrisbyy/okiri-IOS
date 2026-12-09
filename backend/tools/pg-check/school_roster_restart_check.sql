\set ON_ERROR_STOP on

-- Same queued grant IDs in a new connection after restarting PostgreSQL.
set role authenticated;
set request.jwt.claim.sub = '10000000-0000-0000-0000-000000000001';
set request.jwt.claims = '{"aal":"aal2","is_anonymous":false,"roles":["parent"]}';
select roster_test.check(array(select grant_id from public.school_workspace_grants() where role = 'student')
  = array['40000000-0000-0000-0000-000000000002'::uuid], 'Refresh drops the revoked A enrollment after restart');
select roster_test.check(not public.school_class_grant(
  '40000000-0000-0000-0000-000000000001', '30000000-0000-0000-0000-000000000001', 'fr', 'student', 'use_workspace'
), 'Queued A request cannot fall back to teacher, parent, school admin or a B enrollment');
select roster_test.check(public.school_class_grant(
  '40000000-0000-0000-0000-000000000002', '30000000-0000-0000-0000-000000000002', 'fr', 'student', 'use_workspace'
), 'Protected B route still authorizes exact B membership after restart');

set request.jwt.claim.sub = '10000000-0000-0000-0000-000000000004';
select roster_test.check(not exists (select 1 from public.school_workspace_grants()), 'Expired substitute disappears from workspace discovery after restart');
reset role;

insert into school.class_memberships (id, class_id, actor_id, role, age_band) values
  ('40000000-0000-0000-0000-000000000009', '30000000-0000-0000-0000-000000000001',
   '10000000-0000-0000-0000-000000000001', 'student', '18_plus');
set role authenticated;
set request.jwt.claim.sub = '10000000-0000-0000-0000-000000000001';
select roster_test.check(public.school_class_grant(
  '40000000-0000-0000-0000-000000000009', '30000000-0000-0000-0000-000000000001', 'fr', 'student', 'use_workspace'
) and not public.school_class_grant(
  '40000000-0000-0000-0000-000000000001', '30000000-0000-0000-0000-000000000001', 'fr', 'student', 'use_workspace'
), 'Rejoining A with a new membership cannot revive the stale queued request');
reset role;

-- Auth-only grants go away with the app account. School-owned record tables
-- (owned by the audit/rollup session) are separate from these identities.
delete from auth.users where id = '10000000-0000-0000-0000-000000000001';
select roster_test.check(not exists (
  select 1 from school.class_memberships where actor_id = '10000000-0000-0000-0000-000000000001'
) and not exists (
  select 1 from school.org_memberships where actor_id = '10000000-0000-0000-0000-000000000001'
), 'Account teardown removes its roster and organization grants');
