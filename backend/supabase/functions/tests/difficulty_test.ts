// Difficulty features and the v1 band estimate, on synthetic transcripts.
// The bands asserted here test the MECHANICS (monotone, bounded, null when
// there is too little speech); the cut points themselves are uncalibrated.

import { assert, assertAlmostEquals, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import {
  bandForRank, bandForScore, bandRank, estimateDifficulty, letterCount, meanSentenceWords, normalise, segmentsInWindow, speakingSeconds, speechRate,
  tokens, wordLetters,
} from "../_shared/difficulty.ts";
import type { TranscriptSegment } from "../_shared/types.ts";

const D = CONFIG.difficulty;

function lines(count: number, seconds: number, text: (i: number) => string): TranscriptSegment[] {
  return Array.from({ length: count }, (_, i) => ({ text: text(i), start: i * seconds, duration: seconds }));
}

Deno.test("tokens strip edge punctuation and lower-case", () => {
  assertEquals(tokens("« Alpha, w-1 … W2! »"), ["alpha", "w-1", "w2"]);
  assertEquals(letterCount("w-1"), 1);
  assertEquals(letterCount("Abcdef"), 6);
});

Deno.test("mean sentence length needs punctuation", () => {
  assertEquals(meanSentenceWords(["Alpha w w w.", "Alpha w w w w w."]), 5);
  assertEquals(meanSentenceWords(["alpha w w w", "alpha w w"]), null, "no sentence ends: unknown, not zero");
  assertEquals(meanSentenceWords(["Alpha w w."]), null, "one sentence is not structure");
});

Deno.test("speech rate is words over the spoken span", () => {
  const segs = lines(10, 5, () => "Alpha w w w w w w w w w.");
  assertEquals(speechRate(segs, 100), 2);
  assertEquals(speechRate([], 10), null);
});

Deno.test("too little speech gives no band", () => {
  const segs = lines(3, 5, () => "Alpha w w.");
  const d = estimateDifficulty(segs);
  assertEquals(d.band, null);
  assertEquals(d.score, null);
  assertEquals(d.words, 9);
});

Deno.test("slow, short, plain speech rates lower than fast, long, long-worded speech", () => {
  // 1.2 words/s, 6-word sentences, short words.
  const easy = estimateDifficulty(lines(20, 5, () => "Alpha w w w w w."));
  // 3.6 words/s, 18-word sentences, many long words.
  const hardText = "Abcdefghijkl " + Array.from({ length: 17 }, (_, i) => (i % 2 ? "w" : "Abcdefghijkl")).join(" ") + ".";
  const hard = estimateDifficulty(lines(20, 5, () => hardText));
  assert(easy.score !== null && hard.score !== null);
  assert(easy.score < hard.score, `easy ${easy.score} < hard ${hard.score}`);
  assertEquals(easy.band, "A1");
  assertEquals(hard.band, "C1");
  assertEquals(hard.rarityProxy, "long_words");
  assert(hard.score! <= 1 && easy.score! >= 0);
});

Deno.test("unpunctuated captions still get a band from rate and rarity", () => {
  const d = estimateDifficulty(lines(20, 5, () => "alpha w w w w w w w w w"));
  assertEquals(d.meanSentenceWords, null);
  assert(d.band !== null);
});

Deno.test("a frequency list replaces the long-word proxy", () => {
  const segs = lines(20, 5, () => "Alpha w w w w w w w w w.");
  const common = estimateDifficulty(segs, () => 1);
  assertEquals(common.rarityProxy, "frequency_list");
  assertEquals(common.rareShare, 0);
  const rare = estimateDifficulty(segs, () => undefined);
  assertEquals(rare.rareShare, 1, "words missing from the list count as rare");
  assert(rare.score! > common.score!);
});

Deno.test("band cut points and ranks", () => {
  assertEquals(bandForScore(0, D.bandCuts), "A1");
  assertEquals(bandForScore(0.2, D.bandCuts), "A2");
  assertEquals(bandForScore(0.59, D.bandCuts), "B1");
  assertEquals(bandForScore(0.6, D.bandCuts), "B2");
  assertEquals(bandForScore(1, D.bandCuts), "C1", "C2 is never estimated in v1");
  assertEquals(bandRank("A1"), 1);
  assertEquals(bandRank("C2"), 6);
  assertEquals(bandForRank(0), "A1");
  assertEquals(bandForRank(9), "C2");
  assertAlmostEquals(normalise(2.5, [1.5, 3.5]), 0.5);
  assertEquals(normalise(9, [1.5, 3.5]), 1);
});

Deno.test("segments in a window are those starting inside it", () => {
  const segs = lines(10, 5, () => "Alpha w.");
  assertEquals(segmentsInWindow(segs, 10, 20).map((s) => s.start), [10, 15]);
});

// Audit, 9 December 2026 (docs/lesson-quality-report-tagging.md). Placeholder language "xx".

Deno.test("an elided clitic does not make a word long", () => {
  // "x'" + an eight-letter word is still an eight-letter word; a real nine-letter word stays long.
  assertEquals(wordLetters("x'abcdefgh"), 8);
  assertEquals(wordLetters("x\u2019abcdefgh"), 8);
  assertEquals(wordLetters("abcdefghi"), 9);
  assertEquals(wordLetters("abcd'efgh"), 4);
  const elided = estimateDifficulty(lines(20, 5, () => "Alpha x'abcdefgh w w w w w w w w."));
  const plain = estimateDifficulty(lines(20, 5, () => "Alpha abcdefgh w w w w w w w w."));
  assertEquals(elided.rareShare, plain.rareShare, "the clitic changes nothing");
  assertEquals(elided.rareShare, 0);
});

Deno.test("speaking time is the union of the lines' intervals", () => {
  assertEquals(speakingSeconds([]), 0);
  // Overlapping rolling captions count once; a gap between lines does not count.
  assertEquals(speakingSeconds([
    { text: "a", start: 0, duration: 4 },
    { text: "b", start: 2, duration: 4 },
    { text: "c", start: 20, duration: 5 },
  ]), 11);
});

Deno.test("sparse speech is rated over the time the lines cover, not the silent span", () => {
  // 10 lines of 10 words, each 4 s long, one every 20 s: 100 words, 184 s span, 40 s of speech.
  const sparse = Array.from({ length: 10 }, (_, i) => ({ text: "Alpha w w w w w w w w w.", start: i * 20, duration: 4 }));
  assertAlmostEquals(speechRate(sparse, 100)!, 100 / 40, 1e-9);
  // Dense speech keeps the span rate (pauses inside normal speech are part of it).
  const dense = Array.from({ length: 10 }, (_, i) => ({ text: "Alpha w w w w w w w w w.", start: i * 5, duration: 4 }));
  assertAlmostEquals(speechRate(dense, 100)!, 100 / 49, 1e-9);
  // The share is a parameter: 0 always keeps the span.
  assertAlmostEquals(speechRate(sparse, 100, 0)!, 100 / 184, 1e-9);
  // The estimate uses it: sparse fast speech is no longer the easiest band.
  const d = estimateDifficulty(sparse);
  assertAlmostEquals(d.speechRate!, 2.5, 1e-9);
  assert(d.version >= 2);
});
