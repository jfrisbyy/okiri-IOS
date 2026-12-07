// clip_finder.ts — a faithful port of ios/FluentFrenchIOS/Services/ClipFinder.swift.
//
// Picks the most watchable window of a long video from its transcript. A
// window qualifies when it
//  • lasts between CONFIG.clip.minSeconds and maxSeconds;
//  • starts at a sentence start and ends on sentence-end punctuation;
//  • starts after the intro (introSkipSeconds / introSkipFraction) and ends
//    before the outro (outroSkipSeconds);
//  • keeps speech density inside the readable words-per-second band.
// Qualifying windows are scored on density (closest to the middle of the
// band), length (closest to targetSeconds) and a capped bonus for "?" and "!"
// as a reaction proxy. Auto-generated captions often carry no punctuation, so
// when no window qualifies strictly the search runs again on plain caption-line
// boundaries. With no usable transcript the window is a fixed fraction into the
// video (fallbackStartFraction).
//
// Port notes (keep in step with the Swift):
//  • Swift's Character.isUppercase / isNumber / isLetter / isWhitespace are
//    mapped to the Unicode property escapes \p{Lu}, \p{N}, \p{L} and \s.
//  • Iteration is over Unicode code points (Array.from), as Swift iterates
//    Characters; the punctuation sets are single code points either way.
//  • Pure: segments, a duration and the clip config in; a window out.

import { CONFIG } from "./config.ts";
import type { ClipMethod, ClipWindow, TranscriptSegment } from "./types.ts";

export type ClipConfig = typeof CONFIG.clip;

export interface ClipChoice {
  window: ClipWindow;
  method: ClipMethod;
}

const ENDERS = new Set([".", "!", "?", "…"]);
const CLOSERS = new Set(["\"", "»", "”", "’", ")", "]"]);
const OPENERS = new Set(["\"", "«", "“", "-", "–", "—", "¿", "¡"]);

/** Ties within this keep the earlier window. */
const SCORE_EPSILON = 1e-9;
/** Swift's Double.ulpOfOne. */
const ULP_OF_ONE = Number.EPSILON;

const UPPER = /^\p{Lu}$/u;
const NUMBER = /^\p{N}$/u;
const LETTER_OR_NUMBER = /[\p{L}\p{N}]/u;

/** The best window for a video of `durationSeconds` (0 = unknown) with this transcript. */
export function bestWindow(segments: TranscriptSegment[], durationSeconds: number, cfg: ClipConfig = CONFIG.clip): ClipWindow {
  return choose(segments, durationSeconds, cfg).window;
}

/** `bestWindow` with the method that produced it. */
export function choose(segments: TranscriptSegment[], durationSeconds: number, cfg: ClipConfig = CONFIG.clip): ClipChoice {
  const lines = segments
    .filter((s) => s.text.trim() !== "" && Number.isFinite(s.start) && Number.isFinite(s.duration))
    // Array.prototype.sort is stable, as the Swift relies on for equal starts.
    .sort((a, b) => a.start - b.start);
  if (lines.length === 0) {
    return { window: fallbackWindow(durationSeconds, cfg), method: "fallback" };
  }
  const lastEnd = Math.max(...lines.map((l) => l.start + Math.max(0, l.duration)));
  const duration = durationSeconds > 0 ? durationSeconds : lastEnd;
  const strict = search(lines, duration, true, cfg);
  if (strict) return { window: strict, method: "sentences" };
  const relaxed = search(lines, duration, false, cfg);
  if (relaxed) return { window: relaxed, method: "captionLines" };
  return { window: fallbackWindow(Math.round(duration), cfg), method: "fallback" };
}

/**
 * A target-length window `fallbackStartFraction` into the video; the whole
 * video when it is shorter than the minimum clip.
 */
export function fallbackWindow(durationSeconds: number, cfg: ClipConfig = CONFIG.clip): ClipWindow {
  const target = cfg.targetSeconds;
  if (!(durationSeconds > 0)) return { start: 0, end: target };
  const duration = durationSeconds;
  if (!(duration > cfg.minSeconds)) return { start: 0, end: duration };
  const length = Math.min(target, duration);
  const start = Math.min(duration * cfg.fallbackStartFraction, duration - length);
  return { start: Math.max(0, start), end: Math.max(0, start) + length };
}

