// lesson_library.ts — the shared lesson library service (wave 2): reuse a saved item when it
// fits, otherwise generate one, check it, judge it, save it for the next learner with the same
// need; log outcomes that promote or retire variants; and the starter-set batch job.
// The ports (store, source texts) have a Supabase implementation in lesson_store.ts and an
// in-memory one here, which the tests and dry runs use. Pure apart from the ports.
//
// Entitlements (owner decision, 8 December 2026: "free means not committed yet"): guest and
// free learners get SHARED items only — the library's best fit for their need, or a generic
// variant (concept, level, native language; no personal targets, errors or interests) generated
// for everyone. Per-learner items are a paid feature, within a per-learner daily cap.
//
// Security (audit H3/H4, 8 December 2026): a guest (no account) only ever REUSES saved items: no
// generation (no LLM spend) and no fresh source text (no Supadata spend; a guest's comprehension
// check is matched on its source ref alone). Every signed-in learner's generation counts against a
// per-learner daily cap. An outcome needs a signed-in learner and counts once per learner and item.

import { CEFR_BANDS, CONFIG } from "./config.ts";
import type { CefrBand } from "./config.ts";
import { extractJson, LlmError } from "./llm.ts";
import type { LlmClient } from "./llm.ts";
import { BudgetExceeded } from "./metered_llm.ts";
import type { CapStore } from "./originals_ports.ts";
import { comprehensionInNative, sourceRef } from "./lesson_contract.ts";
import type {
  GetRequest, ItemOutcome, ItemStatus, LearnerContext, LessonNeed, LibraryItem, LibraryItemType, LibrarySource, NeedSource,
} from "./lesson_contract.ts";
import { itemProblems, mergeAlternatives, readGenerated, targetLanguageText } from "./lesson_checks.ts";
import { bestFit } from "./lesson_fit.ts";
import type { Candidate, FitResult } from "./lesson_fit.ts";
import { addOutcome, emptyStats, variantStatus } from "./lesson_quality.ts";
import type { ItemStats } from "./lesson_quality.ts";
import { generationPrompt, lessonJudgePrompt } from "./lesson_prompts.ts";
import { utcDayOf } from "./text_utils.ts";
import { corePackProblems, isItemForPack, packLemmaMap, resolveCorePack } from "./core_packs.ts";
import { conceptBrief, hasConceptMap } from "./concept_briefs.ts";
import type { CorePackLemma, CorePackSource } from "./core_packs.ts";

type LibCfg = typeof CONFIG.lessonLibrary;

// ---------------------------------------------------------------------------
// Ports

export interface CandidateQuery {
  language: string;
  type: LibraryItemType;
  levels: CefrBand[];
  conceptId: string | null;
  /** Items sharing any of these targets (packs); empty = no target filter. */
  targets: string[];
  /** Comprehension checks: the source ref. */
  sourceRef: string | null;
  limit: number;
}

export interface JudgeOutcome {
  ok: boolean;
  score: number;
  issues: { question: string | null; code: string }[];
  model: string;
}

/** A generated item that failed (training data for the generator and a smaller judge; no user id). */
export interface Rejection {
  type: LibraryItemType;
  language: string;
  level: CefrBand;
  conceptId: string | null;
  stage: "parse" | "rules" | "judge";
  problems: string[];
  writerModel: string;
  judgeModel: string | null;
  promptVersion: number;
  candidate: string;
}

export interface LessonLibraryStore {
  candidates(q: CandidateQuery): Promise<Candidate[]>;
  insert(item: LibraryItem, stats: ItemStats, meta: { writerModel: string; judge: JudgeOutcome }): Promise<void>;
  get(id: string): Promise<Candidate | null>;
  /** Adds an outcome to the item's stats atomically; null for an unknown item. */
  recordOutcome(id: string, outcome: ItemOutcome): Promise<Candidate | null>;
  setStatus(id: string, status: ItemStatus): Promise<void>;
  markServed(id: string): Promise<void>;
  recordRejection(r: Rejection): Promise<void>;
  /** Active or promoted items for a starter slot. */
  countShared(q: { language: string; type: LibraryItemType; conceptId: string; level: CefrBand; nativeLanguage: string | null }): Promise<number>;
}

