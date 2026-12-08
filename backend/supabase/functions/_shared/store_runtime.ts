// store_runtime.ts — wires the monetization functions' real dependencies (Deno only; not imported by the unit tests).

import type { EntitlementsDeps } from "./entitlements_api.ts";
import { adminClient, callerUserId } from "./runtime.ts";
import { SupabaseEntitlementStore } from "./store_supabase.ts";

export function entitlementsDeps(): EntitlementsDeps {
  const db = adminClient();
  return {
    userId: (req) => callerUserId(req, db),
    now: () => new Date(),
    secret: (name) => Deno.env.get(name),
    async consume(userId, service, windowStartIso, windowSeconds, cap) {
      const { data, error } = await db.rpc("consume_proxy_allowance", {
        p_user_id: userId, p_service: service, p_window_start: windowStartIso, p_window_secs: windowSeconds, p_cap: cap,
      });
      if (error) throw new Error(error.message);
      return data === true;
    },
    store: new SupabaseEntitlementStore(db),
  };
}
