-- 0022_store_entitlements.sql
--
-- FOR REVIEW ONLY — not applied by any automation. The lead applies it after review, after 0021.
-- Additive and idempotent: new tables and functions, new nullable/defaulted columns on
-- user_entitlements, and one widened check constraint (its old values stay valid). Nothing is
-- dropped and no row is deleted.
--
-- Monetization MZ-1 (docs/monetization-spec.md §7.1–§7.2): the data model and the derivation.
--   1. user_entitlements becomes a DERIVED row with one writer, recompute_user_entitlement(user).
--      New columns: plan, status, will_renew, product_id, original_transaction_id, storefront,
--      in_intro_offer. `tier` and `expires_at` keep their meaning, so entitlement_tier() (0014),
--      the feed v2, rewrite and lessons contracts are unchanged: open week, StoreKit trial, grace,
--      beta and owner all read as `paid`.
--   2. entitlement_grants     owner, promo, beta and open-week grants (the owner inserts a row and
--                             calls recompute_user_entitlement; never edits user_entitlements again).
--   3. open_week_claims       one open week per Apple Account and per Okiri account (MZ-4 startOpenWeek, wave 5).
--   4. store_subscriptions    Apple's state per original transaction (written by store-notifications
--                             and entitlements/sync, MZ-3/MZ-4 wave 5; empty in the beta).
--   5. store_notifications    the App Store Server Notifications log and idempotency key (MZ-3).
--   6. revenue_events         one row per money event (MZ-3/MZ-9).
--   7. store_storefront_groups  the storefront → group map (A, B, C); a Plus subscription bought in a
--                             group C storefront is the Lite plan (§12.2). Empty until the owner fills it.
--   8. store_product_plan(product_id), entitlement_plan(user), recompute_user_entitlement(user),
--      ensure_beta_grant(user) (the beta's all-open grant, called by the `entitlements` function while
--      MONETIZATION_CONFIG.entitlements.betaAllOpen is on) and end_beta_grants() (the owner's off switch).
--   9. Existing owner/promo rows are copied into entitlement_grants and recomputed, so nobody loses access.
--
-- The derivation rule (mirrored by the pure TS deriveEntitlement() in
-- backend/supabase/functions/_shared/entitlement_derive.ts and the shared fixture
-- tests/fixtures/entitlements/cases_v1.json):
--   candidates  active grants (starts_at <= now < coalesce(ends_at, infinity)) and bound, unrevoked
--               subscriptions with expires_at > now or grace_expires_at > now;
--   ranking     owner > beta > max > family > plus > lite > open_week; ties go to the later access end
--               (open-ended first);
--   plan        an owner grant's own plan column is ignored for ranking (kind owner ranks first) but
--               kept as the plan (it may be any plan); `plus` in a group C storefront → `lite`;
--   status      grants: `trial` for an open week, else `active`; subscriptions: `grace` while only the
--               grace window keeps it, `trial` in an introductory free trial, else `active`;
--   none        tier free, plan free, status = the newest subscription's state (revoked, billing_retry,
--               expired) or `none`.
--
-- Access: every new object is service role only (the Edge Functions). A learner may still read their
-- own user_entitlements row (0014's policy).
--
-- Account deletion (0021): entitlement_grants and open_week_claims cascade and are swept.
-- NOTE for MZ-3/MZ-9: 0021's delete_user_data sweep deletes every row with a uuid user_id, which
-- includes revenue_events and store_subscriptions. §10.2 wants revenue_events kept with user_id set
-- to null (financial data); that change belongs in delete_user_data before MZ-3 writes the first row.
-- Nothing writes either table in the beta.
--
-- Rollback (nothing outside the monetization package depends on it): drop the functions in part 8,
-- drop the seven tables, drop the seven new columns, restore the source check to ('store','owner','promo').

begin;

-- ---------------------------------------------------------------------------
-- 1. user_entitlements: the derived row (widened, never narrowed)

alter table public.user_entitlements drop constraint if exists user_entitlements_source_check;
alter table public.user_entitlements add constraint user_entitlements_source_check
  check (source in ('store', 'owner', 'promo', 'beta', 'open_week'));
alter table public.user_entitlements
  add column if not exists plan text not null default 'free'
    check (plan in ('free', 'open_week', 'plus', 'max', 'family', 'lite', 'beta', 'owner')),
  add column if not exists status text not null default 'none'
    check (status in ('none', 'active', 'trial', 'grace', 'billing_retry', 'expired', 'revoked')),
  add column if not exists will_renew boolean,
  add column if not exists product_id text,
  add column if not exists original_transaction_id text,
  add column if not exists storefront text check (storefront is null or storefront ~ '^[A-Z]{3}$'),
  add column if not exists in_intro_offer boolean not null default false;

-- ---------------------------------------------------------------------------
-- 2. entitlement_grants

create table if not exists public.entitlement_grants (
  id          bigint generated always as identity primary key,
  user_id     uuid not null references auth.users (id) on delete cascade,
  kind        text not null check (kind in ('owner', 'promo', 'beta', 'open_week')),
  plan        text not null check (plan in ('open_week', 'plus', 'max', 'family', 'beta', 'owner')),
  starts_at   timestamptz not null default now(),
  ends_at     timestamptz,                                   -- null = open-ended (owner; beta until switched off)
  note        text check (note is null or length(note) <= 200),
  created_at  timestamptz not null default now(),
  check (ends_at is null or ends_at > starts_at)
);
create index if not exists entitlement_grants_user_idx on public.entitlement_grants (user_id);
create index if not exists entitlement_grants_open_beta_idx on public.entitlement_grants (user_id)
  where kind = 'beta' and ends_at is null;

-- ---------------------------------------------------------------------------
-- 3. open_week_claims

create table if not exists public.open_week_claims (
  app_transaction_id text primary key,                      -- one open week per Apple Account
  user_id            uuid not null references auth.users (id) on delete cascade,
  claimed_at         timestamptz not null default now()
);
create unique index if not exists open_week_claims_user on public.open_week_claims (user_id);

-- ---------------------------------------------------------------------------
-- 4. store_subscriptions

create table if not exists public.store_subscriptions (
  original_transaction_id text primary key,
  user_id              uuid references auth.users (id) on delete set null,  -- null until bound
  app_account_token    uuid,
  product_id           text not null,
  group_id             text,
  environment          text not null check (environment in ('Sandbox', 'Production')),
  storefront           text check (storefront is null or storefront ~ '^[A-Z]{3}$'),
  ownership            text check (ownership in ('PURCHASED', 'FAMILY_SHARED', 'ASSIGNED')),
  status               smallint,                            -- Apple subscription status at last signedDate
  expires_at           timestamptz,
  grace_expires_at     timestamptz,
  auto_renew           boolean,
  auto_renew_product   text,
  in_billing_retry     boolean not null default false,
  in_intro_offer       boolean not null default false,      -- offerType 1 with a free-trial discount
  billing_plan_type    text,                                -- BILLED_UPFRONT / MONTHLY when Apple sends it (§12.3)
  expiration_intent    smallint,
  offer_type           smallint,
  offer_id             text,
  revoked_at           timestamptz,
  revocation_reason    smallint,
  price_milli          bigint,
  currency             text,
  last_signed_at       timestamptz not null,                -- newest Apple signedDate applied (ordering guard)
  updated_at           timestamptz not null default now()
);
create index if not exists store_subscriptions_user_idx on public.store_subscriptions (user_id);

-- ---------------------------------------------------------------------------
-- 5. store_notifications

create table if not exists public.store_notifications (
  notification_uuid        uuid primary key,                -- idempotency
  notification_type        text not null,
  subtype                  text,
  environment              text,
  original_transaction_id  text,
  signed_at                timestamptz not null,
  received_at              timestamptz not null default now(),
  outcome                  text not null check (outcome in ('applied', 'stale', 'ignored', 'unbound', 'error')),
  detail                   jsonb not null default '{}'::jsonb check (pg_column_size(detail) <= 8192)
);
create index if not exists store_notifications_time_idx on public.store_notifications (received_at desc);

-- ---------------------------------------------------------------------------
-- 6. revenue_events

create table if not exists public.revenue_events (
  id                       bigint generated always as identity primary key,
  occurred_at              timestamptz not null,
  user_id                  uuid references auth.users (id) on delete set null,
  original_transaction_id  text not null,
  transaction_id           text,
  kind                     text not null check (kind in (
    'trial_started', 'converted', 'renewed', 'resubscribed', 'upgraded', 'downgraded', 'crossgraded',
    'auto_renew_off', 'auto_renew_on', 'grace_started', 'billing_retry', 'recovered', 'expired',
    'refunded', 'refund_reversed', 'refund_declined', 'revoked', 'offer_redeemed', 'price_increase')),
  product_id               text,
  plan                     text,
  period                   text check (period in ('P1M', 'P1Y')),
  offer_type               smallint,
  storefront               text,
  currency                 text,
  price_milli              bigint,
  proceeds_usd_milli       bigint,                          -- estimate: price × fx × (1 − commission)
  environment              text not null,
  unique (original_transaction_id, transaction_id, kind)
);
create index if not exists revenue_events_time_idx on public.revenue_events (occurred_at desc);

-- ---------------------------------------------------------------------------
-- 7. store_storefront_groups (owner-maintained; §12.2)

create table if not exists public.store_storefront_groups (
  storefront  text primary key check (storefront ~ '^[A-Z]{3}$'),   -- Apple's three-letter storefront code
  grp         text not null check (grp in ('A', 'B', 'C')),
  updated_at  timestamptz not null default now()
);

-- RLS on, no client grants, for every new table.
alter table public.entitlement_grants      enable row level security;
alter table public.open_week_claims        enable row level security;
alter table public.store_subscriptions     enable row level security;
alter table public.store_notifications     enable row level security;
alter table public.revenue_events          enable row level security;
alter table public.store_storefront_groups enable row level security;
revoke all on public.entitlement_grants, public.open_week_claims, public.store_subscriptions,
  public.store_notifications, public.revenue_events, public.store_storefront_groups from anon, authenticated;

-- ---------------------------------------------------------------------------
-- 8. Functions

-- The plan a product id sells: `<prefix>.plus.*`, `<prefix>.max.*`, `<prefix>.family.*` (price-test arms
-- such as `<prefix>.plus.annual.p2` included). An unknown product grants nothing (null).
create or replace function public.store_product_plan(p_product_id text)
returns text
language sql
immutable
set search_path = public
as $$
  select case
    when p_product_id ~ '\.max\.'    then 'max'
    when p_product_id ~ '\.family\.' then 'family'
    when p_product_id ~ '\.plus\.'   then 'plus'
    else null
  end;
$$;

-- The plan the allowances use (MZ-6). The derived row's plan while it is live, else free. Never grants on
-- a missing row.
create or replace function public.entitlement_plan(p_user_id uuid)
returns text
language sql
stable
set search_path = public
as $$
  select case
    when p_user_id is null then 'free'
    else coalesce((select e.plan from public.user_entitlements e
                   where e.user_id = p_user_id and e.tier = 'paid'
                     and (e.expires_at is null or e.expires_at > now())), 'free')
  end;
$$;

-- THE ONLY WRITER of user_entitlements. Reads the grants, the bound subscriptions and the storefront
-- groups, picks the best candidate and upserts the derived row, under a per-user advisory lock.
create or replace function public.recompute_user_entitlement(p_user_id uuid)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_now        timestamptz := now();
  v_best       record;
  v_status     text := 'none';
  v_renew      boolean;
  v_product    text;
  v_original   text;
  v_storefront text;
  v_revoked    timestamptz;
  v_retry      boolean;
begin
  if p_user_id is null then
    raise exception 'recompute_user_entitlement: no user';
  end if;
  perform pg_advisory_xact_lock(hashtextextended('entitlement:' || p_user_id::text, 0));

  with grant_candidates as (
    select case g.kind when 'owner' then 7 else
             case g.plan when 'owner' then 7 when 'beta' then 6 when 'max' then 5 when 'family' then 4 when 'plus' then 3
                         when 'open_week' then 1 else 0 end
           end                                           as rank,
           g.plan                                        as plan,
           g.kind                                        as source,
           case g.plan when 'open_week' then 'trial' else 'active' end as status,
           g.ends_at                                     as access_end,
           null::boolean                                 as will_renew,
           null::text                                    as product_id,
           null::text                                    as original_transaction_id,
           null::text                                    as storefront,
           false                                         as in_intro_offer
      from public.entitlement_grants g
     where g.user_id = p_user_id
       and g.starts_at <= v_now
       and (g.ends_at is null or g.ends_at > v_now)
  ),
  sub_candidates as (
    select s.*,
           case when public.store_product_plan(s.product_id) = 'plus'
                     and exists (select 1 from public.store_storefront_groups f
                                  where f.storefront = s.storefront and f.grp = 'C')
                then 'lite'
                else public.store_product_plan(s.product_id) end as derived_plan
      from public.store_subscriptions s
     where s.user_id = p_user_id
       and s.revoked_at is null
       and ((s.expires_at is not null and s.expires_at > v_now)
            or (s.grace_expires_at is not null and s.grace_expires_at > v_now))
  ),
  store_candidates as (
    select case c.derived_plan when 'max' then 5 when 'family' then 4 when 'plus' then 3 when 'lite' then 2 else 0 end as rank,
           c.derived_plan                                as plan,
           'store'                                       as source,
           case when (c.expires_at is null or c.expires_at <= v_now) then 'grace'
                when c.in_intro_offer then 'trial'
                else 'active' end                        as status,
           greatest(c.expires_at, c.grace_expires_at)    as access_end,
           c.auto_renew                                  as will_renew,
           c.product_id,
           c.original_transaction_id,
           c.storefront,
           c.in_intro_offer
      from sub_candidates c
     where c.derived_plan is not null
  )
  select * into v_best
    from (select * from grant_candidates union all select * from store_candidates) all_candidates
   where rank > 0
   order by rank desc, access_end desc nulls first, source
   limit 1;

  if found then
    insert into public.user_entitlements as e
      (user_id, tier, source, plan, status, expires_at, will_renew, product_id, original_transaction_id,
       storefront, in_intro_offer, updated_at)
    values
      (p_user_id, 'paid', v_best.source, v_best.plan, v_best.status, v_best.access_end, v_best.will_renew,
       v_best.product_id, v_best.original_transaction_id, v_best.storefront, v_best.in_intro_offer, v_now)
    on conflict (user_id) do update set
      tier = excluded.tier, source = excluded.source, plan = excluded.plan, status = excluded.status,
      expires_at = excluded.expires_at, will_renew = excluded.will_renew, product_id = excluded.product_id,
      original_transaction_id = excluded.original_transaction_id, storefront = excluded.storefront,
      in_intro_offer = excluded.in_intro_offer, updated_at = excluded.updated_at;
    return;
  end if;

  -- No candidate: free, with the newest store state so the app can explain it.
  select s.auto_renew, s.product_id, s.original_transaction_id, s.storefront, s.revoked_at, s.in_billing_retry
    into v_renew, v_product, v_original, v_storefront, v_revoked, v_retry
    from public.store_subscriptions s
   where s.user_id = p_user_id
   order by s.last_signed_at desc
   limit 1;
  if found then
    v_status := case when v_revoked is not null then 'revoked'
                     when v_retry then 'billing_retry'
                     else 'expired' end;
  end if;

  insert into public.user_entitlements as e
    (user_id, tier, source, plan, status, expires_at, will_renew, product_id, original_transaction_id,
     storefront, in_intro_offer, updated_at)
  values
    (p_user_id, 'free', 'store', 'free', v_status, null, v_renew, v_product, v_original, v_storefront, false, v_now)
  on conflict (user_id) do update set
    tier = excluded.tier, source = excluded.source, plan = excluded.plan, status = excluded.status,
    expires_at = excluded.expires_at, will_renew = excluded.will_renew, product_id = excluded.product_id,
    original_transaction_id = excluded.original_transaction_id, storefront = excluded.storefront,
    in_intro_offer = excluded.in_intro_offer, updated_at = excluded.updated_at;
end;
$$;

-- The beta's all-open grant (docs/monetization-spec.md D6): an open-ended `beta` grant for the user,
-- once, then a recompute. Returns true when a grant was added. Called by the `entitlements` function
-- while MONETIZATION_CONFIG.entitlements.betaAllOpen is on (the OKIRI_BETA_ALL_OPEN secret can turn it off).
create or replace function public.ensure_beta_grant(p_user_id uuid)
returns boolean
language plpgsql
security definer
set search_path = public
as $$
declare
  v_added boolean := false;
begin
  if p_user_id is null then
    raise exception 'ensure_beta_grant: no user';
  end if;
  perform pg_advisory_xact_lock(hashtextextended('beta-grant:' || p_user_id::text, 0));
  if not exists (select 1 from public.entitlement_grants
                  where user_id = p_user_id and kind = 'beta'
                    and starts_at <= now() and (ends_at is null or ends_at > now())) then
    insert into public.entitlement_grants (user_id, kind, plan, note)
    values (p_user_id, 'beta', 'beta', 'beta all-open (0022)');
    v_added := true;
  end if;
  perform public.recompute_user_entitlement(p_user_id);
  return v_added;
end;
$$;

-- The owner's off switch for the beta (AC7, "false restores real state with no data loss"): ends every
-- live beta grant now and recomputes those users. Turn the function's betaAllOpen off FIRST (secret
-- OKIRI_BETA_ALL_OPEN = off), or the next `get` grants again. Returns the number of grants ended.
create or replace function public.end_beta_grants()
returns integer
language plpgsql
security definer
set search_path = public
as $$
declare
  v_users uuid[];
  v_n integer;
  u uuid;