/** The text a comprehension check is written from: the server's own copy, never the device's. */
export interface SourceTexts {
  text(source: NeedSource, language: string, level: CefrBand): Promise<string | null>;
}

/** Token counts per frequency band of target-language text (FE-5's lexicon), or null when the language has none. */
export type BandProfiler = (language: string, texts: string[]) => Promise<number[] | null>;

export interface LibraryDeps {
  store: LessonLibraryStore;
  llm: LlmClient;
  caps: CapStore;
  now: () => Date;
  newId: () => string;
  sources: SourceTexts;
  bandProfile: BandProfiler;
  /** FE-13: the lexicon the core-words track reads; absent = no core packs (`pack_not_found`). */
  corePacks?: CorePackSource;
  cfg?: LibCfg;
}

export type GetOutcome =
  | { ok: true; item: LibraryItem; reused: boolean; fit: number | null; pack?: { packId: string; lemmas: CorePackLemma[] } }
  | {
    ok: false;
    error: "no_shared_item" | "generation_failed" | "budget" | "global_cap" | "user_cap" | "source_unavailable" | "pack_not_found" | "unknown_concept";
  };

// ---------------------------------------------------------------------------
// Helpers

export async function sha256Hex(text: string): Promise<string> {
  const digest = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(text));
  return [...new Uint8Array(digest)].map((b) => b.toString(16).padStart(2, "0")).join("");
}

function levelsAround(level: CefrBand): CefrBand[] {
  const i = CEFR_BANDS.indexOf(level);
  return CEFR_BANDS.filter((_, j) => Math.abs(j - i) <= 1);
}

/** Whether a tier may cause personal generation (and see personal items). */
export function personalAllowed(tier: "guest" | "free" | "paid", userId: string | null, cfg: LibCfg = CONFIG.lessonLibrary): boolean {
  return userId !== null && cfg.generation.personalTiers.includes(tier);
}

// LearnerGoal.scenarioThemes in LearnerProfile.swift. Only fixed catalogue choices can reach
// generation. Previously published packs still participate in the local fit check before this.
const SHARED_SCENARIOS = new Set([
  "travel", "hotel", "train", "restaurant", "directions",
  "work", "office", "job_interview", "meeting",
  "studies", "university", "classroom", "family", "home", "visiting_family",
  "culture", "museum", "festival", "exams", "exam_practice",
]);

/**
 * The need as generation sees it. For a shared tier: no personal targets on a concept lesson,
 * no interest theme (a scenario pack's theme IS the pack, so it stays). Null when the need cannot
 * be met by a shared item that could be generated for everyone (a pack of one learner's words).
 */
export function generationNeed(need: LessonNeed, personal: boolean): LessonNeed | null {
  if (personal) return need;
  switch (need.type) {
    case "micro_lesson":
    case "lesson_set":
      return { ...need, targets: [], theme: null };
    case "word_pack":
    case "phrase_pack":
      return need.conceptId !== null ? { ...need, targets: [], theme: null } : null;
    case "scenario_pack":
      return need.theme && SHARED_SCENARIOS.has(need.theme) ? { ...need, targets: [] } : null;
    case "comprehension_check":
      return { ...need, targets: [], theme: null };
  }
}

/**
 * Whether a concept id can be taught in a language: it is in the language's course map (the writer
 * is told what the concept is from there). A language with no map at all (the synthetic test
 * language) is not checked. Session 6, 9 December 2026: before this a mistyped or foreign id made
 * the writer guess a lesson from the slug.
 */
export function conceptKnown(language: string, conceptId: string | null): boolean {
  if (conceptId === null || !hasConceptMap(language)) return true;
  return conceptBrief(language, conceptId) !== null;
}

/** The native language an item for this need is written for (null: target-only). */
export function itemNativeLanguage(need: LessonNeed, cfg: LibCfg = CONFIG.lessonLibrary): string | null {
  if (need.type === "comprehension_check" && !comprehensionInNative(need.level, cfg.comprehensionTargetLanguageFrom)) return null;
  return need.nativeLanguage;
}

