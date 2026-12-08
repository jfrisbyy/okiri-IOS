// The comment drafter, behind the same adapters as the ideas package (ideas/llm.mjs):
//   mock       deterministic English placeholders, never calls out (dry runs and tests; refused live)
//   file       reads out/engage/llm/drafts.json written by the agent session from prompts/draft.md:
//                {"<target id>": {"options": [{text, lang, style, gloss_en, review_note}], "skip": null | "why"}}
//   anthropic  the ideas package's AnthropicLlm (official SDK, model and key from config ideas.llm)
// Code never writes target-language text: it comes only from the drafter and then passes the two
// independent language reviews.

import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { AnthropicLlm } from "../ideas/llm.mjs";
import { shortHash } from "../ideas/card.mjs";

const PROMPTS = path.join(path.dirname(fileURLToPath(import.meta.url)), "prompts");

export function fillDraftPrompt(vars) {
  const text = fs.readFileSync(path.join(PROMPTS, "draft.md"), "utf8");
  return text.replace(/\{\{(\w+)\}\}/g, (_, k) => (vars[k] == null ? "" : String(vars[k])));
}

/** What the drafter sees of a target: no internal fields, no scores. */
export function targetForPrompt(t) {
  return {
    id: t.id, platform: t.platform, category: t.category, source: t.source,
    post_text: t.text ?? null, title: t.title ?? null, published_at: t.published_at ?? null,
    asks_for_app_recommendations: !!t.asks_for_app_recs,
    note: t.link_kind === "search" ? "A clip the Scout found off-platform: the comment goes on the original TikTok post, which the owner finds by hand." : null,
  };
}

export function voiceForPrompt(v) {
  return {
    status: v.status, persona: v.persona, by_category: v.by_category, do: v.do, dont: v.dont,
    target_language_use: v.target_language_use, emoji: v.emoji,
    examples: (v.examples ?? []).map((e) => ({ text: e.text, category: e.category ?? null, why: e.why ?? null })),
    banned_phrases: v.banned_phrases,
  };
}

export function promptVars(t, voice, { langCfg = {}, count, maxChars }) {
  return {
    langName: langCfg.name ?? t.lang, handle: langCfg.handle ?? voice.account ?? "",
    voice: JSON.stringify(voiceForPrompt(voice), null, 1), target: JSON.stringify(targetForPrompt(t), null, 1),
    category: t.category, categoryGuide: voice.by_category?.[t.category] ?? "",
    count, maxChars, asksForRecs: t.asks_for_app_recs ? "this post does ask" : "this post does not",
  };
}

const WORDS = ["owl", "waiter", "croissant", "subtitles", "podcast", "streak", "verbs", "accent", "menu", "metro", "cafe", "playlist",
  "notebook", "flashcard", "sticker", "sunrise", "teacup", "keyboard", "pigeon", "umbrella", "bakery", "scooter", "lantern", "puzzle",
  "pancake", "satellite", "violin", "cactus", "harbor", "comet", "marble", "ladder", "meadow", "orbit", "pebble", "quilt", "rocket",
  "saddle", "tulip", "velvet", "walnut", "yogurt", "zipper", "anchor", "biscuit", "candle", "dolphin", "falcon", "glacier", "hammock"];
const STYLES = ["relatable", "dramatic", "hype"];

export class MockDrafter {
  name = "mock";
  async draft(t, _voice, { count = 3 } = {}) {
    const options = [];
    for (let i = 0; i < count; i++) {
      const h = shortHash(`${t.id}|${i}`);
      const words = [0, 2, 4, 6, 8].map((k) => WORDS[parseInt(h.slice(k, k + 2), 16) % WORDS.length]);
      const style = t.category === "learner_win" && i === 2 ? "hype" : STYLES[i % STYLES.length];
      options.push({ text: `[mock ${style}] ${words.join(" ")}`, lang: "en", style, gloss_en: null, review_note: null });
    }
    return { options, skip: null };
  }
}

export class FileDrafter {
  name = "file";
  constructor({ dir }) {
    const f = path.join(dir, "drafts.json");
    this.drafts = fs.existsSync(f) ? JSON.parse(fs.readFileSync(f, "utf8")) : {};
  }
  async draft(t) {
    return this.drafts[t.id] ?? null;
  }
}

export class AnthropicDrafter {
  name = "anthropic";
  constructor({ ideasCfg, langCfgs, env, client = null }) {
    this.langCfgs = langCfgs;
    this.llm = new AnthropicLlm({ cfg: ideasCfg, langCfgs, env, client });
  }
  async draft(t, voice, { count = 3, maxChars }) {
    const prompt = fillDraftPrompt(promptVars(t, voice, { langCfg: this.langCfgs[t.lang] ?? {}, count, maxChars }));
    return this.llm.complete("You draft short, funny brand comments for a language-learning account. Answer with JSON only.", prompt);
  }
}

export function makeDrafter(name, { ideasCfg, langCfgs, dir, env } = {}) {
  if (name === "mock") return new MockDrafter();
  if (name === "file") return new FileDrafter({ dir });
  if (name === "anthropic") return new AnthropicDrafter({ ideasCfg, langCfgs, env });
  throw new Error(`unknown drafter adapter ${name}`);
}

/** Cleans a drafter answer: at most `count` options with text, a declared language and a style. */
export function normaliseDraft(raw, count) {
  if (!raw || typeof raw !== "object") return null;
  if (raw.skip) return { skip: String(raw.skip), options: [] };
  const options = (Array.isArray(raw.options) ? raw.options : [])
    .filter((o) => o && typeof o.text === "string" && o.text.trim())
    .slice(0, count)
    .map((o) => ({
      text: o.text.trim(), lang: ["en", "target", "mixed"].includes(o.lang) ? o.lang : "mixed",
      style: o.style ? String(o.style).slice(0, 40) : null, gloss_en: o.gloss_en ?? null, review_note: o.review_note ?? null,
    }));
  return { skip: null, options };
}
