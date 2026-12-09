// speak_contract.ts — the speaking engine's wire contracts (SE-0, wave 2). Pure: no Deno or npm imports.
//
// One session shape for every recogniser (a live streaming provider, ElevenLabs Agents' post-call transcript, or the
// speech worker's chunks): indexed words with a language tag, a confidence, times and a state. The bridge and LLM
// span detection (speak-assist), the post-session analysis (speak-analyze), the recap card, the routing table and
// speak-transcribe's chunk results all live here. The fixtures under tests/fixtures/speak/ pin the bytes; the iOS
// twin is Models/SpeakSession.swift. Nothing here names a language: codes are data.

import { CEFR_BANDS } from "./config.ts";

export type LangTag = "t" | "n" | "u";
export type WordState = "volatile" | "final" | "unfinalised";
export type WordRange = [number, number];

export interface SpokenWordWire {
  i: number;
  w: string;
  l: LangTag;
  c: number | null;
  s: number;
  e: number;
  st: WordState;
  sourceLanguage?: string;
}

export type SpeakMode = "speech" | "writing" | "call";
export type SpeakActivity = "journal" | "kiriCall" | "scenario";
export type SpeakRoute = "elevenLabsAgent" | "ownPipeline" | "unavailable";
/** The transcript's writer: the agent platform, or one of the journal's three tiers (docs/speaking-engine-design.md §11). */
export type SpeakTier = "liveTagged" | "liveTarget" | "chunked";
export type SpeakRecogniser = "agent" | SpeakTier | "none";
export type SwitchKind = "word" | "phrase" | "grammar";
export type IssueType = "grammar" | "obligatory_context" | "wrong_word" | "register" | "unnatural" | "spelling";

export const SPEAK_MODES: readonly SpeakMode[] = ["speech", "writing", "call"];
export const SPEAK_ACTIVITIES: readonly SpeakActivity[] = ["journal", "kiriCall", "scenario"];
export const SPEAK_ROUTES: readonly SpeakRoute[] = ["elevenLabsAgent", "ownPipeline", "unavailable"];
export const SPEAK_TIERS: readonly SpeakTier[] = ["liveTagged", "liveTarget", "chunked"];
export const SWITCH_KINDS: readonly SwitchKind[] = ["word", "phrase", "grammar"];
export const ISSUE_TYPES: readonly IssueType[] = ["grammar", "obligatory_context", "wrong_word", "register", "unnatural", "spelling"];
const SEVERITIES = ["blocks_meaning", "noticeable", "minor"];
const LANG_TAGS: readonly string[] = ["t", "n", "u"];
const WORD_STATES: readonly string[] = ["volatile", "final", "unfinalised"];
const LANG_RE = /^[a-z]{2,3}$/;

type Obj = Record<string, unknown>;

function isObj(x: unknown): x is Obj {
  return typeof x === "object" && x !== null && !Array.isArray(x);
}
function isInt(x: unknown, min = 0): x is number {
  return typeof x === "number" && Number.isInteger(x) && x >= min;
}
function isNum(x: unknown): x is number {
  return typeof x === "number" && Number.isFinite(x);
}
function isUnit(x: unknown): x is number {
  return isNum(x) && x >= 0 && x <= 1;
}
function isStr(x: unknown): x is string {
  return typeof x === "string";
}
function isLanguageCode(x: unknown): x is string {
  return isStr(x) && LANG_RE.test(x);
}
function validSourceLanguage(x: Obj, target?: unknown, native?: unknown): boolean {
  return x.sourceLanguage === undefined ||
    (x.l === "u" && isLanguageCode(x.sourceLanguage) && x.sourceLanguage !== target && x.sourceLanguage !== native);
}
function isNullOr<T>(x: unknown, check: (y: unknown) => y is T): boolean {
  return x === null || check(x);
}
export function isRange(x: unknown, wordCount?: number): x is WordRange {
  return Array.isArray(x) && x.length === 2 && isInt(x[0]) && isInt(x[1]) && x[0] <= x[1] &&
    (wordCount === undefined || x[1] < wordCount);
}
function isIntArray(x: unknown): x is number[] {
  return Array.isArray(x) && x.every((v) => isInt(v));
}
function isLex(x: unknown): boolean {
  return isObj(x) && isIntArray(x.lemmaIds) && Array.isArray(x.bands) && x.bands.length === x.lemmaIds.length &&
    x.bands.every((b) => isInt(b, 1) && (b as number) <= 8);
}

