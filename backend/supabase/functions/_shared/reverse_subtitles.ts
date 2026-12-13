// reverse_subtitles.ts — wave 5, reverse videos: target-language subtitles made ONCE per video and shared
// (pass 3 notes, 8 December 2026, "Reverse videos: how they work"). Pure: the LLM is injected (the
// metered client in production, so every call is inside the day's LLM budget and on its ledger).
//
//   native captions (1 Supadata credit, fetched by the `reverse` job through the shared Supadata day)
//     → cleaned lines (timings kept; sound tags like "[Music]" dropped; long lines cut at a word)
//     → translated line by line, in batches, into the target language, in two versions:
//         simple  (A1–A2: short sentences, frequent words, look-alike words where natural)
//         natural (B1+: how a native subtitler would put it)
//     → an LLM checker confirms every line is faithful and correct at its level; a refused line is
//       translated again (`checkerRetries`), and a line refused again is dropped; a version that
//       drops more than `maxDroppedShare` of its lines fails as a whole (never served).
// The output keeps every kept line's start and duration, so the app times and taps the words exactly
// as it does any caption. Labelled "AI subtitles" in the app.
//
// The ONLY target-language text this file lets through is what the generator wrote and the checker
// accepted; nothing is invented or filled in here. Prompts are English instructions.

import { REVERSE_CONFIG } from "./config.ts";
import { extractJson } from "./llm.ts";
import type { LlmClient } from "./llm.ts";
import type { StoredSegment } from "./captions.ts";

type Widened<T> = T extends number ? number : T extends string ? string : T extends boolean ? boolean
  : { readonly [K in keyof T]: Widened<T[K]> };
export type SubtitleCfg = Widened<typeof REVERSE_CONFIG.subtitles>;
const DEFAULT: SubtitleCfg = REVERSE_CONFIG.subtitles;

/** One subtitle job: a video's cleaned native lines into one target language and variant. */
export interface SubtitleJob {
  videoId: string;
  nativeName: string;
  targetName: string;
  variant: string;
  lines: StoredSegment[];
}

export type SubtitleOutcome =
  | { ok: true; segments: StoredSegment[]; dropped: number; calls: number }
  | { ok: false; reason: string; calls: number };

/** A sound or music tag ("[Music]", "(applause)", "♪ ♪"): nothing to translate. */
const SOUND_TAG = /^[\s\[(♪♫*-]*([a-z ]{0,30})?[\])♪♫*\s-]*$/i;

/** Collapses whitespace and cuts a line at the last word boundary within `max` characters. */
export function cutLine(text: string, max: number): string {
  const clean = text.replace(/\s+/g, " ").trim();
  if (clean.length <= max) return clean;
  const head = clean.slice(0, max);
  const space = head.lastIndexOf(" ");
  return (space > max / 2 ? head.slice(0, space) : head).trim();
}

/**
 * The native lines worth translating, timings kept: empty lines and sound tags dropped, long lines cut.
 * Null when the video has too few lines to be worth a card or too many to translate.
 */
