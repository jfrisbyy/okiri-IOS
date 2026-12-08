// core_packs.ts — FE-13: the core-words track (build plan §2.7 "Packs", FE-13; pass-3 notes,
// 8 December 2026: "Frequency-first is the standard for every language", "Lessons are generated,
// not hand-built per language", "Reuse or regenerate"). Pure.
//
// The track is the server lexicon's teaching order (`lemmas.teaching_rank`, FE-5), band by band.
// Pack `n` of a band is the slice [n · packSize, (n + 1) · packSize) of that band's teaching order,
// minus any lemma that cannot be a pack entry; a slice with fewer than `minLemmas` lemmas left is
// skipped but keeps its ordinal, so every pack keeps its place whatever is skipped around it.
//
// A pack's id names its lemma ids (`core:<language>:<id>.<id>…`): ids are stable for ever (FE-5),
// so a pack id never goes stale, and the server resolves its words from the id alone. Ranks never
// leave the server; the device receives ordinals, lemma ids and frequency bands only, and consumes
// the order as given (it never sorts by rank).
//
// The pack's content (meanings, examples, the drill) is a `word_pack` from the shared lesson
// library, generated once per pack and native language and reused by every learner of every tier
// (a core pack is the same for everyone: no personal targets, no theme). The words it must teach
// are the pack's lemmas; an item that leaves one out is rejected like any failed rule check.

import { CONFIG } from "./config.ts";
import type { LibraryItem } from "./lesson_contract.ts";
import { normalizeTarget } from "./lesson_contract.ts";

type PackCfg = typeof CONFIG.corePacks;

/** One lemma as the track reads it from the lexicon (teaching order is the row order). */
export interface CoreLemma {
  id: number;
  lemma: string;
  band: number;
}

/** One pack of the track, as the device receives it: no rank, no word. */
export interface CorePackRef {
  packId: string;
  kind: "word";
  /** The frequency band (1…8) the pack's lemmas come from. */
  band: number;
  /** Position in the band's teaching order (0-based); the device pages with it. */
  ordinal: number;
  lemmaIds: number[];
}

/** A lemma of a resolved pack: its id, band and the normalised target the library item must teach. */
export interface CorePackLemma {
  lemmaId: number;
  band: number;
  target: string;
}

export interface ResolvedCorePack {
  packId: string;
  language: string;
  lemmas: CorePackLemma[];
}

/** Reads the lexicon (Supabase: `lemmas`, service role only; tests: in memory). */
export interface CorePackSource {
  /** Lemmas of one band in teaching order, `offset` rows in, at most `limit` rows. Empty without a lexicon. */
  bandSlice(language: string, band: number, offset: number, limit: number): Promise<CoreLemma[]>;
  /** The live (not retired) lemmas with these ids in one language, any order. */
  lemmas(language: string, ids: number[]): Promise<CoreLemma[]>;
}

