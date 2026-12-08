import test from "node:test";
import assert from "node:assert/strict";
import { validateAgainst } from "../../ideas/schema.mjs";
import { localMinutes, hhmm, dayInZone } from "../config.mjs";
import { capFor } from "../caps.mjs";
import { enqueue, publishDay, syncStatus, ensureProfiles, prune } from "../publisher.mjs";
import { setKill, pauseAccount } from "../accounts.mjs";
import { testCtx, req, DAY, T0 } from "./helpers.mjs";

const many = (n, over) => Array.from({ length: n }, () => req(over));

test("caps: TikTok new-account ramp 3 -> 6 over 14 days (es started 2026-12-05); fr full", async () => {
  const { ctx } = testCtx();
  assert.equal(await capFor(ctx, ctx.langs.fr, "tiktok", "video", DAY), 6);
  assert.equal(await capFor(ctx, ctx.langs.es, "tiktok", "video", "2026-12-05"), 3);
  assert.equal(await capFor(ctx, ctx.langs.es, "tiktok", "video", DAY), 4);
  assert.equal(await capFor(ctx, ctx.langs.es, "tiktok", "video", "2026-12-19"), 6);
  assert.equal(await capFor(ctx, ctx.langs.es, "tiktok", "carousel", DAY), 2);
  assert.equal(await capFor(ctx, ctx.langs.fr, "instagram", "reel", DAY), 3);
  assert.equal(await capFor(ctx, ctx.langs.fr, "instagram", "carousel", DAY), 1);
  assert.equal(await capFor(ctx, ctx.langs.fr, "youtube_shorts", "short", DAY), 2);
  assert.equal(await capFor(ctx, ctx.langs.fr, "pinterest", "pin", DAY), 10);
});

test("caps: trial Reels start at 10 and follow analytics/trial_capacity up to 35", async () => {
  const { ctx } = testCtx();
  assert.equal(await capFor(ctx, ctx.langs.fr, "instagram_trial", "trial_reel", DAY), 10);
  await ctx.store.setDoc("analytics/trial_capacity", { languages: { fr: { cap: 20 }, es: { cap: 50 } } });
  assert.equal(await capFor(ctx, ctx.langs.fr, "instagram_trial", "trial_reel", DAY), 20);
  assert.equal(await capFor(ctx, ctx.langs.es, "instagram_trial", "trial_reel", DAY), 35);
});

test("schedule: caps per kind, best times, window, lead time, deterministic", async () => {
  const { ctx } = testCtx();
  await enqueue(ctx, [...many(9, {}), ...many(3, { format: "carousel" }), ...many(5, { platform: "instagram" }), ...many(2, { platform: "instagram", format: "carousel" }), ...many(12, { platform: "instagram_trial" })]);
  const r = await publishDay(ctx, DAY);
  const by = (pred) => r.scheduled.filter(pred).length;
  assert.equal(by((s) => s.account === "fr/tiktok" && s.kind === "video"), 6);
  assert.equal(by((s) => s.account === "fr/tiktok" && s.kind === "carousel"), 2);
  assert.equal(by((s) => s.account === "fr/instagram" && s.kind === "reel"), 3);
  assert.equal(by((s) => s.account === "fr/instagram" && s.kind === "carousel"), 1);
  assert.equal(by((s) => s.account === "fr/instagram_trial"), 10);
  assert.equal(r.deferred.length, 3 + 1 + 2 + 1 + 2);
  assert.ok(r.deferred.every((d) => d.reason.startsWith("cap:")));
  const tz = "America/New_York";
  for (const s of r.scheduled) {
    const t = Date.parse(s.at);
    assert.equal(dayInZone(t, tz), DAY);
    const m = localMinutes(t, tz);
    assert.ok(m >= hhmm("08:00") && m <= hhmm("22:30"), `${s.at} in window`);
    assert.ok(t >= T0 + 20 * 60_000);
  }
  // main-feed posts of one account keep 45 minutes apart
  for (const acc of ["fr/tiktok", "fr/instagram"]) {
    const ts = r.scheduled.filter((s) => s.account === acc).map((s) => Date.parse(s.at)).sort((a, b) => a - b);
    for (let i = 1; i < ts.length; i++) assert.ok(ts[i] - ts[i - 1] >= 45 * 60_000, `${acc} gap`);
  }
  const trials = r.scheduled.filter((s) => s.account === "fr/instagram_trial").map((s) => Date.parse(s.at)).sort((a, b) => a - b);
  for (let i = 1; i < trials.length; i++) assert.ok(trials[i] - trials[i - 1] >= 20 * 60_000, "trial gap");
  // the first TikTok slot is near a configured best time (12:00 +-7 min jitter)
  const firstTik = Math.min(...r.scheduled.filter((s) => s.account === "fr/tiktok").map((s) => localMinutes(Date.parse(s.at), tz)));
  assert.ok(Math.abs(firstTik - hhmm("09:30")) <= 7 || Math.abs(firstTik - hhmm("11:00")) <= 7 || Math.abs(firstTik - hhmm("12:00")) <= 7, `first TikTok at ${firstTik}`);
});