begin
  with ended as (
    update public.entitlement_grants
       set starts_at = least(starts_at, now() - interval '1 second'),   -- a grant made this instant still ends now
           ends_at = now()
     where kind = 'beta' and (ends_at is null or ends_at > now())
    returning user_id
  )
  select coalesce(array_agg(distinct user_id), '{}'::uuid[]), count(*) into v_users, v_n from ended;
  foreach u in array v_users loop
    perform public.recompute_user_entitlement(u);
  end loop;
  return coalesce(v_n, 0);
end;
$$;

revoke execute on function public.store_product_plan(text) from public, anon, authenticated;
revoke execute on function public.entitlement_plan(uuid) from public, anon, authenticated;
revoke execute on function public.recompute_user_entitlement(uuid) from public, anon, authenticated;
revoke execute on function public.ensure_beta_grant(uuid) from public, anon, authenticated;
revoke execute on function public.end_beta_grants() from public, anon, authenticated;
grant execute on function public.store_product_plan(text) to service_role;
grant execute on function public.entitlement_plan(uuid) to service_role;
grant execute on function public.recompute_user_entitlement(uuid) to service_role;
grant execute on function public.ensure_beta_grant(uuid) to service_role;
grant execute on function public.end_beta_grants() to service_role;

-- ---------------------------------------------------------------------------
-- 9. Copy the hand-written owner/promo rows into grants, then derive them (§7.1). Idempotent: a row that
-- already has a matching grant is not copied twice. Only these users are recomputed, so no other row changes.