const PACK_ID = /^core:([a-z]{2,3}):([0-9]+(?:\.[0-9]+)*)$/;
/** A pack entry is a word: letters, marks, apostrophes, hyphens and spaces (the lesson contract's target rule). */
const ENTRY = /^[\p{L}\p{M}][\p{L}\p{M}'’ -]*$/u;

/** The id of the pack made of these lemmas, in their track order. */
export function corePackId(language: string, lemmaIds: number[]): string {
  return `core:${language}:${lemmaIds.join(".")}`;
}

/** The language and lemma ids a pack id names; null for anything else (duplicates and bad sizes included). */
export function parseCorePackId(id: unknown, cfg: PackCfg = CONFIG.corePacks): { language: string; lemmaIds: number[] } | null {
  if (typeof id !== "string" || id.length > 200) return null;
  const m = PACK_ID.exec(id);
  if (!m) return null;
  const lemmaIds = m[2].split(".").map(Number);
  if (lemmaIds.some((n) => !Number.isSafeInteger(n) || n <= 0)) return null;
  if (new Set(lemmaIds).size !== lemmaIds.length) return null;
  if (lemmaIds.length < cfg.minLemmas || lemmaIds.length > cfg.maxLemmas) return null;
  return { language: m[1], lemmaIds };
}

/** Whether a lemma can be a pack entry (a word the generator can teach and the drill can grade). */
export function isTeachableLemma(l: CoreLemma, cfg: Pick<PackCfg, "bands"> = CONFIG.corePacks): boolean {
  const lemma = l.lemma.trim();
  return Number.isSafeInteger(l.id) && l.id > 0 && lemma.length > 0 && lemma.length <= CONFIG.lessonLibrary.maxTargetChars &&
    ENTRY.test(lemma) && l.band >= cfg.bands[0] && l.band <= cfg.bands[1];
}

/** Whether `band` is on the track. */
export function isTrackBand(band: unknown, cfg: Pick<PackCfg, "bands"> = CONFIG.corePacks): band is number {
  return typeof band === "number" && Number.isInteger(band) && band >= cfg.bands[0] && band <= cfg.bands[1];
}

/**
 * The packs in a run of one band's teaching order that starts at pack `firstOrdinal`: `rows` are the
 * band's lemmas from row `firstOrdinal · packSize` on. Slices with too few teachable lemmas are
 * skipped; a trailing partial slice is kept only when `complete` says the band ends there.
 */
export function chunkTrack(
  language: string, band: number, firstOrdinal: number, rows: CoreLemma[], complete: boolean, cfg: PackCfg = CONFIG.corePacks,
): CorePackRef[] {
  const out: CorePackRef[] = [];
  const size = Math.max(1, cfg.packSize);
  for (let start = 0, ordinal = firstOrdinal; start < rows.length; start += size, ordinal++) {
    const slice = rows.slice(start, start + size);
    if (slice.length < size && !complete) break;
    const seen = new Set<string>();
    const lemmas = slice.filter((l) => {
      if (l.band !== band || !isTeachableLemma(l, cfg)) return false;
      const key = normalizeTarget(l.lemma);
      if (seen.has(key)) return false;
      seen.add(key);
      return true;
    });
    if (lemmas.length < cfg.minLemmas) continue;
    const ids = lemmas.slice(0, cfg.maxLemmas).map((l) => l.id);
    out.push({ packId: corePackId(language, ids), kind: "word", band, ordinal, lemmaIds: ids });
  }
  return out;
}

/** One page of the track: up to `limit` packs from ordinal `after` on, and the ordinal to ask for next (null at the band's end). */
export async function trackPage(
  source: CorePackSource, language: string, band: number, after: number, limit: number, cfg: PackCfg = CONFIG.corePacks,
): Promise<{ packs: CorePackRef[]; next: number | null }> {
  const size = Math.max(1, cfg.packSize);
  const want = Math.min(Math.max(1, limit), cfg.maxPageSize);
  const packs: CorePackRef[] = [];
  let ordinal = Math.max(0, Math.floor(after));
  // Read in windows of `want` slices until the page is full, the band ends or the ordinal cap is reached.
  while (ordinal < cfg.maxOrdinal) {
    const slices = Math.min(want, cfg.maxOrdinal - ordinal);
    const rows = await source.bandSlice(language, band, ordinal * size, slices * size);
    const complete = rows.length < slices * size;
    const read = Math.ceil(rows.length / size);
    for (const p of chunkTrack(language, band, ordinal, rows, complete, cfg)) {
      packs.push(p);
      if (packs.length >= want) {
        const next = p.ordinal + 1;
        return { packs, next: complete && next >= ordinal + read ? null : next };
      }
    }
    if (complete) return { packs, next: null };
    ordinal += slices;
  }
  return { packs, next: null };
}

/**
 * The pack a need names, with the target each lemma must be taught as; null when the id is malformed,
 * names another language, or any of its lemmas is gone, retired or not teachable.
 */
export async function resolveCorePack(
  source: CorePackSource, language: string, packId: string, cfg: PackCfg = CONFIG.corePacks,
): Promise<ResolvedCorePack | null> {
  const parsed = parseCorePackId(packId, cfg);
  if (!parsed || parsed.language !== language) return null;
  const rows = await source.lemmas(language, parsed.lemmaIds);
  const byId = new Map(rows.map((r) => [r.id, r]));
  const lemmas: CorePackLemma[] = [];
  const targets = new Set<string>();
  for (const id of parsed.lemmaIds) {
    const row = byId.get(id);
    if (!row || !isTeachableLemma(row, cfg)) return null;
    const target = normalizeTarget(row.lemma);
    if (targets.has(target)) return null;
    targets.add(target);
    lemmas.push({ lemmaId: id, band: row.band, target });
  }
  return { packId, language, lemmas };
}

/** Rule problems of a generated item for a core pack: every pack lemma must be one of its entries. */
export function corePackProblems(item: LibraryItem, pack: ResolvedCorePack): string[] {
  const forms = new Set(item.entries.map((e) => normalizeTarget(e.form)));
  return pack.lemmas.filter((l) => !forms.has(l.target)).map((l) => `pack:missing_lemma:${l.lemmaId}`);
}

/** Whether a library item is this core pack's (saved for the pack, every lemma among its entries). */
export function isItemForPack(item: LibraryItem, pack: ResolvedCorePack): boolean {
  return item.packId === pack.packId && item.type === "word_pack" && !item.personal && corePackProblems(item, pack).length === 0;
}

/**
 * The pack's lemmas as the device maps them onto the item: one per lemma, with the normalised target
 * the item's entries and questions use. Sent with every core-pack answer, never stored.
 */
export function packLemmaMap(pack: ResolvedCorePack): { packId: string; lemmas: CorePackLemma[] } {
  return { packId: pack.packId, lemmas: pack.lemmas.map((l) => ({ ...l })) };
}

/** In-memory lexicon for the tests and dry runs: rows in teaching order per (language, band). */
export class MemoryCorePacks implements CorePackSource {
  rows: Map<string, CoreLemma[]>;
  retired = new Set<number>();
  reads = 0;
  constructor(rows: Record<string, CoreLemma[]> = {}) {
    this.rows = new Map(Object.entries(rows));
  }
  bandSlice(language: string, band: number, offset: number, limit: number): Promise<CoreLemma[]> {
    this.reads++;
    const all = (this.rows.get(language) ?? []).filter((l) => l.band === band && !this.retired.has(l.id));
    return Promise.resolve(all.slice(offset, offset + limit).map((l) => ({ ...l })));
  }
  lemmas(language: string, ids: number[]): Promise<CoreLemma[]> {
    const all = this.rows.get(language) ?? [];
    return Promise.resolve(all.filter((l) => ids.includes(l.id) && !this.retired.has(l.id)).map((l) => ({ ...l })));
  }
}
