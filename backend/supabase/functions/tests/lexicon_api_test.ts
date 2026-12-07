// FE-5: the `lexicon` function's request checks and answers, for French and
// the synthetic "xx" (synthetic words only). Ids and bands, never ranks.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { languagePlugin } from "../_shared/lang/index.ts";
import { answerForms, answerLookupForms, parseLexiconRequest } from "../_shared/lexicon_api.ts";
import { languageRuns } from "./support/synthetic_language.ts";
import { LEX_CFG, syntheticLexicon } from "./support/synthetic_lexicon.ts";

const L = CONFIG.lexicon;
const lex = syntheticLexicon();

Deno.test("requests: 1…max forms of 1…maxChars characters; the language is resolved by the caller", () => {
  assert(parseLexiconRequest({ forms: ["aa"] }, L).ok);
  const ok = parseLexiconRequest({ language: "xx", forms: ["aa", "zz"] }, L);
  assert(ok.ok && ok.value.language === "xx");
  for (const bad of [null, [], "aa", { forms: [] }, { forms: "aa" }, { forms: [""] }, { forms: [" "] }, { forms: [3] },
    { forms: Array(L.functionMaxForms + 1).fill("aa") }, { forms: ["a".repeat(L.functionMaxFormChars + 1)] }]) {
    assert(!parseLexiconRequest(bad, L).ok, JSON.stringify(bad)?.slice(0, 60));
  }
});

Deno.test("answers: lemma id and band per form, nulls when unknown, never a rank (fr and xx)", () => {
  for (const { code } of languageRuns()) {
    const plugin = languagePlugin(code);
    const items = answerForms(["aa", "Zz", "nope", "kk-ll", "ll-kk", "two words", "12"], lex, plugin, LEX_CFG);
    assertEquals(items, [
      { form: "aa", lemmaId: 3, band: 2 },
      { form: "Zz", lemmaId: 4, band: 2 },
      { form: "nope", lemmaId: null, band: null },
      { form: "kk-ll", lemmaId: 20, band: 5 },
      { form: "ll-kk", lemmaId: 21, band: 3 },
      { form: "two words", lemmaId: null, band: null },
      { form: "12", lemmaId: null, band: null },
    ], code);
    for (const item of items) assertEquals(Object.keys(item).sort(), ["band", "form", "lemmaId"]);
    assertEquals(answerForms(["aa"], null, plugin, LEX_CFG), [{ form: "aa", lemmaId: null, band: null }], "no lexicon → nulls");
  }
});

Deno.test("a clitic written onto a word answers the word (French), never the clitic alone", () => {
  const fr = languagePlugin("fr");
  assertEquals(answerForms(["l'aa", "l’Aa", "l'nope"], lex, fr, LEX_CFG).map((i) => i.lemmaId), [3, 3, null]);
  assertEquals(answerForms(["l'aa"], lex, languagePlugin("xx"), LEX_CFG)[0].lemmaId, null, "xx: no clitic rule, the whole form is unknown");
  assertEquals(answerLookupForms(["l'aa", "two words", "ll-kk"], fr).sort(), ["aa", "kk", "l'", "ll", "ll-kk"]);
  assertEquals(answerLookupForms(["l'aa"], languagePlugin("xx")), ["l'aa"]);
});
