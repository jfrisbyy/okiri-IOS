import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { AnthropicAdapter, FileAdapter, MockAdapter, buildPrompt, draftOrders, planDay, skeleton, socialGroups } from "../lib/generate.mjs";
import { loadPages, validatePage } from "../lib/model.mjs";
import { qualityGate } from "../lib/quality.mjs";
import { MemoryStore } from "../lib/store.mjs";
import { PAGE_TYPES } from "../lib/config.mjs";
import { importSearchLog } from "../lib/questions.mjs";
import { cfg, copyPages, langs, tmp } from "./helpers.mjs";

const C = cfg();

test("the day plan fills the quota from questions and the language's own videos", async () => {
  const store = new MemoryStore();
  await importSearchLog(store, [{ q: "how do you say I miss you", lang: "fr" }]);
  const plan = await planDay({ cfg: C, lang: "fr", langCfg: langs().fr, day: "2026-12-08", store, dir: copyPages("fr") });
  assert.equal(plan.orders.length, plan.quota.total);
  assert.ok(plan.orders.some((o) => o.source === "questions" && /i miss you/i.test(o.topic)));
  assert.ok(plan.orders.some((o) => o.source === "social" && o.group?.startsWith("fr-")));
  const pairs = plan.orders.filter((o) => o.group).map((o) => `${o.group}|${o.type}`);
  assert.equal(new Set(pairs).size, pairs.length, "no group/type twice");
  assert.ok(!pairs.includes("fr-03-story|discover"), "the Just Fontaine article already exists");
  assert.ok(socialGroups("fr").length >= 7);
});

test("prompts are per language and carry the rules and the type's minimums", () => {
  const p = buildPrompt({ cfg: C, langCfg: langs().es, type: "ways", topic: "test topic", day: "2026-12-08" });
  assert.match(p, /Okiri's Spanish site/);
  assert.match(p, /test fixture: a second language config/);
  assert.match(p, /"min_ways":5/);
  assert.match(p, /two independent native reviewers/);
  assert.doesNotMatch(p, /French/);
  for (const t of PAGE_TYPES) assert.ok(buildPrompt({ cfg: C, langCfg: langs().fr, type: t, topic: "x", day: "2026-12-08" }).length > 1500, t);
});

test("mock drafts are valid pages that never pass the gate", async () => {
  for (const t of PAGE_TYPES) {
    const page = { id: `fr-${t}-x`, lang: "fr", type: t, slug: "x", status: "draft", title: "t", description: "d", body: skeleton(t, "[PLACEHOLDER]", "2026-12-08") };
    assert.deepEqual(validatePage(page), [], t);
    assert.equal(qualityGate(page, { cfg: C }).status, "fail", t);
  }
  const plan = await planDay({ cfg: C, lang: "es", langCfg: langs().es, day: "2026-12-08", store: new MemoryStore(), dir: copyPages("es") });
  const dir = tmp();
  const res = await draftOrders({ plan, adapter: new MockAdapter(C), dir, langCfg: langs().es });
  assert.equal(res.saved.length, plan.orders.length);
  assert.ok(loadPages(dir).every((p) => p.status === "draft" && p.lang === "es"));
});

test("file adapter: the agent's draft and its review file are saved together", async () => {
  const drafts = tmp();
  const order = { id: "fr-2026-12-08-word-01", lang: "fr", type: "word", topic: "t", source: "social", group: "fr-03-story", review: ["content/fr/03-story/script.json"], prompt: "" };
  fs.writeFileSync(path.join(drafts, `${order.id}.json`), JSON.stringify({ page: { title: "Draft", description: "d", slug: "draft-word", body: skeleton("word", "[PLACEHOLDER]") } }));
  fs.writeFileSync(path.join(drafts, `${order.id}.review.md`), "| line | source | verdict |");
  const dir = tmp();
  const res = await draftOrders({ plan: { day: "2026-12-08", orders: [order] }, adapter: new FileAdapter(drafts), dir, langCfg: langs().fr });
  assert.equal(res.saved.length, 1);
  const page = loadPages(dir)[0];
  assert.equal(page.group, "fr-03-story");
  assert.equal(page.review.length, 2);
  assert.ok(fs.existsSync(path.join(dir, "reviews", `${page.id}.md`)));
  fs.rmSync(path.join(dir, "reviews"), { recursive: true });
});

test("anthropic adapter: request shape with an injected client (no network, no key needed)", async () => {
  const calls = [];
  const client = { beta: { messages: { create: async (req) => (calls.push(req), { stop_reason: "end_turn", content: [{ type: "text", text: '```json\n{"page": {"title": "T", "description": "D", "body": {}}, "review_md": "r"}\n```' }] }) } } };
  const a = new AnthropicAdapter(C, { client });
  const d = await a.draft({ prompt: "P" });
  assert.equal(d.page.title, "T");
  assert.equal(calls[0].model, C.site.generation.model);
  assert.equal(calls[0].fallbacks, "default");
  assert.equal(calls[0].messages[0].content, "P");
  await assert.rejects(new AnthropicAdapter(C, { env: {} }).draft({ prompt: "P" }), /ANTHROPIC_API_KEY/);
});