/** The words of a session or job: indices in order, a tag, a confidence (or null), times and a state. */
export function wordsProblems(words: unknown, where = "words"): string[] {
  if (!Array.isArray(words)) return [`${where}: not an array`];
  const out: string[] = [];
  words.forEach((w, k) => {
    if (!isObj(w)) return out.push(`${where}[${k}]: not an object`);
    if (w.i !== k) out.push(`${where}[${k}].i: must equal its position`);
    if (!isStr(w.w) || w.w.length === 0) out.push(`${where}[${k}].w: empty`);
    if (!LANG_TAGS.includes(w.l as string)) out.push(`${where}[${k}].l: not t|n|u`);
    if (!validSourceLanguage(w)) out.push(`${where}[${k}].sourceLanguage: malformed`);
    if (!isNullOr(w.c, isUnit)) out.push(`${where}[${k}].c: not 0…1 or null`);
    if (!isNum(w.s) || !isNum(w.e) || (w.e as number) < (w.s as number)) out.push(`${where}[${k}]: bad times`);
    if (!WORD_STATES.includes(w.st as string)) out.push(`${where}[${k}].st: unknown state`);
  });
  return out;
}

function sentencesProblems(sentences: unknown, wordCount: number): string[] {
  if (!Array.isArray(sentences)) return ["sentences: not an array"];
  let last = -1;
  const out: string[] = [];
  sentences.forEach((r, k) => {
    if (!isRange(r, wordCount)) return out.push(`sentences[${k}]: bad range`);
    if (r[0] <= last) out.push(`sentences[${k}]: overlaps or out of order`);
    last = r[1];
  });
  return out;
}

/** A speaking session (session_v1.json). */
export function sessionProblems(x: unknown, version: number): string[] {
  if (!isObj(x)) return ["session: not an object"];
  const out: string[] = [];
  if (x.v !== version) out.push("v: wrong contract version");
  if (!isStr(x.sessionId) || x.sessionId.length < 8) out.push("sessionId: missing");
  if (!isStr(x.language) || !LANG_RE.test(x.language)) out.push("language: not an ISO code");
  if (!isStr(x.nativeLanguage) || !LANG_RE.test(x.nativeLanguage)) out.push("nativeLanguage: not an ISO code");
  if (x.language === x.nativeLanguage) out.push("language and nativeLanguage must differ");
  if (!CEFR_BANDS.includes(x.level as never)) out.push("level: not a CEFR band");
  if (!SPEAK_MODES.includes(x.mode as SpeakMode)) out.push("mode: unknown");
  if (!SPEAK_ACTIVITIES.includes(x.activity as SpeakActivity)) out.push("activity: unknown");
  if (!SPEAK_ROUTES.includes(x.route as SpeakRoute)) out.push("route: unknown");
  if (!isStr(x.startedAt) || Number.isNaN(Date.parse(x.startedAt))) out.push("startedAt: not ISO 8601");
  if (x.endedAt !== null && (!isStr(x.endedAt) || Number.isNaN(Date.parse(x.endedAt)))) out.push("endedAt: not ISO 8601 or null");
  out.push(...wordsProblems(x.words));
  if (Array.isArray(x.words) && x.words.some((w) => isObj(w) && !validSourceLanguage(w, x.language, x.nativeLanguage))) {
    out.push("words: invalid source language for pair");
  }
  const n = Array.isArray(x.words) ? x.words.length : 0;
  out.push(...sentencesProblems(x.sentences, n));
  if (!Array.isArray(x.spans) || !x.spans.every((s) => isObj(s) && LANG_TAGS.includes(s.l as string) && isRange(s.at, n) &&
    validSourceLanguage(s, x.language, x.nativeLanguage) &&
    typeof s.ended === "boolean" && typeof s.checkTarget === "boolean")) out.push("spans: malformed");
  if (!Array.isArray(x.bridges) || !x.bridges.every((b) => isObj(b) && isNullOr(b.at, (r): r is WordRange => isRange(r, n)) &&
    isStr(b.span) && isStr(b.fragment) && isInt(b.replaceBefore) && (b.replaceBefore as number) <= 2 && isIntArray(b.lemmaIds) &&
    isNum(b.t))) out.push("bridges: malformed");
  if (!Array.isArray(x.turns) || !x.turns.every((t) => isObj(t) && (t.r === "agent" || t.r === "learner") &&
    isNullOr(t.text, isStr) && isNullOr(t.at, (r): r is WordRange => isRange(r, n)))) out.push("turns: malformed");
  if (!isNullOr(x.audioSeconds, isNum)) out.push("audioSeconds: not a number or null");
  return out;
}

