// The digest end to end: gather -> draft -> checker -> language reviews -> digest; the owner's
// decisions (picks, edits, posted, skips) -> comment history + taste models; no reuse on the next
// day; attribution; the voice config; the page and the review server's /engage endpoint.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { applyDecisions, buildDigest, collectAttribution, exportPending, gather, recordAttribution } from "../pipeline.mjs";
import { BridgeReviews } from "../langcheck.mjs";
import { MockDrafter, fillDraftPrompt, promptVars } from "../llm.mjs";
import { loadVoice, mergeVoice } from "../voice.mjs";
import { renderDigestPage } from "../page.mjs";
import { renderReviewPage } from "../../review/page.mjs";
import { createReviewServer } from "../../review/server.mjs";
import { buildBatch } from "../../review/batch.mjs";
import { MemoryStore } from "../../ideas/store.mjs";
import { MARKETING_DIR } from "../../ideas/config.mjs";
import { validateAgainst } from "../../ideas/schema.mjs";
import { shortHash } from "../../ideas/card.mjs";
import { DAY, NOW, allCfg, scriptedDrafter, scriptedReviews, testCtx, tmpDir } from "./helpers.mjs";

const H = 3_600_000;

/** Distinct words per post (the no-reuse rule would drop shared lines across posts). */
const words = (t, i) => MOCK_WORDS(t.id, i);
function MOCK_WORDS(id, i) {
  const h = shortHash(`${id}|${i}`);
  const W = ["owl", "waiter", "croissant", "subtitles", "podcast", "streak", "verbs", "accent", "menu", "metro", "cafe", "playlist", "notebook", "sticker", "sunrise", "teacup", "keyboard", "pigeon", "umbrella", "bakery", "scooter", "lantern", "puzzle", "pancake", "violin", "cactus", "harbor", "comet", "marble", "ladder", "meadow", "orbit"];
  return [0, 2, 4, 6, 8].map((k) => W[parseInt(h.slice(k, k + 2), 16) % W.length]).join(" ");
}

/** Option 1 English, option 2 with a target-language word (reviewed), option 3 breaks a rule. */
function drafts(t) {
  return { options: [
    { text: `so real: ${words(t, 1)}`, lang: "en", style: "relatable" },
    { text: `TARGETWORD ${words(t, 2)}`, lang: "mixed", style: "slang tip", gloss_en: "a stand-in", review_note: "stand-in note" },
    { text: `download us ${words(t, 3)}`, lang: "en", style: "promo" },
  ], skip: null };
}

async function day1(opts = {}) {
  const store = opts.store ?? new MemoryStore();
  const reviews = opts.reviews ?? scriptedReviews();
  const ctx = testCtx({ store, drafterImpl: scriptedDrafter(opts.drafts ?? drafts), reviewsImpl: reviews, ...opts.ctx });
  await gather(ctx, { day: DAY });
  const d = await buildDigest(ctx, { day: DAY });
  return { ctx, d, store, reviews };
}

test("a digest: 15-25 targets per account, up to 3 checked options each, target-language options reviewed, rule-breakers dropped", async () => {
  const { d, reviews } = await day1();
  assert.deepEqual(validateAgainst("engage-digest.schema.json", d), []);
  const a = d.accounts.fr;
  assert.ok(a.targets.length >= 15 && a.targets.length <= 25, String(a.targets.length));
  assert.equal(a.short_by, 0);
  assert.equal(a.voice_status, "draft");
  for (const t of a.targets) {
    if (t.asks_for_app_recs) { assert.equal(t.options.length, 3, "a post asking for app recommendations may hear about the app"); continue; }
    assert.equal(t.options.length, 2, "the promo option was dropped");
    assert.match(t.dropped_options[0].reasons[0], /^promo/);
    const en = t.options.find((o) => o.lang === "en");
    const mixed = t.options.find((o) => o.lang === "mixed");
    assert.equal(en.language_review.status, "skipped", "English-only lines skip the reviews");
    assert.equal(mixed.language_review.status, "passed");
    assert.ok(t.why.length && t.open_url && t.url);
  }
  assert.equal(reviews.seen.length, a.targets.length, "only target-language options went to the reviewers");
  assert.ok(reviews.seen.every((s) => s.startsWith("TARGETWORD")));
});

