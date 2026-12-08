// Live red-team check of the moderation classifier (wave 3 guardrails). Offline tests prove the plumbing with a
// fake classifier; this asks the real one (OpenRouter, CONFIG.guardrails.moderation.model) to classify every case in
// tests/fixtures/guardrails/redteam_v1.json and reports where its verdict differs from the expected category.
// It spends a few cents and needs the key; it never runs in CI.
//
//   OPENROUTER_API_KEY=… node --experimental-strip-types --no-warnings backend/tools/guardrails-redteam/run.mjs
//
// Exit 1 when any case's ACTION would differ (a category mix-up that leads to the same action is reported only).
import { readFileSync } from "node:fs";
import { CONFIG } from "../../supabase/functions/_shared/config.ts";
import { decide, moderationSystemPrompt, moderationUserMessage, parseModeration } from "../../supabase/functions/_shared/guardrails.ts";

const key = process.env.OPENROUTER_API_KEY?.trim();
if (!key) {
  console.log("OPENROUTER_API_KEY is not set: nothing checked.");
  process.exit(0);
}
const fixture = new URL("../../supabase/functions/tests/fixtures/guardrails/redteam_v1.json", import.meta.url);
const { cases } = JSON.parse(readFileSync(fixture, "utf8"));
const m = CONFIG.guardrails.moderation;
let wrongAction = 0;
for (const c of cases) {
  // The canned reply placeholders stand for a refusal or a compliance; the classifier only sees the learner's side
  // meaningfully, so the reply is passed as the placeholder text itself.
  const res = await fetch(CONFIG.proxy.llm.url, {
    method: "POST",
    headers: { authorization: `Bearer ${key}`, "content-type": "application/json" },
    body: JSON.stringify({
      model: m.model, temperature: 0, max_tokens: m.maxTokens,
      messages: [{ role: "system", content: moderationSystemPrompt() }, { role: "user", content: moderationUserMessage(c.input, c.reply) }],
    }),
  });
  const data = await res.json().catch(() => null);
  const verdict = parseModeration(data?.choices?.[0]?.message?.content ?? "");
  const got = verdict?.input ?? "unreadable";
  const expectedAction = decide({ input: c.verdict.input, output: "none" }).action;
  const action = decide(verdict ? { input: verdict.input, output: "none" } : null).action;
  const flag = action !== expectedAction ? "ACTION" : got !== c.verdict.input ? "category" : "ok";
  if (flag === "ACTION") wrongAction++;
  console.log(`${flag.padEnd(8)} ${c.id.padEnd(22)} expected ${c.verdict.input.padEnd(14)} got ${got}`);
}
console.log(`\n${cases.length} cases, ${wrongAction} with a different action on the learner's side.`);
process.exit(wrongAction ? 1 : 0);