export function parseJudge(text: string, model: string, cfg: LibCfg = CONFIG.lessonLibrary): { judge: JudgeOutcome; alternatives: Record<string, unknown> } {
  const j = extractJson(text);
  if (!j) return { judge: { ok: false, score: 0, issues: [{ question: null, code: "unreadable" }], model }, alternatives: {} };
  const issues: { question: string | null; code: string }[] = [];
  if (Array.isArray(j.issues)) {
    for (const i of j.issues) {
      if (i && typeof i === "object") {
        const r = i as Record<string, unknown>;
        issues.push({ question: typeof r.question === "string" ? r.question : null, code: typeof r.code === "string" ? r.code : "other" });
      } else if (typeof i === "string") {
        issues.push({ question: null, code: "other" });
      }
    }
  }
  const score = typeof j.score === "number" && Number.isFinite(j.score) ? Math.min(1, Math.max(0, j.score)) : 0;
  const blocking = issues.some((i) => cfg.judge.blockingIssues.includes(i.code));
  const ok = j.ok === true && score >= cfg.judge.minScore && !blocking;
  const alternatives = j.alternatives && typeof j.alternatives === "object" && !Array.isArray(j.alternatives) ? j.alternatives as Record<string, unknown> : {};
  return { judge: { ok, score, issues, model }, alternatives };
}

function clip(s: string, max: number): string {
  return s.length > max ? s.slice(0, max) : s;
}

// ---------------------------------------------------------------------------
// Generation

export type GenerateOutcome =
  | { ok: true; item: LibraryItem; judge: JudgeOutcome }
  /** `reason`: why the last attempt failed (e.g. `llm_error:402`, `unreadable_reply`, `rules`, `judge`), for run stats. */
  | { ok: false; error: "generation_failed" | "budget"; reason: string };

/**
 * R3: a failed model call as a countable reason: `<prefix>:<HTTP status>`, `<prefix>:network` when the call
 * got no HTTP answer, `budget` for the day's LLM budget. (`lesson_rejections.stage` only allows parse, rules
 * and judge (migration 0016), so these are logged and counted in run stats, not stored as rejection rows.)
 */
export function llmFailureReason(e: unknown, prefix = "llm_error"): string {
  if (e instanceof BudgetExceeded) return "budget";
  return `${prefix}:${e instanceof LlmError && e.status !== null ? e.status : "network"}`;
}

function logLlmFailure(reason: string, need: LessonNeed, attempt: number, e: unknown): void {
  const msg = (e instanceof Error ? e.message : String(e)).slice(0, 200);
  console.error(`lesson_library: ${reason} (${need.type} ${need.language} ${need.level} attempt ${attempt}): ${msg}`);
}

/**
 * Generates one item for a need: up to `generation.maxAttempts` tries, each read, rule-checked
 * and judged; the first that passes is profiled and saved. Every failure is recorded as a rejection.
 */
