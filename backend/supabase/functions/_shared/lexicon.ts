// lexicon.ts — the server lexicon's shapes and band arithmetic (FE-5; pure).
//
// The lexicon is per target language: `lemmas` (one row per lemma, with its
// coverage rank, teaching rank, book rank and frequency band) and
// `lemma_forms` (surface form → lemma, with the reading's share of the form's
// frequency and its part of speech), loaded by backend/tools/lexicon from the
// output of ios/tools/build_frequency_resource.py (migration 0010).
//
// What leaves the database (pass-3 evening decision, owner decision 1):
//   • lemma ids — opaque, stable across lexicon versions (a lemma keeps its id
//     for ever; one that drops out is retired, never renumbered or reused), so
//     the device can key its vocabulary model by them;
//   • frequency BANDS 1…8 (1 = the most frequent words; 8 = beyond the last edge).
// The RANK list never does: `lexicon_lookup` returns no rank column, and this
// module has no rank-shaped type. Band edges are per language
// (CONFIG.languages[code].bandEdges = `languages.band_edges`).
//
// Parts of speech are a small universal tag set (the build tool maps the
// source's own tags onto it), so the lemmatiser's context rules name no
// language.

import { LEX_BAND_MAX, LEX_BAND_MIN } from "./feed_v2_contract.ts";
import type { FeedLexProfile } from "./feed_v2_contract.ts";

/** The universal part-of-speech tags of `lemmas.pos` and `lemma_forms.pos` (build_frequency_resource.py maps onto these). */
export const LEXICON_POS = ["NOUN", "ADJ", "VERB", "AUX", "DET", "PRON", "ADP", "ADV", "CONJ", "NUM", "INTJ", "X"] as const;
export type LexiconPos = typeof LEXICON_POS[number];

/** Reviewed flags a lemma may carry (vocabulary plan §2.6, §3.6). Flagged lemmas still resolve; they are not taught proactively. */
export const LEXICON_FLAGS = ["vulgar", "name", "artefact", "teaching_hold"] as const;

/** One reading of a surface form, as `lexicon_lookup` returns it. No rank. */
export interface FormReading {
  /** The opaque lemma id. */
  lemmaId: number;
  /** This reading's share of the form's frequency, 0…1 (readings of one form sum to about 1). */
  share: number;
  /** Universal part of speech of this reading. */
  pos: string;
  /** Frequency band 1…8 of the lemma. */
  band: number;
  /** Syllables of this surface form, when the source has them. */
  syllables: number | null;
}

/** A row of `lexicon_lookup(p_language, p_forms)`. */
export interface LexiconLookupRow {
  form: string;
  lemma_id: number;
  share: number;
  pos: string | null;
  band: number;
  syllables: number | null;
}

/** Read access to a language's lexicon: every reading of a lower-cased, apostrophe-normalised form. */
export interface LexiconView {
  readings(form: string): readonly FormReading[];
}

/**
 * The band of a coverage rank under a language's edges: 1 for ranks up to edges[0], …, edges.length + 1
 * beyond the last edge. Mirrors SQL `lexicon_band(rank, edges)` in migration 0010.
 */
export function bandForLemmaRank(rank: number, edges: readonly number[]): number {
  let band = LEX_BAND_MIN;
  for (const edge of edges) if (edge < rank) band++;
  return Math.min(band, LEX_BAND_MAX);
}

/**
 * The highest band every lemma of which ranks at or under `thresholdRank` (0 when even band 1
 * reaches past it). Lets a rank threshold such as `CONFIG.difficulty.rareRankThreshold` be read
 * from bands alone: a band above this is rare.
 */
export function commonBandCeiling(thresholdRank: number, edges: readonly number[]): number {
  let ceiling = 0;
  for (let i = 0; i < edges.length; i++) if (edges[i] <= thresholdRank) ceiling = i + 1;
  return ceiling;
}

/** Whether a band counts as rare under a rank threshold (difficulty's rarity feature, FE-5). */
export function isRareBand(band: number, thresholdRank: number, edges: readonly number[]): boolean {
  return band > commonBandCeiling(thresholdRank, edges);
}

/** Whether a language's band edges are usable: 1…7 strictly ascending positive integers (bands 1…8). */
export function bandEdgesProblems(edges: unknown): string[] {
  if (!Array.isArray(edges)) return ["bandEdges: not an array"];
  const out: string[] = [];
  if (edges.length < 1 || edges.length > LEX_BAND_MAX - 1) out.push(`bandEdges: expected 1…${LEX_BAND_MAX - 1} edges`);
  for (let i = 0; i < edges.length; i++) {
    const e = edges[i];
    if (!Number.isInteger(e) || e <= 0) out.push(`bandEdges[${i}]: not a positive integer`);
    else if (i > 0 && !(e > edges[i - 1])) out.push(`bandEdges[${i}]: not ascending`);
  }
  return out;
}