/** A bridge request and response (assist_v1.json "bridge"). */
export function bridgeProblems(req: unknown, res: unknown, version: number, maxReplaceBefore = 2): string[] {
  const out: string[] = [];
  if (!isObj(req)) return ["bridge request: not an object"];
  if (req.v !== version || req.mode !== "bridge") out.push("bridge request: v or mode");
  for (const k of ["sessionId", "span", "before", "after"]) if (!isStr(req[k])) out.push(`bridge request.${k}: not a string`);
  if (!isIntArray(req.learningLemmaIds) || (req.learningLemmaIds as number[]).length > 20) out.push("bridge request.learningLemmaIds: ≤ 20 ids");
  if (typeof req.checkTarget !== "boolean") out.push("bridge request.checkTarget: not a boolean");
  if (!isObj(res)) return [...out, "bridge response: not an object"];
  if (res.v !== version || typeof res.aside !== "boolean" || typeof res.isTargetWord !== "boolean") out.push("bridge response: flags");
  if (!Array.isArray(res.candidates) || res.candidates.length > 2) return [...out, "bridge response.candidates: 0–2"];
  res.candidates.forEach((c, k) => {
    if (!isObj(c) || !isInt(c.replaceBefore) || (c.replaceBefore as number) > maxReplaceBefore || !isStr(c.fragment) ||
      (c.lex !== null && !isLex(c.lex))) out.push(`bridge response.candidates[${k}]: malformed`);
  });
  if ((res.aside === true || res.isTargetWord === true) && res.candidates.length > 0) out.push("an aside or a target word carries no candidates");
  return out;
}

const SEGMENT_MAX_WORDS = 400;
const SEGMENT_SCOPE = ["generation", "revision", "range", "sourceLanguages"] as const;
const isIndex = (x: unknown): x is number => isInt(x) && Number.isSafeInteger(x);

/** The bounded set of settled words sent for one segment detection batch. */
export function segmentRequestProblems(req: unknown, version: number): string[] {
  if (!isObj(req)) return ["segment request: not an object"];
  const out: string[] = [];
  if (req.v !== version || req.mode !== "segment") out.push("segment request: v or mode");
  if (!isStr(req.sessionId) || req.sessionId.length === 0) out.push("segment request: missing sessionId");
  if (!isLanguageCode(req.language) || !isLanguageCode(req.nativeLanguage) || req.language === req.nativeLanguage) {
    out.push("segment request: invalid language pair");
  }
  if (!Array.isArray(req.words) || req.words.length === 0 || req.words.length > SEGMENT_MAX_WORDS) {
    return [...out, `segment request.words: expected 1–${SEGMENT_MAX_WORDS}`];
  }
  const first = isObj(req.words[0]) ? req.words[0].i : undefined;
  if (!isIndex(first) || !req.words.every((w, k) =>
    isObj(w) && isIndex(w.i) && w.i === first + k && isStr(w.w) && w.w.trim().length > 0
  )) out.push("segment request.words: expected contiguous indexed words");
  if (SEGMENT_SCOPE.some((key) => req[key] !== undefined)) {
    if (!isIndex(req.generation) || !isIndex(req.revision) || !isRange(req.range) || !isIndex(first) ||
      req.range[0] !== first || req.range[1] !== first + req.words.length - 1) {
      out.push("segment request: invalid scope or range");
    }
    if (!Array.isArray(req.sourceLanguages) || !req.sourceLanguages.every((code) =>
      isLanguageCode(code) && code !== req.language && code !== req.nativeLanguage
    ) || new Set(req.sourceLanguages).size !== req.sourceLanguages.length) {
      out.push("segment request.sourceLanguages: invalid third-language capability");
    }
  }
  return out;
}

