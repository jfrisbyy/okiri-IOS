import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { buildBatch, captionSha, entryFrom } from "../batch.mjs";
import { applyApprovals, requestsFromDecisions, summarize } from "../approvals.mjs";
import { renderReviewPage } from "../page.mjs";
import { createReviewServer } from "../server.mjs";
import { MemoryStore } from "../../ideas/store.mjs";
import { validateAgainst } from "../../ideas/schema.mjs";

const DAY = "2026-12-09";
const NOW = Date.parse("2026-12-09T06:30:00Z");
const tmp = () => fs.mkdtempSync(path.join(os.tmpdir(), "okiri-review-"));
const CAPTION = { title: "« Nous allons » → « On va »", text: "In a normal conversation: « On va au ciné. »", hashtags: ["#learnfrench", "#frenchlesson"] };

function fixture(dir) {
  const video = path.join(dir, "v.mp4");
  fs.writeFileSync(video, Buffer.alloc(4096, 7));
  const slide = path.join(dir, "s1.jpg");
  fs.writeFileSync(slide, Buffer.from([0xff, 0xd8, 0xff, 0xd9]));
  const item = (id, caption = CAPTION) => {
    const f = path.join(dir, `${id}.item.json`);
    fs.writeFileSync(f, JSON.stringify({ id, lang: "fr", type: "phrase", script: "content/fr/04-phrase/script.json", caption }));
    return f;
  };
  const gates = [{ gate: "language", status: "pass", reasons: [] }, { gate: "facts", status: "pass", reasons: [] }];
  const rep = (id, extra = {}) => ({ id, lang: "fr", type: "phrase", group: "fr-04-phrase", item: item(id), status: "pass", publishable: false, mode: "mock", owner_review_required: false, promotable: true, rights_tier: "original", gates, reasons: [], ...extra });
  return { video, slide, item, rep };
}

function makeBatch(dir, mode = "dry-run", repExtra = {}) {
  const f = fixture(dir);
  const entries = [
    entryFrom({ report: f.rep("fr-04-phrase", repExtra), kind: "video", platforms: ["tiktok", "instagram"], media: { video: f.video }, duration: 24, idea: { idea_id: "fr-i1", rank: 1, lane: "picked" }, mode, now: NOW, musicBed: "phrase-chill" }),
    entryFrom({ report: f.rep("fr-i1-v2", repExtra), kind: "variant", platforms: ["instagram_trial"], media: { video: f.video }, duration: 24, idea: { idea_id: "fr-i1", rank: 1 }, variant: { id: "fr-i1-v2", label: "B", dims: { hook: "question" } }, mode, now: NOW }),
    entryFrom({ report: f.rep("fr-04-phrase~carousel-1080x1350", { ...repExtra, type: "carousel" }), kind: "carousel", platforms: ["instagram"], media: { photos: [f.slide] }, mode, now: NOW }),
    entryFrom({ report: f.rep("fr-02-news", { status: "fail", type: "news", owner_review_required: true, reasons: ["facts: one source"] }), kind: "video", platforms: ["tiktok"], media: { video: f.video }, mode, now: NOW }),
  ];
  return { f, batch: buildBatch({ day: DAY, mode, entries, accounts: { fr: { handle: "@okirifr", name: "French" } }, now: NOW }) };
}

test("entries: only passing, captioned, rendered, unexpired items are approvable; the caption comes from the check item", () => {
  const dir = tmp();
  const f = fixture(dir);
  const ok = entryFrom({ report: f.rep("a"), kind: "video", platforms: ["tiktok"], media: { video: f.video }, now: NOW });
  assert.equal(ok.approvable, true);
  assert.deepEqual(ok.caption, CAPTION);
  assert.equal(ok.caption_sha, captionSha(CAPTION));
  assert.match(entryFrom({ report: f.rep("b", { status: "fail" }), kind: "video", platforms: ["tiktok"], media: { video: f.video } }).not_approvable_because.join(), /checks failed/);
  assert.match(entryFrom({ report: { ...f.rep("c"), item: f.item("c", null) }, kind: "video", platforms: ["tiktok"], media: { video: f.video } }).not_approvable_because.join(), /no reviewed caption/);
  assert.match(entryFrom({ report: f.rep("d"), kind: "video", platforms: ["tiktok"], media: {} }).not_approvable_because.join(), /no rendered media/);
  assert.match(entryFrom({ report: f.rep("e"), kind: "video", platforms: ["tiktok"], media: { video: f.video }, idea: { idea_id: "x", expires_at: "2026-12-08T00:00:00Z" }, now: NOW }).not_approvable_because.join(), /expired/);
  const liveMock = entryFrom({ report: f.rep("g"), kind: "video", platforms: ["tiktok"], media: { video: f.video }, mode: "live" });
  assert.equal(liveMock.approvable, false, "a live batch needs live, publishable reports");
  assert.match(liveMock.not_approvable_because.join(), /two live language reviews/);
});