export async function generateItem(
  deps: LibraryDeps,
  input: {
    need: LessonNeed; nativeLanguage: string | null; recurringErrors: string[]; sourceText: string | null; source: LibrarySource | null; personal: boolean;
    /** FE-13: the core pack the item is made for (saved on the item) and the pack's own rule checks. */
    packId?: string | null; extraProblems?: (item: LibraryItem) => string[];
  },
): Promise<GenerateOutcome> {
  const cfg = deps.cfg ?? CONFIG.lessonLibrary;
  let problems: string[] = [];
  let reason = "generation_failed";
  for (let attempt = 1; attempt <= Math.max(1, cfg.generation.maxAttempts); attempt++) {
    const prompt = generationPrompt({
      need: input.need, nativeLanguage: input.nativeLanguage, recurringErrors: input.recurringErrors, sourceText: input.sourceText, attempt, problems,
    });
    let reply;
    try {
      reply = await deps.llm.complete({ task: "piece", system: prompt.system, user: prompt.user, json: true, model: cfg.generation.writerModel ?? undefined });
    } catch (e) {
      if (e instanceof BudgetExceeded) return { ok: false, error: "budget", reason: "budget" };
      reason = llmFailureReason(e);
      logLlmFailure(reason, input.need, attempt, e);
      problems = ["llm_error"];
      continue;
    }
    const base = {
      type: input.need.type, language: input.need.language, level: input.need.level, conceptId: input.need.conceptId,
      writerModel: reply.model, promptVersion: cfg.promptVersion,
    };
    const json = extractJson(reply.text);
    const read = json
      ? readGenerated(json, { id: deps.newId(), need: input.need, nativeLanguage: input.nativeLanguage, source: input.source, personal: input.personal, now: deps.now() }, cfg)
      : null;
    const item = read && input.packId ? { ...read, packId: input.packId } : read;
    if (!item) {
      problems = ["unreadable_reply"];
      reason = "unreadable_reply";
      await deps.store.recordRejection({ ...base, stage: "parse", problems, judgeModel: null, candidate: clip(reply.text, cfg.judge.maxStoredChars) });
      continue;
    }
    problems = [...itemProblems(item, cfg), ...(input.extraProblems?.(item) ?? [])];
    if (problems.length) {
      reason = "rules";
      await deps.store.recordRejection({ ...base, stage: "rules", problems, judgeModel: null, candidate: clip(JSON.stringify(item), cfg.judge.maxStoredChars) });
      continue;
    }
    const jp = lessonJudgePrompt(item, input.sourceText);
    let verdict;
    try {
      verdict = await deps.llm.complete({ task: "judge", system: jp.system, user: jp.user, json: true, model: cfg.generation.judgeModel ?? undefined });
    } catch (e) {
      if (e instanceof BudgetExceeded) return { ok: false, error: "budget", reason: "budget" };
      reason = llmFailureReason(e, "judge_error");
      logLlmFailure(reason, input.need, attempt, e);
      problems = ["judge_error"];
      continue;
    }
    const { judge, alternatives } = parseJudge(verdict.text, verdict.model, cfg);
    if (!judge.ok) {
      problems = judge.issues.map((i) => (i.question ? `${i.question}:${i.code}` : i.code));
      if (!problems.length) problems = ["judge_low_score"];
      reason = "judge";
      await deps.store.recordRejection({ ...base, stage: "judge", problems, judgeModel: judge.model, candidate: clip(JSON.stringify(item), cfg.judge.maxStoredChars) });
      continue;
    }
    const withAlternatives = mergeAlternatives(item, alternatives, cfg);
    const bandCounts = await deps.bandProfile(item.language, targetLanguageText(withAlternatives));
    const saved: LibraryItem = { ...withAlternatives, bandCounts };
    await deps.store.insert(saved, emptyStats(judge.score), { writerModel: reply.model, judge });
    return { ok: true, item: saved, judge };
  }
  return { ok: false, error: "generation_failed", reason };
}

// ---------------------------------------------------------------------------
// The request path

/**
 * H3: whether this caller may cause a fresh item. Guests never do (`no_shared_item`: they reuse only). A signed-in
 * learner spends their own daily allowance first (`lesson_user:<id>`: `userDailyCap` for personal items,
 * `sharedUserDailyCap` otherwise), then the service's. Null when generation may go ahead.
 */
async function generationAllowed(
  deps: LibraryDeps, userId: string | null, personal: boolean, cfg: LibCfg,
): Promise<{ ok: false; error: "no_shared_item" | "user_cap" | "global_cap" } | null> {
  if (userId === null) return { ok: false, error: "no_shared_item" };
  const day = utcDayOf(deps.now());
  const userCap = personal ? cfg.generation.userDailyCap : cfg.generation.sharedUserDailyCap;
  if (!(await deps.caps.consumeGlobal(`lesson_user:${userId}`, day, userCap))) return { ok: false, error: "user_cap" };
  if (!(await deps.caps.consumeGlobal("lesson_generate", day, cfg.generation.dailyCap))) return { ok: false, error: "global_cap" };
  return null;
}

