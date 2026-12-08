// Page generation: plan the day (quota × topics), build one prompt per page from
// site/prompts/, get a draft from an adapter, validate it, and save it as status "draft" with
// its author review. Nothing here writes target-language text: drafts come from the adapter
// and must pass the gate (quality + two language reviews) before they publish.
//
// Topic sources, in order (config site.generation.sources):
//   questions  unanswered "How do you say…?" searches (store site/questions)
//   social     the language's video groups (content/<lang>/<nn-type>/script.json): one teaching
//              moment, many uses, so each group can become several page types
//   backlog    evergreen, low-risk idea cards (state/ideas/ideas.jsonl, read only)
//
// Adapters (config site.generation.adapter or --adapter):
//   mock       skeleton pages full of [PLACEHOLDER] text: the pipeline runs end to end, nothing passes
//   file       <dir>/<order id>.json written by the agent session running the social-site skill
//              (plus <dir>/<order id>.review.md, the author's accuracy table)
//   anthropic  @anthropic-ai/sdk (install it first); key from the env var site.generation.key_env
import fs from "node:fs";
import path from "node:path";
import { MARKETING_DIR, SITE_DIR, langSlug } from "./config.mjs";
import { loadPages, savePage, validatePage } from "./model.mjs";
import { quotaFor } from "./quota.mjs";
import { unanswered } from "./questions.mjs";
import { firstDay } from "./publish.mjs";
import { slugify } from "./util.mjs";

const PROMPTS = path.join(SITE_DIR, "prompts");

/** Which page types one social video type can feed. */
export const FROM_SOCIAL = {
  story: ["discover", "teacher", "word"], phrase: ["ways", "grammar", "word"], viral: ["clip", "word", "culture", "grammar"],
  understand: ["clip", "word", "scenario"], song: ["word", "culture"], dub: ["clip", "scenario"], sports: ["clip", "discover"],
  pronunciation: ["quiz", "word"], news: [],
};

export function fillPrompt(name, vars) {
  const text = fs.readFileSync(path.join(PROMPTS, name), "utf8");
  return text.replace(/\{\{(\w+)\}\}/g, (_, k) => (vars[k] == null ? "" : String(vars[k])));
}

export function socialGroups(lang, base = MARKETING_DIR) {
  const dir = path.join(base, "content", lang);
  if (!fs.existsSync(dir)) return [];
  return fs.readdirSync(dir).sort().filter((d) => fs.existsSync(path.join(dir, d, "script.json"))).map((d) => {
    const s = JSON.parse(fs.readFileSync(path.join(dir, d, "script.json"), "utf8"));
    return { group: `${lang}-${d}`, type: s.type, title: s.title, teaching_moment: s.teaching_moment, review: [`content/${lang}/${d}/script.json`, `content/${lang}/${d}/REVIEW.md`] };
  });
}

export function backlogIdeas(lang, base = MARKETING_DIR) {
  const f = path.join(base, "state", "ideas", "ideas.jsonl");
  if (!fs.existsSync(f)) return [];
  return fs.readFileSync(f, "utf8").split("\n").filter(Boolean).map((l) => JSON.parse(l))
    .filter((c) => c.lang === lang && c.freshness === "evergreen" && !(c.sensitivity ?? []).length && c.language_check?.status === "passed");
}

/**
 * planDay → {day, quota, orders: [{id, lang, type, topic, source, group, review, prompt}]}
 * Orders never repeat a (group, type) pair that already has a page, nor a question already answered.
 */
