// hq_logs_store.ts — the `hq-logs` function's real dependencies (Deno only; not imported by the unit tests).
//
// The admin check runs AS THE CALLER: a client made with the project's public (publishable, else legacy anon) key and
// the caller's own Authorization header calls hq_is_admin() (migration 0080), so the database's rule (an hq_admins row
// and an aal2 session) decides. The service role is never used here.

import { createClient } from "npm:@supabase/supabase-js@2.49.4";
import type { HqLogsDeps } from "./hq_logs.ts";
import { requireSecret } from "./runtime.ts";

/** The project's public key: SUPABASE_PUBLISHABLE_KEYS.default, else the legacy SUPABASE_ANON_KEY. */
function publicKey(): string {
  const keys = Deno.env.get("SUPABASE_PUBLISHABLE_KEYS");
  if (keys) {
    try {
      const value = JSON.parse(keys)?.default;
      if (typeof value === "string" && value) return value;
    } catch { /* fall through to the legacy key */ }
  }
  return requireSecret("SUPABASE_ANON_KEY");
}

export function hqLogsDeps(): HqLogsDeps {
  return {
    env: (name) => Deno.env.get(name),
    now: () => new Date(),
    fetch: (input, init) => fetch(input, init),
    async isAdmin(jwt: string): Promise<boolean> {
      const db = createClient(requireSecret("SUPABASE_URL"), publicKey(), {
        global: { headers: { Authorization: `Bearer ${jwt}` } },
        auth: { persistSession: false, autoRefreshToken: false },
      });
      const { data, error } = await db.rpc("hq_is_admin");
      if (error) throw new Error(`hq_is_admin failed: ${error.message}`);
      return data === true;
    },
  };
}
