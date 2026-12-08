// follows — Okiri's own follow list (FE-22, build plan §2.13), called by the app.
//
// POST /functions/v1/follows   (signed-in learners only; a guest's follows stay on the device
//                               and travel in each feed request until an account exists)
//   {"v": 1, "language": "fr", "action": "sync", "entries": [{kind, ref, label, createdAt, updatedAt, removed}, …]}
//     → 200 {"v": 1, "language": "fr", "entries": [...], "rejected": [{kind, ref, reason}], "max": 200}
//   {"v": 1, "language": "fr", "action": "check", "channelId": "UC…"}
//     → 200 {"v": 1, "language": "fr", "check": {channelId, status, channelLanguage, linked, topics}}
//
// sync: the device sends what changed since its last sync (or nothing, to pull); the
// newest change of each follow wins and an unfollow wins a tie (`apply_user_follows`,
// migration 0018), and the answer is the whole list for the language, tombstones of the
// last `CONFIG.follows.tombstoneDays` included, so the device merges the same way. A
// newly followed channel the pool does not know is proposed as 'pending' (discovered_via
// 'follow'); `ingest` then polls it, and its uploads are served to its followers only until
// the owner approves it. Follows are private: nothing here is ever shown to another learner
// or sent to YouTube.
//
// The user id comes ONLY from a verified session token.

import { capIncoming, channelCheck, fromDbRows, parseFollowsRequest, toDbRows } from "../_shared/follows.ts";
import type { FollowRow } from "../_shared/follows.ts";
import { adminClient, callerUserId, config, json, preflight } from "../_shared/runtime.ts";
import { TOPIC_TREE } from "../_shared/topics.ts";

Deno.serve(async (req) => {
  const pre = preflight(req);
  if (pre) return pre;
  if (req.method !== "POST") return json({ error: "method not allowed" }, 405);
  const cfg = config();
  const limits = cfg.follows;

  const declared = Number(req.headers.get("content-length") ?? 0);
  if (declared > limits.maxBodyBytes) return json({ error: "body too large" }, 413);
  const bytes = new Uint8Array(await req.arrayBuffer());
  if (bytes.length > limits.maxBodyBytes) return json({ error: "body too large" }, 413);
  let body: unknown;
  try {
    body = JSON.parse(new TextDecoder().decode(bytes));
  } catch {
    return json({ error: "body must be JSON" }, 400);
  }

  const parsed = parseFollowsRequest(body, cfg.languages, TOPIC_TREE, new Date(), limits);
  if (!parsed.ok) return json({ error: parsed.error }, 400);
  const request = parsed.value;

  const db = adminClient();
  const userId = await callerUserId(req, db);
  if (!userId) return json({ error: "sign in to sync follows" }, 401);

  if (request.action === "check") {
    const [channel, link] = await Promise.all([
      db.from("channels").select("language, status, topic_ids").eq("id", request.channelId).maybeSingle(),
      db.from("channel_language_links").select("linked_channel_id, linked_title")
        .eq("channel_id", request.channelId).eq("language", request.language).maybeSingle(),
    ]);
    if (channel.error) {
      console.error(`follows check failed: ${channel.error.message}`);
      return json({ error: "follows unavailable" }, 503);
    }
    if (link.error) console.error(`channel link read failed: ${link.error.message}`); // answered without a link
    const check = channelCheck(request.channelId, request.language, channel.data ?? null,
      link.error ? null : link.data ?? null, TOPIC_TREE, limits);
    return json({ v: 1, language: request.language, check }, 200, { "cache-control": "private, no-store" });
  }

  // sync: read, cap, write the accepted changes, answer the whole list.
  const current = await db.from("user_follows").select("kind, ref, label, created_at, updated_at, removed_at")
    .eq("user_id", userId).eq("language", request.language);
  if (current.error) {
    console.error(`follows read failed: ${current.error.message}`);
    return json({ error: "follows unavailable" }, 503);
  }
  const { accepted, rejected } = capIncoming(fromDbRows((current.data ?? []) as FollowRow[]), request.entries, limits.maxPerLanguage);
  const applied = await db.rpc("apply_user_follows", {
    p_user_id: userId, p_language: request.language, p_rows: toDbRows(accepted), p_tombstone_days: limits.tombstoneDays,
  });
  if (applied.error) {
    console.error(`apply_user_follows failed: ${applied.error.message}`);
    return json({ error: "follows unavailable" }, 503);
  }
  return json({
    v: 1, language: request.language, entries: fromDbRows((applied.data ?? []) as FollowRow[]),
    rejected: [...request.dropped, ...rejected], max: limits.maxPerLanguage,
  }, 200, { "cache-control": "private, no-store" });
});
