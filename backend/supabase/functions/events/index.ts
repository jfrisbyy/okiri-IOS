// events — batched measurement ingestion (called by the app).
//
// POST /functions/v1/events
//   { "events": [ { "name": "feed_card_view", "installId": "<uuid>", "sessionId": "<8–64 chars>",
//                   "clientTs": "2026-12-07T10:00:00Z", "properties": { "kind": "clip", "position": 3 },
//                   "appVersion": "1.4.0", "platform": "ios" }, … ] }
// Answer: 200 { accepted, rejected: [{ index, reason }] } — good events are stored
// even when some are rejected; 400/413 when the body is not a batch at all.
//
// v2 events (FE-3) also carry `eventId` and `properties.targetLanguage` and are
// checked against the frozen v2 catalogue (events_validation.ts). Rows are
// inserted ON CONFLICT (event_id) DO NOTHING, so a batch the app retries after
// a lost answer is stored once. For a signed-in caller, the impressions and
// exits the database actually inserted update `user_seen` (record_user_seen);
// a failure there is logged and never fails the batch.
//
// Limits (CONFIG.events): body size, events per batch, property count, size and
// value types, client timestamp window, and names from the dashboard catalogue.
// The user id comes ONLY from a verified session token; without one the events
// are stored as anonymous (install id only) — the first session happens before
// sign-in.
//
// 0026 (docs/unavailable-videos.md): newly stored `playback_unavailable` events also
// become `unplayable_reports` rows (record_unplayable_reports), keyed by video, install,
// country and code; the event's own country, else the request's country header. The
// feed stops serving a video once enough distinct installs reported it
// (CONFIG.availability). A failure there is logged and never fails the batch.

import { eventsV2Options, validateBatch } from "../_shared/events_validation.ts";
import { adminClient, callerUserId, config, json, preflight } from "../_shared/runtime.ts";
import { seenUpdates } from "../_shared/user_seen.ts";
import { headerCountry, unplayableReports } from "../_shared/availability.ts";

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

  const result = validateBatch(body, new Date(), cfg.events, eventsV2Options(cfg));
  if (!result.ok) return json({ error: result.error }, result.status);

  const db = adminClient();
  const userId = await callerUserId(req, db);
  if (result.rows.length > 0) {
    const { data, error } = await db
      .from("events")
      .upsert(result.rows.map((r) => ({ ...r, user_id: userId })), { onConflict: "event_id", ignoreDuplicates: true })
      .select("event_id");
    if (error) {
      console.error(`events insert failed: ${error.message}`);
      return json({ error: "could not store events" }, 503);
    }
    // Only rows inserted now: a repeated event id comes back from nowhere, so it is never counted twice.
    const inserted = new Set((data ?? []).map((r: { event_id: string | null }) => r.event_id).filter((id) => id !== null));
    const reports = unplayableReports(result.rows.filter((r) => r.event_id !== null && inserted.has(r.event_id)),
      headerCountry(req.headers, cfg.availability), cfg.availability);
    if (reports.length > 0) {
      const recorded = await db.rpc("record_unplayable_reports", { p_rows: reports });
      if (recorded.error) console.error(`unplayable report failed: ${recorded.error.message}`);
    }
    if (userId) {
      const updates = seenUpdates(result.rows.filter((r) => r.event_id !== null && inserted.has(r.event_id)),
        cfg.stats.completionThreshold);
      if (updates.length > 0) {
        const seen = await db.rpc("record_user_seen", { p_user_id: userId, p_items: updates });
        if (seen.error) console.error(`user_seen update failed: ${seen.error.message}`);
      }
    }
  }
  return json({ accepted: result.rows.length, rejected: result.rejected });
});
