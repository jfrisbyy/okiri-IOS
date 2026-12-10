-- Provisional test authority for disposable S10 databases only. Apply after
-- creating the school schema and running 0049. This models the school boundary
-- used by the local checks; it grants no authority in a deployed service.
begin;

do $$
begin
  if to_regprocedure('auth.jwt()') is null then
    execute $definition$
      create function auth.jwt() returns jsonb language sql stable set search_path = ''
      as 'select nullif(current_setting(''request.jwt.claims'', true), '''')::jsonb'
    $definition$;
    grant execute on function auth.jwt() to authenticated, service_role;
  end if;
end;
$$;

revoke all on schema school from public, anon, authenticated;
grant usage on schema school to service_role;

create table school.orgs (
  id uuid primary key,
  kind text not null check (kind in ('school', 'district'))
);

create table school.class_memberships (
  id uuid primary key default gen_random_uuid(),
  class_id uuid not null references public.classrooms (id),
  actor_id uuid not null references auth.users (id),
  role text not null check (role in ('student', 'teacher', 'co_teacher', 'substitute')),
  age_band text check (age_band in ('under_13', '13_17', '18_plus')),
  valid_from timestamptz not null default statement_timestamp(),
  valid_until timestamptz,
  revoked_at timestamptz,
  check (valid_until is null or valid_from < valid_until)
);
grant select, insert, update (revoked_at) on school.class_memberships to service_role;

create table school.data_access_log (
  id bigint generated always as identity primary key,
  actor_id uuid not null,
  subject_id uuid not null,
  school_id uuid not null,
  class_id uuid not null,
  target_language text not null,
  action text not null check (action in ('read', 'export')),
  reason text not null,
  created_at timestamptz not null default statement_timestamp()
);

create view school.personal_age_scope as
select id as actor_id, null::text as age_tier, null::text as revision from auth.users where false;

create function school.roster_grants(p_actor uuid, p_staff_mfa boolean, p_now timestamptz)
returns table (
  grant_id uuid, class_id uuid, org_id uuid, target_language text, role text, age_band text,
  valid_from timestamptz, valid_until timestamptz, access text, policy_revision text
)
language sql stable set search_path = ''
as $$
  select m.id, m.class_id, c.org_id, c.target_language, m.role, m.age_band,
         greatest(m.valid_from, c.term_start),
         least(m.valid_until, case when p_now < c.term_end then c.term_end else c.term_end + interval '30 days' end),
         case when p_now < c.term_end then 'current' else 'historical' end,
         c.policy_revision
  from school.class_memberships m
  join school.roster_class_lifecycle c on c.class_id = m.class_id
  join school.orgs o on o.id = c.org_id and o.kind = 'school'
  where m.actor_id = p_actor and m.revoked_at is null
    and greatest(c.term_start, m.valid_from) <= p_now
    and m.valid_from < c.term_end and (m.valid_until is null or p_now < m.valid_until)
    and (
      (c.status = 'active' and p_now < c.term_end and
        ((m.role = 'student' and m.age_band in ('13_17', '18_plus')) or
         (p_staff_mfa and m.role in ('teacher', 'co_teacher', 'substitute'))))
      or (c.status in ('active', 'archived') and p_staff_mfa and m.role in ('teacher', 'co_teacher')
          and c.term_end <= p_now and p_now < c.term_end + interval '30 days')
    )
$$;
grant select on school.orgs to service_role;
revoke all on function school.roster_grants(uuid, boolean, timestamptz) from public, anon, authenticated;
grant execute on function school.roster_grants(uuid, boolean, timestamptz) to service_role;

create function school.roster_record_grant(p_actor uuid, p_mfa boolean, p_now timestamptz, p_role text, p_class uuid, p_org uuid)
returns uuid language sql stable set search_path = '' as $$
  select grant_id from school.roster_grants(p_actor, p_mfa, p_now)
  where class_id = p_class and org_id = p_org and role = p_role and role in ('teacher','co_teacher')
  order by grant_id limit 1
$$;
revoke all on function school.roster_record_grant(uuid, boolean, timestamptz, text, uuid, uuid) from public, anon, authenticated;
grant execute on function school.roster_record_grant(uuid, boolean, timestamptz, text, uuid, uuid) to service_role;

create function public.school_workspace_grants()
returns table (
  grant_id uuid, class_id uuid, org_id uuid, target_language text, role text, age_band text,
  valid_from timestamptz, valid_until timestamptz, policy_revision text
)
language sql stable security definer set search_path = ''
as $$
  select g.grant_id, g.class_id, g.org_id, g.target_language, g.role, g.age_band, g.valid_from, g.valid_until, g.policy_revision
  from school.roster_grants(auth.uid(), auth.jwt()->>'aal' = 'aal2', statement_timestamp()) g
  where g.access = 'current' and auth.jwt()->>'is_anonymous' is distinct from 'true'
$$;
revoke all on function public.school_workspace_grants() from public, anon, service_role;
grant execute on function public.school_workspace_grants() to authenticated;

create function public.school_class_grant(p_grant uuid, p_class uuid, p_language text, p_role text, p_action text)
returns boolean language sql stable set search_path = '' as $$
  select p_action = 'use_workspace' and exists (
    select 1 from public.school_workspace_grants()
    where grant_id = p_grant and class_id = p_class and target_language = p_language and role = 'student' and p_role = role
  )
$$;
revoke all on function public.school_class_grant(uuid, uuid, text, text, text) from public, anon, service_role;
grant execute on function public.school_class_grant(uuid, uuid, text, text, text) to authenticated;

create function public.school_resolve_scope(p_class uuid, p_language text, p_personal boolean default false)
returns jsonb language plpgsql stable security definer set search_path = '' as $$
declare
  workspace record;
begin
  if p_class is null and p_personal then
    select age_tier, revision into workspace from school.personal_age_scope
    where actor_id = auth.uid() and age_tier = '18_plus' and auth.jwt()->>'is_anonymous' is distinct from 'true';
    if not found then raise sqlstate 'OK463'; end if;
    return jsonb_build_object('workspaceId','personal', 'classId',null, 'grantId',null,
                              'targetLanguage',p_language, 'ageTier',workspace.age_tier, 'revision',workspace.revision);
  end if;

  select * into workspace from public.school_workspace_grants()
  where class_id = p_class and target_language = p_language and role = 'student'
  order by grant_id limit 1;
  if not found then raise sqlstate 'OK403'; end if;
  return jsonb_build_object('workspaceId',workspace.class_id, 'classId',workspace.class_id, 'grantId',workspace.grant_id,
                            'targetLanguage',p_language, 'ageTier',workspace.age_band, 'revision',workspace.policy_revision);
end;
$$;
revoke all on function public.school_resolve_scope(uuid, text, boolean) from public, anon, service_role;
grant execute on function public.school_resolve_scope(uuid, text, boolean) to authenticated;

create function school.has_recent_record_reauthentication(p_claims jsonb, p_now timestamptz)
returns boolean language sql stable set search_path = ''
as $$
  select coalesce(p_claims->>'aal' = 'aal2' and exists (
    select 1
    from jsonb_array_elements(case when jsonb_typeof(p_claims->'amr') = 'array' then p_claims->'amr' else '[]'::jsonb end) m
    where m->>'method' = 'totp' and case when jsonb_typeof(m->'timestamp') = 'number' then
      (m->>'timestamp')::numeric between extract(epoch from p_now - interval '5 minutes') and extract(epoch from p_now)
      else false end
  ), false)
$$;
revoke all on function school.has_recent_record_reauthentication(jsonb, timestamptz) from public, anon, authenticated;

-- PL/pgSQL resolves the rollup view when called, after migration 0051.
create function public.school_student_record(p_class uuid, p_language text, p_subject uuid, p_action text, p_reason text)
returns jsonb language plpgsql security definer set search_path = '' as $$
declare
  caller uuid := auth.uid();
  claims jsonb := auth.jwt();
  viewed_at timestamptz := statement_timestamp();
  grant_row record;
  snapshot jsonb;
begin
  if claims->>'is_anonymous' = 'true' or p_action not in ('read','export')
    or (p_action = 'export' and not school.has_recent_record_reauthentication(claims, viewed_at)) then
    raise sqlstate 'OK403';
  end if;

  select * into grant_row from school.roster_grants(caller, claims->>'aal' = 'aal2', viewed_at)
  where class_id = p_class and target_language = p_language
    and (role in ('teacher','co_teacher') or (role = 'student' and caller = p_subject and p_action = 'read'))
  order by grant_id limit 1;
  if not found then raise sqlstate 'OK403'; end if;

  select summary into snapshot from school.class_record_rollups
  where origin_class_id = p_class and target_language = p_language and subject_id = p_subject;
  if not found then raise sqlstate 'OK403'; end if;

  insert into school.data_access_log (actor_id, subject_id, school_id, class_id, target_language, action, reason)
  values (caller, p_subject, grant_row.org_id, p_class, p_language, p_action, p_reason);
  if not found then raise sqlstate 'OK550'; end if;
  return jsonb_build_object('summaries', jsonb_build_array(snapshot));
end;
$$;
revoke all on function public.school_student_record(uuid, text, uuid, text, text) from public, anon, service_role;
grant execute on function public.school_student_record(uuid, text, uuid, text, text) to authenticated;

commit;
