// lessons — the shared lesson library (wave 2): one need in, one checked library item out.
//
// POST /functions/v1/lessons   (contract: _shared/lesson_contract.ts, v1)
//   { "v": 1, "op": "get", "requestId", "entitlement"?, "need": {...}, "learner": {...} }
//     → 200 { v, requestId, item, reused, fit }
//   { "v": 1, "op": "outcome", "itemId", "outcome": {...} }
//     → 200 { v, itemId, status }
//   { "v": 1, "op": "track", "language", "band", "after"?, "limit"? }          (FE-13)
//     → 200 { v, language, band, packs: [{ packId, kind, band, ordinal, lemmaIds }], next }
//   headers: Authorization: Bearer <user session>   (optional: guests need none)
//
// FE-13, the core-words track: "track" lists one frequency band's word packs in the server
// lexicon's teaching order (ranks and words never leave the server: a pack is its lemma ids). A
// "get" whose need names a `packId` answers that pack's shared word pack (reused, or generated once
// for everyone) plus `pack: { packId, lemmas: [{ lemmaId, band, target }] }`, so the device books
// each drill answer on the right word. No lexicon loaded: an empty track, and 404 pack_not_found.
//
// A saved item is reused when its fit score clears the type's threshold
// (CONFIG.lessonLibrary.fit.thresholds); otherwise one is generated, rule-checked, judged and
// saved for the next learner with the same need. Guests and free learners get shared items only
// (the best library fit, or a generic variant made for everyone); a paid learner (verified on the
// server, never from the claim) may get personal items within a daily cap.
// Errors: 400 bad request · 404 { error: "no_shared_item" | "not_found" } · 422 source_unavailable ·
//         429 { error: "user_cap" | "global_cap" } · 503 budget · 502 generation_failed.
//
// Secrets: OPENROUTER_API_KEY; SUPADATA_API_KEY (optional, clip comprehension checks).

import { adminClient, callerUserId, json, preflight } from "../_shared/runtime.ts";
import { CONFIG } from "../_shared/config.ts";
import { isNativeLanguage, isTargetLanguage } from "../_shared/languages.ts";
import { parseRequest } from "../_shared/lesson_contract.ts";
import { getItem, recordItemOutcome } from "../_shared/lesson_library.ts";
import type { GetOutcome } from "../_shared/lesson_library.ts";
import { libraryDeps } from "../_shared/lesson_runtime.ts";
import { SupabaseEntitlements } from "../_shared/originals_store.ts";
import { effectiveTier } from "../_shared/entitlements.ts";
import { trackPage } from "../_shared/core_packs.ts";

function answer(outcome: GetOutcome, requestId: string): Response {
  const v = CONFIG.lessonLibrary.contractVersion;
  if (outcome.ok) {
    const body: Record<string, unknown> = { v, requestId, item: outcome.item, reused: outcome.reused, fit: outcome.fit };
    if (outcome.pack) body.pack = outcome.pack;
    return json(body);
  }
  switch (outcome.error) {
    case "no_shared_item":
    case "pack_not_found": return json({ error: outcome.error }, 404);
    case "source_unavailable": return json({ error: outcome.error }, 422);
    case "user_cap":
    case "global_cap": return json({ error: outcome.error }, 429, { "retry-after": "3600" });
    case "budget": return json({ error: outcome.error }, 503, { "retry-after": "3600" });
    default: return json({ error: outcome.error }, 502, { "retry-after": "60" });
  }
}

Deno.serve(async (req) => {
  const pre = preflight(req);
  if (pre) return pre;
  if (req.method !== "POST") return json({ error: "method not allowed" }, 405);
  const max = CONFIG.lessonLibrary.maxBodyBytes;
  if (Number(req.headers.get("content-length") ?? 0) > max) return json({ error: "body too large" }, 413);
  const bytes = new Uint8Array(await req.arrayBuffer());
  if (bytes.length > max) return json({ error: "body too large" }, 413);
  let body: unknown;
  try {
    body = JSON.parse(new TextDecoder().decode(bytes));
  } catch {
    return json({ error: "body must be JSON" }, 400);
  }
  const parsed = parseRequest(body, isTargetLanguage, isNativeLanguage);
  if (!parsed.ok) return json({ error: parsed.error }, 400);

  const db = adminClient();
  const now = () => new Date();
  const deps = libraryDeps(db, now);
  const r = parsed.value;
  if (r.op === "track") {
    const page = deps.corePacks ? await trackPage(deps.corePacks, r.language, r.band, r.after, r.limit) : { packs: [], next: null };
    return json({ v: CONFIG.lessonLibrary.contractVersion, language: r.language, band: r.band, packs: page.packs, next: page.next });
  }
  if (r.op === "outcome") {
    const status = await recordItemOutcome(deps, r.itemId, r.outcome);
    return status === null ? json({ error: "not_found" }, 404) : json({ v: CONFIG.lessonLibrary.contractVersion, itemId: r.itemId, status });
  }
  const userId = await callerUserId(req, db);
  const tier = effectiveTier(r.entitlement, await new SupabaseEntitlements(db).tierOf(userId));
  return answer(await getItem(deps, r, { tier, userId }), r.requestId);
});
