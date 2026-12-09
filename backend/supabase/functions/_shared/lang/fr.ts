// lang/fr.ts — French, the first language plug-in (FE-21).
//
// Tokenisation splits elided clitics off the word they lean on, so a form map
// and a lexical profile see the clitic and the word as two tokens (vocabulary
// plan §2.1; FE-5's lemmatiser builds on this). The clitic list is French's
// closed grammatical class of elided forms — classification, not authored text.
// Hyphen compounds and numbers are kept whole by `tokenize`; the lemmatiser
// (FE-5, `_shared/lemmatise.ts`) refines both through `lexical`: a compound the
// lexicon lists stays whole, any other is split at its hyphens (the euphonic
// joiner of an inverted question is dropped), and digits are numbers, not words.
//
// Varieties: standard European French only in the feed (D12); the variety tag
// itself lives in CONFIG.languages.fr.allowedVarieties.

import { tokens } from "../difficulty.ts";
import type { LanguagePlugin, LexicalRules } from "./plugin.ts";

/** Elided clitics, as written before the apostrophe (lower case). */
export const FR_ELISION_CLITICS: readonly string[] = [
  "c", "d", "j", "l", "m", "n", "s", "t", "qu", "jusqu", "lorsqu", "puisqu",
];

const APOSTROPHE = /['’]/u;

/** Split one lower-cased token at an elision: "x'y" → ["x'", "y"] when x is a clitic; else unchanged. */
export function splitElision(token: string): string[] {
  const m = APOSTROPHE.exec(token);
  if (!m || m.index === 0 || m.index === token.length - 1) return [token];
  const head = token.slice(0, m.index);
  if (!FR_ELISION_CLITICS.includes(head)) return [token];
  const rest = token.slice(m.index + 1);
  // The apostrophe is normalised to ASCII so "l’" and "l'" are one form.
  return [`${head}'`, ...splitElision(rest)];
}

/**
 * French lexical rules (FE-5): elision splits, the euphonic hyphen joiner ("a-t-il": the same
 * rule as ios/tools/frequency/analyse.py), determiner/pronoun context preference, cased script.
 */
export const FR_LEXICAL_RULES: LexicalRules = {
  splitClitics: splitElision,
  hyphenJoiners: ["t"],
  contextPreference: true,
  hasCase: true,
  // Civility and professional titles (M., Mme, Mlle, MM., Dr, Pr): the closed class of French
  // abbreviations written before a surname.
  titleAbbreviations: ["m", "mm", "mme", "mmes", "mlle", "mlles", "dr", "pr"],
};

export const fr: LanguagePlugin = {
  code: "fr",
  tokenizerId: "fr-elision-v1",
  tokenize: (text: string) => tokens(text).flatMap(splitElision),
  summaryPromptTemplate: null,
  lexical: FR_LEXICAL_RULES,
};