/**
 * Lower-cases and normalises a written form for tokenising: NFC, typographic apostrophes to ',
 * the Unicode hyphen and non-breaking hyphen (U+2010, U+2011) to "-". Letters are kept as written
 * ("cœur" stays "cœur"), so a form map key matches the word as the learner sees it.
 */
export function normaliseWritten(form: string): string {
  return form.normalize("NFC").replace(/[’ʼ‘`´]/gu, "'").replace(/[‐‑]/gu, "-").toLowerCase();
}

/**
 * The lexicon key of a form, the way `lemma_forms.form` stores it: `normaliseWritten`, then the
 * ligatures folded as ios/tools/build_frequency_resource.py `norm` folds them (œ → oe, æ → ae,
 * after lower-casing so Œ and Æ fold too). Every lookup goes through this, so "cœur" in a
 * transcript finds the stored "coeur".
 */
export function normaliseForm(form: string): string {
  return normaliseWritten(form).replace(/œ/gu, "oe").replace(/æ/gu, "ae");
}

/** An in-memory lexicon from lookup rows (tests, and enrich's per-transcript cache). Readings are sorted by share, highest first. */
export class InMemoryLexicon implements LexiconView {
  private readonly byForm = new Map<string, FormReading[]>();

  constructor(rows: Iterable<LexiconLookupRow> = []) {
    this.add(rows);
  }

  /** Adds lookup rows (a form may arrive in several batches; duplicates of one lemma keep the first). */
  add(rows: Iterable<LexiconLookupRow>): void {
    for (const r of rows) {
      const form = normaliseForm(r.form);
      const list = this.byForm.get(form) ?? [];
      if (list.some((x) => x.lemmaId === r.lemma_id)) continue;
      list.push({
        lemmaId: r.lemma_id,
        share: Number(r.share),
        pos: r.pos ?? "X",
        band: Math.min(LEX_BAND_MAX, Math.max(LEX_BAND_MIN, Math.round(Number(r.band)))),
        syllables: r.syllables === null || r.syllables === undefined ? null : Number(r.syllables),
      });
      list.sort((a, b) => b.share - a.share || a.lemmaId - b.lemmaId);
      this.byForm.set(form, list);
    }
  }

  /** Marks forms as looked up with no reading, so a cache does not ask again. */
  markMissing(forms: Iterable<string>): void {
    for (const f of forms) {
      const form = normaliseForm(f);
      if (!this.byForm.has(form)) this.byForm.set(form, []);
    }
  }

  /** Whether `form` was looked up (with or without readings). */
  knows(form: string): boolean {
    return this.byForm.has(normaliseForm(form));
  }

  readings(form: string): readonly FormReading[] {
    return this.byForm.get(normaliseForm(form)) ?? [];
  }
}

/** The `videos` columns of a stored lexical profile (migration 0010), as a pool row carries them. */
export interface LexColumnsRow {
  lemma_ids?: number[] | null;
  lemma_counts?: number[] | null;
  lemma_bands?: number[] | null;
  form_map?: Record<string, number> | null;
  syllables_per_second?: number | null;
  lex_stats?: { wps?: number | null } | null;
  words_per_second?: number | null;
}

/**
 * The wire `lex` of a pool row (FE-7 reads this when it builds a v2 item): null when the row has
 * no profile or a malformed one, so a broken row is served without `lex` rather than breaking
 * the contract.
 */
export function wireLexFromRow(row: LexColumnsRow): FeedLexProfile | null {
  const ids = row.lemma_ids, counts = row.lemma_counts, bands = row.lemma_bands;
  if (!Array.isArray(ids) || !Array.isArray(counts) || !Array.isArray(bands)) return null;
  if (ids.length !== counts.length || counts.length !== bands.length) return null;
  const idSet = new Set(ids);
  const forms: Record<string, number> = {};
  for (const [form, id] of Object.entries(row.form_map ?? {})) if (idSet.has(id)) forms[form] = id;
  const wps = row.lex_stats?.wps ?? row.words_per_second ?? null;
  return {
    lemmaIds: ids.map(Number),
    counts: counts.map(Number),
    bands: bands.map(Number),
    forms,
    wps: wps === null || !Number.isFinite(Number(wps)) ? null : Number(wps),
    sps: row.syllables_per_second === null || row.syllables_per_second === undefined ? null : Number(row.syllables_per_second),
  };
}
