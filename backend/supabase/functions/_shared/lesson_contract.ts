// lesson_contract.ts — the wire shapes of the shared lesson library (wave 2; pass-3 notes,
// 8 December 2026: "Lessons are generated, not hand-built per language", "Reuse or
// regenerate", "Comprehension checks on media"). Pure types and parsers.
//
// One request asks for ONE need — a micro lesson for a concept, a word pack for a learner's
// targets, a comprehension check for a clip window — together with what the server may know of
// the learner for choosing: level, native language, a COVERAGE PROFILE (P(known) per frequency
// band, never a word list), recurring-error concept ids, interest slugs and the library items
// already seen. The answer is one library item: reused when the fit score clears the type's
// threshold, generated, checked and saved otherwise.
//
//   POST /functions/v1/lessons
//     { "v": 1, "op": "get", "requestId": uuid, "entitlement"?: "guest"|"free"|"paid",
//       "need": { "type", "language", "nativeLanguage", "level", "conceptId"?, "targets"?, "theme"?,
//                 "source"?: { "kind": "clip", "videoId", "start", "end" } | { "kind": "article", "originalId" } },
//       "learner": { "coverageByBand": number[], "recurringErrors": string[], "interests": string[], "seenItemIds": string[] } }
//     → 200 { v, requestId, item: LibraryItem, reused: boolean, fit: number | null }
//
//     { "v": 1, "op": "outcome", "itemId": uuid, "outcome": { completed, answered, correct, closeEnough, retained?, report? } }
//     → 200 { v, itemId, status }
//
// No target-language text is authored here or in any fixture: every target-language string in
// an item is generated, checked by rules and by the judge, and stored.

import type { CefrBand } from "./config.ts";
import { CEFR_BANDS, CONFIG } from "./config.ts";
import { isLanguageCode } from "./feed_v2_contract.ts";
import { isTrackBand, parseCorePackId } from "./core_packs.ts";
import { packedStarterConcepts } from "./target_pack.ts";

export const LESSON_CONTRACT_VERSION = 1;

export const LIBRARY_ITEM_TYPES = ["micro_lesson", "lesson_set", "word_pack", "phrase_pack", "scenario_pack", "comprehension_check"] as const;
export type LibraryItemType = typeof LIBRARY_ITEM_TYPES[number];

/** Tap formats (recognition) and typed formats (recall). */
export const QUESTION_KINDS = ["mc", "tf", "fill_blank", "translate"] as const;
export type QuestionKind = typeof QUESTION_KINDS[number];

/** What a comprehension-check question asks about (pass 3: gist, one detail, one word in context). */
export const QUESTION_ROLES = ["gist", "detail", "word"] as const;
export type QuestionRole = typeof QUESTION_ROLES[number];

export const ITEM_STATUSES = ["active", "promoted", "retired"] as const;
export type ItemStatus = typeof ITEM_STATUSES[number];

export type EvidenceKind = "recognition" | "recall";

/** The blank a fill-blank prompt carries, exactly once (the app's `AnswerGrader.blankToken`). */
export const BLANK_TOKEN = "_____";

export function isTypedKind(kind: QuestionKind): boolean {
  return kind === "fill_blank" || kind === "translate";
}

/** The mastery evidence a correct answer of this kind can show (the device's mastery rule decides what it books). */
export function evidenceOf(kind: QuestionKind): EvidenceKind {
  return isTypedKind(kind) ? "recall" : "recognition";
}

