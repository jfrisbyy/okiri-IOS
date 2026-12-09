// lesson_runtime.ts — Deno glue for the lesson library functions: the live band profiler (FE-5's
// lexicon) and the dependency bundle. Not imported by the unit tests.

import { CONFIG } from "./config.ts";
import type { Db } from "./runtime.ts";
import type { BandProfiler, LibraryDeps } from "./lesson_library.ts";
import { SupabaseLessonLibrary, SupabaseSourceTexts } from "./lesson_store.ts";
import { lexProfiler, meteredLlm } from "./originals_runtime.ts";
import type { CoreLemma, CorePackSource } from "./core_packs.ts";

/**
 * FE-13: the core-words track over the server lexicon (`lemmas`, migration 0010; service role only).
 * Teaching order is `teaching_rank` (null = never taught proactively; retired lemmas have none).
 * An unloaded lexicon reads as no rows, so the track is empty and a pack id does not resolve.
 */
export class SupabaseCorePacks implements CorePackSource {
  private db: Db;
  constructor(db: Db) {
    this.db = db;
  }
  async bandSlice(language: string, band: number, offset: number, limit: number): Promise<CoreLemma[]> {
    if (limit <= 0) return [];
    const { data, error } = await this.db.from("lemmas").select("id, lemma, band")
      .eq("language", language).eq("band", band).is("retired_at", null).not("teaching_rank", "is", null)
      .order("teaching_rank", { ascending: true }).range(offset, offset + limit - 1);
    if (error) throw new Error(`core track read failed: ${error.message}`);
    return (data ?? []).map(rowToLemma);
  }
  async lemmas(language: string, ids: number[]): Promise<CoreLemma[]> {
    if (ids.length === 0) return [];
    const { data, error } = await this.db.from("lemmas").select("id, lemma, band")
      .eq("language", language).in("id", ids).is("retired_at", null);
    if (error) throw new Error(`core pack read failed: ${error.message}`);
    return (data ?? []).map(rowToLemma);
  }
}

// deno-lint-ignore no-explicit-any
function rowToLemma(r: any): CoreLemma {
  return { id: Number(r.id), lemma: String(r.lemma ?? ""), band: Number(r.band) };
}

/**
 * Token counts per frequency band of an item's target-language text, from the language's loaded
 * lexicon (the same profile a level version gets); null when the language has no lexicon yet.
 */
export function bandProfiler(db: Db): BandProfiler {
  const profile = lexProfiler(db);
  return async (language, texts) => {
    const result = await profile(language, texts);
    // deno-lint-ignore no-explicit-any
    const lex = result?.lex as any;
    if (!lex || !Array.isArray(lex.bands) || !Array.isArray(lex.counts)) return null;
    const counts = new Array(CONFIG.lessonLibrary.coverageBands).fill(0);
    for (let i = 0; i < lex.bands.length; i++) {
      const band = Number(lex.bands[i]);
      if (band >= 1 && band <= counts.length) counts[band - 1] += Number(lex.counts[i]) || 0;
    }
    // Out-of-lexicon words are unknown: they count in the last band, as the video profile does (audit D10).
    counts[counts.length - 1] += Math.max(0, Number(result?.oov) || 0);
    return counts.some((c) => c > 0) ? counts : null;
  };
}

export function libraryDeps(db: Db, now: () => Date): LibraryDeps {
  const { llm, caps } = meteredLlm(db, now);
  return {
    store: new SupabaseLessonLibrary(db),
    llm,
    caps,
    now,
    newId: () => crypto.randomUUID(),
    sources: new SupabaseSourceTexts(db, caps, now),
    bandProfile: bandProfiler(db),
    corePacks: new SupabaseCorePacks(db),
  };
}