export async function planDay({ cfg, lang, langCfg, day, store, dir, base = MARKETING_DIR }) {
  const site = cfg.site;
  const quota = quotaFor(site.quota, await firstDay(store, lang), day);
  const pages = loadPages(dir);
  const have = new Set(pages.map((p) => `${p.group}|${p.type}`));
  const topics = [];
  for (const src of site.generation.sources) {
    if (src === "questions") for (const q of await unanswered(store, lang, { min: site.search.questions_min_count, limit: 40 })) topics.push({ source: "questions", types: ["ways", "word", "grammar"], topic: `How do you say “${q.q}”? (asked ${q.count}×)`, group: null, review: [] });
    if (src === "social") for (const g of socialGroups(lang, base)) topics.push({ source: "social", types: FROM_SOCIAL[g.type] ?? [], topic: `${g.title}: ${g.teaching_moment}`, group: g.group, review: g.review });
    if (src === "backlog") for (const c of backlogIdeas(lang, base)) topics.push({ source: "backlog", types: FROM_SOCIAL[c.type] ?? [], topic: c.teaching_moment, group: c.id, review: [] });
  }
  const orders = [];
  for (const [type, n] of Object.entries(quota.mix)) {
    let made = 0;
    if (type === "game") {
      orders.push(order({ type, topic: `Daily game for ${day}: one word from reviewed content, 4–8 letters`, source: "rotation", group: null, review: [] }));
      continue;
    }
    for (const t of topics) {
      if (made >= n) break;
      if (!t.types.includes(type) || (t.group && have.has(`${t.group}|${type}`))) continue;
      orders.push(order({ type, ...t }));
      if (t.group) have.add(`${t.group}|${type}`);
      made++;
    }
    for (; made < n; made++) orders.push(order({ type, topic: `Evergreen ${type} topic of your choice for ${langCfg.name} learners (not already on the site)`, source: "evergreen", group: null, review: [] }));
  }
  function order(o) {
    const id = `${lang}-${day}-${o.type}-${String(orders.filter((x) => x.type === o.type).length + 1).padStart(2, "0")}`;
    const prompt = buildPrompt({ cfg, langCfg, type: o.type, topic: o.topic, day, existing: pages.filter((p) => p.type === o.type).map((p) => p.title) });
    return { id, lang, type: o.type, topic: o.topic, source: o.source, group: o.group, review: o.review, prompt };
  }
  return { day, lang, quota, orders };
}

export function buildPrompt({ cfg, langCfg, type, topic, day, existing = [] }) {
  const site = cfg.site;
  const t = site.quality.types[type] ?? {};
  const vars = {
    langName: langCfg.name, langCode: langCfg.lang, standard: langCfg.standard ?? `standard ${langCfg.name}`, audience: langCfg.audience ?? "English speakers",
    type, topic, day, marker: site.quality.placeholder_marker, levels: site.levels.join(", "), registers: site.registers.join(", "),
    minimums: JSON.stringify(t), existing: existing.slice(0, 40).join(" | ") || "none",
  };
  return `${fillPrompt("_common.md", vars)}\n\n${fillPrompt(`${type}.md`, vars)}`;
}

// ---------------------------------------------------------------- adapters

const PH = (m, s) => `${m} ${s}`;

/** Skeletons: valid structure, placeholder text everywhere, so the mock pipeline runs but never publishes. */
export function skeleton(type, m, day) {
  const s = (x) => PH(m, x);
  const pair = () => ({ t: s("target"), en: s("English") });
  const q = () => ({ q_en: s("question"), choices: [{ en: s("a") }, { en: s("b") }], answer: 0 });
  switch (type) {
    case "discover": return { summary_en: s("summary"), images: [], levels: [{ level: "A2", audio: null, paragraphs: [[pair()]] }], words: [pair()], quiz: [q()] };
    case "ways": return { intro_en: s("intro"), ways: [{ ...pair(), register: "casual", audio: null, example: pair() }], mistakes: [{ wrong: s("wrong"), right: s("right"), why_en: s("why") }], faq: [{ q_en: s("q"), a_en: s("a") }] };
    case "word": return { term: s("term"), gloss_en: s("gloss"), senses: [{ meaning_en: s("meaning"), examples: [pair()] }], quiz: [q()] };
    case "scenario": return { setting_en: s("setting"), dialogue: [{ speaker: "A", ...pair(), audio: null }], phrases: [pair()], quiz: [q()] };
    case "clip": return { intro_en: s("intro"), lines: [{ at: 0, ...pair(), note_en: s("note") }] };
    case "grammar": return { rule_en: s("rule"), pairs: [{ textbook: s("textbook"), real: s("real"), en: s("English") }], examples: [pair()], quiz: [q()] };
    case "culture": return { intro_en: s("intro"), sections: [{ heading: s("heading"), body_en: [s("body")], examples: [pair()] }] };
    case "game": return { day, number: 0, answer: s("word"), hint_en: s("clue"), max_guesses: 6 };
    case "quiz": return { kind: "personality", questions: [{ q_en: s("question"), choices: [{ en: s("a"), result: "a" }] }], results: { a: { title_en: s("result") } } };
    case "teacher": return { audience_en: s("audience"), vocab: [pair()], exercises: [{ kind: "gap", instructions_en: s("instructions"), items: [{ t: s("item ___"), answer: s("answer") }] }] };
    case "data": return { headline_en: s("headline"), stats: [{ label_en: s("label"), value: s("value") }], body_en: [s("body")] };
    default: throw new Error(`unknown type ${type}`);
  }
}

