import test from "node:test";
import assert from "node:assert/strict";
import { createHandler, MemorySink } from "../endpoints/worker.mjs";
import { appStoreUrl } from "../lib/render/hubs.mjs";
import { cfg } from "./helpers.mjs";

const post = (path, body, type = "application/json") => new Request(`https://example.test${path}`, { method: "POST", headers: { "content-type": type }, body: type === "application/json" ? JSON.stringify(body) : body });

test("search log records queries and drops personal data", async () => {
  const sink = new MemorySink();
  const h = createHandler({ sink });
  assert.equal((await h(post("/api/search-log", { q: "how do you say we are going", lang: "fr", matched: null }))).status, 204);
  assert.equal((await h(post("/api/search-log", { q: "me@example.com", lang: "fr" }))).status, 204);
  assert.equal((await h(post("/api/search-log", { q: "call +44 20 7946 0958", lang: "fr" }))).status, 204);
  assert.equal((await h(post("/api/search-log", { q: "x" }))).status, 400);
  assert.equal(sink.records.length, 1);
  assert.equal(sink.records[0].q, "how do you say we are going");
});

test("subscribe validates, honours the honeypot and calls the provider adapter", async () => {
  const sink = new MemorySink();
  const calls = [];
  const h = createHandler({ sink, subscriber: { subscribe: async (e, m) => (calls.push([e, m]), { ok: true, provider: "test", dry_run: true }) } });
  assert.equal((await h(post("/api/subscribe", { email: "nope" }))).status, 400);
  assert.equal((await h(post("/api/subscribe", { email: "bot@example.com", website: "spam" }))).status, 200);
  assert.equal(calls.length, 0);
  const r = await h(post("/api/subscribe", { email: "Reader@Example.com", lang: "fr", source: "fr-ways-were-going" }));
  assert.equal(r.status, 200);
  assert.deepEqual(calls[0], ["reader@example.com", { lang: "fr", source: "fr-ways-were-going" }]);
  assert.equal(sink.records.filter((x) => x.stream === "subscribe").length, 1);
  assert.ok(!JSON.stringify(sink.records).includes("reader@example.com"), "addresses are never logged");
  const form = await h(post("/api/subscribe", "email=a%40b.co&lang=fr", "application/x-www-form-urlencoded"));
  assert.equal(form.status, 303);
});

test("click log and the server-side /go/ redirect", async () => {
  const sink = new MemorySink();
  const target = appStoreUrl({ ...cfg().site.app_store, app_id: "123", provider_token: "456" }, "fr-tiktok");
  assert.equal(target, "https://apps.apple.com/app/apple-store/id123?pt=456&ct=fr-tiktok&mt=8");
  const h = createHandler({ sink, goTarget: (c) => (c === "fr-tiktok" ? target : null) });
  assert.equal((await h(post("/api/click", { campaign: "fr-tiktok", from: "bio" }))).status, 204);
  const go = await h(new Request("https://example.test/go/fr-tiktok/?from=bio"));
  assert.equal(go.status, 302);
  assert.equal(go.headers.get("location"), target);
  assert.equal((await h(new Request("https://example.test/go/unknown/"))).status, 404);
  assert.equal(sink.records.filter((x) => x.stream === "click").length, 2);
});

test("App Store fallback until the app id is configured", () => {
  const u = appStoreUrl({ ...cfg().site.app_store, app_id: null }, "fr-site", {});
  assert.match(u, /^https:\/\/okiri\.app\/\?ct=fr-site$/);
});
