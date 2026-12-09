// Catalogue discovery is separate from legacy search and web-search.
import { windowStartIso } from "../_shared/anon_limits.ts";
import { configuredLanguages } from "../_shared/languages.ts";
import { adminClient, callerUserId, config, type Db, json, preflight } from "../_shared/runtime.ts";
import { parseCatalogueRequest, searchCatalogue } from "../_shared/typed_search.ts";
import { publicTypedCatalogue } from "../_shared/typed_search_store.ts";

const noStore = { "cache-control": "private, no-store" };

/** Per-user fixed windows (consume_proxy_allowance). Fails closed: an unmetered catalogue read is refused. */
async function withinLimits(db: Db, userId: string): Promise<"ok" | "limited" | "unavailable"> {
  const ts = config().typedSearch;
  const now = new Date();
  for (const w of ts.limits) {
    try {
      const { data, error } = await db.rpc("consume_proxy_allowance", {
        p_user_id: userId,
        p_service: ts.service,
        p_window_start: windowStartIso(now, w.windowSeconds),
        p_window_secs: w.windowSeconds,
        p_cap: w.max,
      });
      if (error) throw new Error(error.message);
      if (data !== true) return "limited";
    } catch (e) {
      console.error(`typed-search: limiter failed: ${e instanceof Error ? e.message : String(e)}`);
      return "unavailable";
    }
  }
  return "ok";
}

Deno.serve(async (request) => {
  const pre = preflight(request);
  if (pre) return pre;
  if (request.method !== "POST") return json({ error: "method not allowed" }, 405, noStore);
  const cfg = config();
  const languages = new Set(configuredLanguages(cfg));
  const parsed = parseCatalogueRequest(await request.json().catch(() => null), languages);
  if (!parsed) return json({ error: "invalid catalogue request" }, 400, noStore);

  // Personal catalogue access needs a verified, signed-in user (anonymous sessions are refused).
  const db = adminClient();
  const userId = await callerUserId(request, db);
  if (!userId) return json({ error: "sign in required" }, 401, noStore);
  const limit = await withinLimits(db, userId);
  if (limit === "limited") return json({ error: "rate limited" }, 429, noStore);
  if (limit === "unavailable") return json({ error: "temporarily unavailable" }, 503, noStore);

  // This public endpoint grants no class authority. Bind the server-verified session resolver
  // and class-only catalogue here together when their owners supply them.
  const result = await searchCatalogue(request, parsed, {
    timeoutMs: cfg.typedSearch.timeoutMs,
    authorize: (_request, language) => Promise.resolve({ language, scope: { kind: "personal" }, principalId: userId }),
    personal: (access, selector, signal) => publicTypedCatalogue(request, access.language, selector, cfg, signal),
  });
  return json(result, 200, noStore);
});