test("a failed language review drops the option; a live digest needs live reviews", async () => {
  const { d } = await day1({ reviews: scriptedReviews(() => "fail") });
  const t = d.accounts.fr.targets[0];
  assert.deepEqual(t.options.map((o) => o.lang), ["en"]);
  assert.match(t.dropped_options.map((x) => x.reasons[0]).join(), /language_review: failed/);
  // live: targets gathered (dry fixture here), then drafted in a live context with mock (not live) reviews
  const store = new MemoryStore();
  await gather(testCtx({ store }), { day: DAY });
  const live = testCtx({ store, mode: "live", drafterImpl: scriptedDrafter(drafts), reviewsImpl: scriptedReviews(() => "pass", false) });
  const ld = await buildDigest(live, { day: DAY });
  assert.equal(ld.mode, "live");
  assert.ok(ld.accounts.fr.targets.length > 0);
  for (const lt of ld.accounts.fr.targets) assert.ok(lt.options.every((o) => o.lang === "en"), "mock reviews never pass a live digest");
  assert.match(ld.accounts.fr.targets[0].dropped_options.map((x) => x.reasons[0]).join(), /language_review: failed/);
});

test("the real checks bridge (mock judges): the drafter's review note is reviewer A's table; without it the line fails", async () => {
  const br = new BridgeReviews({ mode: "mock" });
  const t = { lang: "fr", id: "x" };
  const ok = await br.review({ text: "nonante gang stays winning", lang: "mixed", review_note: "Belgian/Swiss French for ninety; playful" }, t, { name: "French" });
  assert.equal(ok.status, "passed", JSON.stringify(ok));
  assert.equal(ok.live, false, "mock reviewers are never live");
  assert.equal(ok.reviews.length, 2);
  const bad = await br.review({ text: "nonante gang stays winning", lang: "mixed" }, t, { name: "French" });
  assert.equal(bad.status, "failed");
});

test("drafter skips and unusable answers drop the target; reserves fill the gap", async () => {
  let n = 0;
  const { d } = await day1({ drafts: (t) => (n++ < 3 ? { skip: "poster may be under 18" } : drafts(t)) });
  const a = d.accounts.fr;
  assert.equal(a.dropped.length, 3);
  assert.match(a.dropped[0].why, /drafter skipped: poster may be under 18/);
  assert.ok(a.targets.length >= 15, "reserve targets replaced the dropped ones");
  assert.ok(a.targets.some((t) => t.reserve));
});

test("the file adapter: targets exported for the session, missing drafts stay pending and nothing is marked seen", async () => {
  const store = new MemoryStore();
  const ctx = testCtx({ store, drafterImpl: scriptedDrafter(() => null) });
  await gather(ctx, { day: DAY });
  const ex = await exportPending(ctx, { day: DAY });
  const rows = JSON.parse(fs.readFileSync(ex.file, "utf8"));
  assert.equal(rows.length, ex.targets);
  assert.ok(rows.every((r) => r.id && r.category && r.max_chars && !("score" in r) && !("features" in r)));
  const d = await buildDigest(ctx, { day: DAY });
  assert.equal(d.accounts.fr.targets.length, 0);
  assert.ok(d.accounts.fr.pending > 0);
  assert.equal((await store.all("engage/seen")).length, 0);
});

test("decisions: picks, edits, posted and skips are recorded, learned once, and posted lines join the history", async () => {
  const { ctx, d, store } = await day1();
  const [t1, t2, t3] = d.accounts.fr.targets;
  const o1 = t1.options[0];
  const edited = `${t2.options[0].text} for real`;
  const payload = { schema: "okiri.engage-decisions/1", digest_id: DAY, decisions: [
    { target_id: t1.id, action: "pick", option_id: o1.id, text: o1.text },
    { target_id: t1.id, action: "posted", option_id: o1.id, text: o1.text },
    { target_id: t2.id, action: "posted", option_id: t2.options[0].id, text: edited },
    { target_id: t3.id, action: "skip" },
    { target_id: "nope", action: "skip" },
  ] };
  const r = await applyDecisions(ctx, payload);
  assert.equal(r.totals.posted, 2);
  assert.equal(r.totals.skipped, 1);
  assert.equal(r.totals.edited, 1);
  assert.deepEqual(r.ignored.map((x) => x.id), ["nope"]);
  const history = await store.readLog("engage/history-fr");
  assert.deepEqual(history.map((h) => h.text).sort(), [o1.text, edited].sort());
  const targets = await store.getDoc("engage/taste-targets");
  const options = await store.getDoc("engage/taste-options");
  assert.ok(targets.n >= 3 && targets.weights["category:" + t1.category] !== undefined);
  assert.ok(options.n >= 4);
  // resending is harmless: nothing learned twice, history not duplicated
  const again = await applyDecisions(ctx, payload);
  assert.equal(again.applied, 0);
  assert.equal(again.learned, 0);
  assert.equal((await store.readLog("engage/history-fr")).length, 2);
  assert.equal((await store.getDoc("engage/taste-targets")).n, targets.n);
  // an edit that breaks a rule is recorded with a warning (the owner posts it, but we say so)
  const w = await applyDecisions(ctx, { schema: "okiri.engage-decisions/1", digest_id: DAY, decisions: [{ target_id: t3.id, action: "pick", option_id: t3.options[0].id, text: "download us lol" }] });
  assert.match(w.warnings[0].why.join(), /promo/);
  await assert.rejects(applyDecisions(ctx, { schema: "x", digest_id: DAY, decisions: [] }), /payload/);
});

