// proxy_runtime.ts — wires the key proxies' real dependencies (Deno only; not imported by the unit tests).

import { adminClient, callerUserId } from "./runtime.ts";
import type { ProxyDeps } from "./proxy.ts";

export function proxyDeps(): ProxyDeps {
  const db = adminClient();
  return {
    userId: (req) => callerUserId(req, db),
    async consume(userId, service, windowStartIso, windowSeconds, cap) {
      const { data, error } = await db.rpc("consume_proxy_allowance", {
        p_user_id: userId, p_service: service, p_window_start: windowStartIso, p_window_secs: windowSeconds, p_cap: cap,
      });
      if (error) throw new Error(error.message);
      return data === true;
    },
    secret: (name) => Deno.env.get(name),
    fetch: (input, init) => fetch(input, init),
    now: () => new Date(),
  };
}
