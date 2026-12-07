// events — batched measurement ingestion (called by the app).
//
// POST /functions/v1/events
//   { "events": [ { "name": "feed_card_view", "installId": "<uuid>", "sessionId": "<8–64 chars>",
//                   "clientTs": "2026-12-07T10:00:00Z", "properties": { "kind": "clip", "position": 3 },
//                   "appVersion": "1.4.0", "platform": "ios" }, … ] }
// Answer: 200 { accepted, rejected: [{ index, reason }] } — good events are stored
// even when some are rejected; 400/413 when the body is not a batch at all.
//
// Limits (CONFIG.events): body size, events per batch, property count, size and
// value types, client timestamp window, and names from the dashboard catalogue.
// The user id comes ONLY from a verified session token; without one the events
// are stored as anonymous (install id only) — the first session happens before
// sign-in.

import { validateBatch } from "../_shared/events_validation.ts";
import { adminClient, callerUserId, config, json, preflight } from "../_shared/runtime.ts";

Deno.serve(async (req) => {
  const pre = preflight(req);
  if (pre) return pre;
  if (req.method !== "POST") return json({ error: "method not allowed" }, 405);
  const cfg = config();

  const declared = Number(req.headers.get("content-length") ?? 0);
  if (declared > cfg.events.maxBodyBytes) return json({ error: "body too large" }, 413);
  const bytes = new Uint8Array(await req.arrayBuffer());
  if (bytes.length > cfg.events.maxBodyBytes) return json({ error: "body too large" }, 413);
  let body: unknown;
  try {
    body = JSON.parse(new TextDecoder().decode(bytes));
  } catch {
    return json({ error: "body must be JSON" }, 400);
  }

  const result = validateBatch(body, new Date(), cfg.events);
  if (!result.ok) return json({ error: result.error }, result.status);

  const db = adminClient();
  const userId = await callerUserId(req, db);
  if (result.rows.length > 0) {
    const { error } = await db.from("events").insert(result.rows.map((r) => ({ ...r, user_id: userId })));
    if (error) {
      console.error(`events insert failed: ${error.message}`);
      return json({ error: "could not store events" }, 503);
    }
  }
  return json({ accepted: result.rows.length, rejected: result.rejected });
});
