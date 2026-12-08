import test from "node:test";
import assert from "node:assert/strict";
import { loadConfig } from "../config.mjs";
import { buildUpload, validatePost, wallTime, MockUploadPost, DryRunTransport, LiveTransport, UploadPostClient, captionText } from "../uploadpost.mjs";
import { buildPost } from "../publisher.mjs";
import { testCtx, req } from "./helpers.mjs";

const pcfg = loadConfig().publish;
const fields = (r) => Object.fromEntries(r.fields.filter(([k]) => !k.endsWith("[]")));
const all = (r, k) => r.fields.filter(([x]) => x === k).map(([, v]) => v);

function post(over = {}) {
  const { ctx } = testCtx();
  const p = buildPost(ctx, req(over));
  p.scheduled_at = "2026-12-09T17:00:00.000Z";
  return p;
}

test("TikTok video: AI label, brand-organic disclosure, public direct post, idempotency key", () => {
  const p = post();
  const r = buildUpload(p, pcfg);
  const f = fields(r);
  assert.equal(r.path, "/api/upload");
  assert.equal(r.headers["Idempotency-Key"], p.idem_key);
  assert.deepEqual(all(r, "platform[]"), ["tiktok"]);
  assert.equal(f.user, "okiri-fr");
  assert.equal(f.is_aigc, "true");
  assert.equal(f.brand_organic_toggle, "true");
  assert.equal(f.brand_content_toggle, "false");
  assert.equal(f.disclose_commercial, "true");
  assert.equal(f.privacy_level, "PUBLIC_TO_EVERYONE");
  assert.equal(f.post_mode, "DIRECT_POST");
  assert.equal(f.external_id, p.id);
  // scheduled in the account's own time zone (New York: 12:00 local)
  assert.equal(f.scheduled_date, "2026-12-09T12:00:00");
  assert.equal(f.timezone, "America/New_York");
  assert.equal(f.async_upload, undefined);
});

test("TikTok photo carousel goes to upload_photos with photos[] and no auto music", () => {
  const r = buildUpload(post({ format: "carousel" }), pcfg);
  const f = fields(r);
  assert.equal(r.path, "/api/upload_photos");
  assert.equal(all(r, "photos[]").length, 2);
  assert.equal(f.auto_add_music, "false");
  assert.equal(f.tiktok_title, "Placeholder title");
  assert.ok(f.tiktok_description.includes("#okiri"));
});

test("Instagram Reel, trial Reel and carousel", () => {
  const reel = fields(buildUpload(post({ platform: "instagram" }), pcfg));
  assert.equal(reel.media_type, "REELS");
  assert.equal(reel.share_mode, "CUSTOM");
  assert.equal(reel.share_to_feed, "true");
  assert.equal(reel.is_ai_generated, "true");
  const trial = fields(buildUpload(post({ platform: "instagram_trial" }), pcfg));
  assert.equal(trial.share_mode, "TRIAL_REELS_DONT_SHARE_TO_FOLLOWERS");
  assert.equal(trial.share_to_feed, undefined, "share_to_feed is not allowed on trial Reels");
  const trialReq = buildUpload(post({ platform: "instagram_trial" }), pcfg);
  assert.deepEqual(all(trialReq, "platform[]"), ["instagram"]);
  const car = buildUpload(post({ platform: "instagram", format: "carousel" }), pcfg);
  assert.equal(car.path, "/api/upload_photos");
  assert.equal(fields(car).media_type, "IMAGE");
});

test("YouTube Short and Pinterest pin", () => {
  const yt = fields(buildUpload(post({ platform: "youtube_shorts", parent_published_at: "2026-12-08T12:00:00Z" }), pcfg));
  assert.equal(yt.youtube_title, "Placeholder title");
  assert.equal(yt.containsSyntheticMedia, "true");
  assert.equal(yt.privacyStatus, "public");
  assert.equal(yt.selfDeclaredMadeForKids, "false");
  const { ctx } = testCtx();
  const pin = buildPost(ctx, req({ platform: "pinterest", lang: "es" }));
  const pf = fields(buildUpload(pin, pcfg));
  assert.equal(pf.pinterest_board_id, "test-board-es");
  assert.equal(pf.pinterest_link, "https://okiri.app/go/test");
  assert.equal(pf.user, "okiri-es");
});

test("validation: lengths are errors, never truncated; Pinterest needs a board and an allowed link", () => {
  assert.deepEqual(validatePost(post(), pcfg), []);
  const long = post({ caption: { title: "t", text: "x".repeat(2300) } });
  assert.match(validatePost(long, pcfg).join(), /caption 23\d\d > 2200/);
  const pinFr = post({ platform: "pinterest" });
  assert.match(validatePost(pinFr, pcfg).join(), /no Pinterest board/);
  const pinBad = post({ platform: "pinterest", lang: "es", caption: { title: "t", text: "x", link: "https://evil.example.com/x" } });
  assert.match(validatePost(pinBad, pcfg).join(), /not allowed/);
  const short = post({ platform: "youtube_shorts", duration_s: 75 });
  assert.match(validatePost(short, pcfg).join(), /75s > 60s/);
  // rhymes (45-90 s; their Short is also the in-app item) get their own 90 s cap; other types keep 60 s
  assert.equal(validatePost(post({ platform: "youtube_shorts", type: "rhyme", duration_s: 82 }), pcfg).join(), "");
  assert.match(validatePost(post({ platform: "youtube_shorts", type: "rhyme", duration_s: 95 }), pcfg).join(), /95s > 90s/);
  assert.match(validatePost(post({ platform: "youtube_shorts", type: "story", duration_s: 75 }), pcfg).join(), /75s > 60s/);
  const trialCar = post({ platform: "instagram_trial", format: "carousel" });
  assert.match(validatePost(trialCar, pcfg).join(), /videos only/);
});

test("captionText keeps credits and hashtags", () => {
  assert.equal(captionText({ text: "a", hashtags: ["x", "#y"] }, ["Image: Outlet"]), "a\n\nImage: Outlet\n\n#x #y");
});

test("wallTime converts to local wall time across DST", () => {
  assert.equal(wallTime(Date.parse("2026-07-01T16:00:00Z"), "America/New_York"), "2026-07-01T12:00:00");
  assert.equal(wallTime(Date.parse("2026-12-01T17:00:00Z"), "America/New_York"), "2026-12-01T12:00:00");
});

test("mock API: same idempotency key returns the same job; cancel; connect link", async () => {
  const t = new DryRunTransport(new MockUploadPost({ now: () => 0 }));
  const c = new UploadPostClient(pcfg, t);
  const p = post();
  const a = await c.upload(p);
  const b = await c.upload(p);
  assert.equal(a.status, 202);
  assert.equal(a.json.job_id, b.json.job_id);
  assert.equal((await c.listScheduled("okiri-fr")).json.total, 1);
  assert.equal((await c.cancelScheduled(a.json.job_id)).status, 200);
  assert.equal((await c.listScheduled("okiri-fr")).json.total, 0);
  assert.equal((await c.connectLink("okiri-fr")).status, 404);
  await c.createProfile("okiri-fr", "Okiri French");
  assert.match((await c.connectLink("okiri-fr")).json.access_url, /^https:/);
  assert.equal(t.sent.length, 8);
});

test("live transport refuses to start without the API key env var; never called in tests", () => {
  assert.throws(() => new LiveTransport(pcfg, {}), /UPLOAD_POST_API_KEY/);
});
