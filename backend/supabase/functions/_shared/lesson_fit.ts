// lesson_fit.ts — the library-fit decision: reuse the best saved item, or generate a new one
// (pass-3 notes, 8 December 2026: "Reuse or regenerate: an explicit library-fit decision").
// Pure.
//
// For one need, every library candidate of the same type and language is scored on:
//   target   — the concept, the word or phrase set (F1 of the learner's targets against the
//              item's), a scenario pack's situation (theme), or a comprehension check's source;
//   level    — the same band, or one band away at a discount; never further;
//   native   — the learner's language for explanations; an item with no native text fits any
//              learner from CONFIG.lessonLibrary.targetOnlyFitsFrom;
//   comprehensibility — the item's expected known-token coverage for THIS learner, from the
//              item's token counts per frequency band and the learner's P(known) per band (the
//              device sends that profile, never a word list);
//   theme    — the need's theme or one of the learner's interests;
//   notSeen  — an item the learner has seen is never reused for them (a gate);
//   quality  — the item's quality from the judge and its outcomes, plus a bonus once promoted.
// Gates (a wrong language or type, a retired item, an item seen, a level two bands away, the wrong
// native language, a personal item for someone else, a target match under the type's minimum)
// rule a candidate out. The weighted mean of the terms is compared with the type's threshold.

import { CEFR_BANDS, CONFIG } from "./config.ts";
import type { CefrBand } from "./config.ts";
import type { LearnerContext, LessonNeed, LibraryItem } from "./lesson_contract.ts";
import { sourceRef } from "./lesson_contract.ts";
import { qualityOf } from "./lesson_quality.ts";
import type { ItemStats } from "./lesson_quality.ts";

type LibCfg = typeof CONFIG.lessonLibrary;

export interface FitTerms {
  target: number;
  level: number;
  native: number;
  comprehensibility: number;
  theme: number;
  notSeen: number;
  quality: number;
}

export interface FitResult {
  itemId: string;
  /** Weighted mean of the terms, 0…1 (0 when gated). */
  score: number;
  terms: FitTerms;
  /** Why the candidate cannot be reused at all; null when it can. */
  gate: string | null;
  /** Clears the type's threshold and no gate applies. */
  reusable: boolean;
}

export interface Candidate {
  item: LibraryItem;
  stats: ItemStats;
}

function bandIndex(b: string): number {
  return CEFR_BANDS.indexOf(b as CefrBand);
}

/** F1 of two target sets (1 when both are empty). */
export function setMatch(need: string[], item: string[]): number {
  if (need.length === 0 && item.length === 0) return 1;
  if (need.length === 0 || item.length === 0) return 0;
  const a = new Set(need), b = new Set(item);
  let both = 0;
  for (const t of a) if (b.has(t)) both++;
  if (both === 0) return 0;
  const recall = both / a.size, precision = both / b.size;
  return (2 * recall * precision) / (recall + precision);
}

/** The concept (or theme) earns the floor; the words used earn the rest. */
function partialMatch(words: number): number {
  const floor = CONFIG.lessonLibrary.fit.conceptMatchFloor;
  return floor + (1 - floor) * words;
}

/** How well the item serves the need's targets, 0…1. */
export function targetMatch(need: LessonNeed, item: LibraryItem): number {
  if (need.type === "comprehension_check") {
    return need.source !== null && item.source !== null && item.source.ref === sourceRef(need.source) ? 1 : 0;
  }
  const conceptOk = need.conceptId === null || item.conceptId === need.conceptId;
  if (need.type === "micro_lesson" || need.type === "lesson_set") {
    if (!conceptOk) return 0;
    // A concept lesson for personal targets: the concept, then how many of the words it uses.
    return need.targets.length === 0 ? 1 : partialMatch(setMatch(need.targets, item.targets));
  }
  // A scenario pack is its situation: the theme first, then the words when the need lists some.
  if (need.type === "scenario_pack") {
    if (item.theme !== need.theme) return 0;
    return need.targets.length === 0 ? 1 : partialMatch(setMatch(need.targets, item.targets));
  }
  // Word and phrase packs: the word or phrase set; a concept-keyed request matches on the concept.
  if (need.targets.length === 0) return conceptOk && item.conceptId !== null ? 1 : 0;
  const words = setMatch(need.targets, item.targets);
  return need.conceptId !== null && item.conceptId === need.conceptId ? Math.max(words, partialMatch(words)) : words;
}

/** Expected share of the item's target-language tokens this learner knows; null when either side has no data. */
export function expectedCoverage(bandCounts: number[] | null, coverageByBand: number[]): number | null {
  if (!bandCounts || bandCounts.length === 0 || coverageByBand.length === 0) return null;
  let tokens = 0, known = 0;
  for (let i = 0; i < bandCounts.length; i++) {
    const n = Math.max(0, bandCounts[i] ?? 0);
    if (n === 0) continue;
    const p = coverageByBand[Math.min(i, coverageByBand.length - 1)] ?? 0;
    tokens += n;
    known += n * Math.min(1, Math.max(0, p));
  }
  return tokens > 0 ? known / tokens : null;
}

