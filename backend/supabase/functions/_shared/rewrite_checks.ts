// rewrite_checks.ts — the honesty checks every per-learner rewrite (and every
// discover piece) must pass before it is shown. Pure functions.
//
//  * never word for word: word-trigram share and the longest copied run
//    against the source (strictest at C1/C2, where text is closest to a
//    paraphrase of the source);
//  * never longer than a share of the source;
//  * the credit label and links are never inside generated text;
//  * outlet quotes are removed from news rewrites.

import { CONFIG } from "./config.ts";
import type { CefrBand } from "./config.ts";
import { isAdvanced } from "./languages.ts";
import { fold, ngrams, tokenize, wordCount } from "./text_utils.ts";
import type { Rewrite } from "./originals_types.ts";

export interface OverlapMetrics {
  /** Share of the candidate's word trigrams that also occur in the source (0–1). */
  trigramShare: number;
  /** Longest run of consecutive candidate words found contiguously in the source. */
  longestRun: number;
}

export function trigramShare(candidate: string, source: string): number {
  const cand = ngrams(tokenize(fold(candidate)), 3);
  if (cand.length === 0) return 0;
  const src = new Set(ngrams(tokenize(fold(source)), 3));
  let hit = 0;
  for (const g of cand) if (src.has(g)) hit++;
  return hit / cand.length;
}

/** Longest common contiguous token run (DP over tokens; O(n·m), fine for article sizes). */
export function longestCopiedRun(candidate: string, source: string): number {
  const a = tokenize(fold(candidate));
  const b = tokenize(fold(source));
  if (a.length === 0 || b.length === 0) return 0;
  let best = 0;
  let prev = new Uint16Array(b.length + 1);
  for (let i = 1; i <= a.length; i++) {
    const cur = new Uint16Array(b.length + 1);
    for (let j = 1; j <= b.length; j++) {
      if (a[i - 1] === b[j - 1]) {
        cur[j] = prev[j - 1] + 1;
        if (cur[j] > best) best = cur[j];
      }
    }
    prev = cur;
  }
  return best;
}

export function overlapMetrics(candidate: string, source: string): OverlapMetrics {
  return { trigramShare: trigramShare(candidate, source), longestRun: longestCopiedRun(candidate, source) };
}

export interface OverlapLimits {
  maxTrigramShare: number;
  maxCopiedRun: number;
}

export function overlapLimits(level: CefrBand): OverlapLimits {
  const R = CONFIG.rewrite;
  return isAdvanced(level)
    ? { maxTrigramShare: R.maxTrigramShareAdvanced, maxCopiedRun: R.maxCopiedRunWordsAdvanced }
    : { maxTrigramShare: R.maxTrigramShare, maxCopiedRun: R.maxCopiedRunWords };
}

export type RewriteProblem =
  | "empty"
  | "too_close_to_source"
  | "copied_run"
  | "too_long_for_source"
  | "headline_too_long"
  | "label_in_text"
  | "link_in_text"
  | "names_outlet"
  | "sentence_too_long";

export interface CheckResult {
  ok: boolean;
  problems: RewriteProblem[];
  metrics: OverlapMetrics & { words: number; sourceWords: number; longestSentence: number };
}

const LABEL = /(okiri\s+(summary|piece|story)|source\s*:|©|all rights reserved)/i;
const LINK = /(https?:\/\/|www\.)\S+/i;

export function splitSentences(text: string): string[] {
  return (text.match(/[^.!?…。！？]+[.!?…。！？]*/g) ?? []).map((s) => s.trim()).filter(Boolean);
}

/**
 * Runs every check on a candidate rewrite against the source body. With `outletName`, text that
 * names the outlet fails too: the app builds "Okiri summary · source: X" from structured fields.
 */
export function checkRewrite(candidate: { headline: string; paragraphs: string[] }, sourceBody: string, level: CefrBand, outletName: string | null = null): CheckResult {
  const R = CONFIG.rewrite;
  const text = candidate.paragraphs.join("\n");
  const words = wordCount(text);
  const sourceWords = wordCount(sourceBody);
  const m = overlapMetrics(text, sourceBody);
  const headlineOverlap = overlapMetrics(candidate.headline, sourceBody);
  let longestSentence = 0;
  for (const s of splitSentences(text)) longestSentence = Math.max(longestSentence, wordCount(s));
  const problems: RewriteProblem[] = [];
  if (words === 0 || candidate.headline.trim() === "") problems.push("empty");
  const limits = overlapLimits(level);
  if (m.trigramShare > limits.maxTrigramShare) problems.push("too_close_to_source");
  if (m.longestRun > limits.maxCopiedRun || headlineOverlap.longestRun > limits.maxCopiedRun + 2) problems.push("copied_run");
  if (sourceWords >= 120 && words > sourceWords * R.maxShareOfSourceWords) problems.push("too_long_for_source");
  if (wordCount(candidate.headline) > R.maxHeadlineWords) problems.push("headline_too_long");
  const all = `${candidate.headline}\n${text}`;
  if (LABEL.test(all)) problems.push("label_in_text");
  if (LINK.test(all)) problems.push("link_in_text");
  if (outletName && namesOutlet(all, outletName)) problems.push("names_outlet");
  // A sentence far over the level's ceiling is a quality miss, not a copy; allow 1.5× slack.
  if (longestSentence > (R.sentenceMaxWordsByLevel[level] ?? 40) * 1.5) problems.push("sentence_too_long");
  return { ok: problems.length === 0, problems, metrics: { ...m, words, sourceWords, longestSentence } };
}

