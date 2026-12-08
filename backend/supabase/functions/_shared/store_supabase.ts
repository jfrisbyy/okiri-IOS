// store_supabase.ts — the Supabase EntitlementStore (MZ-1/MZ-4): reads `user_entitlements` and calls the SQL functions of
// migration 0022 (`recompute_user_entitlement`, `ensure_beta_grant`, `entitlement_plan`). Service role only.

import type { Db } from "./runtime.ts";
import type { DerivedEntitlement } from "./entitlement_derive.ts";
import type { EntitlementStore } from "./store_ports.ts";

const COLUMNS = "tier, plan, status, source, expires_at, will_renew, product_id, original_transaction_id, storefront, in_intro_offer";

export class SupabaseEntitlementStore implements EntitlementStore {
  private db: Db;
  constructor(db: Db) {
    this.db = db;
  }

  async read(userId: string): Promise<DerivedEntitlement | null> {
    const { data, error } = await this.db.from("user_entitlements").select(COLUMNS).eq("user_id", userId).maybeSingle();
    if (error) throw new Error(error.message);
    return (data ?? null) as DerivedEntitlement | null;
  }

  async recompute(userId: string): Promise<void> {
    const { error } = await this.db.rpc("recompute_user_entitlement", { p_user_id: userId });
    if (error) throw new Error(error.message);
  }

  async ensureBetaGrant(userId: string): Promise<boolean> {
    const { data, error } = await this.db.rpc("ensure_beta_grant", { p_user_id: userId });
    if (error) throw new Error(error.message);
    return data === true;
  }

  async planOf(userId: string | null): Promise<string> {
    if (userId === null) return "free";
    const { data, error } = await this.db.rpc("entitlement_plan", { p_user_id: userId });
    if (error) {
      console.error(`entitlement_plan failed: ${error.message}`);
      return "free"; // never grant on an error
    }
    return typeof data === "string" ? data : "free";
  }
}
