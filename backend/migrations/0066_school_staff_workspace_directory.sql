-- Staff names and classroom selectors come from current, MFA-backed roster grants.
begin;

create or replace function public.school_staff_workspace_directory()
returns table (
  grant_id uuid, class_id uuid, target_language text, role text, age_band text,
  valid_from timestamptz, valid_until timestamptz, policy_revision text, class_name text
)
language sql stable security definer set search_path = '' as $$
  select g.grant_id, g.class_id, g.target_language, g.role, g.age_band,
         g.valid_from, g.valid_until, g.policy_revision, c.name
  from public.school_workspace_grants() g
  join public.classrooms c
    on c.id = g.class_id and c.organization_id = g.org_id and c.target_language = g.target_language
  where auth.jwt()->>'aal' = 'aal2'
    and g.role in ('teacher', 'co_teacher')
    and c.lifecycle_state = 'active'
  order by c.name, g.class_id, g.grant_id
$$;

revoke all on function public.school_staff_workspace_directory() from public, anon, authenticated, service_role;
grant execute on function public.school_staff_workspace_directory() to authenticated;

-- The Okiri native app mounts social only for the verified adult class layer.
-- The school web surface and the future Kids client use their own policy.
create or replace function public.school_adult_classroom_social_allowed(p_class uuid, p_grant uuid)
returns boolean language sql stable security definer set search_path = '' as $$
  select exists (
    select 1 from public.school_workspace_grants() g
    join public.classrooms c
      on c.id = g.class_id and c.organization_id = g.org_id and c.target_language = g.target_language
    where c.id = p_class and g.grant_id = p_grant
      and c.lifecycle_state = 'active' and c.grade in ('higher_ed', 'adult_programme')
      and ((g.role = 'student' and g.age_band = '18_plus')
        or (g.role in ('teacher', 'co_teacher') and auth.jwt()->>'aal' = 'aal2'))
  )
$$;

revoke all on function public.school_adult_classroom_social_allowed(uuid, uuid) from public, anon, authenticated, service_role;
grant execute on function public.school_adult_classroom_social_allowed(uuid, uuid) to authenticated;

commit;