test("the batch follows contracts/review-batch.schema.json, main videos first", () => {
  const { batch } = makeBatch(tmp());
  assert.deepEqual(validateAgainst("review-batch.schema.json", batch), []);
  assert.deepEqual(batch.accounts.fr.entries.map((e) => e.kind), ["video", "video", "carousel", "variant"]);
});

test("approvals: last decision wins, resending is harmless, unapprovable approvals are ignored", async () => {
  const { batch } = makeBatch(tmp());
  const store = new MemoryStore();
  const p = { schema: "okiri.approvals/1", batch_id: DAY, decisions: [
    { id: "fr-04-phrase", action: "reject" }, { id: "fr-04-phrase", action: "approve" },
    { id: "fr-i1-v2", action: "approve" }, { id: "fr-02-news", action: "approve" }, { id: "nope", action: "approve" },
  ] };
  const r = await applyApprovals(store, batch, p, { now: NOW });
  assert.equal(r.decisions.decisions["fr-04-phrase"].action, "approve");
  assert.deepEqual(r.ignored.map((x) => x.id).sort(), ["fr-02-news", "nope"]);
  assert.equal((await applyApprovals(store, batch, p, { now: NOW })).applied, 0);
  assert.deepEqual(summarize(batch, r.decisions), { entries: 4, approvable: 3, approved: 2, rejected: 0, undecided: 2 });
  await assert.rejects(applyApprovals(store, batch, { ...p, batch_id: "2026-12-10" }), /not 2026-12-09/);
  await assert.rejects(applyApprovals(store, batch, { schema: "x", batch_id: DAY, decisions: [] }), /approvals payload/);
});

test("approved entries become dry-run publish requests through the builders, with the checked caption", async () => {
  const { batch } = makeBatch(tmp());
  const store = new MemoryStore();
  const r = await applyApprovals(store, batch, { schema: "okiri.approvals/1", batch_id: DAY, decisions: ["fr-04-phrase", "fr-i1-v2", "fr-04-phrase~carousel-1080x1350"].map((id) => ({ id, action: "approve", at: "2026-12-09T06:20:00Z" })) }, { now: NOW });
  const { requests, skipped } = requestsFromDecisions(batch, r.decisions, { now: NOW });
  assert.deepEqual(skipped, []);
  assert.deepEqual(requests.map((q) => q.platform).sort(), ["instagram", "instagram", "instagram_trial", "tiktok"]);
  for (const q of requests) {
    assert.deepEqual(validateAgainst("publish-request.schema.json", q), []);
    assert.equal(q.order_mode, "dry-run");
    assert.equal(q.approved_by, "owner");
    assert.equal(q.approved_at, "2026-12-09T06:20:00Z");
    assert.equal(q.caption.title, CAPTION.title);
    assert.deepEqual(q.caption.hashtags, CAPTION.hashtags);
  }
  assert.equal(requests.find((q) => q.platform === "tiktok").music, "licensed", "a music bed is declared");
  assert.equal(requests.find((q) => q.platform === "instagram_trial").variant_id, "fr-i1-v2");
});

