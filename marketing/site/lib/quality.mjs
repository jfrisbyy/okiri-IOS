// Quality gate for site pages: minimum substance per page type (no thin pages), no
// placeholder text, duplicates within the language, the sensitive-topic lists (never-auto and
// block, shared with marketing/checks), sources where facts are claimed, and traceability:
// every target-language line must trace to a reviewed source until two live reviews have
// read the page.
import fs from "node:fs";
import path from "node:path";
import { MARKETING_DIR } from "./config.mjs";
import { allStrings, metrics, pageTexts, validatePage } from "./model.mjs";
import { hash, normWords, walkStrings } from "./util.mjs";

const THRESHOLDS = {
  discover: [["levels", "min_levels"], ["min_sentences_per_level", "min_sentences_per_level"], ["word_list", "min_word_list"], ["quiz", "min_quiz"]],
  ways: [["ways", "min_ways"], ["registers", "min_registers"], ["mistakes", "min_mistakes"], ["faq", "min_faq"]],
  word: [["senses", "min_senses"], ["examples", "min_examples"], ["quiz", "min_quiz"]],
  scenario: [["dialogue", "min_dialogue"], ["phrases", "min_phrases"], ["quiz", "min_quiz"]],
  clip: [["lines", "min_lines"], ["notes", "min_notes"]],
  grammar: [["pairs", "min_pairs"], ["examples", "min_examples"], ["quiz", "min_quiz"]],
  culture: [["sections", "min_sections"], ["examples", "min_examples"], ["sources", "min_sources"]],
  teacher: [["vocab", "min_vocab"], ["exercises", "min_exercises"], ["min_items", "min_items"]],
  data: [["stats", "min_stats"], ["sources", "min_sources"]],
};
const QUIZ_KIND = { personality: [["questions", "min_questions"], ["results", "min_results"]], cognates: [["cognates", "min_words"]], accent: [["clips", "min_clips"]], names: [["names", "min_names"]] };

/** Normalised word shingles of a page's content, for the near-duplicate check. */
export function shingles(page, n = 3) {
  const words = normWords(allStrings(page).join(" ")).split(" ").filter(Boolean);
  const out = new Set();
  for (let i = 0; i + n <= words.length; i++) out.add(words.slice(i, i + n).join(" "));
  return out;
}

export function jaccard(a, b) {
  if (!a.size || !b.size) return 0;
  let inter = 0;
  for (const x of a) if (b.has(x)) inter++;
  return inter / (a.size + b.size - inter);
}

export function fingerprint(page) {
  return hash(normWords(allStrings(page).join(" ")), 16);
}

/** Text of the reviewed sources a page names in `review` (REVIEW.md, script.json), normalised. */
export function reviewCorpus(page, base = MARKETING_DIR) {
  const parts = [];
  for (const rel of page.review ?? []) {
    const f = path.resolve(base, rel);
    if (!f.startsWith(base) || !fs.existsSync(f)) continue;
    const text = fs.readFileSync(f, "utf8");
    if (f.endsWith(".json")) {
      for (const [, s] of walkStrings(JSON.parse(text))) parts.push(s);
    } else parts.push(text);
  }
  return ` ${parts.map((p) => normWords(p.replace(/\*\*/g, ""))).join(" | ")} `;
}

