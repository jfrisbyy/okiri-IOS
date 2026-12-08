import test from "node:test";
import assert from "node:assert/strict";
import { officialPayload, recordOfficial, youtubeId, OFFICIAL_LOG } from "../official.mjs";
import { markPublished } from "../guard.mjs";
import { main } from "../run.mjs";
import { testCtx } from "./helpers.mjs";

// A published YouTube Short of a rhyme, as the publisher keeps it (compact post record).
function post(over = {}) {
  return {
    id: "fr-r01~youtube_shorts", item_id: "fr-r01-corbeau-renard", lang: "fr", platform: "youtube_shorts", format: "video",
    type: "rhyme", report_status: "pass", rights_tier: "licensed", duration_s: 72, status: "submitted", title: "Placeholder title",
    official: { in_app: true, title: "Placeholder reviewed title", level: "B1", topics: [{ id: "culture.literature", w: 1 }] },
    ...over,
  };
}

test("youtube ids from the post id or its URL", () => {
  assert.equal(youtubeId({ platform_post_id: "dQw4w9WgXcQ" }), "dQw4w9WgXcQ");
  assert.equal(youtubeId({ url: "https://youtube.com/shorts/abcdefghijk" }), "abcdefghijk");
  assert.equal(youtubeId({ url: "https://www.youtube.com/watch?v=abcdefghijk&t=1" }), "abcdefghijk");
  assert.equal(youtubeId({ url: "https://www.tiktok.com/@x/video/1" }), null);
});

test("the upsert_official_item payload follows the 0023 contract", () => {
  const { ctx } = testCtx();
  const p = officialPayload(ctx, post({ platform_post_id: "abcdefghijk", published_at: "2026-12-10T15:00:00Z" })).payload;
  assert.deepEqual(Object.keys(p).sort(), ["account", "channelId", "durationSeconds", "expiresAt", "format", "isShort", "language", "level",
    "marketingItemId", "marketingType", "publishedAt", "rightsTier", "status", "targetLanguageAudio", "thumbnailUrl", "title", "topics", "videoId"].concat(["inApp"]).sort());
  assert.equal(p.account, "stories");
  assert.equal(p.marketingType, "rhyme");
  assert.equal(p.videoId, "abcdefghijk");
  assert.equal(p.isShort, true);
  assert.equal(p.inApp, true);
  assert.equal(p.status, "live");
  assert.equal(p.level, "B1");
  assert.equal(p.title, "Placeholder reviewed title");
  assert.match(p.thumbnailUrl, /^https:\/\/i\.ytimg\.com\/vi\/abcdefghijk\//);
  assert.match(p.marketingItemId, /^[A-Za-z0-9:._-]{1,128}$/);
});

test("only in-app items on the in-app platform are written", () => {
  const { ctx } = testCtx();
  const yt = { platform_post_id: "abcdefghijk" };
  assert.match(officialPayload(ctx, post({ ...yt, platform: "tiktok" })).skip, /not an in-app platform/);
  assert.match(officialPayload(ctx, post({ ...yt, official: null })).skip, /no official block/);
  assert.match(officialPayload(ctx, post({ ...yt, official: { in_app: false, title: "x" } })).skip, /no official block/);
  assert.match(officialPayload(ctx, post({ ...yt, type: "viral" })).skip, /in_app_types/);
  assert.match(officialPayload(ctx, post({ ...yt, rights_tier: "copyrighted_music" })).skip, /not served/);
  assert.match(officialPayload(ctx, post()).skip, /no YouTube video id/);
  assert.match(officialPayload(ctx, post({ ...yt, official: { in_app: true, title: "x", level: "Z9" } })).skip, /level/);
});

test("dry-run: a published Short is logged as an official item; a takedown withdraws it", async () => {
  const { ctx } = testCtx();
  const p = post();
  await ctx.store.put("publisher/posts", p);
  await markPublished(ctx, p, { url: "https://youtube.com/shorts/abcdefghijk" });
  const log = await ctx.store.readLog(OFFICIAL_LOG);
  assert.equal(log.length, 1);
  assert.equal(log[0].payload.status, "live");
  assert.equal(log[0].mode, "dry-run");
  assert.equal(p.official_result.written, true);
  await main(["incident", "takedown", p.id, "test"], { ctx });
  const after = await ctx.store.readLog(OFFICIAL_LOG);
  assert.equal(after.length, 2);
  assert.equal(after[1].payload.status, "withdrawn");
});

test("live: posts {p: payload} to the RPC with the service key; missing env alerts instead", async () => {
  const calls = [];
  const env = { OKIRI_SUPABASE_URL: "https://project.example.invalid", OKIRI_SUPABASE_SERVICE_ROLE_KEY: "service-key" };
  const { ctx } = testCtx({ mode: "live", env: { ...env, UPLOAD_POST_API_KEY: "k" } });
  ctx.fetch = async (url, init) => { calls.push({ url: String(url), init }); return { ok: true, status: 204 }; };
  const r = await recordOfficial(ctx, post({ platform_post_id: "abcdefghijk" }));
  assert.equal(r.written, true);
  assert.equal(calls[0].url, "https://project.example.invalid/rest/v1/rpc/upsert_official_item");
  assert.equal(calls[0].init.headers.Authorization, "Bearer service-key");
  assert.equal(JSON.parse(calls[0].init.body).p.videoId, "abcdefghijk");
  const bare = testCtx({ mode: "live", env: { UPLOAD_POST_API_KEY: "k" } });
  const r2 = await recordOfficial(bare.ctx, post({ platform_post_id: "abcdefghijk" }));
  assert.equal(r2.written, false);
  assert.match(r2.error, /OKIRI_SUPABASE_URL/);
  assert.equal(bare.alerts.length, 1);
});
