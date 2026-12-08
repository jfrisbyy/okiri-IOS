-- MZ-1: assertions on migration 0022 beyond the shared fixture cases (run by run_entitlements_check.sh, after the
-- cases). Synthetic ids only. The derived row has one writer (recompute_user_entitlement); the beta grant is added
-- once and ended without losing anything (AC7); the owner/promo copy ran; the client roles reach none of it.
\set ON_ERROR_STOP 1

-- 1. The hand-written rows from before 0022 were copied into grants and derived (§7.1).
select pg_temp.expect('copy: the owner row became an owner grant',
  (select count(*) from public.entitlement_grants
    where user_id = 'aaaaaaaa-0000-4000-8000-000000000001' and kind = 'owner' and plan = 'owner')::text, '1');
select pg_temp.expect('copy: the owner row is derived (plan owner, still paid, open-ended)',
  (select tier || '|' || plan || '|' || status || '|' || source || '|' || coalesce(expires_at::text, 'null')
     from public.user_entitlements where user_id = 'aaaaaaaa-0000-4000-8000-000000000001'),
  'paid|owner|active|owner|null');
select pg_temp.expect('copy: the promo row became a plus promo grant with its end',
  (select plan || '|' || (ends_at is not null)::text from public.entitlement_grants
    where user_id = 'aaaaaaaa-0000-4000-8000-000000000002' and kind = 'promo'), 'plus|true');
select pg_temp.expect('copy: the promo row is derived as plus',
  (select tier || '|' || plan || '|' || source from public.user_entitlements
    where user_id = 'aaaaaaaa-0000-4000-8000-000000000002'), 'paid|plus|promo');
select pg_temp.expect('copy: a re-apply copied nothing twice',
  (select count(*) from public.entitlement_grants where note = 'copied from user_entitlements (0022)')::text, '2');
select pg_temp.expect('copy: an expired promo row was not copied',
  (select count(*) from public.entitlement_grants where user_id = 'aaaaaaaa-0000-4000-8000-000000000003')::text, '0');

-- 2. The beta grant (D6): once per user, the row reads beta, entitlement_tier() reads paid (the feed, rewrite and
-- lessons contracts are unchanged), entitlement_plan() reads beta.
insert into auth.users (id) values ('bbbbbbbb-0000-4000-8000-000000000001');
select pg_temp.expect('beta: the first call adds the grant',
  public.ensure_beta_grant('bbbbbbbb-0000-4000-8000-000000000001')::text, 'true');
select pg_temp.expect('beta: the second call adds nothing',
  public.ensure_beta_grant('bbbbbbbb-0000-4000-8000-000000000001')::text, 'false');
select pg_temp.expect('beta: one grant',
  (select count(*) from public.entitlement_grants where user_id = 'bbbbbbbb-0000-4000-8000-000000000001')::text, '1');
select pg_temp.expect('beta: the derived row',
  (select tier || '|' || plan || '|' || status || '|' || source from public.user_entitlements
    where user_id = 'bbbbbbbb-0000-4000-8000-000000000001'), 'paid|beta|active|beta');
select pg_temp.expect('beta: entitlement_tier is paid',
  public.entitlement_tier('bbbbbbbb-0000-4000-8000-000000000001'), 'paid');
select pg_temp.expect('beta: entitlement_plan is beta',
  public.entitlement_plan('bbbbbbbb-0000-4000-8000-000000000001'), 'beta');
select pg_temp.expect('plan: a user with no row is free', public.entitlement_plan('cccccccc-0000-4000-8000-000000000009'), 'free');
select pg_temp.expect('plan: no user is free', public.entitlement_plan(null), 'free');

-- A beta tester who also holds the owner grant stays owner.
select public.ensure_beta_grant('aaaaaaaa-0000-4000-8000-000000000001');
select pg_temp.expect('beta: an owner stays owner',
  (select plan from public.user_entitlements where user_id = 'aaaaaaaa-0000-4000-8000-000000000001'), 'owner');

-- 3. AC7: ending the beta restores the real state with no data loss (grants are ended, never deleted).
create temp table live_beta as
  select count(*)::text as n from public.entitlement_grants where kind = 'beta' and (ends_at is null or ends_at > now());