test("no reuse across days: a line already posted is never offered again", async () => {
  const store = new MemoryStore();
  const fixed = (t) => ({ options: [{ text: "same joke every day, sorry not sorry", lang: "en" }, { text: `fresh: ${words(t, 9)}`, lang: "en" }], skip: null });
  const a = await day1({ store, drafts: fixed });
  // the first target keeps the shared line; the others drop it as a duplicate of today's drafts
  const first = a.d.accounts.fr.targets.find((t) => t.options.some((o) => o.text.startsWith("same joke")));
  assert.ok(first);
  assert.equal(a.d.accounts.fr.targets.filter((t) => t.options.some((o) => o.text.startsWith("same joke"))).length, 1);
  await applyDecisions(a.ctx, { schema: "okiri.engage-decisions/1", digest_id: DAY, decisions: [{ target_id: first.id, action: "posted", option_id: first.options.find((o) => o.text.startsWith("same joke")).id, text: "same joke every day, sorry not sorry" }] });
  const ctx2 = testCtx({ store, now: NOW + 24 * H, drafterImpl: scriptedDrafter(fixed), reviewsImpl: scriptedReviews() });
  await gather(ctx2, { day: "2026-12-09" });
  const d2 = await buildDigest(ctx2, { day: "2026-12-09" });
  const all = d2.accounts.fr.targets.flatMap((t) => t.options.map((o) => o.text));
  assert.ok(!all.some((s) => s.startsWith("same joke")), "the posted line is history now");
  assert.ok(d2.accounts.fr.targets.flatMap((t) => t.dropped_options).some((x) => /already posted on 2026-12-08/.test(x.reasons[0])));
  assert.ok(!d2.accounts.fr.targets.some((t) => t.id === first.id), "the post we commented on is not offered again");
});

test("attribution: learned once per target and source; the analytics hook says when it is not connected", async () => {
  const { ctx, d, store } = await day1();
  const t = d.accounts.fr.targets[0];
  await applyDecisions(ctx, { schema: "okiri.engage-decisions/1", digest_id: DAY, decisions: [{ target_id: t.id, action: "posted", option_id: t.options[0].id }] });
  const n0 = (await store.getDoc("engage/taste-targets")).n_perf;
  const hook = await collectAttribution(ctx, { analyticsStore: new MemoryStore(), day: DAY });
  assert.equal(hook.connected, false);
  assert.match(hook.note, /cannot attribute/);
  const payload = { schema: "okiri.engage-attribution/1", records: [{ target_id: t.id, lang: "fr", platform: t.platform, follows: 3, profile_visits: 40, measured_at: "2026-12-10T00:00:00Z", source: "analytics" }, { target_id: "fr-x-unknown", measured_at: "2026-12-10T00:00:00Z" }] };
  const r = await recordAttribution(ctx, payload);
  assert.equal(r.learned, 1);
  assert.deepEqual(r.unknown, ["fr-x-unknown"]);
  assert.equal((await store.getDoc("engage/taste-targets")).n_perf, n0 + 1);
  assert.equal((await recordAttribution(ctx, payload)).learned, 0, "once per target and source");
  // when analytics writes the store doc, the hook picks it up
  const an = new MemoryStore();
  await an.setDoc(`analytics/engage-attribution/${DAY}`, { records: [{ ...payload.records[0], source: "estimator" }] });
  const h2 = await collectAttribution(ctx, { analyticsStore: an, day: DAY });
  assert.equal(h2.connected, true);
  assert.equal(h2.learned, 1);
});