test("a caption edited after the check is refused", async () => {
  const { batch } = makeBatch(tmp());
  const e = batch.accounts.fr.entries.find((x) => x.id === "fr-04-phrase");
  fs.writeFileSync(e.item, JSON.stringify({ id: e.id, caption: { ...CAPTION, text: "changed" } }));
  const r = await applyApprovals(new MemoryStore(), batch, { schema: "okiri.approvals/1", batch_id: DAY, decisions: [{ id: e.id, action: "approve" }] });
  const out = requestsFromDecisions(batch, r.decisions);
  assert.equal(out.requests.length, 0);
  assert.match(out.skipped[0].why, /caption changed/);
});

test("a live batch makes live requests only from live, publishable reports", async () => {
  const { batch } = makeBatch(tmp(), "live", { mode: "live", publishable: true });
  const r = await applyApprovals(new MemoryStore(), batch, { schema: "okiri.approvals/1", batch_id: DAY, decisions: [{ id: "fr-04-phrase", action: "approve" }] });
  const { requests } = requestsFromDecisions(batch, r.decisions, { now: NOW });
  assert.equal(requests.length, 2);
  assert.ok(requests.every((q) => q.order_mode === "live" && q.report.mode === "live" && q.report.publishable && !q.report.simulated_publishable));
  // a tampered batch (approvable forced on a mock report) is still refused by the builders
  const bad = structuredClone(batch);
  Object.assign(bad.accounts.fr.entries[0].report, { mode: "mock", publishable: false });
  const out = requestsFromDecisions(bad, r.decisions, { now: NOW, verifyCaption: false });
  assert.equal(out.requests.length, 0);
  assert.match(out.skipped[0].why, /live, publishable/);
});

test("the page carries the entries as data and escapes caption text", () => {
  const { batch } = makeBatch(tmp());
  batch.accounts.fr.entries[0].caption = { title: "</script><script>alert(1)</script>", text: "x" };
  const html = renderReviewPage(batch, { endpoint: "/approvals" });
  assert.ok(!html.includes("</script><script>alert(1)"));
  assert.match(html, /okiri\.approvals\/1/);
  assert.match(html, /\/media\/2026-12-09\/0\/0/);
  assert.ok(!/token=[a-z0-9]/i.test(html.replace(/hash\.get\("token"\)|"token="/g, "")), "no token in the HTML");
});

test("server: page, ranged previews of listed files only, approvals -> requests, token on POST and media", async () => {
  const dir = tmp();
  const { batch } = makeBatch(dir);
  const store = new MemoryStore();
  let written = null;
  const server = createReviewServer({ loadBatch: (id) => (id === DAY ? batch : null), makeStore: () => store, token: "s3cret", onRequests: (b, r) => { written = r; }, now: () => NOW });
  await new Promise((r) => server.listen(0, "127.0.0.1", r));
  const base = `http://127.0.0.1:${server.address().port}`;
  try {
    assert.equal((await fetch(`${base}/review/${DAY}`)).status, 200);
    assert.equal((await fetch(`${base}/review/2026-12-10`)).status, 404);
    assert.equal((await fetch(`${base}/media/${DAY}/0/0`)).status, 401);
    const part = await fetch(`${base}/media/${DAY}/0/0?token=s3cret`, { headers: { range: "bytes=0-99" } });
    assert.equal(part.status, 206);
    assert.equal((await part.arrayBuffer()).byteLength, 100);
    assert.equal((await fetch(`${base}/media/${DAY}/0/5?token=s3cret`)).status, 404);
    assert.equal((await fetch(`${base}/media/..%2F..%2Fetc/0/0?token=s3cret`)).status, 404);
    const body = JSON.stringify({ schema: "okiri.approvals/1", batch_id: DAY, decisions: [{ id: "fr-04-phrase", action: "approve" }] });
    assert.equal((await fetch(`${base}/approvals`, { method: "POST", body })).status, 401);
    const res = await fetch(`${base}/approvals`, { method: "POST", body, headers: { authorization: "Bearer s3cret" } });
    assert.equal(res.status, 200);
    const j = await res.json();
    assert.equal(j.approved, 1);
    assert.equal(j.requests, 2);
    assert.equal(written.requests.length, 2);
    assert.equal((await fetch(`${base}/approvals`, { method: "POST", body: "nope", headers: { authorization: "Bearer s3cret" } })).status, 400);
  } finally {
    server.close();
  }
});