export interface LibraryQuestion {
  /** Stable within the item: "q1", "q2", … */
  id: string;
  kind: QuestionKind;
  /** Comprehension checks only. */
  role: QuestionRole | null;
  /** Which language the prompt, statement and options are written in. */
  promptLanguage: "native" | "target";
  /** The question line. A fill-blank: a target-language sentence with BLANK_TOKEN exactly once. */
  prompt: string;
  /** True/false: the claim. Translate: the native-language text to put into the target language. Else null. */
  statement: string | null;
  /** Multiple choice: 3–4 options. Empty for every other kind (the app shows True / False itself). */
  options: string[];
  /** Multiple choice: index of the one right option. */
  correctIndex: number | null;
  /** True/false: whether the statement is true. */
  correct: boolean | null;
  /** Typed kinds: the exact expected form, as shown after the answer. */
  answer: string | null;
  /** Typed kinds: other fully correct forms. */
  accepted: string[];
  /** Typed kinds: lenient forms accepted with a note that shows `answer` (owner decision: "close enough"). */
  closeEnough: string[];
  /** The target-language form the question is about (a word, phrase or the typed answer), when there is one. */
  form: string | null;
  /** Its meaning in the learner's language, when there is one. */
  meaning: string | null;
  /** A native-language hint (never the answer). */
  hint: string | null;
  /** What the learner reads once answered (native language). */
  explanation: string | null;
  /** The concept the answer is evidence of (null: word evidence only). */
  conceptId: string | null;
  /** Target words or phrases the question exercises (normalised; a subset of the item's targets for packs). */
  targets: string[];
  /** Derived from `kind`. */
  evidence: EvidenceKind;
}

export interface PackEntry {
  /** The target-language word or phrase. */
  form: string;
  /** Its meaning in the learner's language. */
  meaning: string;
  /** One target-language example and its meaning, when given. */
  example: string | null;
  exampleMeaning: string | null;
}

export interface LessonIntro {
  /** The one-line rule, in the learner's language. */
  rule: string;
  /** One worked target-language example and its meaning. */
  example: string | null;
  exampleMeaning: string | null;
  commonMistake: string | null;
}

/** A comprehension check's source: a clip window or an article version (at the item's level). */
export interface LibrarySource {
  kind: "clip" | "article";
  /** `clip:<videoId>:<start>-<end>` (whole seconds) or `article:<originalId>`. */
  ref: string;
  /** SHA-256 of the source text the check was written from: a changed text never reuses the check. */
  textHash: string;
}

export interface LibraryItem {
  v: number;
  id: string;
  type: LibraryItemType;
  /** Target language. */
  language: string;
  /** The language of explanations and native-language prompts; null when the item has none. */
  nativeLanguage: string | null;
  level: CefrBand;
  conceptId: string | null;
  /** Normalised word or phrase targets (packs, personal lessons); empty for a plain concept lesson. */
  targets: string[];
  /** A closed theme slug ("basketball" style interest themes), or null for an unthemed item. */
  theme: string | null;
  source: LibrarySource | null;
  /** Native-language title (target language for a target-only item). */
  title: string;
  intro: LessonIntro | null;
  entries: PackEntry[];
  /** Scenario packs: the situation, in the learner's language. */
  scenario: string | null;
  questions: LibraryQuestion[];
  /** Token counts per frequency band (1…8) of the item's target-language text, when profiled; never ranks. */
  bandCounts: number[] | null;
  /** Whether the item was made for one learner's targets or errors (never served to shared tiers). */
  personal: boolean;
  status: ItemStatus;
  promptVersion: number;
  createdAt: string;
  /** FE-13: the core-track pack this word pack was made for (`core:<language>:<lemma ids>`); absent otherwise. */
  packId?: string | null;
}

// ---------------------------------------------------------------------------
// Requests

export type NeedSource =
  | { kind: "clip"; videoId: string; start: number; end: number }
  | { kind: "article"; originalId: string };

export interface LessonNeed {
  type: LibraryItemType;
  language: string;
  nativeLanguage: string;
  level: CefrBand;
  conceptId: string | null;
  targets: string[];
  theme: string | null;
  source: NeedSource | null;
  /** FE-13: a core-track word pack (`core_packs.ts`); the server resolves its words from the id. */
  packId?: string | null;
}

export interface LearnerContext {
  /** P(known) per frequency band, index = band − 1 (FE-6's text-known profile); empty when unknown. */
  coverageByBand: number[];
  /** Concept ids the learner keeps getting wrong. */
  recurringErrors: string[];
  /** Theme slugs the learner likes. */
  interests: string[];
  /** Library item ids already shown to this learner. */
  seenItemIds: string[];
}