export class MockAdapter {
  constructor(cfg) { this.marker = cfg.site.quality.placeholder_marker; }
  async draft(order) {
    const m = this.marker;
    return { page: { title: PH(m, `${order.type} page`), description: PH(m, "description"), slug: slugify(`${order.type}-${order.id}`), questions: [], body: skeleton(order.type, m, order.id.slice(order.lang.length + 1, order.lang.length + 11)) }, review_md: null };
  }
}

export class FileAdapter {
  constructor(dir) { this.dir = dir; }
  async draft(order) {
    const f = path.join(this.dir, `${order.id}.json`);
    if (!fs.existsSync(f)) return null;
    const md = path.join(this.dir, `${order.id}.review.md`);
    const j = JSON.parse(fs.readFileSync(f, "utf8"));
    return { page: j.page ?? j, review_md: j.review_md ?? (fs.existsSync(md) ? fs.readFileSync(md, "utf8") : null) };
  }
}

export class AnthropicAdapter {
  constructor(cfg, { env = process.env, client = null } = {}) { this.g = cfg.site.generation; this.env = env; this.client = client; }
  async #client() {
    if (this.client) return this.client;
    if (!this.env[this.g.key_env]) throw new Error(`env ${this.g.key_env} is not set`);
    let Anthropic;
    try { ({ default: Anthropic } = await import("@anthropic-ai/sdk")); } catch { throw new Error("the anthropic adapter needs @anthropic-ai/sdk: cd marketing && npm install @anthropic-ai/sdk"); }
    this.client = new Anthropic({ apiKey: this.env[this.g.key_env] });
    return this.client;
  }
  async draft(order) {
    const client = await this.#client();
    const res = await client.beta.messages.create({
      model: this.g.model, max_tokens: this.g.max_tokens,
      betas: ["server-side-fallback-2026-07-01"], fallbacks: "default",
      output_config: { effort: this.g.effort },
      system: "You write substantial, accurate language-learning web pages for Okiri. Answer with one JSON object only.",
      messages: [{ role: "user", content: order.prompt }],
    });
    if (res.stop_reason === "refusal") return null;
    const text = res.content.filter((b) => b.type === "text").map((b) => b.text).join("");
    const out = parseJsonLoose(text);
    return out?.page ? { page: out.page, review_md: out.review_md ?? null } : null;
  }
}

export function parseJsonLoose(text) {
  const t = String(text ?? "").trim().replace(/^```(?:json)?\s*/i, "").replace(/```\s*$/, "");
  try { return JSON.parse(t); } catch { const m = /\{[\s\S]*\}/.exec(t); try { return m ? JSON.parse(m[0]) : null; } catch { return null; } }
}

export function makeAdapter(name, cfg, { dir, env } = {}) {
  if (name === "mock") return new MockAdapter(cfg);
  if (name === "file") return new FileAdapter(dir);
  if (name === "anthropic") return new AnthropicAdapter(cfg, { env });
  throw new Error(`unknown adapter ${name}`);
}

/** Runs the orders through an adapter and saves valid drafts (status draft) with their review file. */
export async function draftOrders({ plan, adapter, dir, langCfg, now = new Date() }) {
  const saved = [], skipped = [];
  const existing = loadPages(dir);
  for (const o of plan.orders) {
    const d = await adapter.draft(o);
    if (!d?.page) { skipped.push({ id: o.id, why: "no draft" }); continue; }
    const page = { ...d.page, id: d.page.id ?? `${o.lang}-${o.type}-${slugify(d.page.slug ?? d.page.title).slice(0, 50)}`, lang: o.lang, type: o.type, status: "draft", updated: plan.day, published_on: null, group: o.group ?? d.page.group ?? null, order: o.id, source: o.source };
    page.slug = page.slug ?? slugify(page.title);
    if (o.type === "game") page.body = { ...page.body, day: page.body?.day && /^\d{4}-/.test(page.body.day) ? page.body.day : plan.day };
    if (existing.some((p) => p.id === page.id)) { skipped.push({ id: o.id, why: `page ${page.id} exists` }); continue; }
    const review = [...(o.review ?? [])];
    if (d.review_md) {
      const rel = path.relative(MARKETING_DIR, path.join(dir, "reviews", `${page.id}.md`));
      fs.mkdirSync(path.join(dir, "reviews"), { recursive: true });
      fs.writeFileSync(path.join(MARKETING_DIR, rel), d.review_md);
      review.push(rel);
    }
    page.review = review;
    const errs = validatePage(page);
    if (errs.length) { skipped.push({ id: o.id, why: errs.join("; ") }); continue; }
    savePage(dir, page);
    existing.push(page);
    saved.push(page.id);
  }
  return { saved, skipped, lang: langCfg.lang, folder: langSlug(langCfg) };
}
