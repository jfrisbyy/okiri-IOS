// difficulty.ts — a transcript's difficulty features and an estimated CEFR band.
//
// Owner decision (7 December 2026): every clip gets a difficulty rating from
// its transcript — speech rate, word frequency and sentence length.
//
// v1 is a transparent heuristic and is UNCALIBRATED: the cut points in
// CONFIG.difficulty.bandCuts are placeholders until a labelled set of clips is
// rated by a person (docs/backend-clip-pool.md, "Calibration"). The band is
// always stored and served as an estimate, never as a certified level.
//
// Word frequency: no French word list is authored here (workplan: "Do not
// invent French"). When the owner loads a licensed frequency list into
// `public.word_frequency`, the caller passes `rankOf` and the rarity feature is
// the share of tokens outside the top `rareRankThreshold` ranks. Without one,
// the language-agnostic proxy is the share of long words (longer words are
// rarer — Zipf's law of abbreviation).
//
// FE-5: with a loaded lexicon the caller passes `{ lexiconRareShare }` instead —
// the share of lemma tokens in bands above `rareRankThreshold`'s band, plus
// out-of-lexicon tokens (lemmatise.ts `rareShareOf`). `rareRankThreshold` then
// means LEMMA ranks, read through bands; ranks never leave the database.
//
// Pure: segments in, features out.

import { CEFR_BANDS, CONFIG } from "./config.ts";
import type { CefrBand } from "./config.ts";
import type { DifficultyEstimate, TranscriptSegment } from "./types.ts";

export type DifficultyConfig = typeof CONFIG.difficulty;

/**
 * Rarity input: a form's rank lookup (the legacy `word_frequency` list), or the rare share a
 * lexical profile already measured (FE-5, `rarity_proxy` 'lexicon_bands').
 */
export type RarityInput = ((word: string) => number | undefined) | { lexiconRareShare: number | null };