do $copy$
declare
  r record;
begin
  for r in
    select e.user_id, e.source, e.expires_at
      from public.user_entitlements e
     where e.source in ('owner', 'promo') and e.tier = 'paid'
       and (e.expires_at is null or e.expires_at > now())
  loop
    if not exists (select 1 from public.entitlement_grants g
                    where g.user_id = r.user_id and g.kind = r.source and g.note = 'copied from user_entitlements (0022)') then
      insert into public.entitlement_grants (user_id, kind, plan, ends_at, note)
      values (r.user_id, r.source, case r.source when 'owner' then 'owner' else 'plus' end,
              r.expires_at, 'copied from user_entitlements (0022)');
    end if;
    perform public.recompute_user_entitlement(r.user_id);
  end loop;
end;
$copy$;

commit;

-- Checks after apply (as the owner, in the SQL editor):
--   select * from public.user_data_coverage() where not covered;        -- no rows (every new learner column is a uuid user_id)
--   select public.entitlement_plan('00000000-0000-0000-0000-000000000000');   -- 'free'
--   select plan, count(*) from public.user_entitlements group by 1;      -- owner/promo rows now carry a plan
-- The owner grants someone Plus by hand (never by editing user_entitlements):
--   insert into public.entitlement_grants (user_id, kind, plan, note) values ('<uuid>', 'owner', 'plus', 'why');
--   select public.recompute_user_entitlement('<uuid>');
-- Ending the beta: set the secret OKIRI_BETA_ALL_OPEN = off, then `select public.end_beta_grants();`.
