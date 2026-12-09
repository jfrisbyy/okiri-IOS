-- Apply with ON_ERROR_STOP after the disposable classroom fixtures.
do $$
declare
  class_a constant uuid := '10000000-0000-4000-8000-0000000000a1';
  class_b constant uuid := '10000000-0000-4000-8000-0000000000b1';
  archived_at timestamptz;
begin
  assert not has_table_privilege('anon', 'public.classrooms', 'SELECT');
  assert not has_table_privilege('authenticated', 'public.classrooms', 'SELECT');
  assert has_table_privilege('service_role', 'public.classrooms', 'SELECT');
  assert not has_table_privilege('service_role', 'public.classrooms', 'DELETE');
  assert not has_table_privilege('authenticated', 'school.roster_class_lifecycle', 'SELECT');
  assert has_table_privilege('service_role', 'school.roster_class_lifecycle', 'SELECT');
  assert (select status = 'active' and policy_revision = '1'
          from school.roster_class_lifecycle where class_id = class_a);
  assert (select target_language = 'fr' and not news_enabled and lifecycle_state = 'active'
          from public.classrooms where id = class_a);
  assert (select target_language = 'fr' and news_enabled and lifecycle_state = 'active'
          from public.classrooms where id = class_b);

  update public.classrooms set lifecycle_state = 'archiving' where id = class_a
  returning lifecycle_effective_at into archived_at;
  assert (select status = 'reconciling' and policy_revision = '2'
          from school.roster_class_lifecycle where class_id = class_a);
  assert (select lifecycle_state = 'archiving' and policy_revision = 2 from public.classrooms where id = class_a);
  assert (select lifecycle_state = 'active' and policy_revision = 1 from public.classrooms where id = class_b);

  update public.classrooms set lifecycle_state = 'archived' where id = class_a;
  assert (select status = 'archived' and policy_revision = '3'
          from school.roster_class_lifecycle where class_id = class_a);
  assert (select lifecycle_effective_at >= archived_at and policy_revision = 3 from public.classrooms where id = class_a);

  begin
    update public.classrooms set lifecycle_state = 'active' where id = class_a;
    raise exception 'unexpected archived classroom reactivation';
  exception when check_violation then
    null;
  end;

  begin
    update public.classrooms set grade = 'K', maturity_ceiling = 7 where id = class_b;
    raise exception 'unexpected grade ceiling override';
  exception when check_violation then
    null;
  end;

  update public.classrooms set grade = 'K', maturity_ceiling = 0, news_enabled = false where id = class_b;
  assert (select policy_revision = 2 from public.classrooms where id = class_b);
end;
$$;
