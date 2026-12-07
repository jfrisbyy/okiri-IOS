// support/synthetic_lexicon.ts — a tiny synthetic lexicon for the FE-5 tests.
//
// Placeholder forms only ("alpha", "w1"…, "aa", "zz"): no real frequency data
// or target-language text is committed (workplan; vocabulary plan §1.2). The
// one exception is the elided clitic form "l'" — the closed grammatical class
// the French plug-in already lists (lang/fr.ts), used to prove elision splits.

import { InMemoryLexicon } from "../../_shared/lexicon.ts";
import type { LexiconLookupRow } from "../../_shared/lexicon.ts";
import { CONFIG } from "../../_shared/config.ts";
import type { LemmatiseConfig } from "../../_shared/lemmatise.ts";

const row = (form: string, lemma_id: number, band: number, pos = "NOUN", share = 1, syllables: number | null = 1): LexiconLookupRow =>
  ({ form, lemma_id, share, pos, band, syllables });

/** The rows: "w1"–"w3" band 1, "w4"–"w6" band 4, "w7"–"w9" band 8 (the clip finder's synthetic words). */
export const SYNTHETIC_ROWS: LexiconLookupRow[] = [
  row("alpha", 1, 1, "NOUN", 1, 2),
  ...Array.from({ length: 9 }, (_, i) => row(`w${i + 1}`, 11 + i, i < 3 ? 1 : i < 6 ? 4 : 8, "VERB")),
  row("l'", 2, 1, "DET"),
  row("aa", 3, 2),
  row("zz", 4, 2, "NOUN", 0.9),
  row("zz", 5, 3, "VERB", 0.1),
  row("yy", 6, 2, "NOUN", 0.98),
  row("yy", 7, 3, "VERB", 0.02),
  row("pp", 8, 1, "PRON"),
  row("dt", 9, 1, "DET"),
  row("kk-ll", 20, 5, "ADV"),
  row("kk", 21, 3),
  row("ll", 22, 3),
  row("qq", 23, 6),
  row("cm", 24, 1, "NOUN", 1, null),
];

export function syntheticLexicon(rows: LexiconLookupRow[] = SYNTHETIC_ROWS): InMemoryLexicon {
  return new InMemoryLexicon(rows);
}

/** CONFIG.lexicon, the lemmatiser's tunables. */
export const LEX_CFG: LemmatiseConfig = CONFIG.lexicon;
