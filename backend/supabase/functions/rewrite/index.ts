// rewrite — a learner's version of a shared original (FE-7: level versions for
// everyone, personal rewrites for paid learners only).
//
// POST /functions/v1/rewrite
//   { "originalId": "<uuid>",
//     "tailoring": { "targetLanguage": "fr", "nativeLanguage": "hi", "level": "B1",
//                    "weakConceptIds": ["passe_compose"], "targetWords": ["marché"],
//                    "styleHints": ["idioms"] },
//     "entitlement": "guest" | "free" | "paid" }          (optional; absent = guest)
//   headers: Authorization: Bearer <user session>       (optional: guests need none)
// Answer 200: { rewrite: Rewrite, cached: boolean, version: "level" | "personal" }
//   - Guests and free learners get the SHARED LEVEL VERSION: one per original per
//     (target language, level), written once and shared by everyone at that level.
//     Their tailoring beyond language and level is ignored. No per-install allowance.
//   - A paid learner (verified on the server: `entitlement_tier`, written by the
//     purchase flow, never by the app) gets a PERSONAL rewrite from the tailoring,
//     within the per-learner daily cap. A "paid" claim the server cannot confirm is
//     served the level version.
//   rewrite = { originalId, version, targetLanguage, nativeLanguage (null for a level version), level,
//               headline, paragraphs[], images[] (lead + inline, each with credit and creditUrl),
//               credit { kind: okiri_summary | okiri_piece | okiri_story, outletName, url, sources[], shareAlikeNotice },
//               notes[] ({ code: "simplified_for_level" } at A1–B1; the app localises it),
//               targetWordsUsed[], publishedAt (the source's own date, or null), generatedAt }
//   The app builds "Okiri summary · <outletName> · <publishedAt as a date>" and the link from
//   `credit`; the generated text never contains them, nor the outlet's name. No source date, no
//   date shown: `generatedAt` is never one.
// Errors: 400 bad request · 404 unknown original · 410 expired · 429 { error: "user_cap"|"global_cap" } ·
//         503 budget · 502 { error: "too_close_to_source"|"unsupported"|"generation_failed" } (try again later).
//
// Every version passes the overlap checks and the faithfulness judge; each verdict is
// recorded in `judge_verdicts` (training data; the switch to sampled audits).
//
// Secrets: OPENROUTER_API_KEY.

import { adminClient, callerUserId, json, preflight } from "../_shared/runtime.ts";
import { CONFIG } from "../_shared/config.ts";
import { levelVersion, rewriteOriginal } from "../_shared/rewrite_service.ts";
import type { RewriteOutcome } from "../_shared/rewrite_service.ts";
import { validateTailoring } from "../_shared/tailoring.ts";
import { SupabaseEntitlements, SupabaseJudgeLog, SupabaseLevelVersions, SupabaseOriginals, SupabaseRewriteCache } from "../_shared/originals_store.ts";
import { lexProfiler, meteredLlm } from "../_shared/originals_runtime.ts";
import { effectiveTier, personalRewriteAllowed } from "../_shared/entitlements.ts";
import { ENTITLEMENT_TIERS } from "../_shared/feed_v2_contract.ts";
import type { EntitlementTier } from "../_shared/feed_v2_contract.ts";

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

function secondsToUtcMidnight(now: Date): number {
  const next = Date.UTC(now.getUTCFullYear(), now.getUTCMonth(), now.getUTCDate() + 1);
  return Math.max(60, Math.ceil((next - now.getTime()) / 1000));
}

function answer(outcome: RewriteOutcome, now: () => Date): Response {
  if (outcome.ok) return json({ rewrite: outcome.rewrite, cached: outcome.cached, version: outcome.rewrite.version });
  switch (outcome.error) {
    case "not_found": return json({ error: "not_found" }, 404);
    case "expired": return json({ error: "expired" }, 410);
    case "user_cap":
    case "global_cap": return json({ error: outcome.error }, 429, { "retry-after": String(secondsToUtcMidnight(now())) });
    case "budget": return json({ error: "budget" }, 503, { "retry-after": "3600" });
    default: return json({ error: outcome.error }, 502, { "retry-after": "60" });
  }
}

Deno.serve(async (req) => {
  const pre = preflight(req);
  if (pre) return pre;
  if (req.method !== "POST") return json({ error: "method not allowed" }, 405);

  const declared = Number(req.headers.get("content-length") ?? 0);
  if (declared > CONFIG.rewrite.maxBodyBytes) return json({ error: "body too large" }, 413);
  const bytes = new Uint8Array(await req.arrayBuffer());
  if (bytes.length > CONFIG.rewrite.maxBodyBytes) return json({ error: "body too large" }, 413);
  let body: Record<string, unknown>;
  try {
    body = JSON.parse(new TextDecoder().decode(bytes));
  } catch {
    return json({ error: "body must be JSON" }, 400);
  }
  if (typeof body.originalId !== "string" || !UUID.test(body.originalId)) return json({ error: "originalId must be a uuid" }, 400);
  const tailoring = validateTailoring(body.tailoring);
  if (!tailoring.ok) return json({ error: tailoring.error }, 400);

  const db = adminClient();
  const userId = await callerUserId(req, db);
  const now = () => new Date();
  const { llm, caps } = meteredLlm(db, now);
  const store = new SupabaseOriginals(db);
  const deps = { store, cache: new SupabaseRewriteCache(db), caps, llm, now, judgeLog: new SupabaseJudgeLog(db) };
  const originalId = body.originalId.toLowerCase();
  const t = tailoring.tailoring;

  const claimed = (ENTITLEMENT_TIERS as readonly unknown[]).includes(body.entitlement) ? body.entitlement as EntitlementTier : null;
  const tier = effectiveTier(claimed, await new SupabaseEntitlements(db).tierOf(userId));
  if (userId !== null && personalRewriteAllowed(tier)) {
    return answer(await rewriteOriginal(deps, { originalId, tailoring: t, subject: `u:${userId}` }), now);
  }
  // Guests and free learners (and an unconfirmed "paid" claim): the shared level version.
  const levels = { ...deps, levels: new SupabaseLevelVersions(db), lexProfile: lexProfiler(db) };
  return answer(await levelVersion(levels, { originalId, language: t.targetLanguage, level: t.level }), now);
});
