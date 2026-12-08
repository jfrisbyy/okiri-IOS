// Pitch and review generation behind one adapter, plus the two-review language check.
//
// Adapters (config ideas.llm.adapter, or --llm):
//   mock       deterministic English placeholders, never calls out (the default; used by tests)
//   file       reads JSON written by the agent session that runs the skill:
//                pitches.json  {"<find id>": {teaching_moment, hook_line, summary_en, sensitivity} | {skip}}
//                review-<name>.json  {"reviewer": "<name>", "verdicts": {"<find id>": {verdict, notes}}}
//                traps.json    [{key, title_en, summary_en}]
//   anthropic  the official @anthropic-ai/sdk (install it first), key from the env var named in
//              config (ideas.llm.key_env). Each review is a separate request with no shared context.
//
// No target-language text is ever written by code: it comes from the pitcher and must pass
// `reviews_required` independent reviews before it reaches a card.

import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const PROMPTS = path.join(path.dirname(fileURLToPath(import.meta.url)), "prompts");

export function fillPrompt(name, vars) {
  const text = fs.readFileSync(path.join(PROMPTS, name), "utf8");
  return text.replace(/\{\{(\w+)\}\}/g, (_, k) => (vars[k] == null ? "" : String(vars[k])));
}

export function promptVars(find, langCfg, cfg) {
  return {
    langName: langCfg.name ?? find.lang,
    handle: langCfg.handle ?? "",
    audience: langCfg.audience ?? "English speakers",
    standard: langCfg.standard ?? `standard ${langCfg.name ?? find.lang}`,
    type: find.type,
    flags: cfg.sensitivity.flags.join(", "),
  };
}

/** Public view of a find for prompts: no internal fields. */
export function findForPrompt(find) {
  const { pitch, check, ...rest } = find;
  return rest;
}

export class MockLlm {
  constructor({ reviewers = ["mock-a", "mock-b"] } = {}) {
    this.reviewers = reviewers;
  }
  async pitch(find) {
    return {
      teaching_moment: `[mock] teaching moment for: ${find.source?.title ?? find.scout}`,
      hook_line: `[mock] ${find.type} hook`,
      summary_en: find.summary_en ?? null,
      sensitivity: [],
    };
  }
  async review(reviewer) {
    return { reviewer, verdict: "pass", notes: "mock reviewer" };
  }
  async proposeTraps() {
    return [];
  }
}

export class FileLlm {
  constructor({ dir }) {
    this.dir = dir;
    const read = (f) => (fs.existsSync(path.join(dir, f)) ? JSON.parse(fs.readFileSync(path.join(dir, f), "utf8")) : null);
    this.pitches = read("pitches.json") ?? {};
    this.traps = read("traps.json") ?? [];
    this.reviewFiles = {};
    if (fs.existsSync(dir)) {
      for (const f of fs.readdirSync(dir).sort()) {
        const m = /^review-(.+)\.json$/.exec(f);
        if (m) this.reviewFiles[m[1]] = read(f);
      }
    }
    this.reviewers = Object.keys(this.reviewFiles);
  }
  async pitch(find) {
    return this.pitches[find.id] ?? null;
  }
  async review(reviewer, find) {
    const v = this.reviewFiles[reviewer]?.verdicts?.[find.id];
    return v ? { reviewer, verdict: v.verdict, notes: v.notes ?? "" } : null;
  }
  async proposeTraps() {
    return this.traps;
  }
}

