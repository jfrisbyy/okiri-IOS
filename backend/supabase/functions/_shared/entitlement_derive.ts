// entitlement_derive.ts — the derivation of a learner's entitlement (monetization MZ-1, docs/monetization-spec.md §7.2).
//
// Pure (no Deno or npm imports). It mirrors `recompute_user_entitlement` in migration 0022, which is the only
// writer of `user_entitlements`; the shared fixture tests/fixtures/entitlements/cases_v1.json pins both (the Deno
// test runs every case here; the pg-check runs them through the SQL; the iOS tests read the same file).
//
//   candidates  active grants (starts_at <= now < coalesce(ends_at, infinity)) and bound, unrevoked subscriptions
//               with expires_at > now or grace_expires_at > now;
//   ranking     owner > beta > max > family > plus > lite > open_week; ties go to the later access end
//               (open-ended first), then grants before the store;
//   plan        a grant's own plan; a store product's plan (`.plus.`, `.max.`, `.family.`), `plus` bought in a
//               group C storefront → `lite`; an unknown product grants nothing;
//   status      grants: `trial` for an open week, else `active`; subscriptions: `grace` while only the grace window
//               keeps access, `trial` in an introductory free trial, else `active`;
//   none        tier free, plan free, status = the newest subscription's state (revoked, billing_retry, expired)
//               or `none`.

import { MONETIZATION_CONFIG } from "./config.ts";

export type EntitlementPlan = "free" | "open_week" | "plus" | "max" | "family" | "lite" | "beta" | "owner";
export type EntitlementStatus = "none" | "active" | "trial" | "grace" | "billing_retry" | "expired" | "revoked";
export type EntitlementSourceKind = "store" | "owner" | "promo" | "beta" | "open_week";
export type GrantKind = "owner" | "promo" | "beta" | "open_week";

export const ENTITLEMENT_PLANS: readonly EntitlementPlan[] = ["free", "open_week", "plus", "max", "family", "lite", "beta", "owner"];
export const ENTITLEMENT_STATUSES: readonly EntitlementStatus[] = ["none", "active", "trial", "grace", "billing_retry", "expired", "revoked"];

/** An `entitlement_grants` row (timestamps as ISO strings, as the database returns them). */
export interface GrantRow {
  kind: GrantKind;
  plan: Exclude<EntitlementPlan, "free" | "lite">;
  starts_at: string;
  ends_at: string | null;
}

/** The `store_subscriptions` fields the derivation reads (bound to the user). */
export interface SubscriptionRow {
  original_transaction_id: string;
  product_id: string;
  storefront: string | null;
  expires_at: string | null;
  grace_expires_at: string | null;
  auto_renew: boolean | null;
  in_billing_retry: boolean;
  in_intro_offer: boolean;
  revoked_at: string | null;
  last_signed_at: string;
}

/** The derived `user_entitlements` row. */
export interface DerivedEntitlement {
  tier: "free" | "paid";
  plan: EntitlementPlan;
  status: EntitlementStatus;
  source: EntitlementSourceKind;
  expires_at: string | null;
  will_renew: boolean | null;
  product_id: string | null;
  original_transaction_id: string | null;
  storefront: string | null;
  in_intro_offer: boolean;
}

export interface DeriveOptions {
  /** Storefronts in group C (a Plus subscription there is Lite). */
  liteStorefronts?: readonly string[];
  planRank?: Record<string, number>;
}

/** The plan a product id sells; null for an unknown product (grants nothing). */
export function planForProduct(productId: string): "plus" | "max" | "family" | null {
  if (/\.max\./.test(productId)) return "max";
  if (/\.family\./.test(productId)) return "family";
  if (/\.plus\./.test(productId)) return "plus";
  return null;
}

interface Candidate {
  rank: number;
  plan: EntitlementPlan;
  source: EntitlementSourceKind;
  status: EntitlementStatus;
  accessEnd: number | null; // ms; null = open-ended
  row: DerivedEntitlement;
}

function ms(iso: string | null): number | null {
  if (iso === null) return null;
  const t = Date.parse(iso);
  return Number.isFinite(t) ? t : null;
}

function iso(t: number | null): string | null {
  return t === null ? null : new Date(t).toISOString();
}