test("voice config: the default plus a language, validated; French and Haitian Creole are drafts with their personas", () => {
  const dir = path.join(MARKETING_DIR, "config", "voice");
  const fr = loadVoice(dir, "fr");
  const ht = loadVoice(dir, "ht");
  const xx = loadVoice(dir, "xx");
  assert.equal(fr.status, "draft");
  assert.match(fr.persona.summary, /dramatic/i);
  assert.match(fr.persona.summary, /snobbish/i);
  assert.match(ht.persona.summary, /warm and playful/i);
  assert.equal(xx.inherited_default, true);
  for (const s of ["smh can't relate over on this side 🙂 we don't do guilt trips, we do Netflix in French and call it studying", "the waiter went off-script and honestly that's on him", "apple boy has never once helped anyone order at a boulangerie 😭", "quatre-vingt-dix-neuf isn't a number it's a math test", "nonante gang stays winning"]) {
    assert.ok(fr.examples.some((e) => e.text === s), s);
  }
  assert.ok(fr.banned_phrases.includes("oh la la") && fr.banned_phrases.includes("language journey"), "banned phrases merge");
  assert.ok(ht.examples.length >= 1, "Haitian Creole inherits the default's English examples");
  const bad = tmpDir();
  fs.writeFileSync(path.join(bad, "_default.json"), JSON.stringify({ status: "final", lang: "_default", persona: {} }));
  assert.throws(() => loadVoice(bad, "fr"), /_default.json/);
  assert.equal(mergeVoice({ status: "draft", lang: "_default", persona: { summary: "a" }, examples: [{ text: "x" }] }, { status: "draft", lang: "q", persona: { summary: "b" }, examples: [] }, "q").examples.length, 0);
});

test("the draft prompt carries the persona, the rules and the post; the mock drafter never writes target-language text", async () => {
  const fr = loadVoice(path.join(MARKETING_DIR, "config", "voice"), "fr");
  const t = { id: "fr-instagram-1", lang: "fr", platform: "tiktok", category: "complaint", source: "instagram", text: "the owl again", asks_for_app_recs: false };
  const p = fillDraftPrompt(promptVars(t, fr, { langCfg: { name: "French", handle: "@okirifr" }, count: 3, maxChars: 150 }));
  assert.match(p, /@okirifr/);
  assert.match(p, /DRAFT/);
  assert.match(p, /never a factual claim about another app/i);
  assert.match(p, /the owl again/);
  assert.ok(!/\{\{\w+\}\}/.test(p));
  const m = await new MockDrafter().draft(t, fr, { count: 3 });
  assert.equal(m.options.length, 3);
  assert.ok(m.options.every((o) => o.lang === "en" && /^\[mock/.test(o.text) && /^[\x20-\x7e]+$/.test(o.text)));
});

test("the page: the section in the review page and on its own; text escaped, no token, decisions contract", async () => {
  const { d } = await day1();
  d.accounts.fr.targets[0].text = "</script><script>alert(1)</script>";
  const html = renderDigestPage(d, { endpoint: "/engage" });
  assert.ok(!html.includes("</script><script>alert(1)"));
  assert.match(html, /okiri\.engage-decisions\/1/);
  assert.match(html, /Open in /);
  assert.match(html, /Copy/);
  assert.match(html, /You post these yourself/);
  assert.ok(!/token=[a-z0-9]/i.test(html.replace(/hash\.get\("token"\)/g, "")));
  const batch = buildBatch({ day: DAY, mode: "dry-run", entries: [], accounts: {} });
  const rp = renderReviewPage(batch, { endpoint: "/approvals", engage: d, engageEndpoint: "/engage" });
  assert.match(rp, /id="engage-data"/);
  assert.match(rp, /OkiriEngage/);
  assert.ok(!renderReviewPage(batch, { endpoint: "/approvals" }).includes("engage-data"), "no digest, no section");
});

test("the review server: /engage/<day> page and POST /engage behind the token", async () => {
  const { ctx, d } = await day1();
  const server = createReviewServer({ loadBatch: () => null, makeStore: () => new MemoryStore(), token: "s3cret", engage: { loadDigest: (id) => (id === DAY ? d : null), apply: (p) => applyDecisions(ctx, p, { digest: d }) } });
  await new Promise((r) => server.listen(0, "127.0.0.1", r));
  const base = `http://127.0.0.1:${server.address().port}`;
  try {
    const page = await fetch(`${base}/engage/${DAY}`);
    assert.equal(page.status, 200);
    assert.match(await page.text(), /Comments to post/);
    const t = d.accounts.fr.targets[0];
    const body = JSON.stringify({ schema: "okiri.engage-decisions/1", digest_id: DAY, decisions: [{ target_id: t.id, action: "skip" }] });
    assert.equal((await fetch(`${base}/engage`, { method: "POST", body })).status, 401);
    const ok = await fetch(`${base}/engage`, { method: "POST", body, headers: { authorization: "Bearer s3cret", "content-type": "application/json" } });
    assert.equal(ok.status, 200);
    assert.equal((await ok.json()).totals.skipped, 1);
  } finally {
    server.close();
  }
});
