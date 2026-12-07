// support/synthetic_language.ts — the synthetic second language "xx" (FE-21).
//
// Every backend suite that touches a per-language path runs once with French
// and once with "xx" (build plan §3, language rule), to prove nothing is
// hard-coded. "xx" is deliberately unlike French: another region, no chart
// categories, no text-search stemming, a neutral tokeniser, different band
// edges and no lexicon. It is test data only and never shipped in CONFIG.

import { CONFIG } from "../../_shared/config.ts";
import type { Config, LanguageConfig } from "../../_shared/config.ts";
import { NEUTRAL_TOKENIZER_ID } from "../../_shared/lang/neutral.ts";

export const XX: LanguageConfig = {
  code: "xx",
  displayName: "Synthetic",
  regionCode: "ZZ",
  relevanceLanguage: "xx",
  chartCategoryIds: [],
  textSearchConfig: "simple",
  tokenizerId: NEUTRAL_TOKENIZER_ID,
  allowedVarieties: [],
  bandEdges: [300, 900, 1_800, 3_600, 6_000, 9_000, 15_000],
  lexiconVersion: null,
};

/** CONFIG with "xx" configured beside the shipped languages. */
export function configWithXx(): Config {
  // deno-lint-ignore no-explicit-any
  const copy: any = structuredClone(CONFIG);
  copy.languages.xx = structuredClone(XX);
  return copy as Config;
}

/** The two configurations every language-keyed test runs under. */
export function languageRuns(): Array<{ code: string; cfg: Config }> {
  return [{ code: "fr", cfg: CONFIG }, { code: "xx", cfg: configWithXx() }];
}