export function comprehensibilityTerm(item: LibraryItem, learner: LearnerContext, cfg: LibCfg = CONFIG.lessonLibrary): number {
  const cov = expectedCoverage(item.bandCounts, learner.coverageByBand);
  if (cov === null) return cfg.fit.unknownComprehensibility;
  const { coverageFloor: lo, coverageComfort: hi } = cfg.fit;
  if (hi <= lo) return cov >= hi ? 1 : 0;
  return Math.min(1, Math.max(0, (cov - lo) / (hi - lo)));
}

export function themeTerm(need: LessonNeed, item: LibraryItem, learner: LearnerContext, cfg: LibCfg = CONFIG.lessonLibrary): number {
  if (need.theme !== null) {
    if (item.theme === need.theme) return 1;
    return item.theme === null ? cfg.fit.neutralTheme : 0;
  }
  if (item.theme === null) return 1;
  return learner.interests.includes(item.theme) ? 1 : cfg.fit.neutralTheme;
}

/** Scores one candidate for one need. `sharedOnly` (guest and free learners) rules out personal items. */
export function fitScore(need: LessonNeed, learner: LearnerContext, c: Candidate, sharedOnly: boolean, cfg: LibCfg = CONFIG.lessonLibrary): FitResult {
  const item = c.item;
  const zero: FitTerms = { target: 0, level: 0, native: 0, comprehensibility: 0, theme: 0, notSeen: 0, quality: 0 };
  const gated = (gate: string): FitResult => ({ itemId: item.id, score: 0, terms: zero, gate, reusable: false });
  if (item.language !== need.language) return gated("language");
  if (item.type !== need.type) return gated("type");
  if (item.status === "retired") return gated("retired");
  if (learner.seenItemIds.includes(item.id)) return gated("seen");
  if (sharedOnly && item.personal) return gated("personal");

  const distance = Math.abs(bandIndex(item.level) - bandIndex(need.level));
  if (distance > 1) return gated("level");
  const level = distance === 0 ? 1 : cfg.fit.adjacentLevel;

  let native: number;
  if (item.nativeLanguage === need.nativeLanguage) native = 1;
  else if (item.nativeLanguage === null && bandIndex(need.level) >= bandIndex(cfg.targetOnlyFitsFrom)) native = 1;
  else return gated("native");

  const target = targetMatch(need, item);
  if (target < (cfg.fit.minTargetMatch[need.type] ?? 1)) return gated("target");

  const promoted = item.status === "promoted" ? cfg.variants.promotedBonus : 0;
  const terms: FitTerms = {
    target,
    level,
    native,
    comprehensibility: comprehensibilityTerm(item, learner, cfg),
    theme: themeTerm(need, item, learner, cfg),
    notSeen: 1,
    quality: Math.min(1, qualityOf(c.stats, cfg) + promoted),
  };
  const w = cfg.fit.weights;
  let sum = 0, weights = 0;
  for (const [k, v] of Object.entries(terms)) {
    const weight = w[k] ?? 0;
    sum += weight * v;
    weights += weight;
  }
  const score = weights > 0 ? sum / weights : 0;
  const threshold = cfg.fit.thresholds[need.type] ?? 1;
  return { itemId: item.id, score, terms, gate: null, reusable: score >= threshold };
}

/**
 * The best candidate for a need, highest score first (ties: promoted, then newer, then id), and
 * whether it clears the threshold. `acceptBelowThreshold` (shared tiers, who never cause personal
 * generation) takes the best ungated candidate whatever its score.
 */
export function bestFit(
  need: LessonNeed, learner: LearnerContext, candidates: Candidate[], sharedOnly: boolean, acceptBelowThreshold: boolean,
  cfg: LibCfg = CONFIG.lessonLibrary,
): { best: Candidate | null; fit: FitResult | null; scored: FitResult[] } {
  const scored = candidates.map((c) => ({ c, f: fitScore(need, learner, c, sharedOnly, cfg) }));
  const open = scored.filter((s) => s.f.gate === null).sort((a, b) => {
    if (b.f.score !== a.f.score) return b.f.score - a.f.score;
    if (a.c.item.createdAt !== b.c.item.createdAt) return a.c.item.createdAt < b.c.item.createdAt ? 1 : -1;
    return a.c.item.id < b.c.item.id ? -1 : 1;
  });
  const top = open[0];
  const usable = top && (top.f.reusable || acceptBelowThreshold) ? top : null;
  return { best: usable?.c ?? null, fit: usable?.f ?? null, scored: scored.map((s) => s.f) };
}