/** An LLM span-detection request and response (assist_v1.json "segment"): spans echo their words. */
export function segmentProblems(req: unknown, res: unknown, version: number): string[] {
  const out = segmentRequestProblems(req, version);
  if (out.length || !isObj(req)) return out;
  if (!isObj(res)) return ["segment response: not an object"];
  if (res.v !== version || !Array.isArray(res.spans)) return [...out, "segment response: malformed"];
  const scoped = isRange(req.range);
  if (scoped ? res.sessionId !== req.sessionId || res.generation !== req.generation || res.revision !== req.revision ||
      !isRange(res.range) || res.range[0] !== (req.range as WordRange)[0] || res.range[1] !== (req.range as WordRange)[1]
    : ["sessionId", "generation", "revision", "range"].some((key) => res[key] !== undefined)) {
    return ["segment response: scope does not echo request"];
  }
  const words = req.words as { i: number; w: string }[];
  const first = words[0].i;
  const last = words[words.length - 1].i;
  const sourceLanguages = new Set(scoped ? req.sourceLanguages as string[] : []);
  const taken: WordRange[] = [];
  for (const [k, s] of res.spans.entries()) {
    if (!isObj(s) || !isRange(s.at) || !LANG_TAGS.includes(s.l as string) || !isStr(s.said) ||
      (s.meta !== undefined && typeof s.meta !== "boolean") || (s.aside !== undefined && typeof s.aside !== "boolean") ||
      (s.l === "u" && (!scoped || (s.meta === true && s.sourceLanguage === undefined))) ||
      (s.sourceLanguage !== undefined && (!validSourceLanguage(s) || !sourceLanguages.has(s.sourceLanguage as string))) ||
      (s.aside === true && (s.l !== "u" || s.sourceLanguage !== undefined || s.meta === true))) {
      out.push(`segment response.spans[${k}]: malformed`);
      continue;
    }
    const range = s.at;
    if (range[0] < first || range[1] > last || words.slice(range[0] - first, range[1] - first + 1).map((w) => w.w).join(" ") !== s.said) {
      out.push(`segment response.spans[${k}]: does not echo its words`);
      continue;
    }
    if (taken.some(([low, high]) => low <= range[1] && range[0] <= high)) {
      out.push(`segment response.spans[${k}]: overlaps a span`);
      continue;
    }
    taken.push(range);
  }
  return out;
}

/** An analysis request and response (analysis_v1.json): spans in range, `said` echoes, grammar switches name a concept. */
export function analysisProblems(req: unknown, res: unknown, version: number): string[] {
  if (!isObj(req) || !isObj(res)) return ["analysis: not objects"];
  const out: string[] = [];
  if (req.v !== version || !SPEAK_MODES.includes(req.mode as SpeakMode)) out.push("analysis request: v or mode");
  const words = Array.isArray(req.words) ? req.words as Obj[] : [];
  if (!words.every((w, k) => isObj(w) && w.i === k && isStr(w.w) && LANG_TAGS.includes(w.l as string) && isNullOr(w.c, isUnit) &&
    validSourceLanguage(w, req.language, req.nativeLanguage))) {
    out.push("analysis request.words: malformed");
  }
  const n = words.length;
  out.push(...sentencesProblems(req.sentences, n));
  const conceptIds = new Set(Array.isArray(req.concepts) ? (req.concepts as Obj[]).map((c) => c.id as string) : []);
  const matchIds = new Set(Array.isArray(req.matches) ? (req.matches as Obj[]).map((m) => m.m as string) : []);
  if (!Array.isArray(req.matches) || !(req.matches as unknown[]).every((m) => isObj(m) && isStr(m.m) && isInt(m.sentence) &&
    conceptIds.has(m.conceptId as string) && isRange(m.at, n))) out.push("analysis request.matches: malformed");
  const text = (r: WordRange) => words.slice(r[0], r[1] + 1).map((w) => w.w).join(" ");
  if (res.v !== version || res.sessionId !== req.sessionId) out.push("analysis response: v or sessionId");
  for (const [k, it] of (Array.isArray(res.issues) ? res.issues as unknown[] : []).entries()) {
    if (!isObj(it) || !ISSUE_TYPES.includes(it.type as IssueType) || !isRange(it.at, n) || !isStr(it.said) || !isStr(it.better) ||
      !SEVERITIES.includes(it.severity as string) || !isUnit(it.confidence) || typeof it.audible !== "boolean" ||
      !(it.conceptId === null || conceptIds.has(it.conceptId as string))) {
      out.push(`issues[${k}]: malformed`);
      continue;
    }
    if (text(it.at) !== it.said) out.push(`issues[${k}]: said does not echo the transcript`);
  }
  for (const [k, sw] of (Array.isArray(res.switches) ? res.switches as unknown[] : []).entries()) {
    if (!isObj(sw) || !isRange(sw.at, n) || !isStr(sw.said) || !SWITCH_KINDS.includes(sw.kind as SwitchKind) ||
      !isNullOr(sw.target, isStr) || typeof sw.asked !== "boolean" || !(sw.lex === null || isLex(sw.lex))) {
      out.push(`switches[${k}]: malformed`);
      continue;
    }
    if (text(sw.at) !== sw.said) out.push(`switches[${k}]: said does not echo the transcript`);
    if (sw.kind === "grammar" && !conceptIds.has(sw.conceptId as string)) out.push(`switches[${k}]: a grammar switch names a concept`);
  }
  for (const [k, u] of (Array.isArray(res.uses) ? res.uses as unknown[] : []).entries()) {
    if (!isObj(u) || !matchIds.has(u.m as string) || (u.verdict !== "correct" && u.verdict !== "incorrect")) out.push(`uses[${k}]: malformed`);
  }
  if (!Array.isArray(res.wentWell) || !(res.wentWell as unknown[]).every((w) => isObj(w) && isRange(w.at, n))) out.push("wentWell: malformed");
  if (!isIntArray(res.topics)) out.push("topics: not node ids");
  if (!Array.isArray(res.pronunciationNotes)) out.push("pronunciationNotes: not an array");
  return out;
}

