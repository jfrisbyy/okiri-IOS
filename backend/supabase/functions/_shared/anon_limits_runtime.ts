// anon_limits_runtime.ts — the signed-out limiter on the service-role client (Deno glue; not imported by the
// unit tests). Backed by `anon_usage` and `consume_anon_allowance` (migration 0027_smart_search.sql).

import type { Db } from "./runtime.ts";
import type { AnonLimiter } from "./anon_limits.ts";

/** Fallback salt when ANON_LIMIT_SALT is unset: weaker, but no address is ever stored either way. */
const DEFAULT_SALT = "okiri-anon-limits-v1";

export function supabaseAnonLimiter(db: Db): AnonLimiter {
  return {
    async consume(subject, service, windowStartIso, windowSeconds, cap) {
      const { data, error } = await db.rpc("consume_anon_allowance", {
        p_subject: subject, p_service: service, p_window_start: windowStartIso, p_window_secs: windowSeconds, p_cap: cap,
      });
      if (error) throw new Error(error.message);
      return data === true;
    },
  };
}

/** The IP-hash salt (secret ANON_LIMIT_SALT), or the fixed fallback. */
export function anonIpSalt(): string {
  return Deno.env.get("ANON_LIMIT_SALT")?.trim() || DEFAULT_SALT;
}