export class AnthropicLlm {
  constructor({ cfg, langCfgs, env = process.env, client = null }) {
    this.cfg = cfg;
    this.langCfgs = langCfgs;
    this.env = env;
    this.client = client;
    this.reviewers = ["reviewer-1", "reviewer-2"];
  }
  async #client() {
    if (this.client) return this.client;
    if (!this.env[this.cfg.llm.key_env]) throw new Error(`env ${this.cfg.llm.key_env} is not set`);
    let Anthropic;
    try {
      ({ default: Anthropic } = await import("@anthropic-ai/sdk"));
    } catch {
      throw new Error("the anthropic adapter needs @anthropic-ai/sdk: cd marketing && npm install @anthropic-ai/sdk");
    }
    this.client = new Anthropic({ apiKey: this.env[this.cfg.llm.key_env] });
    return this.client;
  }
  async #ask(system, prompt) {
    const client = await this.#client();
    const res = await client.beta.messages.create({
      model: this.cfg.llm.model,
      max_tokens: this.cfg.llm.max_tokens,
      betas: ["server-side-fallback-2026-07-01"],
      fallbacks: "default",
      output_config: { effort: this.cfg.llm.effort },
      system,
      messages: [{ role: "user", content: prompt }],
    });
    if (res.stop_reason === "refusal") return null;
    const text = res.content.filter((b) => b.type === "text").map((b) => b.text).join("");
    return parseJsonLoose(text);
  }
  /** One JSON request with this adapter's model and key, for packages that reuse it (marketing/engage). */
  async complete(system, prompt) {
    return this.#ask(system, prompt);
  }
  async pitch(find) {
    const langCfg = this.langCfgs[find.lang] ?? {};
    const prompt = fillPrompt("pitch.md", { ...promptVars(find, langCfg, this.cfg), find: JSON.stringify(findForPrompt(find), null, 2) });
    return this.#ask("You pitch short language-learning videos. Answer with JSON only.", prompt);
  }
  async review(reviewer, find, pitch) {
    const langCfg = this.langCfgs[find.lang] ?? {};
    const prompt = fillPrompt("review.md", { ...promptVars(find, langCfg, this.cfg), reviewer, pitch: JSON.stringify({ find: findForPrompt(find), pitch }, null, 2) });
    const out = await this.#ask(`You are independent language reviewer ${reviewer}. Answer with JSON only.`, prompt);
    return out ? { reviewer, verdict: out.verdict === "pass" ? "pass" : "fail", notes: out.notes ?? "" } : null;
  }
  async proposeTraps({ lang, langCfg, count, avoid }) {
    const prompt = fillPrompt("pronunciation-traps.md", { ...promptVars({ lang, type: "pronunciation" }, langCfg, this.cfg), count, avoid: avoid.join(", ") || "none" });
    const out = await this.#ask("You propose pronunciation traps. Answer with JSON only.", prompt);
    return Array.isArray(out) ? out : [];
  }
}

export function parseJsonLoose(text) {
  const t = String(text ?? "").trim().replace(/^```(?:json)?\s*/i, "").replace(/```\s*$/, "");
  try {
    return JSON.parse(t);
  } catch {
    const m = /[[{][\s\S]*[\]}]/.exec(t);
    if (!m) return null;
    try { return JSON.parse(m[0]); } catch { return null; }
  }
}

export function makeLlm(name, { cfg, langCfgs, dir, env } = {}) {
  if (name === "mock") return new MockLlm();
  if (name === "file") return new FileLlm({ dir });
  if (name === "anthropic") return new AnthropicLlm({ cfg, langCfgs, env });
  throw new Error(`unknown llm adapter ${name}`);
}

/**
 * Runs the independent reviews. Passed only when `required` DISTINCT reviewers say pass.
 * Returns {status: "passed"|"failed"|"pending", reviews}.
 */
export async function languageCheck(find, pitch, llm, required) {
  const names = [...new Set(llm.reviewers ?? [])];
  const reviews = [];
  for (const name of names) {
    const r = await llm.review(name, find, pitch);
    if (r) reviews.push({ reviewer: name, verdict: r.verdict === "pass" ? "pass" : "fail", notes: r.notes ?? "" });
  }
  if (reviews.some((r) => r.verdict === "fail")) return { status: "failed", reviews };
  const passes = new Set(reviews.filter((r) => r.verdict === "pass").map((r) => r.reviewer));
  if (passes.size >= required) return { status: "passed", reviews };
  return { status: "pending", reviews };
}
