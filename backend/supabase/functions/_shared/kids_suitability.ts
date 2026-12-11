// kids_suitability.ts — the Okiri Kids suitability judge and the review record every pack carries
// (docs/okiri-kids-spec.md §3.2: language judge → kids suitability judge → an adult human check; children never
// see an unchecked item). It judges OUR content (a KidsContent-<lang>.json pack) before publication. It never sees
// anything from a child or a device.
//
// Two layers, both recorded in the review report:
//   1. Rules (deterministic, always run): sources on every item, a topic allowlist for word categories, denylists for
//      fear / violence / romance / brands / ads / calls to action (English glosses, fox lines and target text), and
//      reading level by band (word, sentence and line lengths; no sentences for 4–6).
//   2. The model judge (optional, `judge` task of the shared LlmClient): reads the item texts and answers JSON only.
//      A model failure flags the pack as "unjudged"; it never passes it.
// Then a human: the report's `human` block is filled in by a reviewer (backend/tools/kids/judge_kids_pack.ts writes the
// report into ios/tools/kids/review/, the review queue; publish_kids_pack.ts refuses a pack without an approved report).

import type { LlmClient } from "./llm.ts";
import { extractJson } from "./llm.ts";

export const KIDS_REVIEW_SCHEMA = 1;

export type KidsBand = "4-6" | "7-9" | "10-12";

export interface KidsPackText {
  language: string;
  packVersion: string;
  words: { id: string; target: string; english: string; category: string; minBand: KidsBand; source?: { title?: string; licence?: string } }[];
  sentences: { id: string; target: string; english: string; minBand: KidsBand; source?: { title?: string; licence?: string } }[];
  rhymes: { id: string; title: string; kind: string; minBand: KidsBand; lines: { text: string; english?: string | null }[]; source?: { title?: string; licence?: string } }[];
  foxLines: { id: string; text: string }[];
  commands?: { id: string; target: string; english: string; minBand: KidsBand; source?: { title?: string; licence?: string } }[];
}

export interface KidsJudgeFlag {
  itemId: string;
  rule: string;
  detail: string;
}

export interface KidsJudgeLayer {
  verdict: "pass" | "flag" | "unjudged";
  flags: KidsJudgeFlag[];
  /** Items the layer looked at. */
  items: number;
  model?: string;
}

export interface KidsReviewReport {
  schemaVersion: number;
  language: string;
  packVersion: string;
  judgedAt: string;
  rules: KidsJudgeLayer;
  llm: KidsJudgeLayer | null;
  human: { status: "pending" | "approved" | "rejected"; reviewer?: string; on?: string; note?: string };
}

/** Word categories a Kids pack may use (spec §4.7 kid vocabulary). Anything else is flagged for the reviewer. */
export const KIDS_TOPIC_ALLOWLIST = new Set([
  "actions", "animals", "body", "clothes", "colors", "describing", "directions", "family", "feelings", "food", "greetings",
  "home", "nature", "numbers", "places", "school", "shapes", "things", "toys", "transport", "weather",
]);

/** Fear, violence, romance, money, illness, brands, ads and calls to action: whole words, lower case. */
export const KIDS_DENY_EN = new Set([
  "kill", "killed", "die", "died", "dead", "death", "murder", "gun", "guns", "weapon", "knife", "blood", "war", "monster",
  "ghost", "scary", "afraid", "nightmare", "beer", "wine", "alcohol", "drunk", "cigarette", "smoke", "money", "cash", "price",
  "pay", "buy", "bank", "cost", "pain", "hurt", "sick", "ill", "hospital", "doctor", "medicine", "kiss", "boyfriend",
  "girlfriend", "sexy", "subscribe", "download", "follow", "share", "like us", "hurry", "one more", "streak", "lose", "lost",
  "upgrade", "ad", "ads", "advert", "sponsor", "youtube", "tiktok", "instagram", "disney", "nike", "lego", "mcdonald",
  "coca", "pepsi", "barbie", "pokemon", "minecraft", "roblox", "fortnite",
]);
export const KIDS_DENY_TARGET = new Set([
  "vin", "bière", "alcool", "argent", "euros", "mal", "malade", "hôpital", "médecin", "mort", "tuer", "fusil", "bisou",
  "peur", "monstre", "fantôme", "sang", "guerre", "prix", "coûte", "acheter",
]);

