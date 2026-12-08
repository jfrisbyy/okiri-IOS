// tts_routing_runtime.ts — wires routed text-to-speech (wave 5, task #41): the key proxies' dependencies plus the shared
// audio cache in Storage (bucket `tts-cache`, migration 0033) and the caller's plan (`entitlement_plan`, migration
// 0022). Deno only; not imported by the unit tests.

import { TTS_ROUTING_CONFIG } from "./config.ts";
import { adminClient } from "./runtime.ts";
import { proxyDeps } from "./proxy_runtime.ts";
import { SupabaseEntitlementStore } from "./store_supabase.ts";
import type { TtsRoutingDeps } from "./tts_routing.ts";

export function ttsRoutingDeps(): TtsRoutingDeps {
  const db = adminClient();
  const bucket = () => db.storage.from(TTS_ROUTING_CONFIG.bucket);
  const plans = new SupabaseEntitlementStore(db);
  return {
    ...proxyDeps(),
    async ttsCacheGet(path) {
      const { data, error } = await bucket().download(path);
      if (error) {
        // A missing object is the ordinary miss; anything else is logged by the caller as a failed read.
        const status = String((error as { statusCode?: unknown }).statusCode ?? (error as { status?: unknown }).status ?? "");
        if (status === "404" || status === "400" || /not.?found/i.test(error.message)) return null;
        throw new Error(error.message);
      }
      return data ? new Uint8Array(await data.arrayBuffer()) : null;
    },
    async ttsCachePut(path, audio) {
      const { error } = await bucket().upload(path, audio, {
        contentType: "audio/mpeg",
        cacheControl: String(TTS_ROUTING_CONFIG.objectCacheControlSeconds),
        upsert: true,
      });
      if (error) throw new Error(error.message);
    },
    planOf: (userId) => plans.planOf(userId),
  };
}
