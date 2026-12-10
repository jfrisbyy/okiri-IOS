// lexicon_store.ts — reading the server lexicon from the database (FE-5).
//
// Service role only: `lemmas`, `lemma_forms` and `lexicon_lookup` have no
// client grants (migration 0010). `lexicon_lookup` returns ids, shares, parts
// of speech, bands and syllables — never ranks — so nothing read here can leak
// the rank list even by mistake. Forms are never logged.

import type { LanguageConfig } from "./config.ts";
import { InMemoryLexicon, normaliseForm } from "./lexicon.ts";
import type { LexiconLookupRow } from "./lexicon.ts";

/** The slice of a supabase-js client this module uses (the service-role client in production, a fake in tests). */
export interface LexiconDb {
  rpc(name: string, args: Record<string, unknown>): PromiseLike<{ data: unknown; error: { message: string } | null }>;
}

/**
 * Whether the language's configured lexicon version is loaded: the config names a version
 * (CONFIG.languages[code].lexiconVersion) and `languages.lexicon_version` in the database
 * has reached it (load_lexicon.sh sets it last, after the forms are in).
 */
export async function lexiconReady(db: LexiconDb, lang: LanguageConfig): Promise<boolean> {
  if (lang.lexiconVersion === null) return false;
  const { data, error } = await db.rpc("lexicon_loaded_version", { p_language: lang.code });
  if (error || data === null || data === undefined) return false;
  const loaded = Number(data);
  return Number.isInteger(loaded) && loaded >= lang.lexiconVersion;
}

/**
 * A lazily filled lexicon for one language: `ensure(forms)` fetches the readings of forms not
 * asked before, in batches, and remembers forms with none.
 */
export class LexiconCache extends InMemoryLexicon {
  private readonly db: LexiconDb;
  private readonly language: string;
  private readonly batchSize: number;

  constructor(db: LexiconDb, language: string, batchSize: number) {
    super();
    this.db = db;
    this.language = language;
    this.batchSize = batchSize;
  }

  async ensure(forms: Iterable<string>): Promise<void> {
    // Lexicon keys (ligatures folded), so the database is asked for the stored spelling.
    const missing = [...new Set([...forms].map(normaliseForm))].filter((f) => !this.knows(f));
    const size = Math.max(1, this.batchSize);
    for (let i = 0; i < missing.length; i += size) {
      const batch = missing.slice(i, i + size);
      const { data, error } = await this.db.rpc("lexicon_lookup", { p_language: this.language, p_forms: batch });
      if (error) throw new Error(`lexicon_lookup failed: ${error.message}`);
      this.add((Array.isArray(data) ? data : []) as LexiconLookupRow[]);
      this.markMissing(batch);
    }
  }
}