const OUTLET_APOSTROPHES = /[’ʼ‘`´]/gu;
/** Text before a match that ends a sentence (or starts the text): a capital there may be the sentence's. */
const SENTENCE_START_BEFORE = /(?:^|[.!?…:\n]["»”')\]]*)\s*["«“(]*\s*$/u;
/** Attribution right before a match ("selon …", "d'après …"): a mention even in lower case. */
const ATTRIBUTION_BEFORE = /(?:^|[^\p{L}\p{N}'])(?:selon|d'après)\s+$/iu;

/**
 * Whether `text` names the outlet (audit D3). Apostrophes are folded on both sides (’ → '), and the
 * name must stand as whole words ("AP" matches "AP said" but not "happen"). Many outlet names are
 * everyday phrases ("le monde", "l'équipe", "le point", "20 minutes", "libération"), so a match is
 * a mention only when:
 *   • it carries the outlet's own casing ("Le Monde", "L'Équipe") and is not at a sentence start,
 *     or is at one but has a capital a sentence start does not explain ("Le Monde rapporte");
 *   • or it follows an attribution ("selon le monde", "d'après Libération"), in any case;
 *   • or the name is several words, none of them a number or a short (≤ 3 letters) word such as an
 *     article ("Harbour Times", "Financial Times"): such a name is not an everyday phrase, so any
 *     casing is a mention.
 * Names shorter than 2 characters never match.
 */
export function namesOutlet(text: string, outletName: string): boolean {
  const name = outletName.trim().replace(OUTLET_APOSTROPHES, "'");
  if (name.length < 2) return false;
  const t = text.replace(OUTLET_APOSTROPHES, "'");
  const escaped = name.replace(/[.*+?^${}()|[\]\\]/g, "\\$&").replace(/\s+/g, "\\s+");
  const exact = new RegExp(`^${escaped}$`, "u");
  const innerCapital = /\p{Lu}/u.test([...name].slice(1).join(""));
  const words = name.split(/[\s']+/u).filter((w) => w !== "");
  const distinctive = words.length >= 2 && words.every((w) => !/\p{N}/u.test(w) && [...w].length > 3);
  for (const m of t.matchAll(new RegExp(`(?<![\\p{L}\\p{N}])${escaped}(?![\\p{L}\\p{N}])`, "giu"))) {
    if (distinctive) return true;
    const before = t.slice(0, m.index);
    if (exact.test(m[0]) && (innerCapital || !SENTENCE_START_BEFORE.test(before))) return true;
    if (ATTRIBUTION_BEFORE.test(before)) return true;
  }
  return false;
}

/** Quality misses that may still be served after the last attempt; every other problem refuses the rewrite. */
const SOFT_PROBLEMS: RewriteProblem[] = ["sentence_too_long", "headline_too_long"];

export function blockingProblems(problems: RewriteProblem[]): RewriteProblem[] {
  return problems.filter((p) => !SOFT_PROBLEMS.includes(p));
}

const QUOTE_SPAN = /[“«„"‘]([^”»"’]{1,600})[”»"’]/g;

/** Removes quoted spans copied from the source (news only) and any stray quotation marks left. */
export function stripCopiedQuotes(text: string, sourceBody: string): string {
  const minWords = CONFIG.rewrite.stripQuotedSpanWords;
  const out = text.replace(QUOTE_SPAN, (_m, inner: string) => {
    const w = wordCount(inner);
    if (w >= minWords && trigramShare(inner, sourceBody) > 0.3) return "";
    return inner;
  });
  return out.replace(/\s{2,}/g, " ").replace(/\s+([,.;:!?])/g, "$1").trim();
}

/** Validates the model's JSON reply into paragraphs. Returns null when the shape is wrong. */
export function validateRewritePayload(obj: Record<string, unknown> | null): { headline: string; paragraphs: string[]; targetWordsUsed: string[] } | null {
  if (!obj) return null;
  const headline = typeof obj.headline === "string" ? obj.headline.trim() : "";
  const paragraphs = Array.isArray(obj.paragraphs)
    ? (obj.paragraphs as unknown[]).filter((p): p is string => typeof p === "string").map((p) => p.trim()).filter(Boolean)
    : [];
  if (!headline || paragraphs.length === 0 || paragraphs.length > 30) return null;
  const used = Array.isArray(obj.targetWordsUsed) ? (obj.targetWordsUsed as unknown[]).filter((w): w is string => typeof w === "string") : [];
  return { headline, paragraphs, targetWordsUsed: used };
}

/** Which of the target words really occur in the text (the model's claim is not trusted). */
export function targetWordsIn(paragraphs: string[], targetWords: string[]): string[] {
  const present = new Set(tokenize(fold(paragraphs.join(" "))));
  return targetWords.filter((w) => present.has(fold(w)));
}

export function simplifiedNote(level: CefrBand): Rewrite["notes"] {
  return (CONFIG.rewrite.simplifiedNoteLevels as readonly string[]).includes(level)
    ? [{ code: "simplified_for_level", defaultText: "Some details are simplified for your level." }]
    : [];
}
