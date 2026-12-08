// lesson_runtime.ts — Deno glue for the lesson library functions: the live band profiler (FE-5's
// lexicon) and the dependency bundle. Not imported by the unit tests.

import { CONFIG } from "./config.ts";
import type { Db } from "./runtime.ts";
import type { BandProfiler, LibraryDeps } from "./lesson_library.ts";
import { SupabaseLessonLibrary, SupabaseSourceTexts } from "./lesson_store.ts";
import { lexProfiler, meteredLlm } from "./originals_runtime.ts";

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
  };
}