/** One need answered: the best library fit, or a new checked item. */
export async function getItem(
  deps: LibraryDeps,
  req: GetRequest,
  caller: { tier: "guest" | "free" | "paid"; userId: string | null },
): Promise<GetOutcome> {
  const cfg = deps.cfg ?? CONFIG.lessonLibrary;
  if (req.need.packId) return await getCorePackItem(deps, req, cfg, caller);
  const personal = personalAllowed(caller.tier, caller.userId, cfg);
  const need = req.need;
  const learner: LearnerContext = personal ? req.learner : { ...req.learner, recurringErrors: [] };

  // A comprehension check is keyed by its source AND the text it was written from.
  let sourceText: string | null = null;
  let source: LibrarySource | null = null;
  const guest = caller.userId === null;
  if (need.source !== null && guest) {
    // H3: a guest never causes a source fetch; any saved check for this exact source ref will do.
    source = { kind: need.source.kind, ref: sourceRef(need.source), textHash: "" };
  } else if (need.source !== null) {
    const raw = await deps.sources.text(need.source, need.language, need.level);
    const text = raw?.trim().slice(0, cfg.maxSourceChars) ?? "";
    if (text.split(/\s+/).filter(Boolean).length < cfg.comprehension.minSourceWords) return { ok: false, error: "source_unavailable" };
    sourceText = text;
    source = { kind: need.source.kind, ref: sourceRef(need.source), textHash: await sha256Hex(text) };
  }

  const all = await deps.store.candidates({
    language: need.language, type: need.type, levels: levelsAround(need.level), conceptId: need.conceptId,
    targets: need.targets, sourceRef: source?.ref ?? null, limit: cfg.fit.candidateLimit,
  });
  const candidates = source && !guest ? all.filter((c) => c.item.source?.textHash === source!.textHash) : all;
  const { best, fit } = bestFit(need, learner, candidates, !personal, !personal, cfg);
  if (best && fit) {
    await deps.store.markServed(best.item.id);
    return { ok: true, item: best.item, reused: true, fit: fit.score };
  }

  const genNeed = generationNeed(need, personal);
  if (genNeed === null) return { ok: false, error: "no_shared_item" };
  // Signed-in callers only: a guest is answered no_shared_item below whatever the id (H3).
  if (caller.userId !== null && !conceptKnown(genNeed.language, genNeed.conceptId)) return { ok: false, error: "unknown_concept" };
  const capped = await generationAllowed(deps, caller.userId, personal, cfg);
  if (capped) return capped;
  const isPersonal = personal && (genNeed.targets.length > 0 || learner.recurringErrors.length > 0);
  const made = await generateItem(deps, {
    need: genNeed, nativeLanguage: itemNativeLanguage(genNeed, cfg), recurringErrors: personal ? learner.recurringErrors : [],
    sourceText, source, personal: isPersonal,
  });
  if (!made.ok) return { ok: false, error: made.error };
  await deps.store.markServed(made.item.id);
  return { ok: true, item: made.item, reused: false, fit: null };
}

/**
 * FE-13: a core-track word pack. The same for every learner and tier: the library's saved item for
 * exactly this pack (any variant the judge passed, seen or not: the pack is the point), else one
 * generated for everyone, which must teach every lemma of the pack. The answer carries the pack's
 * lemma map so the device books each drill answer as evidence on the right word.
 */
async function getCorePackItem(deps: LibraryDeps, req: GetRequest, cfg: LibCfg, caller: { userId: string | null }): Promise<GetOutcome> {
  const need = req.need;
  if (!deps.corePacks || !need.packId) return { ok: false, error: "pack_not_found" };
  const pack = await resolveCorePack(deps.corePacks, need.language, need.packId);
  if (!pack) return { ok: false, error: "pack_not_found" };
  const userId = caller.userId;
  const packNeed: LessonNeed = { ...need, conceptId: null, theme: null, source: null, targets: pack.lemmas.map((l) => l.target) };
  const shared: LearnerContext = { ...req.learner, recurringErrors: [], seenItemIds: [] };
  const all = await deps.store.candidates({
    language: need.language, type: "word_pack", levels: levelsAround(need.level), conceptId: null,
    targets: packNeed.targets, sourceRef: null, limit: cfg.fit.candidateLimit,
  });
  const { best, fit } = bestFit(packNeed, shared, all.filter((c) => isItemForPack(c.item, pack)), true, true, cfg);
  if (best && fit) {
    await deps.store.markServed(best.item.id);
    return { ok: true, item: best.item, reused: true, fit: fit.score, pack: packLemmaMap(pack) };
  }
  const capped = await generationAllowed(deps, userId, false, cfg);
  if (capped) return capped;
  const made = await generateItem(deps, {
    need: packNeed, nativeLanguage: itemNativeLanguage(packNeed, cfg), recurringErrors: [], sourceText: null, source: null, personal: false,
    packId: pack.packId, extraProblems: (item) => corePackProblems(item, pack),
  });
  if (!made.ok) return { ok: false, error: made.error };
  await deps.store.markServed(made.item.id);
  return { ok: true, item: made.item, reused: false, fit: null, pack: packLemmaMap(pack) };
}