/** A recap (recap_v1.json): slot 1 went well, at most 4 items, never a score. */
export function recapProblems(x: unknown, version: number): string[] {
  if (!isObj(x)) return ["recap: not an object"];
  const out: string[] = [];
  const kinds = ["wentWell", "error", "switch", "betterPhrasing", "bridge"];
  if (x.v !== version) out.push("recap: v");
  if (!["shell", "full", "analysisFailed", "lowQuality"].includes(x.state as string)) out.push("recap.state: unknown");
  const items = Array.isArray(x.items) ? x.items as Obj[] : null;
  if (!items || items.length === 0 || items.length > 4) out.push("recap.items: 1–4");
  else if (items[0].kind !== "wentWell") out.push("recap.items[0]: slot 1 always went well");
  for (const item of [...(items ?? []), ...(Array.isArray(x.everything) ? x.everything as Obj[] : [])]) {
    if (!isObj(item) || !kinds.includes(item.kind as string)) out.push("recap item: unknown kind");
  }
  if ("score" in x) out.push("recap: never a score");
  return out;
}

export const CHUNK_STATUSES = ["queued", "running", "done", "failed", "missing"] as const;
export type ChunkStatus = typeof CHUNK_STATUSES[number];

/** One chunk's result in a speak-transcribe answer (transcribe_v1.json): words only when done, times chunk-relative. */
export function transcribeChunkProblems(x: unknown): string[] {
  if (!isObj(x)) return ["chunk: not an object"];
  const out: string[] = [];
  if (!isInt(x.seq)) out.push("chunk.seq: not an index");
  if (!CHUNK_STATUSES.includes(x.status as ChunkStatus)) out.push("chunk.status: unknown");
  if (x.status === "missing") {
    if (x.start !== null || x.end !== null) out.push("chunk: a missing chunk has no times");
  } else if (!isNum(x.start) || !isNum(x.end) || (x.end as number) < (x.start as number)) {
    out.push("chunk: bad times");
  }
  if (x.status === "done") {
    out.push(...wordsProblems(x.words, `chunk ${x.seq} words`));
    out.push(...sentencesProblems(x.sentences, Array.isArray(x.words) ? x.words.length : 0));
  } else if (x.words !== null || x.sentences !== null) {
    out.push("chunk: words only when done");
  }
  return out;
}

/** A speak-transcribe status answer (transcribe_v1.json): chunks in seq order, `missing` only after done. */
export function transcribeStatusProblems(x: unknown, version: number): string[] {
  if (!isObj(x)) return ["status: not an object"];
  const out: string[] = [];
  if (x.v !== version) out.push("status: v");
  if (!isStr(x.sessionId)) out.push("status.sessionId: missing");
  if (typeof x.done !== "boolean") out.push("status.done: not a boolean");
  if (!isNullOr(x.lastSeq, isInt)) out.push("status.lastSeq: not an index or null");
  if (x.done === true && x.lastSeq === null) out.push("status: done names the last seq");
  if (!isIntArray(x.missing)) out.push("status.missing: not indices");
  else if (x.done !== true && (x.missing as number[]).length > 0) out.push("status: missing only after done");
  if (!Array.isArray(x.chunks)) return [...out, "status.chunks: not an array"];
  let last = -1;
  for (const c of x.chunks as unknown[]) {
    out.push(...transcribeChunkProblems(c));
    if (isObj(c) && isInt(c.seq)) {
      if ((c.seq as number) <= last) out.push("status.chunks: not in seq order");
      last = c.seq as number;
    }
  }
  return out;
}