/** The derivation. `now` is the moment the row is computed for. */
export function deriveEntitlement(
  input: { grants: readonly GrantRow[]; subscriptions: readonly SubscriptionRow[] },
  now: Date,
  options: DeriveOptions = {},
): DerivedEntitlement {
  const rankOf = options.planRank ?? MONETIZATION_CONFIG.planRank;
  const lite = new Set(options.liteStorefronts ?? MONETIZATION_CONFIG.liteStorefronts);
  const t = now.getTime();
  const candidates: Candidate[] = [];

  for (const g of input.grants) {
    const start = ms(g.starts_at);
    const end = ms(g.ends_at);
    if (start === null || start > t) continue;
    if (end !== null && end <= t) continue;
    const rank = g.kind === "owner" ? rankOf.owner : (rankOf[g.plan] ?? 0);
    if (rank <= 0) continue;
    const status: EntitlementStatus = g.plan === "open_week" ? "trial" : "active";
    candidates.push({
      rank, plan: g.plan, source: g.kind, status, accessEnd: end,
      row: {
        tier: "paid", plan: g.plan, status, source: g.kind, expires_at: iso(end), will_renew: null,
        product_id: null, original_transaction_id: null, storefront: null, in_intro_offer: false,
      },
    });
  }

  for (const s of input.subscriptions) {
    if (s.revoked_at !== null) continue;
    const expires = ms(s.expires_at);
    const grace = ms(s.grace_expires_at);
    const live = (expires !== null && expires > t) || (grace !== null && grace > t);
    if (!live) continue;
    const base = planForProduct(s.product_id);
    if (base === null) continue;
    const plan: EntitlementPlan = base === "plus" && s.storefront !== null && lite.has(s.storefront) ? "lite" : base;
    const rank = rankOf[plan] ?? 0;
    if (rank <= 0) continue;
    const status: EntitlementStatus = expires === null || expires <= t ? "grace" : s.in_intro_offer ? "trial" : "active";
    const accessEnd = Math.max(expires ?? -Infinity, grace ?? -Infinity);
    candidates.push({
      rank, plan, source: "store", status, accessEnd,
      row: {
        tier: "paid", plan, status, source: "store", expires_at: iso(accessEnd), will_renew: s.auto_renew,
        product_id: s.product_id, original_transaction_id: s.original_transaction_id, storefront: s.storefront,
        in_intro_offer: s.in_intro_offer,
      },
    });
  }

  if (candidates.length > 0) {
    candidates.sort((a, b) => {
      if (a.rank !== b.rank) return b.rank - a.rank;
      const ae = a.accessEnd ?? Infinity;
      const be = b.accessEnd ?? Infinity;
      if (ae !== be) return be - ae;
      return a.source.localeCompare(b.source);
    });
    return candidates[0].row;
  }

  const newest = [...input.subscriptions].sort((a, b) => (ms(b.last_signed_at) ?? 0) - (ms(a.last_signed_at) ?? 0))[0];
  const status: EntitlementStatus = newest === undefined ? "none"
    : newest.revoked_at !== null ? "revoked"
    : newest.in_billing_retry ? "billing_retry"
    : "expired";
  return {
    tier: "free", plan: "free", status, source: "store", expires_at: null,
    will_renew: newest?.auto_renew ?? null, product_id: newest?.product_id ?? null,
    original_transaction_id: newest?.original_transaction_id ?? null, storefront: newest?.storefront ?? null,
    in_intro_offer: false,
  };
}

/** Whether a derived row still grants access at `now` (the row's expiry passes without a recompute). */
export function rowIsLive(row: Pick<DerivedEntitlement, "tier" | "expires_at">, now: Date): boolean {
  if (row.tier !== "paid") return false;
  const end = ms(row.expires_at);
  return end === null || end > now.getTime();
}

/** The allowances shown for a plan (display only until MZ-6 enforces them). */
export function allowancesFor(plan: EntitlementPlan): Record<string, number> {
  return { ...(MONETIZATION_CONFIG.allowances[plan] ?? MONETIZATION_CONFIG.allowances.free) };
}

/** The `entitlements` function's response body for a derived row (§7.4). A row whose expiry has passed reads as free. */
export function entitlementWire(row: DerivedEntitlement | null, now: Date) {
  const live = row !== null && rowIsLive(row, now);
  const plan: EntitlementPlan = live ? row!.plan : "free";
  const status: EntitlementStatus = row === null ? "none" : live ? row.status : (row.tier === "paid" ? "expired" : row.status);
  return {
    v: MONETIZATION_CONFIG.entitlements.version,
    tier: live ? "paid" : "free",
    plan,
    status,
    expiresAt: live ? row!.expires_at : null,
    willRenew: row?.will_renew ?? null,
    inIntroOffer: live ? row!.in_intro_offer : false,
    storefront: row?.storefront ?? null,
    allowances: allowancesFor(plan),
  };
}