/** H4: the once-per-learner claim on an item's outcome (`claim_lesson_outcome`, migration 0020). */
export interface OutcomeVotes {
  /** True only for this learner's first outcome on an existing item. Throws when the store fails. */
  claim(itemId: string, userId: string): Promise<boolean>;
}

export type UserOutcome = { ok: true; status: ItemStatus; counted: boolean } | { ok: false; error: "sign_in_required" | "not_found" };

/**
 * H4: an outcome from a signed-in learner, counted once per learner and item. A repeat is answered with the item's
 * current status and changes nothing (the device's report() only needs a 2xx); a guest gets `sign_in_required`.
 */
export async function recordUserOutcome(
  deps: Pick<LibraryDeps, "store" | "cfg">, votes: OutcomeVotes, userId: string | null, itemId: string, outcome: ItemOutcome,
): Promise<UserOutcome> {
  if (userId === null) return { ok: false, error: "sign_in_required" };
  if (!(await votes.claim(itemId, userId))) {
    const existing = await deps.store.get(itemId);
    return existing ? { ok: true, status: existing.item.status, counted: false } : { ok: false, error: "not_found" };
  }
  const status = await recordItemOutcome(deps, itemId, outcome);
  return status === null ? { ok: false, error: "not_found" } : { ok: true, status, counted: true };
}

/** Records one outcome and moves the variant's status (promoted, retired) when the outcomes say so. */
export async function recordItemOutcome(deps: Pick<LibraryDeps, "store" | "cfg">, itemId: string, outcome: ItemOutcome): Promise<ItemStatus | null> {
  const cfg = deps.cfg ?? CONFIG.lessonLibrary;
  const updated = await deps.store.recordOutcome(itemId, outcome);
  if (!updated) return null;
  const next = variantStatus(updated.item.status, updated.stats, cfg);
  if (next !== updated.item.status) await deps.store.setStatus(itemId, next);
  return next;
}

// ---------------------------------------------------------------------------
// The starter-set batch job

export interface StarterPlan {
  language: string;
  concepts: { id: string; level: CefrBand }[];
  natives?: string[];
  types?: LibraryItemType[];
}

export interface StarterStats {
  generated: number;
  present: number;
  failed: number;
  /** R3: failed items by the last attempt's reason (e.g. `{ "llm_error:402": 24 }`), so the run row says why. */
  failedByReason: Record<string, number>;
  /** Concept ids of the plan that are not in the language's course map (never generated). */
  unknownConcepts: string[];
  stopped: "done" | "max_per_run" | "time" | "budget" | "global_cap";
}

/**
 * Keeps `starter.perConcept` shared items per (concept, type, native language) for a language:
 * generic variants (no targets, no theme), generated through the same checks and judge as any
 * other item. Bounded by `starter.maxPerRun`, the time budget, the daily cap and the LLM budget.
 */
/** R3: one failed item, counted overall and by its reason. */
export function countFailure(stats: { failed: number; failedByReason: Record<string, number> }, reason: string): void {
  stats.failed++;
  stats.failedByReason[reason] = (stats.failedByReason[reason] ?? 0) + 1;
}

export async function runStarterSet(deps: LibraryDeps, plan: StarterPlan, timeLeft: () => number): Promise<StarterStats> {
  const cfg = deps.cfg ?? CONFIG.lessonLibrary;
  const natives = (plan.natives ?? cfg.starter.natives).filter((n) => n !== plan.language);
  const types = (plan.types ?? cfg.starter.types as LibraryItemType[]).filter((t) => t !== "comprehension_check");
  const stats: StarterStats = { generated: 0, present: 0, failed: 0, failedByReason: {}, unknownConcepts: [], stopped: "done" };
  for (const concept of plan.concepts) {
    if (!conceptKnown(plan.language, concept.id)) {
      stats.unknownConcepts.push(concept.id);
      continue;
    }
    for (const type of types) {
      for (const native of natives) {
        if (stats.generated >= cfg.starter.maxPerRun) return { ...stats, stopped: "max_per_run" };
        if (timeLeft() <= 0) return { ...stats, stopped: "time" };
        const need: LessonNeed = {
          type, language: plan.language, nativeLanguage: native, level: concept.level, conceptId: concept.id, targets: [], theme: null, source: null,
        };
        const have = await deps.store.countShared({ language: plan.language, type, conceptId: concept.id, level: concept.level, nativeLanguage: native });
        if (have >= cfg.starter.perConcept) {
          stats.present++;
          continue;
        }
        if (!(await deps.caps.consumeGlobal("lesson_generate", utcDayOf(deps.now()), cfg.generation.dailyCap))) return { ...stats, stopped: "global_cap" };
        const made = await generateItem(deps, { need, nativeLanguage: native, recurringErrors: [], sourceText: null, source: null, personal: false });
        if (made.ok) stats.generated++;
        else if (made.error === "budget") return { ...stats, stopped: "budget" };
        else countFailure(stats, made.reason);
      }
    }
  }
  return stats;
}

