// FE-21: language plumbing. Requests and jobs resolve a CONFIGURED language
// (or the default when they name none); every configured language is complete
// and has a consistent plug-in; the synthetic "xx" language runs through the
// same code as French.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { configuredLanguages, jobLanguageOrThrow, languageConfig, resolveJobLanguage, resolveLanguage, UnknownLanguage } from "../_shared/languages.ts";
import { hasOwnPlugin, languagePlugin } from "../_shared/lang/index.ts";
import { splitElision } from "../_shared/lang/fr.ts";
import { NEUTRAL_TOKENIZER_ID } from "../_shared/lang/neutral.ts";
import { configWithXx, languageRuns, XX } from "./support/synthetic_language.ts";

Deno.test("a request naming no language gets the default (v1 behaviour unchanged)", () => {
  const r = resolveLanguage(undefined, CONFIG);
  assert(r.ok);
  assertEquals(r.value.code, CONFIG.defaultLanguage);
  assertEquals(resolveLanguage("", CONFIG).ok, true);
});

Deno.test("a configured language resolves, in either run; an unconfigured one is refused, never defaulted", () => {
  for (const { code, cfg } of languageRuns()) {
    const r = resolveLanguage(code, cfg);
    assert(r.ok, code);
    assertEquals(r.value.code, code);
    assertEquals(resolveLanguage(code.toUpperCase(), cfg).ok, true, "codes are case-insensitive");
  }
  const refused = resolveLanguage("xx", CONFIG);
  assert(!refused.ok && refused.error.includes("not configured"), "xx is not shipped");
  assert(!resolveLanguage("French", CONFIG).ok, "a name is not a code");
  assert(!resolveLanguage(42, CONFIG).ok);
  assertEquals(languageConfig(CONFIG, "toString"), null, "no prototype keys");
});

Deno.test("scheduled jobs take ?language=, default without it, and throw for an unconfigured one", () => {
  assertEquals(jobLanguageOrThrow("https://x.test/functions/v1/ingest", CONFIG).code, CONFIG.defaultLanguage);
  assertEquals(jobLanguageOrThrow("https://x.test/functions/v1/ingest?language=xx&wait=1", configWithXx()).code, "xx");
  assert(!resolveJobLanguage("https://x.test/functions/v1/ingest?language=xx", CONFIG).ok);
  let thrown: unknown = null;
  try {
    jobLanguageOrThrow("https://x.test/functions/v1/enrich?language=zz", CONFIG);
  } catch (e) {
    thrown = e;
  }
  assert(thrown instanceof UnknownLanguage);
});

Deno.test("every configured language is complete and its plug-in agrees with it", () => {
  for (const { cfg } of languageRuns()) {
    for (const code of configuredLanguages(cfg)) {
      const l = cfg.languages[code];
      assertEquals(l.code, code, "the key is the code");
      assert(/^[a-z]{2,3}$/.test(code));
      assert(l.displayName !== "" && l.regionCode !== "" && l.textSearchConfig !== "");
      assertEquals(l.bandEdges.length, 7, "edges of bands 1…7; band 8 is beyond");
      assert(l.bandEdges.every((e, i) => i === 0 || e > l.bandEdges[i - 1]), "edges ascend");
      assertEquals(languagePlugin(code).tokenizerId, l.tokenizerId, `${code}: config and plug-in name the same tokeniser`);
    }
  }
  assert(configuredLanguages(CONFIG).includes(CONFIG.defaultLanguage), "the default is configured");
});

Deno.test("French tokenisation splits elided clitics; xx uses the neutral tokeniser", () => {
  assertEquals(splitElision("l'wxyz"), ["l'", "wxyz"]);
  assertEquals(splitElision("qu’wx"), ["qu'", "wx"], "typographic apostrophe normalised");
  assertEquals(splitElision("abcdef'gh"), ["abcdef'gh"], "not a clitic: kept whole");
  assertEquals(splitElision("l'"), ["l'"]);
  assertEquals(languagePlugin("fr").tokenize("L'wxyz, j'vwxy."), ["l'", "wxyz", "j'", "vwxy"]);
  assert(hasOwnPlugin("fr") && !hasOwnPlugin("xx"));
  const xx = languagePlugin("xx");
  assertEquals(xx.tokenizerId, NEUTRAL_TOKENIZER_ID);
  assertEquals(xx.tokenizerId, XX.tokenizerId);
  assertEquals(xx.tokenize("Ab'cd ef."), ["ab'cd", "ef"], "no language rules");
  assertEquals(xx.summaryPromptTemplate, null, "no summaries until a plug-in writes the prompt (FE-14)");
});
