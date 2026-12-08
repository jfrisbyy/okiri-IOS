// store_ports.ts — the monetization store's port (MZ-1/MZ-4, docs/monetization-spec.md §7). Pure types only.
//
// `user_entitlements` has exactly one writer: `recompute_user_entitlement` (migration 0022). Everything here that
// changes a learner's entitlement goes through `recompute` (or `ensureBetaGrant`, which recomputes); nothing writes the
// derived row directly. The memory implementation (store_memory.ts) runs the pure derivation for the unit tests; the
// Supabase one (store_supabase.ts) calls the SQL functions.

import type { DerivedEntitlement } from "./entitlement_derive.ts";

export interface EntitlementStore {
  /** The caller's derived row, or null when none exists yet. Throws on a database failure. */
  read(userId: string): Promise<DerivedEntitlement | null>;
  /** Re-derives the row from the grants and subscriptions (`recompute_user_entitlement`). Throws on failure. */
  recompute(userId: string): Promise<void>;
  /** Adds the beta's open-ended grant once and recomputes (`ensure_beta_grant`). True when a grant was added. */
  ensureBetaGrant(userId: string): Promise<boolean>;
  /** The plan the allowances use (`entitlement_plan`); "free" on any failure (never grant on an error). */
  planOf(userId: string | null): Promise<string>;
}