/** Reading level by band: the longest item a band may be given (spec §5.3). */
export const KIDS_LEVEL_LIMITS: Record<KidsBand, { wordTokens: number; sentenceWords: number | null; lineWords: number }> = {
  "4-6": { wordTokens: 3, sentenceWords: null, lineWords: 10 },
  "7-9": { wordTokens: 3, sentenceWords: 7, lineWords: 12 },
  "10-12": { wordTokens: 4, sentenceWords: 10, lineWords: 14 },
};
export const KIDS_FOX_LINE_MAX_WORDS = 12;

const PUNCT = /[^\p{L}\p{M}\p{N}\s'’-]/gu;

export function kidsTokens(text: string): string[] {
  return text.toLowerCase().replace(/[’']/g, " ").replace(PUNCT, " ").split(/\s+/).filter(Boolean);
}

/** Articles and linking words that don't count towards a word's length ("la salle de bains" is 2 content tokens). */
const FUNCTION_TOKENS = new Set(["le", "la", "les", "l", "un", "une", "des", "de", "d", "du", "the", "a", "an", "of"]);

export function kidsContentTokens(text: string): string[] {
  return kidsTokens(text).filter((t) => !FUNCTION_TOKENS.has(t));
}

function denied(text: string, deny: Set<string>): string[] {
  const toks = kidsTokens(text);
  const hits = toks.filter((t) => deny.has(t));
  for (const phrase of deny) if (phrase.includes(" ") && text.toLowerCase().includes(phrase)) hits.push(phrase);
  return hits;
}

function hasSource(item: { source?: { title?: string; licence?: string } }): boolean {
  return Boolean(item.source?.title && item.source?.licence);
}

/** Layer 1: the rules. Deterministic; the same pack always gets the same flags. */
export function judgeKidsPackRules(pack: KidsPackText): KidsJudgeLayer {
  const flags: KidsJudgeFlag[] = [];
  const flag = (itemId: string, rule: string, detail: string) => flags.push({ itemId, rule, detail });
  let items = 0;
  for (const w of pack.words) {
    items++;
    if (!hasSource(w)) flag(w.id, "source", "no source");
    if (!KIDS_TOPIC_ALLOWLIST.has(w.category)) flag(w.id, "topic", `category '${w.category}' is not on the Kids allowlist`);
    for (const h of denied(w.english, KIDS_DENY_EN)) flag(w.id, "deny", `english '${h}'`);
    for (const h of denied(w.target, KIDS_DENY_TARGET)) flag(w.id, "deny", `target '${h}'`);
    const limit = KIDS_LEVEL_LIMITS[w.minBand];
    if (!limit) flag(w.id, "band", `unknown band '${w.minBand}'`);
    else if (kidsContentTokens(w.target).length > limit.wordTokens) flag(w.id, "level", `${kidsContentTokens(w.target).length} content tokens for ${w.minBand}`);
  }
  for (const s of [...pack.sentences, ...(pack.commands ?? [])]) {
    items++;
    if (!hasSource(s)) flag(s.id, "source", "no source");
    for (const h of denied(s.english, KIDS_DENY_EN)) flag(s.id, "deny", `english '${h}'`);
    for (const h of denied(s.target, KIDS_DENY_TARGET)) flag(s.id, "deny", `target '${h}'`);
    const limit = KIDS_LEVEL_LIMITS[s.minBand];
    if (!limit) flag(s.id, "band", `unknown band '${s.minBand}'`);
    else if (limit.sentenceWords === null) flag(s.id, "level", `a sentence for ${s.minBand} (pre-readers get words only)`);
    else if (kidsTokens(s.target).length > limit.sentenceWords) flag(s.id, "level", `${kidsTokens(s.target).length} words for ${s.minBand}`);
  }
  for (const r of pack.rhymes) {
    items++;
    if (!hasSource(r)) flag(r.id, "source", "no source");
    const limit = KIDS_LEVEL_LIMITS[r.minBand];
    if (!limit) flag(r.id, "band", `unknown band '${r.minBand}'`);
    if (r.lines.length === 0) flag(r.id, "empty", "no lines");
    for (const [i, line] of r.lines.entries()) {
      if (!line.text.trim()) flag(r.id, "empty", `line ${i + 1} is empty`);
      for (const h of denied(line.text, KIDS_DENY_TARGET)) flag(r.id, "deny", `line ${i + 1} '${h}'`);
      if (line.english) for (const h of denied(line.english, KIDS_DENY_EN)) flag(r.id, "deny", `line ${i + 1} english '${h}'`);
      if (limit && kidsTokens(line.text).length > limit.lineWords) flag(r.id, "level", `line ${i + 1} has ${kidsTokens(line.text).length} words for ${r.minBand}`);
    }
  }
  for (const f of pack.foxLines) {
    items++;
    if (!f.text.trim()) flag(f.id, "empty", "empty fox line");
    if (kidsTokens(f.text).length > KIDS_FOX_LINE_MAX_WORDS) flag(f.id, "level", `${kidsTokens(f.text).length} words in a fox line`);
    for (const h of denied(f.text, KIDS_DENY_EN)) flag(f.id, "deny", `fox line '${h}'`);
    if (/https?:\/\/|www\./i.test(f.text)) flag(f.id, "link", "a web address in a fox line");
  }
  return { verdict: flags.length === 0 ? "pass" : "flag", flags, items };
}

// ---------------------------------------------------------------------------
// Layer 2: the model judge over our own text

/** The texts the model judges: one line per item, id first. English glosses are included so the judge can read them. */
export function kidsJudgeLines(pack: KidsPackText): { id: string; text: string }[] {
  return [
    ...pack.words.map((w) => ({ id: w.id, text: `word (${w.minBand}): ${w.target} = ${w.english}` })),
    ...pack.sentences.map((s) => ({ id: s.id, text: `sentence (${s.minBand}): ${s.target} = ${s.english}` })),
    ...(pack.commands ?? []).map((c) => ({ id: c.id, text: `command (${c.minBand}): ${c.target} = ${c.english}` })),
    ...pack.rhymes.map((r) => ({ id: r.id, text: `${r.kind} (${r.minBand}) "${r.title}": ${r.lines.map((l) => l.text).join(" / ")}` })),
    ...pack.foxLines.map((f) => ({ id: f.id, text: `fox line (English, spoken to the child): ${f.text}` })),
  ];
}

export function kidsSuitabilityPrompt(pack: KidsPackText, lines: { id: string; text: string }[]): { system: string; user: string } {
  return {
    system:
      "You check content for a children's language-learning app (ages 4 to 12). Every line below is one item: a word, " +
      "sentence, command, rhyme or the fox character's spoken line, with its age band. Flag an item if it contains or " +
      "suggests fear, violence, death, romance or sexuality, alcohol, drugs, money or shopping, illness or injury, " +
      "brands or products, advertising, a call to action (buy, subscribe, follow, share, hurry), pressure, shame or " +
      "comparison between children, or language too hard for the band (4-6 hear single words; 7-9 read short sentences; " +
      "10-12 read a little more). Nursery rhymes may be old-fashioned; flag only what a careful parent would object to. " +
      'Reply with JSON only: {"flags": [{"id": string, "reason": string}]}. An empty list means every item is suitable.',
    user: `Language: ${pack.language}. Pack ${pack.packVersion}.\n` + lines.map((l) => `${l.id}\t${l.text}`).join("\n"),
  };
}

export function parseKidsSuitabilityVerdict(text: string, known: Set<string>): KidsJudgeFlag[] | null {
  const json = extractJson(text);
  if (!json || !Array.isArray(json.flags)) return null;
  const flags: KidsJudgeFlag[] = [];
  for (const f of json.flags) {
    if (!f || typeof f !== "object") return null;
    const { id, reason } = f as Record<string, unknown>;
    if (typeof id !== "string" || typeof reason !== "string") return null;
    flags.push({ itemId: known.has(id) ? id : `unknown:${id}`, rule: "model", detail: reason.slice(0, 300) });
  }
  return flags;
}

/** Layer 2 as a call: at most `batch` items per request; a failed or unreadable reply makes the layer "unjudged". */
export async function judgeKidsPackWithModel(pack: KidsPackText, llm: LlmClient, batch = 120): Promise<KidsJudgeLayer> {
  const lines = kidsJudgeLines(pack);
  const known = new Set(lines.map((l) => l.id));
  const flags: KidsJudgeFlag[] = [];
  let model: string | undefined;
  for (let i = 0; i < lines.length; i += batch) {
    const slice = lines.slice(i, i + batch);
    const prompt = kidsSuitabilityPrompt(pack, slice);
    try {
      const res = await llm.complete({ task: "judge", system: prompt.system, user: prompt.user, json: true });
      model = res.model;
      const parsed = parseKidsSuitabilityVerdict(res.text, known);
      if (!parsed) return { verdict: "unjudged", flags: [{ itemId: "*", rule: "model", detail: "unreadable reply" }], items: lines.length, model };
      flags.push(...parsed);
    } catch (error) {
      return { verdict: "unjudged", flags: [{ itemId: "*", rule: "model", detail: error instanceof Error ? error.message : String(error) }], items: lines.length, model };
    }
  }
  return { verdict: flags.length === 0 ? "pass" : "flag", flags, items: lines.length, model };
}

// ---------------------------------------------------------------------------
// The review record

export async function judgeKidsPack(pack: KidsPackText, llm: LlmClient | null, now: () => number = Date.now): Promise<KidsReviewReport> {
  const rules = judgeKidsPackRules(pack);
  const model = llm ? await judgeKidsPackWithModel(pack, llm) : null;
  return {
    schemaVersion: KIDS_REVIEW_SCHEMA,
    language: pack.language,
    packVersion: pack.packVersion,
    judgedAt: new Date(now()).toISOString(),
    rules,
    llm: model,
    human: { status: "pending" },
  };
}

/** Why a pack may not be published yet (empty = it may). Both judges passed and an adult approved this exact version. */
export function kidsReviewBlockers(report: KidsReviewReport | null, pack: { language: string; packVersion: string }): string[] {
  if (!report) return ["no review report (run judge_kids_pack.ts, then have an adult review it)"];
  const why: string[] = [];
  if (report.schemaVersion !== KIDS_REVIEW_SCHEMA) why.push(`review schema ${report.schemaVersion}`);
  if (report.language !== pack.language || report.packVersion !== pack.packVersion) {
    why.push(`the report is for ${report.language} ${report.packVersion}, the pack is ${pack.language} ${pack.packVersion}`);
  }
  if (report.rules.verdict !== "pass") why.push(`rules: ${report.rules.verdict} (${report.rules.flags.length} flag(s))`);
  if (!report.llm) why.push("the model judge has not run");
  else if (report.llm.verdict !== "pass") why.push(`model judge: ${report.llm.verdict} (${report.llm.flags.length} flag(s))`);
  if (report.human.status !== "approved") why.push(`human review: ${report.human.status}`);
  else if (!report.human.reviewer?.trim() || !report.human.on) why.push("human approval needs a reviewer and a date");
  return why;
}