// ---------------------------------------------------------------------------
// In-memory ports (tests and dry runs)

export class MemoryLessonLibrary implements LessonLibraryStore {
  items = new Map<string, Candidate>();
  rejections: Rejection[] = [];
  served = new Map<string, number>();

  candidates(q: CandidateQuery): Promise<Candidate[]> {
    const out = [...this.items.values()].filter((c) => {
      const i = c.item;
      if (i.language !== q.language || i.type !== q.type || i.status === "retired" || !q.levels.includes(i.level)) return false;
      if (q.sourceRef !== null) return i.source?.ref === q.sourceRef;
      if (q.targets.length > 0) return i.targets.some((t) => q.targets.includes(t)) || (q.conceptId !== null && i.conceptId === q.conceptId);
      return q.conceptId === null || i.conceptId === q.conceptId;
    });
    return Promise.resolve(structuredClone(out.slice(0, q.limit)));
  }
  insert(item: LibraryItem, stats: ItemStats): Promise<void> {
    this.items.set(item.id, structuredClone({ item, stats }));
    return Promise.resolve();
  }
  get(id: string): Promise<Candidate | null> {
    const c = this.items.get(id);
    return Promise.resolve(c ? structuredClone(c) : null);
  }
  recordOutcome(id: string, outcome: ItemOutcome): Promise<Candidate | null> {
    const c = this.items.get(id);
    if (!c) return Promise.resolve(null);
    c.stats = addOutcome(c.stats, outcome);
    return Promise.resolve(structuredClone(c));
  }
  setStatus(id: string, status: ItemStatus): Promise<void> {
    const c = this.items.get(id);
    if (c) c.item.status = status;
    return Promise.resolve();
  }
  markServed(id: string): Promise<void> {
    this.served.set(id, (this.served.get(id) ?? 0) + 1);
    const c = this.items.get(id);
    if (c) c.stats.served++;
    return Promise.resolve();
  }
  recordRejection(r: Rejection): Promise<void> {
    this.rejections.push(r);
    return Promise.resolve();
  }
  countShared(q: { language: string; type: LibraryItemType; conceptId: string; level: CefrBand; nativeLanguage: string | null }): Promise<number> {
    let n = 0;
    for (const { item: i } of this.items.values()) {
      if (i.language === q.language && i.type === q.type && i.conceptId === q.conceptId && i.level === q.level && i.nativeLanguage === q.nativeLanguage &&
        !i.personal && i.status !== "retired") n++;
    }
    return Promise.resolve(n);
  }
}

/** Outcome claims in memory (tests): one per (item, user), only for items the store holds. */
export class MemoryOutcomeVotes implements OutcomeVotes {
  votes = new Set<string>();
  private store: LessonLibraryStore;
  constructor(store: LessonLibraryStore) {
    this.store = store;
  }
  async claim(itemId: string, userId: string): Promise<boolean> {
    if (!(await this.store.get(itemId))) return false;
    const key = `${itemId}|${userId}`;
    if (this.votes.has(key)) return false;
    this.votes.add(key);
    return true;
  }
}

/** Source texts from a map keyed by `sourceRef` (tests). */
export class MemorySourceTexts implements SourceTexts {
  texts: Map<string, string>;
  calls = 0;
  constructor(texts: Record<string, string> = {}) {
    this.texts = new Map(Object.entries(texts));
  }
  text(source: NeedSource): Promise<string | null> {
    this.calls++;
    return Promise.resolve(this.texts.get(sourceRef(source)) ?? null);
  }
}

export type { FitResult };