export function prepareLines(segments: readonly StoredSegment[], cfg: SubtitleCfg = DEFAULT): StoredSegment[] | null {
  const out: StoredSegment[] = [];
  for (const s of segments) {
    const text = cutLine(s.text ?? "", cfg.maxSourceLineChars);
    if (text === "" || !/\p{L}/u.test(text)) continue;
    if (/^[\[(♪♫]/.test(text) && SOUND_TAG.test(text)) continue;
    if (!(Number.isFinite(s.start) && s.start >= 0 && Number.isFinite(s.dur) && s.dur > 0)) continue;
    out.push({ start: s.start, dur: s.dur, text });
  }
  if (out.length < cfg.minLines || out.length > cfg.maxLines) return null;
  return out;
}

/** The variant's register, in English, for the prompts. */
export function variantGuide(variant: string, nativeName: string): string {
  return variant === "simple"
    ? `SIMPLE version for beginners (CEFR A1–A2): short, plain sentences; the most frequent words; no idioms or slang; ` +
      `where a word that looks like the ${nativeName} word (a cognate) is natural and correct, prefer it. Keep the meaning.`
    : `NATURAL version for intermediate learners (B1 and up): how a good native subtitler would write it, idiomatic and in ` +
      `the speaker's register, faithful to the meaning.`;
}

/** The translation request for one batch; lines are numbered with their index in the video. */
export function translatePrompt(job: SubtitleJob, indices: readonly number[], retry = false, cfg: SubtitleCfg = DEFAULT): { system: string; user: string } {
  const system = [
    `You write ${job.targetName} subtitles for a short video whose speech is in ${job.nativeName}, for people learning ${job.targetName}.`,
    variantGuide(job.variant, job.nativeName),
    `Translate each numbered line on its own, in order; keep its number. Do not merge, split, skip or add lines.`,
    `Keep names, numbers and on-screen references as they are. Add nothing that is not said: no notes, no explanations.`,
    `Each line at most ${cfg.maxLineChars} characters.`,
    `Reply with JSON only: {"lines":[{"i":<number>,"t":"<${job.targetName} line>"}]}.`,
    retry ? `A reviewer refused an earlier attempt at these lines: be exact and faithful.` : ``,
  ].filter((x) => x !== "").join("\n");
  const user = indices.map((i) => `${i}: ${job.lines[i].text}`).join("\n");
  return { system, user };
}

/** The translations a reply gives for `indices`: a usable line per index, and the indices with none. */
export function parseTranslations(text: string, indices: readonly number[], lines: readonly StoredSegment[], cfg: SubtitleCfg = DEFAULT): { got: Map<number, string>; missing: number[] } {
  const got = new Map<number, string>();
  const wanted = new Set(indices);
  const obj = extractJson(text);
  const arr = obj && Array.isArray(obj.lines) ? obj.lines as unknown[] : [];
  for (const raw of arr) {
    if (typeof raw !== "object" || raw === null) continue;
    const r = raw as Record<string, unknown>;
    const i = typeof r.i === "number" ? r.i : typeof r.i === "string" ? Number(r.i) : NaN;
    if (!Number.isInteger(i) || !wanted.has(i) || got.has(i) || typeof r.t !== "string") continue;
    const t = r.t.replace(/\s+/g, " ").trim();
    if (t === "" || t.length > cfg.maxLineChars || !/\p{L}/u.test(t)) continue;
    // A multi-word line handed back unchanged was not translated.
    const source = lines[i]?.text.trim() ?? "";
    if (t.toLowerCase() === source.toLowerCase() && source.split(/\s+/).length > 1) continue;
    got.set(i, t);
  }
  return { got, missing: indices.filter((i) => !got.has(i)) };
}

/** The checker request: every pair numbered, the variant's level named. */
export function checkPrompt(job: SubtitleJob, pairs: readonly { i: number; t: string }[]): { system: string; user: string } {
  const system = [
    `You review ${job.targetName} subtitles translated from ${job.nativeName} for language learners.`,
    `The subtitles should be the ${variantGuide(job.variant, job.nativeName)}`,
    `For each numbered pair, the ${job.targetName} line FAILS if it changes, adds or loses meaning that matters, is not ` +
      `grammatical or correctly spelled ${job.targetName}, or does not fit the version described.`,
    `Reply with JSON only: {"bad":[<numbers of the failing lines>]} ({"bad":[]} when every line passes).`,
  ].join("\n");
  const user = pairs.map((p) => `${p.i}\n${job.nativeName}: ${job.lines[p.i].text}\n${job.targetName}: ${p.t}`).join("\n\n");
  return { system, user };
}

/** The refused indices of a checker reply; an unreadable reply refuses every line (fail closed). */
export function parseCheck(text: string, indices: readonly number[]): Set<number> {
  const obj = extractJson(text);
  if (!obj || !Array.isArray(obj.bad)) return new Set(indices);
  const wanted = new Set(indices);
  const out = new Set<number>();
  for (const x of obj.bad as unknown[]) {
    const n = typeof x === "number" ? x : typeof x === "string" ? Number(x) : NaN;
    if (!Number.isInteger(n) || (typeof x === "string" && !/^\d+$/.test(x))) return new Set(indices);
    if (wanted.has(n)) out.add(n);
  }
  return out;
}

function chunks<T>(xs: readonly T[], size: number): T[][] {
  const out: T[][] = [];
  for (let i = 0; i < xs.length; i += Math.max(1, size)) out.push(xs.slice(i, i + Math.max(1, size)));
  return out;
}

/**
 * The checked subtitles of one job. LLM failures other than the budget propagate (the job records a
 * failure and retries later); every call goes through `llm` (the metered client in production).
 */
export async function makeSubtitles(llm: LlmClient, job: SubtitleJob, cfg: SubtitleCfg = DEFAULT): Promise<SubtitleOutcome> {
  let calls = 0;
  const accepted = new Map<number, string>();
  let pending = job.lines.map((_, i) => i);
  for (let attempt = 0; attempt <= cfg.checkerRetries && pending.length > 0; attempt++) {
    const refused: number[] = [];
    for (const batch of chunks(pending, cfg.linesPerBatch)) {
      const tp = translatePrompt(job, batch, attempt > 0, cfg);
      calls++;
      const tr = await llm.complete({ task: "rewrite", system: tp.system, user: tp.user, json: true });
      const { got, missing } = parseTranslations(tr.text, batch, job.lines, cfg);
      refused.push(...missing);
      const pairs = [...got.entries()].map(([i, t]) => ({ i, t }));
      if (pairs.length === 0) continue;
      const cp = checkPrompt(job, pairs);
      calls++;
      const ck = await llm.complete({ task: "judge", system: cp.system, user: cp.user, json: true });
      const bad = parseCheck(ck.text, pairs.map((p) => p.i));
      for (const p of pairs) {
        if (bad.has(p.i)) refused.push(p.i);
        else accepted.set(p.i, p.t);
      }
    }
    pending = refused.sort((a, b) => a - b);
  }
  const dropped = job.lines.length - accepted.size;
  if (accepted.size === 0 || dropped / job.lines.length > cfg.maxDroppedShare) {
    return { ok: false, reason: `checker_refused:${dropped}/${job.lines.length}`, calls };
  }
  const segments = job.lines.flatMap((l, i) => {
    const t = accepted.get(i);
    return t === undefined ? [] : [{ start: l.start, dur: l.dur, text: t }];
  });
  return { ok: true, segments, dropped, calls };
}
