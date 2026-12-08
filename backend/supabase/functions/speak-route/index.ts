// speak-route — the live-call routing table and the two speaking modes' rules (see _shared/speak_route.ts).
// Read-only configuration: no key, no learner data.
import { jsonResponse } from "../_shared/proxy.ts";
import { routeConfigBody } from "../_shared/speak_route.ts";

Deno.serve((req) => {
  if (req.method === "OPTIONS") {
    return new Response(null, {
      status: 204,
      headers: {
        "access-control-allow-origin": "*",
        "access-control-allow-headers": "authorization, apikey, content-type, x-client-info",
        "access-control-allow-methods": "GET, OPTIONS",
      },
    });
  }
  if (req.method !== "GET") return jsonResponse({ error: "method not allowed" }, 405);
  return jsonResponse(routeConfigBody());
});
