// rewrite — the per-learner version of a shared original, made at delivery.
//
// POST /functions/v1/rewrite
//   { "originalId": "<uuid>",
//     "tailoring": { "targetLanguage": "fr", "nativeLanguage": "hi", "level": "B1",
//                    "weakConceptIds": ["passe_compose"], "targetWords": ["marché"],
//                    "styleHints": ["idioms"] } }
//   headers: Authorization: Bearer <user session>   (signed in: 30 a day by default)
//            or x-install-id: <uuid>                (anonymous first session: 8 a day)
// Answer 200: { rewrite: Rewrite, cached: boolean }
//   rewrite = { originalId, targetLanguage, nativeLanguage, level, headline, paragraphs[],
//               images[] (lead + inline, each with credit and creditUrl),
//               credit { kind: okiri_summary | okiri_piece | okiri_story, outletName, url, sources[], shareAlikeNotice },
//               notes[] ({ code: "simplified_for_level" } at A1–B1; the app localises it),
//               targetWordsUsed[], generatedAt }
//   The app builds "Okiri summary · source: <outletName>" and the link from `credit`;
//   the generated text never contains them.
// Errors: 400 bad request · 404 unknown original · 410 expired · 429 { error: "user_cap"|"global_cap" } ·
//         503 budget · 502 { error: "too_close_to_source"|"unsupported"|"generation_failed" } (try again later).
//
// Never word for word: an overlap check against the source runs at every level,
// strictest at C1/C2. The result is not stored as shared content; only a
// short-lived user-free cache (original + tailoring hash) is kept.
//
// Secrets: OPENROUTER_API_KEY.

import { adminClient, callerUserId, json, preflight } from "../_shared/runtime.ts";
import { CONFIG } from "../_shared/config.ts";
import { rewriteOriginal } from "../_shared/rewrite_service.ts";
import { validateTailoring } from "../_shared/tailoring.ts";
import { SupabaseOriginals, SupabaseRewriteCache } from "../_shared/originals_store.ts";
import { meteredLlm } from "../_shared/originals_runtime.ts";

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

function secondsToUtcMidnight(now: Date): number {
  const next = Date.UTC(now.getUTCFullYear(), now.getUTCMonth(), now.getUTCDate() + 1);
  return Math.max(60, Math.ceil((next - now.getTime()) / 1000));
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
  const installId = req.headers.get("x-install-id")?.trim() ?? "";
  if (!userId && !UUID.test(installId)) return json({ error: "sign in, or send x-install-id" }, 401);
  const subject = userId ? `u:${userId}` : `i:${installId.toLowerCase()}`;

  const now = () => new Date();
  const { llm, caps } = meteredLlm(db, now);
  const outcome = await rewriteOriginal(
    { store: new SupabaseOriginals(db), cache: new SupabaseRewriteCache(db), caps, llm, now },
    { originalId: body.originalId.toLowerCase(), tailoring: tailoring.tailoring, subject, anonymous: !userId },
  );
  if (outcome.ok) return json({ rewrite: outcome.rewrite, cached: outcome.cached });
  switch (outcome.error) {
    case "not_found": return json({ error: "not_found" }, 404);
    case "expired": return json({ error: "expired" }, 410);
    case "user_cap":
    case "global_cap": return json({ error: outcome.error }, 429, { "retry-after": String(secondsToUtcMidnight(now())) });
    case "budget": return json({ error: "budget" }, 503, { "retry-after": "3600" });
    default: return json({ error: outcome.error }, 502, { "retry-after": "60" });
  }
});
