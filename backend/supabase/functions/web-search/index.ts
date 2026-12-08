// web-search — the smart search's web source: Perplexity search-model results through OpenRouter,
// with an optional short AI answer in the target language at the learner's level, always with sources.
// Works signed out: the anon/publishable key plus the install id, limited per install, per IP and per day.
// Contract and order of work: _shared/web_search.ts. Deploy notes: docs/smart-search.md.
//
// Secrets: OPENROUTER_API_KEY (the existing server key), ANON_LIMIT_SALT (recommended: salts the IP hash),
// OKIRI_PUBLIC_URL (optional: OpenRouter's HTTP-Referer). Overrides: WEB_SEARCH_GLOBAL_DAILY_CAP,
// WEB_SEARCH_INSTALL_DAILY_CAP, WEB_SEARCH_IP_DAILY_CAP, LLM_DAILY_BUDGET_MICRO_USD.
// Tables (migration 0020_smart_search.sql): anon_usage, web_search_cache; counter: daily_counters (0011).

import { adminClient, config } from "../_shared/runtime.ts";
import type { Db } from "../_shared/runtime.ts";
import { meteredLlm } from "../_shared/originals_runtime.ts";
import { handleWebSearch } from "../_shared/web_search.ts";
import type { WebSearchCache, WebSearchPayload } from "../_shared/web_search.ts";
import { anonIpSalt, supabaseAnonLimiter } from "../_shared/anon_limits_runtime.ts";

function supabaseWebCache(db: Db): WebSearchCache {
  return {
    async get(key, now) {
      const { data, error } = await db.from("web_search_cache").select("payload")
        .eq("cache_key", key).gt("expires_at", now.toISOString()).maybeSingle();
      if (error) throw new Error(error.message);
      return data ? (data.payload as WebSearchPayload) : null;
    },
    async put(key, payload, now, ttlHours) {
      const { error } = await db.from("web_search_cache").upsert({
        cache_key: key,
        language: payload.language,
        payload,
        created_at: now.toISOString(),
        expires_at: new Date(now.getTime() + ttlHours * 3_600_000).toISOString(),
      }, { onConflict: "cache_key" });
      if (error) throw new Error(error.message);
    },
  };
}

Deno.serve(async (req) => {
  const db = adminClient();
  const now = () => new Date();
  // The LLM client is built only when the key exists, so a missing key answers 503 no_key
  // after the cache (a cached answer still serves) and before anything is counted.
  const metered = Deno.env.get("OPENROUTER_API_KEY")?.trim() ? meteredLlm(db, now) : null;
  return handleWebSearch(req, {
    cfg: config(),
    llm: metered?.llm ?? null,
    cache: supabaseWebCache(db),
    limiter: supabaseAnonLimiter(db),
    async consumeGlobal(kind, day, cap) {
      const { data, error } = await db.rpc("consume_daily_counter", { p_kind: kind, p_day: day, p_cap: cap });
      if (error) throw new Error(error.message);
      return data === true;
    },
    ipSalt: anonIpSalt(),
    now,
  });
});