export interface GetRequest {
  op: "get";
  requestId: string;
  entitlement: "guest" | "free" | "paid" | null;
  need: LessonNeed;
  learner: LearnerContext;
}

export interface ItemOutcome {
  completed: boolean;
  answered: number;
  correct: number;
  closeEnough: number;
  /** A later recall of the item's targets: true remembered, false forgotten, null not measured. */
  retained: boolean | null;
  /** "This looks wrong" from the learner. */
  report: boolean;
}

export interface OutcomeRequest {
  op: "outcome";
  itemId: string;
  outcome: ItemOutcome;
}

/** FE-13: one page of the core-words track for a frequency band (`core_packs.ts`). */
export interface TrackRequest {
  op: "track";
  language: string;
  /** Frequency band 1…8 (the device's core band). */
  band: number;
  /** First pack ordinal wanted (0 = the band's start). */
  after: number;
  limit: number;
}

export type ParsedRequest = { ok: true; value: GetRequest | OutcomeRequest | TrackRequest } | { ok: false; error: string };

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const SLUG = /^[a-z0-9][a-z0-9_-]*$/;
const VIDEO_ID = /^[A-Za-z0-9_-]{6,20}$/;
/** A word or phrase target: letters, marks, apostrophes, hyphens and spaces only (no markup, digits or prompt text). */
const TARGET = /^[\p{L}\p{M}][\p{L}\p{M}'’ -]*$/u;

export function isUuid(v: unknown): v is string {
  return typeof v === "string" && UUID.test(v);
}

export function isSlug(v: unknown, maxChars: number = CONFIG.lessonLibrary.maxSlugChars): v is string {
  return typeof v === "string" && v.length <= maxChars && SLUG.test(v);
}

export function isCefrBand(v: unknown): v is CefrBand {
  return typeof v === "string" && (CEFR_BANDS as readonly string[]).includes(v);
}

export function isItemType(v: unknown): v is LibraryItemType {
  return typeof v === "string" && (LIBRARY_ITEM_TYPES as readonly string[]).includes(v);
}

/** NFC, trimmed, single-spaced, lower-cased: how targets are keyed and compared. */
export function normalizeTarget(s: string): string {
  return s.normalize("NFC").replace(/[’‘`]/g, "'").replace(/\s+/g, " ").trim().toLowerCase();
}

function stringList(raw: unknown, max: number, ok: (s: string) => boolean): string[] | null {
  if (raw === undefined || raw === null) return [];
  if (!Array.isArray(raw)) return null;
  const out: string[] = [];
  for (const v of raw) {
    if (typeof v !== "string" || !ok(v)) return null;
    if (!out.includes(v)) out.push(v);
  }
  return out.slice(0, max);
}

/**
 * Validates a need. `isTarget` decides which target languages are accepted (the originals scope by
 * default; tests add the synthetic "xx").
 */
export function parseNeed(raw: unknown, isTarget: (code: string) => boolean, isNative: (code: string) => boolean): { ok: true; value: LessonNeed } | { ok: false; error: string } {
  const cfg = CONFIG.lessonLibrary;
  if (!raw || typeof raw !== "object" || Array.isArray(raw)) return { ok: false, error: "need must be an object" };
  const n = raw as Record<string, unknown>;
  if (!isItemType(n.type)) return { ok: false, error: "need.type is not a library item type" };
  if (typeof n.language !== "string" || !isLanguageCode(n.language) || !isTarget(n.language)) return { ok: false, error: "need.language is not a target language" };
  if (typeof n.nativeLanguage !== "string" || !isLanguageCode(n.nativeLanguage) || !isNative(n.nativeLanguage)) {
    return { ok: false, error: "need.nativeLanguage is not a native language" };
  }
  if (n.nativeLanguage === n.language) return { ok: false, error: "need.language and need.nativeLanguage must differ" };
  if (!isCefrBand(n.level)) return { ok: false, error: "need.level must be a CEFR band" };
  const conceptId = n.conceptId === undefined || n.conceptId === null ? null : n.conceptId;
  if (conceptId !== null && !isSlug(conceptId)) return { ok: false, error: "need.conceptId must be a slug" };
  const targets = stringList(n.targets, cfg.maxTargets, (s) => s.length <= cfg.maxTargetChars && TARGET.test(s.trim()));
  if (targets === null) return { ok: false, error: "need.targets must be words or phrases" };
  const normalizedTargets = [...new Set(targets.map(normalizeTarget))];
  const theme = n.theme === undefined || n.theme === null ? null : n.theme;
  if (theme !== null && !isSlug(theme)) return { ok: false, error: "need.theme must be a slug" };
  let source: NeedSource | null = null;
  if (n.source !== undefined && n.source !== null) {
    const s = n.source as Record<string, unknown>;
    if (s.kind === "clip") {
      const start = Number(s.start), end = Number(s.end);
      if (typeof s.videoId !== "string" || !VIDEO_ID.test(s.videoId)) return { ok: false, error: "need.source.videoId is not a video id" };
      if (!Number.isFinite(start) || !Number.isFinite(end) || start < 0 || end <= start || end - start > CONFIG.lessonLibrary.comprehension.maxWindowSeconds) {
        return { ok: false, error: "need.source window is not valid" };
      }
      source = { kind: "clip", videoId: s.videoId, start: Math.floor(start), end: Math.ceil(end) };
    } else if (s.kind === "article") {
      if (!isUuid(s.originalId)) return { ok: false, error: "need.source.originalId must be a uuid" };
      source = { kind: "article", originalId: s.originalId.toLowerCase() };
    } else {
      return { ok: false, error: "need.source.kind must be clip or article" };
    }
  }
  // FE-13: a core-track word pack names its lemmas in its id; its words come from the server's lexicon.
  let packId: string | null = null;
  if (n.packId !== undefined && n.packId !== null) {
    const pack = parseCorePackId(n.packId);
    if (!pack || pack.language !== n.language) return { ok: false, error: "need.packId is not a core pack of need.language" };
    if (n.type !== "word_pack" || conceptId !== null || theme !== null || source !== null) {
      return { ok: false, error: "a core pack is a word pack with no concept, theme or source" };
    }
    packId = n.packId as string;
  }
  const type = n.type;
  if (type === "comprehension_check" && source === null) return { ok: false, error: "a comprehension check needs a source" };
  if (type !== "comprehension_check" && source !== null) return { ok: false, error: "only a comprehension check takes a source" };
  if ((type === "micro_lesson" || type === "lesson_set") && conceptId === null) return { ok: false, error: "a lesson needs a conceptId" };
  if ((type === "word_pack" || type === "phrase_pack") && normalizedTargets.length === 0 && conceptId === null && packId === null) {
    return { ok: false, error: "a pack needs targets or a conceptId" };
  }
  if (type === "scenario_pack" && theme === null) return { ok: false, error: "a scenario pack needs a theme" };
  return {
    ok: true,
    value: packId === null
      ? { type, language: n.language, nativeLanguage: n.nativeLanguage, level: n.level, conceptId, targets: normalizedTargets, theme, source }
      : { type, language: n.language, nativeLanguage: n.nativeLanguage, level: n.level, conceptId, targets: [], theme, source, packId },
  };
}

/** FE-13: a track request (`op: "track"`): a target language, a track band, a start ordinal and a page size. */
export function parseTrack(b: Record<string, unknown>, isTarget: (code: string) => boolean): { ok: true; value: TrackRequest } | { ok: false; error: string } {
  const cfg = CONFIG.corePacks;
  if (typeof b.language !== "string" || !isLanguageCode(b.language) || !isTarget(b.language)) return { ok: false, error: "language is not a target language" };
  if (!isTrackBand(b.band)) return { ok: false, error: `band must be an integer ${cfg.bands[0]}…${cfg.bands[1]}` };
  const after = b.after === undefined || b.after === null ? 0 : b.after;
  if (typeof after !== "number" || !Number.isInteger(after) || after < 0 || after >= cfg.maxOrdinal) return { ok: false, error: "after must be a pack ordinal" };
  const limit = b.limit === undefined || b.limit === null ? cfg.pageSize : b.limit;
  if (typeof limit !== "number" || !Number.isInteger(limit) || limit < 1 || limit > cfg.maxPageSize) return { ok: false, error: `limit must be 1…${cfg.maxPageSize}` };
  return { ok: true, value: { op: "track", language: b.language, band: b.band, after, limit } };
}

export function parseLearner(raw: unknown): { ok: true; value: LearnerContext } | { ok: false; error: string } {
  const cfg = CONFIG.lessonLibrary;
  if (raw === undefined || raw === null) return { ok: true, value: { coverageByBand: [], recurringErrors: [], interests: [], seenItemIds: [] } };
  if (typeof raw !== "object" || Array.isArray(raw)) return { ok: false, error: "learner must be an object" };
  const l = raw as Record<string, unknown>;
  let coverage: number[] = [];
  if (l.coverageByBand !== undefined && l.coverageByBand !== null) {
    if (!Array.isArray(l.coverageByBand) || l.coverageByBand.length > cfg.coverageBands) return { ok: false, error: "learner.coverageByBand must be at most 8 numbers" };
    coverage = [];
    for (const v of l.coverageByBand) {
      if (typeof v !== "number" || !Number.isFinite(v) || v < 0 || v > 1) return { ok: false, error: "learner.coverageByBand values must be 0…1" };
      coverage.push(v);
    }
  }
  const errors = stringList(l.recurringErrors, cfg.maxErrors, (s) => isSlug(s));
  if (errors === null) return { ok: false, error: "learner.recurringErrors must be concept ids" };
  const interests = stringList(l.interests, cfg.maxInterests, (s) => isSlug(s));
  if (interests === null) return { ok: false, error: "learner.interests must be slugs" };
  const seen = stringList(l.seenItemIds, cfg.maxSeen, isUuid);
  if (seen === null) return { ok: false, error: "learner.seenItemIds must be uuids" };
  return { ok: true, value: { coverageByBand: coverage, recurringErrors: errors, interests, seenItemIds: seen.map((s) => s.toLowerCase()) } };
}

export function parseOutcome(raw: unknown): { ok: true; value: ItemOutcome } | { ok: false; error: string } {
  if (!raw || typeof raw !== "object" || Array.isArray(raw)) return { ok: false, error: "outcome must be an object" };
  const o = raw as Record<string, unknown>;
  const count = (v: unknown) => typeof v === "number" && Number.isInteger(v) && v >= 0 && v <= 100;
  if (typeof o.completed !== "boolean") return { ok: false, error: "outcome.completed must be a boolean" };
  if (!count(o.answered) || !count(o.correct) || !count(o.closeEnough ?? 0)) return { ok: false, error: "outcome counts must be integers 0…100" };
  const answered = o.answered as number, correct = o.correct as number, close = (o.closeEnough ?? 0) as number;
  if (correct + close > answered) return { ok: false, error: "outcome.correct + closeEnough cannot exceed answered" };
  const retained = o.retained === undefined || o.retained === null ? null : o.retained;
  if (retained !== null && typeof retained !== "boolean") return { ok: false, error: "outcome.retained must be a boolean or null" };
  if (o.report !== undefined && typeof o.report !== "boolean") return { ok: false, error: "outcome.report must be a boolean" };
  return { ok: true, value: { completed: o.completed, answered, correct, closeEnough: close, retained, report: o.report === true } };
}

/** Parses a whole request body. */
export function parseRequest(raw: unknown, isTarget: (code: string) => boolean, isNative: (code: string) => boolean): ParsedRequest {
  if (!raw || typeof raw !== "object" || Array.isArray(raw)) return { ok: false, error: "body must be an object" };
  const b = raw as Record<string, unknown>;
  if (b.v !== LESSON_CONTRACT_VERSION) return { ok: false, error: `v must be ${LESSON_CONTRACT_VERSION}` };
  if (b.op === "outcome") {
    if (!isUuid(b.itemId)) return { ok: false, error: "itemId must be a uuid" };
    const o = parseOutcome(b.outcome);
    if (!o.ok) return o;
    return { ok: true, value: { op: "outcome", itemId: b.itemId.toLowerCase(), outcome: o.value } };
  }
  if (b.op === "track") return parseTrack(b, isTarget);
  if (b.op !== "get") return { ok: false, error: "op must be get, outcome or track" };
  if (!isUuid(b.requestId)) return { ok: false, error: "requestId must be a uuid" };
  const entitlement = b.entitlement === "guest" || b.entitlement === "free" || b.entitlement === "paid" ? b.entitlement : null;
  const need = parseNeed(b.need, isTarget, isNative);
  if (!need.ok) return need;
  const learner = parseLearner(b.learner);
  if (!learner.ok) return learner;
  return { ok: true, value: { op: "get", requestId: b.requestId.toLowerCase(), entitlement, need: need.value, learner: learner.value } };
}

/** The library key of a need's source: `clip:<id>:<start>-<end>` or `article:<id>`. */
export function sourceRef(source: NeedSource): string {
  return source.kind === "clip" ? `clip:${source.videoId}:${source.start}-${source.end}` : `article:${source.originalId}`;
}

/** Whether an item at `level` with this need asks its comprehension questions in the learner's own language. */
export function comprehensionInNative(level: CefrBand, from: string = CONFIG.lessonLibrary.comprehensionTargetLanguageFrom): boolean {
  return CEFR_BANDS.indexOf(level) < CEFR_BANDS.indexOf(from as CefrBand);
}

/** Most concepts one starter-set request may list. */
export const MAX_STARTER_CONCEPTS = 400;

/** The starter-set job's body. An active pack can supply and scope its concept list. */
export function parseStarterPlan(
  raw: unknown, isTarget: (code: string) => boolean, isNative: (code: string) => boolean,
): { ok: true; value: { language: string; concepts: { id: string; level: CefrBand }[]; natives?: string[]; types?: LibraryItemType[] } } | { ok: false; error: string } {
  if (!raw || typeof raw !== "object" || Array.isArray(raw)) return { ok: false, error: "body must be an object" };
  const b = raw as Record<string, unknown>;
  if (!isLanguageCode(b.language)) return { ok: false, error: "language is not a target language" };
  const packed = packedStarterConcepts(b.language);
  if (packed === null) return { ok: false, error: "lesson starter is disabled for this target pack" };
  if (packed === undefined && !isTarget(b.language)) return { ok: false, error: "language is not a target language" };
  const requested = b.concepts === undefined ? packed : b.concepts;
  if (!Array.isArray(requested) || requested.length === 0 || requested.length > MAX_STARTER_CONCEPTS) return { ok: false, error: "concepts must be a non-empty list" };
  const approved = new Map(packed?.map(({ id, level }) => [id, level]));
  const concepts: { id: string; level: CefrBand }[] = [];
  for (const c of requested) {
    const r = c as Record<string, unknown>;
    if (!r || !isSlug(r.id) || !isCefrBand(r.level)) return { ok: false, error: "each concept needs a slug id and a CEFR level" };
    if (packed && approved.get(r.id) !== r.level) return { ok: false, error: "concept is outside the active target pack" };
    concepts.push({ id: r.id, level: r.level });
  }
  let natives: string[] | undefined;
  if (b.natives !== undefined) {
    if (!Array.isArray(b.natives) || !b.natives.every((n) => typeof n === "string" && isNative(n))) return { ok: false, error: "natives must be native languages" };
    natives = b.natives as string[];
  }
  let types: LibraryItemType[] | undefined;
  if (b.types !== undefined) {
    if (!Array.isArray(b.types) || !b.types.every((t) => isItemType(t) && t !== "comprehension_check")) return { ok: false, error: "types must be library item types" };
    types = b.types as LibraryItemType[];
  }
  return { ok: true, value: { language: b.language, concepts, natives, types } };
}