/** Target-language lines (split at clause punctuation and gaps) not found in the reviewed sources. */
export function untraced(page, marker, base = MARKETING_DIR) {
  const corpus = reviewCorpus(page, base);
  const out = [];
  for (const t of pageTexts(page)) {
    if (t.lang !== "target" || t.text.startsWith(marker)) continue;
    const pieces = t.text.split(/_{3,}|[,.;:!?…«»"“”()\[\]]+/).map((s) => normWords(s)).filter(Boolean);
    if (pieces.some((p) => !corpus.includes(` ${p} `) && !corpus.includes(` ${p}`) && !corpus.includes(`${p} `))) out.push(t);
  }
  return out;
}

export function classifyTopics(page, sensitivity, langCfg) {
  const english = ` ${normWords(pageTexts(page).filter((t) => t.lang === "en").map((t) => t.text).join(" "))} `;
  const target = ` ${normWords(pageTexts(page).filter((t) => t.lang === "target").map((t) => t.text).join(" "))} `;
  const topics = new Map();
  for (const [topic, words] of Object.entries(sensitivity.keywords ?? {})) {
    const w = words.find((k) => english.includes(` ${normWords(k)} `));
    if (w) topics.set(topic, w);
  }
  for (const [topic, words] of Object.entries(langCfg?.sensitive_terms ?? {})) {
    const w = words.find((k) => target.includes(` ${normWords(k)} `));
    if (w && !topics.has(topic)) topics.set(topic, w);
  }
  return topics;
}

/**
 * qualityGate(page, {cfg, siblings, langCfg}) → {status, reasons, warnings, metrics, topics,
 *   owner_review_required, untraced, fingerprint}
 *   siblings  other pages of the same language (published and candidates) for duplicates
 */
export function qualityGate(page, { cfg, siblings = [], langCfg = {}, base = MARKETING_DIR }) {
  const q = cfg.site.quality;
  const marker = q.placeholder_marker;
  const reasons = [...validatePage(page)];
  const warnings = [];
  if (reasons.length) return { status: "fail", reasons, warnings, metrics: {}, topics: [], owner_review_required: false, untraced: [], fingerprint: null };

  // placeholders
  const ph = [...walkStrings({ title: page.title, description: page.description, body: page.body, glossary: page.glossary ?? {}, sources: page.sources ?? [] })].filter(([, s]) => s.startsWith(marker));
  if (ph.length) reasons.push(`placeholder text in ${ph.length} field(s): ${ph.slice(0, 4).map(([p]) => p).join(", ")}${ph.length > 4 ? ", …" : ""}`);

  // substance
  const m = metrics(page);
  const t = q.types[page.type] ?? {};
  if (m.words < (t.min_words ?? 0)) reasons.push(`thin page: ${m.words} words, needs ${t.min_words}`);
  const rules = page.type === "quiz" ? QUIZ_KIND[m.kind] ?? [] : THRESHOLDS[page.type] ?? [];
  const tq = page.type === "quiz" ? t[m.kind] ?? {} : t;
  if (page.type === "quiz" && !QUIZ_KIND[m.kind]) reasons.push(`unknown quiz kind ${m.kind}`);
  for (const [metric, key] of rules) {
    if (tq[key] != null && (m[metric] ?? 0) < tq[key]) reasons.push(`${metric}: ${m[metric] ?? 0}, needs ${tq[key]}`);
  }
  if (page.type === "ways" && m.ways > (t.max_ways ?? Infinity)) reasons.push(`ways: ${m.ways}, at most ${t.max_ways}`);
  if (page.type === "ways" && !m.examples_ok) reasons.push("every way needs an example");
  if (page.type === "discover" && t.need_image_credit && !m.image_credit) reasons.push("discover articles need real images with credit and licence");
  if (page.type === "clip" && t.need_video && !m.video) reasons.push("clip breakdowns need the embedded video");
  if (page.type === "game") {
    const [lo, hi] = t.answer_len ?? [4, 8];
    if (m.answer_len < lo || m.answer_len > hi) reasons.push(`game answer length ${m.answer_len}, needs ${lo}-${hi}`);
    if (t.need_hint && !m.hint) reasons.push("game needs an English clue");
  }
  if ("audio" in m && !m.audio) (q.require_audio ? reasons : warnings).push("no audio recorded yet");
  if (page.type === "discover" && !(page.video?.id || page.video?.src)) warnings.push("no video embedded yet");
  if (page.title.length > q.title_max) warnings.push(`title ${page.title.length} chars (search shows about ${q.title_max})`);
  if (page.description.length > q.description_max) warnings.push(`description ${page.description.length} chars (max ${q.description_max})`);

  // duplicates in the same language
  const fp = fingerprint(page);
  const sh = shingles(page, q.shingle);
  for (const s of siblings) {
    if (s.id === page.id || s.lang !== page.lang || s.status === "retired") continue;
    if (s.slug === page.slug && s.type === page.type) reasons.push(`duplicate slug with ${s.id}`);
    else if (normWords(s.title) === normWords(page.title)) reasons.push(`duplicate title with ${s.id}`);
    else if (fingerprint(s) === fp) reasons.push(`identical content to ${s.id}`);
    else {
      const j = jaccard(sh, shingles(s, q.shingle));
      if (j >= q.duplicate_jaccard) reasons.push(`near-duplicate of ${s.id} (overlap ${j.toFixed(2)})`);
    }
    if (page.type === "game" && s.type === "game" && normWords(s.body?.answer) === normWords(page.body?.answer)) warnings.push(`same game answer as ${s.id}`);
  }

  // sensitive topics: block fails, never-auto needs the owner
  const topics = classifyTopics(page, cfg.sensitivity, langCfg);
  const blocked = [...topics.keys()].filter((x) => (cfg.sensitivity.block ?? []).includes(x));
  if (blocked.length) reasons.push(`blocked topic: ${blocked.map((x) => `${x} ("${topics.get(x)}")`).join(", ")}`);
  const neverAuto = [...topics.keys()].filter((x) => (cfg.sensitivity.never_auto ?? []).includes(x));
  const owner = neverAuto.length > 0 || (q.never_auto_types ?? []).includes(page.type);
  if (owner) warnings.push(`owner review required: ${neverAuto.map((x) => `${x} ("${topics.get(x)}")`).join(", ") || `type ${page.type}`}`);

  // traceability of target-language text
  const un = untraced(page, marker, base);
  if (!(page.review ?? []).length && pageTexts(page).some((x) => x.lang === "target" && !x.text.startsWith(marker))) warnings.push("no reviewed source named (review: [...]): only live reviews can pass its target-language text");

  return { status: reasons.length ? "fail" : "pass", reasons, warnings, metrics: m, topics: [...topics.keys()], owner_review_required: owner, untraced: un.map((x) => ({ where: x.where, text: x.text })), fingerprint: fp };
}
