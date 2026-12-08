import test from "node:test";
import assert from "node:assert/strict";
import { validateAgainst } from "../../ideas/schema.mjs";
import { sign, verifySignature, handleWebhook, classifyError, isWrongComment, killAll, ingestComments, scanComments } from "../guard.mjs";
import { enqueue, publishDay, syncStatus } from "../publisher.mjs";
import { killState } from "../accounts.mjs";
import { makeServer } from "../server.mjs";
import { testCtx, req, DAY, T0 } from "./helpers.mjs";

const SECRET = "test-secret";
const env = { UPLOAD_POST_WEBHOOK_SECRET: SECRET };

function signed(ctx, body, extra = {}) {
  const raw = JSON.stringify(body);
  const ts = String(Math.floor(ctx.now / 1000));
  return { headers: { "X-Upload-Post-Signature": sign(SECRET, ts, raw), "X-Upload-Post-Timestamp": ts, ...extra }, rawBody: raw };
}

async function scheduledPost(over = {}) {
  const t = testCtx({ env });
  await enqueue(t.ctx, [req({ id: "w1", ...over })]);
  const r = await publishDay(t.ctx, DAY);
  return { ...t, post: r.scheduled[0] };
}

test("signature: valid, bad, stale, rotation", () => {
  const raw = Buffer.from('{"a":1}');
  const now = 1_800_000_000_000;
  const ts = String(now / 1000);
  const h = { "x-upload-post-signature": sign("new", ts, raw), "x-upload-post-timestamp": ts };
  assert.deepEqual(verifySignature(["old", "new"], h, raw, now, 300), { ok: true });
  assert.equal(verifySignature(["other"], h, raw, now, 300).reason, "bad signature");
  assert.equal(verifySignature(["new"], h, raw, now + 301_000, 300).reason, "stale timestamp");
  assert.equal(verifySignature(["new"], {}, raw, now, 300).reason, "missing signature or timestamp");
  assert.equal(verifySignature(["new"], h, Buffer.from('{"a":2}'), now, 300).reason, "bad signature");
});

test("webhook rejects unsigned deliveries; live mode needs a secret", async () => {
  const { ctx } = testCtx({ env });
  assert.equal((await handleWebhook(ctx, { headers: {}, rawBody: "{}" })).status, 401);
  const live = testCtx({ mode: "live" });
  assert.equal((await handleWebhook(live.ctx, { headers: {}, rawBody: "{}" })).status, 503);
});

test("upload_completed success marks the post published, once (duplicate deliveries ignored)", async () => {
  const { ctx, post } = await scheduledPost();
  const body = { event: "upload_completed", job_id: post.job_id, external_id: post.post, platform: "tiktok", result: { success: true, url: "https://www.tiktok.com/@x/video/1", post_id: "tt1" } };
  const r = await handleWebhook(ctx, signed(ctx, body, { "X-Upload-Post-Delivery": "d1" }));
  assert.equal(r.status, 200);
  assert.equal(r.body.status, "published");
  const dup = await handleWebhook(ctx, signed(ctx, body, { "X-Upload-Post-Delivery": "d1" }));
  assert.equal(dup.body.duplicate, true);
  const log = await ctx.store.readLog("publisher/published");
  assert.equal(log.length, 1);
  assert.deepEqual(validateAgainst("published-item.schema.json", log[0]), []);
  assert.equal((await ctx.store.get("publisher/posts", post.post)).platform_post_id, "tt1");
});

test("upload_completed failure: takedown pauses the account and alerts; other errors only alert", async () => {
  const { ctx, post, alerts } = await scheduledPost();
  await handleWebhook(ctx, signed(ctx, { event: "upload_completed", external_id: post.post, result: { success: false, error: "Video removed for violating community guidelines" } }));
  assert.equal((await ctx.store.getDoc("publisher/accounts")).accounts["fr/tiktok"].status, "paused");
  assert.equal(alerts.at(-1).kind, "takedown");
  assert.equal(alerts.at(-1).severity, "critical");
  const b = await scheduledPost({ platform: "instagram" });
  await handleWebhook(b.ctx, signed(b.ctx, { event: "upload_completed", external_id: b.post.post, result: { success: false, error: "media processing timeout" } }));
  assert.equal(b.alerts.at(-1).kind, "upload_failed");
  assert.equal((await b.ctx.store.getDoc("publisher/accounts"))?.accounts?.["fr/instagram"]?.status ?? "active", "active");
});

test("expired login: reauth pauses every account on that login; reconnect resumes it", async () => {
  const { ctx, alerts } = testCtx({ env });
  await handleWebhook(ctx, signed(ctx, { event: "social_account_reauth_required", platform: "instagram", profile_username: "okiri-es", reason: "token_expired" }));
  const acc = (await ctx.store.getDoc("publisher/accounts")).accounts;
  assert.equal(acc["es/instagram"].status, "paused");
  assert.equal(acc["es/instagram_trial"].status, "paused");
  assert.equal(acc["es/instagram"].reason, "reauth");
  assert.equal(alerts[0].kind, "reauth");
  await handleWebhook(ctx, signed(ctx, { event: "social_account_connected", platform: "instagram", profile_username: "okiri-es" }));
  const acc2 = (await ctx.store.getDoc("publisher/accounts")).accounts;
  assert.equal(acc2["es/instagram"].status, "active");
  assert.equal(acc2["es/instagram_trial"].status, "active");
});

