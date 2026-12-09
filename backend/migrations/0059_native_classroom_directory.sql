-- Learner workspace picker. Class names are returned only for the caller's
-- current student grants, using the same policy source as school-scope.
begin;

create or replace function public.school_learner_workspace_directory()
returns table (
  grant_id uuid, class_id uuid, target_language text, role text, age_band text,
  valid_from timestamptz, valid_until timestamptz, policy_revision text, class_name text
)
language sql stable security definer set search_path = '' as $$
  select g.grant_id, g.class_id, g.target_language, g.role, g.age_band,
         g.valid_from, g.valid_until, g.policy_revision, c.name
  from public.school_workspace_grants() g
  join public.classrooms c on c.id = g.class_id and c.target_language = g.target_language
  where g.role = 'student' and g.age_band in ('13_17', '18_plus') and c.lifecycle_state = 'active'
  order by c.name, g.class_id, g.grant_id
$$;

revoke all on function public.school_learner_workspace_directory() from public, anon, authenticated, service_role;
grant execute on function public.school_learner_workspace_directory() to authenticated;

commit;