test("schedule: staggered across accounts (fr and es TikTok never within 4 minutes)", async () => {
  const { ctx } = testCtx();
  await enqueue(ctx, [...many(6, {}), ...many(6, { lang: "es" })]);
  const r = await publishDay(ctx, DAY);
  const fr = r.scheduled.filter((s) => s.account === "fr/tiktok").map((s) => Date.parse(s.at));
  const es = r.scheduled.filter((s) => s.account === "es/tiktok").map((s) => Date.parse(s.at));
  assert.equal(fr.length, 6);
  assert.equal(es.length, 4, "es is ramping up (4 videos on day 4)");
  for (const a of fr) for (const b of es) assert.ok(Math.abs(a - b) >= 4 * 60_000, "cross-account gap");
});

test("schedule: Pinterest pins are spread through the day", async () => {
  const { ctx } = testCtx();
  await enqueue(ctx, many(12, { platform: "pinterest", lang: "es" }));
  const r = await publishDay(ctx, DAY);
  assert.equal(r.scheduled.length, 10);
  const ts = r.scheduled.map((s) => Date.parse(s.at)).sort((a, b) => a - b);
  assert.ok(ts.at(-1) - ts[0] >= 10 * 3_600_000, "spread over at least 10 hours");
});

test("gates: not publishable, not approved, stage 2 auto, owner review, expired, platform rules", async () => {
  const { ctx } = testCtx();
  await enqueue(ctx, [
    req({ id: "bad", report: { status: "fail", publishable: false } }),
    req({ id: "unapproved", approved_by: null }),
    req({ id: "auto", approved_by: "auto" }),
    req({ id: "expired", expires_at: "2026-12-01T00:00:00Z" }),
    req({ id: "pin-fr", platform: "pinterest" }),
    req({ id: "short-young", platform: "youtube_shorts", parent_published_at: "2026-12-09T09:00:00Z" }),
    req({ id: "short-ok", platform: "youtube_shorts", parent_published_at: "2026-12-07T23:00:00Z" }),
    req({ id: "short-old", platform: "youtube_shorts", parent_published_at: "2026-12-01T12:00:00Z" }),
  ]);
  const r = await publishDay(ctx, DAY);
  const reason = (id) => [...r.blocked, ...r.held].find((x) => x.id === id)?.reason;
  assert.match(reason("bad"), /not publishable/);
  assert.match(reason("unapproved"), /owner's approval/);
  assert.match(reason("auto"), /owner's approval/, "stage 1: owner approves everything");
  assert.match(reason("expired"), /expired/);
  assert.match(reason("pin-fr"), /no Pinterest board/);
  assert.match(reason("short-young"), /0 day/);
  assert.match(reason("short-old"), /> 2/);
  assert.deepEqual(r.scheduled.map((s) => s.id), ["short-ok"]);
  // stage 2: auto may post low-risk items, never owner_review_required ones
  const s2 = testCtx({ cfg: { publish: { approval: { stage: 2 } } } });
  await enqueue(s2.ctx, [req({ id: "a1", approved_by: "auto" }), req({ id: "a2", approved_by: "auto", report: { status: "pass", publishable: true, owner_review_required: true, mode: "live" } })]);
  const r2 = await publishDay(s2.ctx, DAY);
  assert.deepEqual(r2.scheduled.map((s) => s.id), ["a1"]);
  assert.match(r2.held[0].reason, /owner review required/);
});

test("live mode refuses mock-judge reports and dry-run orders", async () => {
  const { ctx } = testCtx({ mode: "live" });
  await enqueue(ctx, [req({ id: "m", report: { status: "pass", publishable: true, mode: "mock" } }), req({ id: "d", order_mode: "dry-run" })]);
  const r = await publishDay(ctx, DAY);
  assert.equal(r.scheduled.length, 0);
  assert.equal(r.blocked.length, 2);
});

test("kill switch and paused accounts stop posting", async () => {
  const { ctx, transport } = testCtx();
  await enqueue(ctx, [req({ id: "k1" }), req({ id: "k2", platform: "instagram" })]);
  await setKill(ctx, true, "test");
  const r = await publishDay(ctx, DAY);
  assert.equal(r.kill.on, true);
  assert.equal(transport.sent.length, 0);
  await setKill(ctx, false);
  await pauseAccount(ctx, "fr", "instagram", "takedown");
  const r2 = await publishDay(ctx, DAY);
  assert.deepEqual(r2.scheduled.map((s) => s.id), ["k1"]);
  assert.match(r2.held[0].reason, /paused \(takedown\)/);
  // the env kill switch works too
  const e = testCtx({ env: { OKIRI_PUBLISH_KILL: "1" } });
  await enqueue(e.ctx, [req()]);
  assert.equal((await publishDay(e.ctx, DAY)).kill.on, true);
});

test("idempotent: a second run never posts the same item twice; retries reuse the key", async () => {
  const { ctx, transport, mock } = testCtx();
  const r1 = req({ id: "once" });
  await enqueue(ctx, [r1]);
  await publishDay(ctx, DAY);
  await enqueue(ctx, [{ ...r1, id: "once-again" }]);
  const r = await publishDay(ctx, DAY);
  assert.equal(r.scheduled.length, 0);
  assert.match(r.done[0].reason, /already scheduled/);
  assert.equal(transport.sent.length, 1);
  assert.equal(mock.byIdem.size, 1);
});

test("sync: published posts are logged as published-item records (checks/audit.py reads them)", async () => {
  const { ctx, mock, clock } = testCtx();
  await enqueue(ctx, [req({ id: "p1" }), req({ id: "p2", platform: "instagram", format: "carousel" })]);
  await publishDay(ctx, DAY);
  clock.t = T0 + 20 * 3_600_000;
  mock.runDue();
  const s = await syncStatus(ctx);
  assert.equal(s.published.length, 2);
  const log = await ctx.store.readLog("publisher/published");
  assert.equal(log.length, 2);
  for (const rec of log) assert.deepEqual(validateAgainst("published-item.schema.json", rec), []);
  assert.equal((await syncStatus(ctx)).published.length, 0);
});

test("sync: a failed upload with a copyright error pauses the account and alerts", async () => {
  const { ctx, mock, clock, alerts } = testCtx();
  await enqueue(ctx, [req({ id: "c1" })]);
  const r = await publishDay(ctx, DAY);
  clock.t = T0 + 20 * 3_600_000;
  mock.failUpload(r.scheduled[0].job_id, "Removed: copyright infringement (music)");
  const s = await syncStatus(ctx);
  assert.equal(s.failed.length, 1);
  const acc = await ctx.store.getDoc("publisher/accounts");
  assert.equal(acc.accounts["fr/tiktok"].status, "paused");
  assert.equal(alerts.at(-1).kind, "copyright");
});

test("schedule errors: an auth error from the API pauses the login's account", async () => {
  const { ctx, mock, alerts } = testCtx();
  mock.fail = (q) => (q.path === "/api/upload" ? { status: 400, json: { success: false, message: "TikTok token expired, reauth required" } } : null);
  await enqueue(ctx, [req({ id: "x" })]);
  const r = await publishDay(ctx, DAY);
  assert.equal(r.errors.length, 1);
  assert.equal(alerts[0].kind, "reauth");
  assert.equal((await ctx.store.getDoc("publisher/accounts")).accounts["fr/tiktok"].status, "paused");
});

test("enqueue rejects malformed or unknown-language requests", async () => {
  const { ctx } = testCtx();
  const r = await enqueue(ctx, [{ id: "x" }, req({ lang: "zz" }), req({ platform: "myspace" }), req()]);
  assert.equal(r.added.length, 1);
  assert.equal(r.rejected.length, 3);
});

test("profiles: one Upload-Post profile per language with a connect link", async () => {
  const { ctx } = testCtx();
  const out = await ensureProfiles(ctx);
  assert.deepEqual(out.map((o) => o.username).sort(), ["okiri-es", "okiri-fr"]);
  assert.ok(out.every((o) => o.created && /^https:/.test(o.connect_url)));
  const again = await ensureProfiles(ctx);
  assert.ok(again.every((o) => !o.created));
});

test("prune drops old posts and finished queue entries", async () => {
  const { ctx, clock } = testCtx();
  await enqueue(ctx, [req()]);
  await publishDay(ctx, DAY);
  clock.t = T0 + 90 * 86_400_000;
  const r = await prune(ctx);
  assert.equal(r.posts, 1);
  assert.equal(r.queue, 1);
});
