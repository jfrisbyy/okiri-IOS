// The ClipFinder port, tested with the same cases as the app's
// ios/FluentFrenchIOSTests/FeedEngineTests.swift (MARK: - ClipFinder), on the
// same synthetic transcripts ("Alpha w w w."), so the two implementations are
// held to one behaviour. Not ported: aClipWindowLoopsAndSnapsBackToItsStart
// (player logic, device-only).

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { bestWindow, choose, endsSentence, fallbackWindow, reactionMarks, startsSentence, wordCount } from "../_shared/clip_finder.ts";
import type { TranscriptSegment } from "../_shared/types.ts";

const T = CONFIG.clip;

/** A transcript line. */
function line(_index: number, start: number, duration: number, text: string): TranscriptSegment {
  return { text, start, duration };
}

/** `words` synthetic words, capitalised first, ending with `end`. */
function sentence(words: number, end = "."): string {
  const n = Math.max(1, words);
  return Array.from({ length: n }, (_, i) => (i === 0 ? "Alpha" : `w${i}`)).join(" ") + end;
}

/** Consecutive 5-second lines, each a whole sentence of `words` words (2 words/s at 10). */
function transcript(count: number, opts: { from?: number; lineSeconds?: number; words?: number; ends?: (i: number) => string } = {}): TranscriptSegment[] {
  const { from = 0, lineSeconds = 5, words = 10, ends = () => "." } = opts;
  return Array.from({ length: count }, (_, i) => line(i, from + i * lineSeconds, lineSeconds, sentence(words, ends(i))));
}

const duration = (w: { start: number; end: number }) => Math.max(0, w.end - w.start);

Deno.test("clip starts at a sentence after the intro and ends on punctuation", () => {
  // 40 lines of 5 s; every other line ends without punctuation, so only pairs make sentences.
  const lines: TranscriptSegment[] = [];
  for (let i = 0; i < 40; i++) {
    const opens = i % 2 === 0;
    const text = (opens ? "Alpha" : "w0") + " w w w w w w w w w" + (opens ? "" : ".");
    lines.push(line(i, i * 5, 5, text));
  }
  const choice = choose(lines, 200);
  assertEquals(choice.method, "sentences");
  const w = choice.window;
  assert(w.start >= T.introSkipSeconds, "never inside the intro");
  assert(duration(w) >= T.minSeconds && duration(w) <= T.maxSeconds);
  const startLine = lines.find((l) => l.start === w.start);
  const endLine = lines.find((l) => l.start + l.duration === w.end);
  assert(startLine?.text.startsWith("Alpha"), "starts on a sentence start");
  assert(endLine !== undefined && endsSentence(endLine.text), "ends on sentence-end punctuation");
  assert(w.end <= 200 - T.outroSkipSeconds, "never into the outro");
});

Deno.test("clip prefers the target length at comfortable density", () => {
  const lines = transcript(40); // 2 words/s, every line a sentence
  const w = bestWindow(lines, 200);
  assertEquals(duration(w), T.targetSeconds, "a whole-sentence window of exactly the target length exists");
});

Deno.test("clip rejects windows outside the readable band", () => {
  // First half far too dense (8 words/s), second half comfortable.
  const dense = transcript(20, { words: 40 });
  const calm = transcript(20, { from: 100, words: 10 });
  const w = bestWindow([...dense, ...calm], 220);
  assert(w.start >= 100, "the dense stretch is never chosen");
  const sparse = transcript(40, { words: 2 }); // 0.4 words/s everywhere
  assertEquals(choose(sparse, 200).method, "fallback");
});

Deno.test("reaction marks break a tie between equal windows", () => {
  // Two identical stretches; the later one has "!" and "?" endings.
  const lines = transcript(40, { ends: (i) => (i >= 24 && i < 32 ? (i % 2 === 0 ? "!" : "?") : ".") });
  const w = bestWindow(lines, 200);
  const inside = lines.filter((l) => l.start >= w.start && l.start + l.duration <= w.end);
  assert(inside.map((l) => reactionMarks(l.text)).reduce((a, b) => a + b, 0) >= 4, "the window takes in the reactions");
  const plain = bestWindow(transcript(40), 200);
  assertEquals(plain.start, T.introSkipSeconds, "without reactions the earliest equal window wins");
  assert(w.start !== plain.start || w.end !== plain.end);
});

Deno.test("unpunctuated captions fall back to caption lines", () => {
  const lines = Array.from({ length: 40 }, (_, i) => line(i, i * 5, 5, "alpha w w w w w w w w w"));
  const choice = choose(lines, 200);
  assertEquals(choice.method, "captionLines");
  assert(choice.window.start >= T.introSkipSeconds);
  assert(duration(choice.window) >= T.minSeconds && duration(choice.window) <= T.maxSeconds);
});

Deno.test("no transcript uses the fixed fraction window", () => {
  const w = bestWindow([], 600);
  assertEquals(w.start, 600 * T.fallbackStartFraction);
  assertEquals(duration(w), T.targetSeconds);
  assertEquals(fallbackWindow(15), { start: 0, end: 15 }, "a tiny video plays whole");
  assertEquals(fallbackWindow(0), { start: 0, end: T.targetSeconds });
  const blank = [line(0, 50, 5, "   ")];
  assertEquals(choose(blank, 600).method, "fallback");
});

Deno.test("sentence boundary rules read quotes and case", () => {
  assert(endsSentence("Alpha w w.»"));
  assert(endsSentence("Alpha w w ?"));
  assert(endsSentence("Alpha…"));
  assert(!endsSentence("Alpha w w,"));
  assert(startsSentence("Alpha w", null));
  assert(startsSentence("« Alpha", "w."));
  assert(!startsSentence("alpha w", "w."), "lower case is a continuation");
  assert(!startsSentence("Alpha w", "w w"), "the line before did not end a sentence");
  assertEquals(wordCount("Alpha  w-1 , w2"), 3);
  assertEquals(reactionMarks("Alpha?! w!"), 3);
});

// Backend-only additions.

Deno.test("an unknown duration falls back to the transcript's end", () => {
  const lines = transcript(40);
  const known = bestWindow(lines, 200);
  const unknown = bestWindow(lines, 0);
  assertEquals(unknown, known, "the last line ends at 200 s, the same as the stated duration");
});

Deno.test("segments arrive in any order", () => {
  const lines = transcript(40);
  const shuffled = [...lines].reverse();
  assertEquals(bestWindow(shuffled, 200), bestWindow(lines, 200));
});