select pg_temp.expect('end: every live beta grant ended (the two above and the fixture users'')',
  public.end_beta_grants()::text, (select n from live_beta));
select pg_temp.expect('end: the beta-only learner is free again',
  (select tier || '|' || plan from public.user_entitlements where user_id = 'bbbbbbbb-0000-4000-8000-000000000001'),
  'free|free');
select pg_temp.expect('end: entitlement_tier is free', public.entitlement_tier('bbbbbbbb-0000-4000-8000-000000000001'), 'free');
select pg_temp.expect('end: the owner is still owner',
  (select plan from public.user_entitlements where user_id = 'aaaaaaaa-0000-4000-8000-000000000001'), 'owner');
select pg_temp.expect('end: the grant is kept (ended, not deleted)',
  (select count(*) from public.entitlement_grants
    where user_id = 'bbbbbbbb-0000-4000-8000-000000000001' and kind = 'beta' and ends_at is not null)::text, '1');
select pg_temp.expect('end: a second call ends nothing', public.end_beta_grants()::text, '0');
select pg_temp.expect('beta: a later get grants again (the switch is the function config)',
  public.ensure_beta_grant('bbbbbbbb-0000-4000-8000-000000000001')::text, 'true');

-- 4. recompute refuses a null user; the check constraints hold.
do $$
begin
  begin
    perform public.recompute_user_entitlement(null);
    raise exception 'FAIL recompute accepted a null user';
  exception when raise_exception then
    if sqlerrm like 'FAIL%' then raise; end if;
    raise notice 'ok   recompute refuses a null user';
  end;
  begin
    insert into public.entitlement_grants (user_id, kind, plan) values ('bbbbbbbb-0000-4000-8000-000000000001', 'beta', 'lite');
    raise exception 'FAIL a lite grant was accepted';
  exception when check_violation then
    raise notice 'ok   grants never carry lite (a storefront decides it)';
  end;
end $$;

-- 5. Access: the client roles reach no new table and no function; a learner still reads only their own row.
set role authenticated;
select set_config('request.jwt.claim.sub', 'bbbbbbbb-0000-4000-8000-000000000001', false);
select pg_temp.expect('rls: a learner reads their own row only', (select count(*) from public.user_entitlements)::text, '1');
reset role;
do $$
declare
  t text;
  f text;
begin
  foreach t in array array['entitlement_grants', 'open_week_claims', 'store_subscriptions', 'store_notifications',
                           'revenue_events', 'store_storefront_groups'] loop
    if has_table_privilege('authenticated', 'public.' || t, 'select') or has_table_privilege('anon', 'public.' || t, 'select')
       or has_table_privilege('authenticated', 'public.' || t, 'insert') then
      raise exception 'FAIL a client role can reach %', t;
    end if;
  end loop;
  foreach f in array array['public.recompute_user_entitlement(uuid)', 'public.ensure_beta_grant(uuid)',
                           'public.end_beta_grants()', 'public.entitlement_plan(uuid)', 'public.store_product_plan(text)'] loop
    if has_function_privilege('authenticated', f, 'execute') or has_function_privilege('anon', f, 'execute') then
      raise exception 'FAIL a client role can execute %', f;
    end if;
    if not has_function_privilege('service_role', f, 'execute') then
      raise exception 'FAIL the service role cannot execute %', f;
    end if;
  end loop;
  if has_table_privilege('authenticated', 'public.user_entitlements', 'insert')
     or has_table_privilege('authenticated', 'public.user_entitlements', 'update') then
    raise exception 'FAIL the app can write user_entitlements';
  end if;
  raise notice 'ok   client roles reach none of the monetization objects; the app cannot write user_entitlements';
end $$;

-- 6. The product → plan map (price-test arms included; unknown → nothing).
select pg_temp.expect('product: plus annual', public.store_product_plan('app.okiri.plus.annual'), 'plus');
select pg_temp.expect('product: a price arm', public.store_product_plan('app.okiri.plus.annual.p2'), 'plus');
select pg_temp.expect('product: max', public.store_product_plan('app.okiri.max.monthly'), 'max');
select pg_temp.expect('product: family', public.store_product_plan('app.okiri.family.annual'), 'family');
select pg_temp.expect('product: unknown', coalesce(public.store_product_plan('app.okiri.tips.small'), 'none'), 'none');