test("reconnecting does not lift a takedown pause", async () => {
  const { ctx } = await scheduledPost();
  await handleWebhook(ctx, signed(ctx, { event: "post_removed", external_id: "item1~tiktok", profile_username: "okiri-fr", platform: "tiktok", reason: "policy" }));
  await handleWebhook(ctx, signed(ctx, { event: "copyright_claim", profile_username: "okiri-fr", platform: "tiktok", reason: "claim" }));
  await handleWebhook(ctx, signed(ctx, { event: "social_account_connected", platform: "tiktok", profile_username: "okiri-fr" }));
  assert.equal((await ctx.store.getDoc("publisher/accounts")).accounts["fr/tiktok"].status, "paused");
});

test("error classes", () => {
  const { ctx } = testCtx();
  assert.equal(classifyError(ctx.pcfg, "DMCA notice: copyright"), "copyright");
  assert.equal(classifyError(ctx.pcfg, "Post removed by platform"), "takedown");
  assert.equal(classifyError(ctx.pcfg, "access token expired"), "auth");
  assert.equal(classifyError(ctx.pcfg, "timeout"), null);
});

test("comment spike: warn at 3 wrong comments, pause at 6; questions go to the ideas package", async () => {
  const { ctx, post, mock, clock, alerts } = await scheduledPost({ platform: "instagram" });
  clock.t = T0 + 12 * 3_600_000;
  mock.runDue();
  await syncStatus(ctx);
  const p = await ctx.store.get("publisher/posts", post.post);
  const c = (id, text) => ({ id, platform: "instagram", platform_post_id: p.platform_post_id, text, at: new Date(clock.t).toISOString() });
  const ok = Array.from({ length: 6 }, (_, i) => c(`ok${i}`, "love this"));
  let r = await ingestComments(ctx, [...ok, c("w1", "This is wrong"), c("w2", "nobody says that"), c("w3", "incorrect"), c("q1", "how do you say hello?")]);
  assert.equal(r.spikes[0].level, "warn");
  assert.equal(alerts.at(-1).kind, "comment_warning");
  assert.equal((await ctx.store.getDoc("publisher/accounts"))?.accounts?.["fr/instagram"]?.status ?? "active", "active");
  r = await ingestComments(ctx, [c("w4", "wrong translation"), c("w5", "that's not how you say it"), c("w6", "as a native, no"), c("w1", "This is wrong")]);
  assert.equal(r.comments, 3, "duplicate comment ignored");
  assert.equal(r.spikes[0].level, "pause");
  assert.equal((await ctx.store.getDoc("publisher/accounts")).accounts["fr/instagram"].status, "paused");
  for (const a of await ctx.store.readLog("guard/alerts")) assert.deepEqual(validateAgainst("guard-alert.schema.json", a), []);
  const qs = await ctx.store.all("comments/fr");
  assert.equal(qs.length, 1);
  assert.deepEqual(validateAgainst("comment-question.schema.json", qs[0]), []);
});

test("wrong-comment terms per language come only from the language file", () => {
  const { ctx } = testCtx();
  assert.equal(isWrongComment(ctx.pcfg, { guard: { wrong_terms: ["zzfixture"] } }, { text: "zzfixture!" }), true);
  assert.equal(isWrongComment(ctx.pcfg, ctx.langs.fr, { text: "zzfixture!" }), false);
  assert.equal(isWrongComment(ctx.pcfg, ctx.langs.fr, { text: "x", text_en: "This is wrong" }), true);
});

test("comment polling uses the comments API for recent published posts", async () => {
  const { ctx, post, mock, clock } = await scheduledPost({ platform: "instagram" });
  clock.t = T0 + 12 * 3_600_000;
  mock.runDue();
  await syncStatus(ctx);
  const p = await ctx.store.get("publisher/posts", post.post);
  mock.setComments(p.platform_post_id, [{ id: "c1", text: "what does it mean?", timestamp: new Date(clock.t).toISOString(), user: { id: "u", username: "u" } }]);
  const r = await scanComments(ctx);
  assert.equal(r.comments, 1);
});

test("kill switch: on blocks everything and cancels scheduled jobs", async () => {
  const { ctx, mock } = await scheduledPost();
  const r = await killAll(ctx, "test", { cancelScheduled: true });
  assert.equal(r.cancelled, 1);
  assert.equal((await killState(ctx)).on, true);
  assert.equal((await ctx.client.listScheduled("okiri-fr")).json.total, 0);
  assert.equal([...mock.uploads.values()][0].status, "cancelled");
});

test("HTTP server: signed POST handled, health, 404, size limit", async () => {
  const { ctx } = testCtx({ env, t: Date.now() });
  const server = makeServer(ctx);
  await new Promise((r) => server.listen(0, "127.0.0.1", r));
  const base = `http://127.0.0.1:${server.address().port}`;
  try {
    const s = signed(ctx, { event: "social_account_reauth_required", platform: "tiktok", profile_username: "okiri-fr" });
    const res = await fetch(`${base}/webhooks/upload-post`, { method: "POST", headers: s.headers, body: s.rawBody });
    assert.equal(res.status, 200);
    assert.equal((await res.json()).incident, "reauth");
    assert.equal((await fetch(`${base}/health`)).status, 200);
    assert.equal((await fetch(`${base}/nope`)).status, 404);
    const big = await fetch(`${base}/webhooks/upload-post`, { method: "POST", body: "x".repeat(300_000) });
    assert.equal(big.status, 413);
  } finally {
    server.close();
  }
});