// MARK: - Rules

/** Sentence-end punctuation (closing quotes and brackets may follow it). */
export function endsSentence(text: string): boolean {
  const chars = Array.from(text.trim());
  while (chars.length > 0 && CLOSERS.has(chars[chars.length - 1])) chars.pop();
  // Swift trims `.whitespaces` (not newlines) here; the outer trim already removed newlines.
  const trimmed = Array.from(chars.join("").replace(/^[ \t \p{Zs}]+|[ \t \p{Zs}]+$/gu, ""));
  if (trimmed.length === 0) return false;
  return ENDERS.has(trimmed[trimmed.length - 1]);
}

/**
 * A line starts a sentence when the line before it ended one (the first line
 * always does) and it opens on an upper-case letter, a digit, a dash or a quote.
 */
export function startsSentence(text: string, previous: string | null): boolean {
  if (previous !== null && !endsSentence(previous)) return false;
  const first = Array.from(text.trim())[0];
  if (first === undefined) return false;
  return UPPER.test(first) || NUMBER.test(first) || OPENERS.has(first);
}

/** Words in a line (whitespace-separated tokens holding a letter or digit). */
export function wordCount(text: string): number {
  return text.split(/\s+/u).filter((token) => token !== "" && LETTER_OR_NUMBER.test(token)).length;
}

/** "?" and "!" in a line, the reaction proxy. */
export function reactionMarks(text: string): number {
  let n = 0;
  for (const ch of text) if (ch === "?" || ch === "!") n++;
  return n;
}

// MARK: - Search

function search(lines: TranscriptSegment[], duration: number, sentenceBounded: boolean, cfg: ClipConfig): ClipWindow | null {
  const introSkip = Math.max(cfg.introSkipSeconds, duration * cfg.introSkipFraction);
  const latestEnd = duration - cfg.outroSkipSeconds;
  const words = lines.map((l) => wordCount(l.text));
  const marks = lines.map((l) => reactionMarks(l.text));
  let best: { window: ClipWindow; score: number } | null = null;

  for (let i = 0; i < lines.length; i++) {
    const start = lines[i].start;
    if (!(start >= introSkip)) continue;
    if (sentenceBounded && !startsSentence(lines[i].text, i > 0 ? lines[i - 1].text : null)) continue;
    let wordTotal = 0;
    let markTotal = 0;
    for (let j = i; j < lines.length; j++) {
      wordTotal += words[j];
      markTotal += marks[j];
      const end = lines[j].start + Math.max(0, lines[j].duration);
      const length = end - start;
      if (length > cfg.maxSeconds) break;
      if (end > latestEnd) break;
      if (!(length >= cfg.minSeconds)) continue;
      if (sentenceBounded && !endsSentence(lines[j].text)) continue;
      const density = wordTotal / length;
      if (!(density >= cfg.minWordsPerSecond && density <= cfg.maxWordsPerSecond)) continue;
      const s = score(length, density, markTotal, cfg);
      if (best !== null && s <= best.score + SCORE_EPSILON) continue;
      best = { window: { start, end }, score: s };
    }
  }
  return best?.window ?? null;
}

/**
 * Higher is better: density near the middle of the readable band, length near
 * the target, plus the capped reaction bonus.
 */
export function score(length: number, density: number, reactionMarkCount: number, cfg: ClipConfig = CONFIG.clip): number {
  const low = cfg.minWordsPerSecond;
  const high = cfg.maxWordsPerSecond;
  const mid = (low + high) / 2;
  const halfBand = Math.max((high - low) / 2, ULP_OF_ONE);
  const densityPenalty = (Math.abs(density - mid) / halfBand) * cfg.densityWeight;
  const target = Math.max(cfg.targetSeconds, ULP_OF_ONE);
  const lengthPenalty = (Math.abs(length - target) / target) * cfg.lengthWeight;
  const reaction = Math.min(cfg.reactionBonusCap, reactionMarkCount * cfg.reactionBonus);
  return 1 - densityPenalty - lengthPenalty + reaction;
}
