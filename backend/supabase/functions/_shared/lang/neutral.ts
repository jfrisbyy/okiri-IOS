// lang/neutral.ts — the language-neutral fallback plug-in (FE-21).
//
// Whitespace tokens with edge punctuation stripped (difficulty.ts `tokens`), no
// language rules. Used for a configured language that has no plug-in yet, and
// by tests as the synthetic second language's tokeniser.

import { tokens } from "../difficulty.ts";
import type { LanguagePlugin } from "./plugin.ts";

/** The neutral tokeniser's id. */
export const NEUTRAL_TOKENIZER_ID = "neutral-whitespace-v1";

/** A neutral plug-in for `code`. */
export function neutralPlugin(code: string): LanguagePlugin {
  return { code, tokenizerId: NEUTRAL_TOKENIZER_ID, tokenize: tokens, summaryPromptTemplate: null };
}
