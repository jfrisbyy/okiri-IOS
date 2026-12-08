import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { AnthropicLlm, FileLlm, MockLlm, fillPrompt, languageCheck, parseJsonLoose } from "../llm.mjs";
import { cfg, langs, tmpDir } from "./helpers.mjs";

const find = { id: "es-viral-abc", lang: "es", scout: "viral", type: "viral", source_language: "es", source: { url: "https://x", title: "T" } };
const pitch = { teaching_moment: "m", hook_line: "h" };

function reviewers(verdicts) {
  return {
    reviewers: Object.keys(verdicts),
    async review(name) { return verdicts[name] == null ? null : { verdict: verdicts[name], notes: verdicts[name] === "fail" ? "calque" : "" }; },
  };
}

test("language check: needs two distinct passes; any fail rejects; missing reviews stay pending", async () => {
  assert.equal((await languageCheck(find, pitch, reviewers({ a: "pass", b: "pass" }), 2)).status, "passed");
  assert.equal((await languageCheck(find, pitch, reviewers({ a: "pass", b: "fail" }), 2)).status, "failed");
  assert.equal((await languageCheck(find, pitch, reviewers({ a: "pass" }), 2)).status, "pending");
  assert.equal((await languageCheck(find, pitch, reviewers({ a: "pass", b: null }), 2)).status, "pending");
  const dup = { reviewers: ["a", "a"], review: async () => ({ verdict: "pass" }) };
  assert.equal((await languageCheck(find, pitch, dup, 2)).status, "pending", "the same reviewer twice is one review");
});

test("mock LLM writes English placeholders only", async () => {
  const p = await new MockLlm().pitch(find);
  assert.match(p.teaching_moment, /^\[mock\]/);
  assert.match(p.hook_line, /^\[mock\]/);
});

test("file LLM reads pitches and per-reviewer verdicts written by the agent session", async () => {
  const dir = tmpDir("llm");
  fs.writeFileSync(path.join(dir, "pitches.json"), JSON.stringify({ [find.id]: { teaching_moment: "tm", hook_line: "hk", summary_en: "s", sensitivity: [] } }));
  fs.writeFileSync(path.join(dir, "review-r1.json"), JSON.stringify({ reviewer: "r1", verdicts: { [find.id]: { verdict: "pass" } } }));
  fs.writeFileSync(path.join(dir, "review-r2.json"), JSON.stringify({ reviewer: "r2", verdicts: { [find.id]: { verdict: "pass" } } }));
  const llm = new FileLlm({ dir });
  assert.equal((await llm.pitch(find)).hook_line, "hk");
  assert.equal(await llm.pitch({ ...find, id: "other" }), null);
  assert.deepEqual(llm.reviewers, ["r1", "r2"]);
  assert.equal((await languageCheck(find, await llm.pitch(find), llm, 2)).status, "passed");
});

test("anthropic adapter: official SDK shape, opus model with fallbacks, separate review requests (fake client, no network)", async () => {
  const calls = [];
  const client = { beta: { messages: { create: async (req) => {
    calls.push(req);
    const text = req.system.includes("reviewer") ? '{"verdict":"pass","notes":""}' : '```json\n{"teaching_moment":"tm","hook_line":"hk","summary_en":"s","sensitivity":[]}\n```';
    return { stop_reason: "end_turn", content: [{ type: "text", text }] };
  } } } };
  const c = cfg();
  const llm = new AnthropicLlm({ cfg: c, langCfgs: langs(), client });
  const p = await llm.pitch(find);
  assert.equal(p.hook_line, "hk");
  const check = await languageCheck(find, p, llm, 2);
  assert.equal(check.status, "passed");
  assert.equal(calls.length, 3);
  assert.equal(calls[0].model, "claude-opus-5-5");
  assert.equal(calls[0].fallbacks, "default");
  assert.ok(calls[0].messages[0].content.includes("Spanish"));
  assert.notEqual(calls[1].system, calls[2].system, "each reviewer is its own request");
  const refusing = new AnthropicLlm({ cfg: c, langCfgs: langs(), client: { beta: { messages: { create: async () => ({ stop_reason: "refusal", content: [] }) } } } });
  assert.equal(await refusing.pitch(find), null);
  const noKey = new AnthropicLlm({ cfg: c, langCfgs: langs(), env: {} });
  await assert.rejects(() => noKey.pitch(find), /ANTHROPIC_API_KEY/);
});

test("prompts fill placeholders and JSON parsing tolerates fences", () => {
  const text = fillPrompt("pitch.md", { langName: "Spanish", handle: "@x", audience: "A", standard: "S", type: "viral", flags: "f", find: "{}" });
  assert.ok(text.includes("Spanish") && !text.includes("{{"));
  assert.deepEqual(parseJsonLoose("```json\n{\"a\":1}\n```"), { a: 1 });
  assert.deepEqual(parseJsonLoose("Here: [1,2]"), [1, 2]);
  assert.equal(parseJsonLoose("nope"), null);
});
