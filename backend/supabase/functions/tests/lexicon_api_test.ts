// FE-5: the `lexicon` function's request checks and answers, for French and
// the synthetic "xx" (synthetic words only). Ids and bands, never ranks.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { languagePlugin } from "../_shared/lang/index.ts";
import { InMemoryLexicon } from "../_shared/lexicon.ts";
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
  // The whole elided form is looked up too, so a fixed expression the lexicon lists whole resolves whole (audit D12).
  assertEquals(answerLookupForms(["l'aa", "two words", "ll-kk"], fr).sort(), ["aa", "kk", "l'", "l'aa", "ll", "ll-kk"]);
  assertEquals(answerLookupForms(["l'aa"], languagePlugin("xx")), ["l'aa"]);
});

Deno.test("French answers: œ words find their stored oe rows (D2); an elided expression listed whole answers whole (D12)", () => {
  const fr = languagePlugin("fr");
  const frLex = new InMemoryLexicon([
    { form: "coeur", lemma_id: 31, share: 1, pos: "NOUN", band: 2, syllables: 1 },
    { form: "d'", lemma_id: 40, share: 1, pos: "ADP", band: 1, syllables: 1 },
    { form: "accord", lemma_id: 41, share: 1, pos: "NOUN", band: 2, syllables: 2 },
    { form: "d'accord", lemma_id: 42, share: 1, pos: "ADV", band: 1, syllables: 2 },
  ]);
  assertEquals(answerForms(["cœur", "Cœur", "coeur"], frLex, fr, LEX_CFG).map((i) => i.lemmaId), [31, 31, 31]);
  assertEquals(answerForms(["d'accord", "D’accord", "accord"], frLex, fr, LEX_CFG).map((i) => i.lemmaId), [42, 42, 41]);
  assertEquals(answerLookupForms(["cœur"], fr), ["coeur"], "the lookup asks for the stored spelling");
});