const SENTENCE_END = /[.!?…]+["»”’)\]]*$/u;
const WORD = /[\p{L}\p{N}]/u;
const LETTER = /\p{L}/gu;

/** Lower-cased word tokens of a text: whitespace-split, edge punctuation stripped, holding a letter or digit. */
export function tokens(text: string): string[] {
  return text
    .split(/\s+/u)
    .map((t) => t.replace(/^[^\p{L}\p{N}]+|[^\p{L}\p{N}]+$/gu, "").toLowerCase())
    .filter((t) => t !== "" && WORD.test(t));
}

/** Letters in a token (apostrophes and hyphens do not count). */
export function letterCount(token: string): number {
  return token.match(LETTER)?.length ?? 0;
}

const APOSTROPHE = /['\u2019\u02BC]/u;

/**
 * Letters of a token's longest apostrophe-separated piece: the length the long-word proxy
 * judges. An elided clitic glued on by an apostrophe is not part of the word's length, or a
 * common eight-letter noun after an elided article counted as a nine-letter "rare" word
 * (audit, 9 December 2026: about 5% of the long-word share on stored captions).
 */
export function wordLetters(token: string): number {
  return Math.max(0, ...token.split(APOSTROPHE).map(letterCount));
}

/**
 * Mean words per sentence over the lines, or null when the text carries too
 * little sentence punctuation to split (auto-generated captions).
 */
export function meanSentenceWords(lines: string[]): number | null {
  const sentences: number[] = [];
  let current = 0;
  for (const line of lines) {
    for (const raw of line.split(/\s+/u)) {
      if (raw === "") continue;
      if (WORD.test(raw)) current++;
      if (SENTENCE_END.test(raw) && current > 0) {
        sentences.push(current);
        current = 0;
      }
    }
  }
  // Fewer than two sentence ends: the punctuation cannot be trusted as structure.
  if (sentences.length < 2) return null;
  return sentences.reduce((a, b) => a + b, 0) / sentences.length;
}

/** Seconds the lines themselves cover: the union of their intervals (overlapping lines count once). */
export function speakingSeconds(segments: TranscriptSegment[]): number {
  const spans = segments
    .map((s) => [s.start, s.start + Math.max(0, s.duration)] as const)
    .filter(([a, b]) => Number.isFinite(a) && Number.isFinite(b) && b > a)
    .sort((x, y) => x[0] - y[0]);
  let total = 0;
  let curStart = Number.NaN;
  let curEnd = Number.NaN;
  for (const [a, b] of spans) {
    if (Number.isNaN(curEnd) || a > curEnd) {
      if (!Number.isNaN(curEnd)) total += curEnd - curStart;
      curStart = a;
      curEnd = b;
    } else {
      curEnd = Math.max(curEnd, b);
    }
  }
  if (!Number.isNaN(curEnd)) total += curEnd - curStart;
  return total;
}

/**
 * Words per second over the span the lines cover (first start to last end), or null for an
 * empty span. When the lines cover less than `sparseSpeechShare` of that span (long silences,
 * music, a whole-video fallback over a cooking video), the rate is taken over the time the
 * lines cover instead: silence between lines does not make the speech itself slower, and the
 * span rate rated such videos A1 at under half a word a second (audit, 9 December 2026).
 */
export function speechRate(
  segments: TranscriptSegment[],
  words: number,
  sparseSpeechShare: number = CONFIG.difficulty.sparseSpeechShare,
): number | null {
  if (segments.length === 0) return null;
  const start = Math.min(...segments.map((s) => s.start));
  const end = Math.max(...segments.map((s) => s.start + Math.max(0, s.duration)));
  const span = end - start;
  if (!(span > 0)) return null;
  const speaking = speakingSeconds(segments);
  const seconds = speaking > 0 && speaking < span * sparseSpeechShare ? speaking : span;
  return words / seconds;
}

/** Linear 0…1 position of `value` inside [low, high], clamped. */
export function normalise(value: number, [low, high]: readonly [number, number]): number {
  if (high <= low) return 0;
  return Math.min(1, Math.max(0, (value - low) / (high - low)));
}

/** The band for a 0…1 score under the cut points (A1 … C1; C2 is never estimated in v1). */
export function bandForScore(scoreValue: number, cuts: readonly number[]): CefrBand {
  let index = 0;
  while (index < cuts.length && scoreValue >= cuts[index]) index++;
  return CEFR_BANDS[Math.min(index, CEFR_BANDS.length - 1)];
}

/** 1-based rank of a band (A1 = 1 … C2 = 6), as stored in `videos.band_rank`. */
export function bandRank(band: CefrBand): number {
  return CEFR_BANDS.indexOf(band) + 1;
}

/** The band for a rank, clamped to A1 … C2. */
export function bandForRank(rank: number): CefrBand {
  return CEFR_BANDS[Math.min(CEFR_BANDS.length, Math.max(1, Math.round(rank))) - 1];
}

/**
 * Difficulty of the speech in `segments` (a clip's window, or a Short's whole
 * transcript). `rankOf` returns a word's frequency rank (1 = most frequent),
 * undefined when the word is not in the list; omit it to use the long-word proxy.
 */
export function estimateDifficulty(
  segments: TranscriptSegment[],
  rankOf?: RarityInput,
  cfg: DifficultyConfig = CONFIG.difficulty,
): DifficultyEstimate {
  const lines = segments.filter((s) => s.text.trim() !== "");
  const allTokens = lines.flatMap((s) => tokens(s.text));
  const words = allTokens.length;
  const empty: DifficultyEstimate = {
    version: cfg.version, words, speechRate: null, meanSentenceWords: null,
    rareShare: null, rarityProxy: null, score: null, band: null,
  };
  if (words < cfg.minWords) return empty;

  const rate = speechRate(lines, words, cfg.sparseSpeechShare);
  const sentenceWords = meanSentenceWords(lines.map((l) => l.text));

  let rareShare: number;
  let rarityProxy: "frequency_list" | "long_words" | "lexicon_bands";
  let rarityNorm: number;
  const lexiconShare = typeof rankOf === "object" && rankOf !== null ? rankOf.lexiconRareShare : null;
  if (lexiconShare !== null && Number.isFinite(lexiconShare)) {
    rareShare = lexiconShare;
    rarityProxy = "lexicon_bands";
    rarityNorm = normalise(rareShare, cfg.rareShareRange);
  } else if (typeof rankOf === "function") {
    const rare = allTokens.filter((t) => {
      const rank = rankOf(t);
      return rank === undefined || rank > cfg.rareRankThreshold;
    }).length;
    rareShare = rare / words;
    rarityProxy = "frequency_list";
    rarityNorm = normalise(rareShare, cfg.rareShareRange);
  } else {
    const long = allTokens.filter((t) => wordLetters(t) >= cfg.longWordLetters).length;
    rareShare = long / words;
    rarityProxy = "long_words";
    rarityNorm = normalise(rareShare, cfg.longShareRange);
  }

  // Weighted mean over the features that exist; weights renormalise.
  const parts: Array<[number, number]> = [[rarityNorm, cfg.weights.rarity]];
  if (rate !== null) parts.push([normalise(rate, cfg.speechRateRange), cfg.weights.speechRate]);
  if (sentenceWords !== null) parts.push([normalise(sentenceWords, cfg.sentenceWordsRange), cfg.weights.sentenceWords]);
  const weightSum = parts.reduce((a, [, w]) => a + w, 0);
  const scoreValue = weightSum > 0 ? parts.reduce((a, [v, w]) => a + v * w, 0) / weightSum : 0;

  return {
    version: cfg.version,
    words,
    speechRate: rate,
    meanSentenceWords: sentenceWords,
    rareShare,
    rarityProxy,
    score: scoreValue,
    band: bandForScore(scoreValue, cfg.bandCuts),
  };
}

/** The segments that fall inside a window (a line counts when it starts inside it). */
export function segmentsInWindow(segments: TranscriptSegment[], start: number, end: number): TranscriptSegment[] {
  return segments.filter((s) => s.start >= start && s.start < end);
}
