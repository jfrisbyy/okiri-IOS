// Catalogue discovery is separate from legacy search and web-search.
import { clientIp, consumeWindows, installIdFrom, installSubject, ipSubject, type LimitOutcome, windows } from "../_shared/anon_limits.ts";
import { anonIpSalt, supabaseAnonLimiter } from "../_shared/anon_limits_runtime.ts";
import { configuredLanguages } from "../_shared/languages.ts";
import { adminClient, callerUserId, config, json, preflight } from "../_shared/runtime.ts";
import { parseCatalogueRequest, searchCatalogue } from "../_shared/typed_search.ts";
import { publicTypedCatalogue } from "../_shared/typed_search_store.ts";

const noStore = { "cache-control": "private, no-store" };

function refusal(limit: Extract<LimitOutcome, { ok: false }>) {
  return json({ error: limit.reason }, limit.reason === "limited" ? 429 : 503, {
    ...noStore, "retry-after": String(limit.retryAfterSeconds),
  });
}

Deno.serve(async (request) => {
  const pre = preflight(request);
  if (pre) {
    pre.headers.append("access-control-allow-headers", "x-okiri-install");
    return pre;
  }
  if (request.method !== "POST") return json({ error: "method not allowed" }, 405, noStore);
  const cfg = config();
  const languages = new Set(configuredLanguages(cfg));
  const parsed = parseCatalogueRequest(await request.json().catch(() => null), languages);
  if (!parsed) return json({ error: "invalid catalogue request" }, 400, noStore);

  const { timeoutMs, service, member, install, ip } = cfg.typedSearch;
  // No classroom authority or reviewed tags are installed. Never redirect those inputs to
  // the public store or charge an allowance for them.
  if (parsed.scope.kind === "class" || ("query" in parsed && parsed.query.kind !== "text")) {
    return json(await searchCatalogue(request, parsed, { timeoutMs }), 200, noStore);
  }
  const db = adminClient();
  const now = new Date();
  const bearer = request.headers.get("authorization");
  let principalId: string | null = null;
  if (bearer && bearer !== `Bearer ${request.headers.get("apikey")}`) {
    principalId = await callerUserId(request, db);
    if (!principalId) return json({ error: "invalid session" }, 401, noStore);
    const result = await consumeWindows({
      async consume(userId, name, start, seconds, cap) {
        const { data, error } = await db.rpc("consume_proxy_allowance", {
          p_user_id: userId, p_service: name, p_window_start: start, p_window_secs: seconds, p_cap: cap,
        });
        if (error) throw new Error("member allowance unavailable");
        return data === true;
      },
    }, principalId, service, windows(member.perMinute, member.perDay), now);
    if (!result.ok) return refusal(result);
  } else {
    const id = installIdFrom(request);
    if (!id) return json({ error: "install required" }, 400, noStore);
    const address = clientIp(request);
    if (!address) return json({ error: "limiter unavailable" }, 503, noStore);
    const limiter = supabaseAnonLimiter(db);
    const byInstall = await consumeWindows(limiter, installSubject(id), service, windows(install.perMinute, install.perDay), now);
    if (!byInstall.ok) return refusal(byInstall);
    const byIp = await consumeWindows(limiter, await ipSubject(address, anonIpSalt()), service, windows(ip.perMinute, ip.perDay), now);
    if (!byIp.ok) return refusal(byIp);
  }

  // "personal" is the iOS workspace assertion. Both callers can read only public metadata.
  const result = await searchCatalogue(request, parsed, {
    timeoutMs,
    authorize: (_request, language) => Promise.resolve({ language, scope: { kind: "personal" }, principalId }),
    personal: (access, selector, signal) => publicTypedCatalogue(request, access.language, selector, cfg, signal, () => db),
  });
  return json(result, 200, noStore);
});
