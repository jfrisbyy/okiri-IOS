// FE-5: tokenisation, lemmatisation and the per-item lexical profile, run for
// French (its plug-in: elision, the hyphen joiner, context preference) and the
// synthetic "xx" (the neutral rules), on synthetic words only.

import { assert, assertAlmostEquals, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { estimateDifficulty, segmentsInWindow } from "../_shared/difficulty.ts";
import { lexProblems } from "../_shared/feed_v2_contract.ts";
import { languagePlugin } from "../_shared/lang/index.ts";
import {
  chooseReading, lexicalProfile, lexicalRules, lookupForms, profileColumns, rareShareOf, resolveTokens, segmentsLookupForms,
  segmentsProfile, textTokens, toWireLex, wireLexGzipBytes,
} from "../_shared/lemmatise.ts";
import { InMemoryLexicon } from "../_shared/lexicon.ts";
import type { FormReading } from "../_shared/lexicon.ts";
import type { TranscriptSegment } from "../_shared/types.ts";
import { languageRuns } from "./support/synthetic_language.ts";
import { LEX_CFG, syntheticLexicon } from "./support/synthetic_lexicon.ts";

const fr = languagePlugin("fr");
const xx = languagePlugin("xx");
const lex = syntheticLexicon();

/** Resolved kinds and lemma ids of a text, as "kind:id" strings. */
function resolve(text: string, code: "fr" | "xx"): string[] {
  const rules = lexicalRules(code === "fr" ? fr : xx);
  return resolveTokens(textTokens([text], rules), lex, rules, LEX_CFG)
    .map((t) => (t.kind === "lemma" ? `lemma:${t.reading!.lemmaId}` : `${t.kind}:${t.form}`));
}

/** Consecutive 5-second caption lines "Alpha w1 … w9." (10 words: 2 words/s), the ClipFinder fixtures' shape. */
function transcript(count: number, from = 0): TranscriptSegment[] {
  return Array.from({ length: count }, (_, i) => ({
    start: from + i * 5, duration: 5,
    text: ["Alpha", ...Array.from({ length: 9 }, (_, k) => `w${k + 1}`)].join(" ") + ".",
  }));
}

Deno.test("tokens keep case and sentence position; digits are numbers; apostrophes normalise", () => {
  for (const plugin of [fr, xx]) {
    const t = textTokens(["Alpha w1. W2 12 «w3»", "w4! Aa 3,5"], lexicalRules(plugin));
    assertEquals(t.map((x) => x.form), ["alpha", "w1", "w2", "12", "w3", "w4", "aa", "3,5"]);
    assertEquals(t.map((x) => x.sentenceInitial), [true, false, true, false, false, false, true, false], plugin.code);
    assertEquals(t.map((x) => x.kind), ["word", "word", "word", "number", "word", "word", "word", "number"]);
    assertEquals(t[2].surface, "W2");
  }
  assertEquals(textTokens(["l’aa"], lexicalRules(xx)).map((x) => x.form), ["l'aa"], "typographic apostrophe → '");
});

Deno.test("elision splits for French only; a clitic resolves like any form", () => {
  assertEquals(textTokens(["l'Aa"], lexicalRules(fr)).map((x) => [x.form, x.surface]), [["l'", "l'"], ["aa", "Aa"]]);
  assertEquals(textTokens(["l’aa"], lexicalRules(fr)).map((x) => x.form), ["l'", "aa"]);
  assertEquals(resolve("Dt l'aa", "fr"), ["lemma:9", "lemma:2", "lemma:3"]);
  assertEquals(resolve("Dt l'aa", "xx"), ["lemma:9", "oov:l'aa"], "xx has no clitics: the whole form is unknown");
});

Deno.test("hyphen compounds: whole when listed, split otherwise; French drops the euphonic joiner", () => {
  for (const code of ["fr", "xx"] as const) {
    assertEquals(resolve("Dt kk-ll", code), ["lemma:9", "lemma:20"], `${code}: listed compound stays whole`);
    assertEquals(resolve("Dt ll-kk", code), ["lemma:9", "lemma:22", "lemma:21"], `${code}: unlisted compound splits`);
  }
  assertEquals(resolve("Dt aa-t-kk", "fr"), ["lemma:9", "lemma:3", "lemma:21"]);
  assertEquals(resolve("Dt aa-t-kk", "xx"), ["lemma:9", "lemma:3", "oov:t", "lemma:21"], "no joiner rule without the plug-in");
  const rules = lexicalRules(fr);
  assertEquals(lookupForms(textTokens(["ll-kk aa-t-kk"], rules), rules).sort(), ["aa", "aa-t-kk", "kk", "ll", "ll-kk"]);
});

Deno.test("names: a capital inside a sentence with no reading or only a rare one", () => {
  for (const code of ["fr", "xx"] as const) {
    assertEquals(resolve("Aa Nn bb", code), ["lemma:3", "name:nn", "oov:bb"], `${code}: unknown capital inside → name; lower-case → oov`);
    assertEquals(resolve("Nn aa", code), ["oov:nn", "lemma:3"], "a capital at the start of a sentence is not a name");
    assertEquals(resolve("Aa Qq", code), ["lemma:3", "name:qq"], "a rare reading (band ≥ nameMinBand) capitalised inside → name");
    assertEquals(resolve("Aa Zz", code), ["lemma:3", "lemma:4"], "a common reading capitalised inside stays a word");
    assertEquals(resolve("Aa. Qq", code), ["lemma:3", "lemma:23"], "after a full stop the capital is the sentence's");
  }
});

Deno.test("the most frequent reading, unless a determiner or pronoun prefers another (French)", () => {
  assertEquals(resolve("Zz", "fr"), ["lemma:4"]);
  assertEquals(resolve("Pp zz", "fr"), ["lemma:8", "lemma:5"], "after a pronoun the verb reading wins (≥ 5% of the top)");
  assertEquals(resolve("Pp yy", "fr"), ["lemma:8", "lemma:6"], "a reading under 5% of the top never wins");
  assertEquals(resolve("Pp zz", "xx"), ["lemma:8", "lemma:4"], "no context preference without the plug-in");
  const readings: FormReading[] = [
    { lemmaId: 31, share: 0.6, pos: "VERB", band: 1, syllables: 1 },
    { lemmaId: 30, share: 0.4, pos: "NOUN", band: 2, syllables: 1 },
  ];
  assertEquals(chooseReading(readings, "DET", lexicalRules(fr), LEX_CFG)?.lemmaId, 30, "after a determiner a noun reading");
  assertEquals(chooseReading(readings, null, lexicalRules(fr), LEX_CFG)?.lemmaId, 31);
  assertEquals(chooseReading([], "DET", lexicalRules(fr), LEX_CFG), null);
});

// Audit D2, D8, D12, D15: French sentences over a small French lexicon, stored the way the build
// tool writes it (ligatures folded: "coeur").
const frRow = (form: string, lemma_id: number, pos: string, share = 1, band = 1) => ({ form, lemma_id, share, pos, band, syllables: 1 });
const frLex = new InMemoryLexicon([
  frRow("on", 1, "PRON"), frRow("je", 2, "PRON"), frRow("il", 3, "PRON"),
  frRow("le", 10, "DET", 0.8), frRow("le", 11, "PRON", 0.2),
  frRow("la", 12, "DET", 0.8), frRow("la", 13, "PRON", 0.2),
  frRow("les", 14, "DET", 0.8), frRow("les", 15, "PRON", 0.2),
  frRow("l'", 16, "DET", 0.7), frRow("l'", 17, "PRON", 0.3),
  frRow("fait", 20, "VERB", 0.9), frRow("fait", 21, "NOUN", 0.1, 2),
  frRow("porte", 22, "VERB", 0.5), frRow("porte", 23, "NOUN", 0.5),
  frRow("aime", 24, "VERB"), frRow("chat", 25, "NOUN"), frRow("vois", 26, "VERB"),
  frRow("mon", 30, "DET"), frRow("coeur", 31, "NOUN", 1, 2), frRow("soeur", 32, "NOUN", 1, 2),
  frRow("d'", 40, "ADP"), frRow("accord", 41, "NOUN", 1, 2), frRow("d'accord", 42, "ADV"), frRow("abord", 43, "NOUN", 1, 3),
  frRow("c'", 44, "PRON"), frRow("est", 45, "AUX"), frRow("à", 46, "ADP"), frRow("dire", 47, "VERB"),
  frRow("homme", 50, "NOUN"), frRow("là", 51, "ADV"), frRow("bonjour", 52, "INTJ"),
]);
/** "form:POS:id" of each resolved token of a French text (kind instead of POS when not a lemma). */
function frResolve(text: string, lexicon = frLex): string[] {
  const rules = lexicalRules(fr);
  return resolveTokens(textTokens([text], rules), lexicon, rules, LEX_CFG)
    .map((t) => (t.kind === "lemma" ? `${t.form}:${t.reading!.pos}:${t.reading!.lemmaId}` : `${t.form}:${t.kind}`));
}

Deno.test("an object clitic after a subject pronoun and before a verb is a pronoun; the verb keeps its verb reading (D8)", () => {
  assertEquals(frResolve("On le fait."), ["on:PRON:1", "le:PRON:11", "fait:VERB:20"]);
  assertEquals(frResolve("Je le porte."), ["je:PRON:2", "le:PRON:11", "porte:VERB:22"]);
  assertEquals(frResolve("Il la porte."), ["il:PRON:3", "la:PRON:13", "porte:VERB:22"]);
  assertEquals(frResolve("On les aime."), ["on:PRON:1", "les:PRON:15", "aime:VERB:24"]);
  assertEquals(frResolve("Je l'aime."), ["je:PRON:2", "l':PRON:17", "aime:VERB:24"]);
});

Deno.test("determiners stay determiners: le chat, la porte, after a verb, and before a form with no verb reading (D8)", () => {
  assertEquals(frResolve("Le chat."), ["le:DET:10", "chat:NOUN:25"]);
  assertEquals(frResolve("La porte."), ["la:DET:12", "porte:NOUN:23"]);
  assertEquals(frResolve("Je vois la porte."), ["je:PRON:2", "vois:VERB:26", "la:DET:12", "porte:NOUN:23"]);
  assertEquals(frResolve("Il aime le chat."), ["il:PRON:3", "aime:VERB:24", "le:DET:10", "chat:NOUN:25"]);
  assertEquals(frResolve("On le chat."), ["on:PRON:1", "le:DET:10", "chat:NOUN:25"], "no verb reading next: not a clitic");
  assertEquals(frResolve("Le fait."), ["le:DET:10", "fait:NOUN:21"], "no pronoun before: the noun after a determiner");
  // Neutral rules (no plug-in context preference) never apply the clitic rule.
  const xr = lexicalRules(xx);
  assertEquals(resolveTokens(textTokens(["On le fait."], xr), frLex, xr, LEX_CFG).map((t) => t.reading?.pos), ["PRON", "DET", "VERB"]);
});

Deno.test("words written with œ resolve to the rows stored as oe; the form map keeps the written form (D2)", () => {
  const p = lexicalProfile(["Mon cœur bat pour ma Sœur."], frLex, { plugin: fr, cfg: LEX_CFG, spanSeconds: null });
  assertEquals(p.forms["cœur"], 31);
  assertEquals(p.forms["sœur"], 32);
  const rules = lexicalRules(fr);
  const keys = lookupForms(textTokens(["Mon cœur, ma sœur."], rules), rules);
  assert(keys.includes("coeur") && keys.includes("soeur") && !keys.includes("cœur"), "lookups use the stored spelling");
  assertEquals(frResolve("Mon cœur."), ["mon:DET:30", "cœur:NOUN:31"]);
});

Deno.test("an elided fixed expression the lexicon lists whole resolves whole; others still split (D12)", () => {
  assertEquals(frResolve("D'accord."), ["d'accord:ADV:42"]);
  assertEquals(frResolve("Il dit d’accord."), ["il:PRON:3", "dit:oov", "d'accord:ADV:42"], "typographic apostrophe");
  assertEquals(frResolve("D'abord."), ["d':ADP:40", "abord:NOUN:43"], "not listed whole: clitic and word");
  const listed = new InMemoryLexicon([frRow("c'est-à-dire", 60, "ADV"), frRow("c'", 44, "PRON"), frRow("est", 45, "AUX")]);
  assertEquals(frResolve("C'est-à-dire.", listed), ["c'est-à-dire:ADV:60"]);
  assertEquals(frResolve("C'est-à-dire."), ["c':PRON:44", "est:AUX:45", "à:ADP:46", "dire:VERB:47"], "unlisted: elision, then hyphens");
  const rules = lexicalRules(fr);
  assert(lookupForms(textTokens(["D'accord"], rules), rules).includes("d'accord"), "the whole elided form is looked up");
});

Deno.test("Unicode hyphens split like '-'; a capitalised word after a title abbreviation is a name (D15)", () => {
  assertEquals(frResolve("C'est‑à‑dire."), frResolve("C'est-à-dire."));
  assertEquals(frResolve("C'est‐à‐dire."), frResolve("C'est-à-dire."));
  assertEquals(frResolve("Bonjour M. Homme est là."), ["bonjour:INTJ:52", "m:name", "homme:name", "est:AUX:45", "là:ADV:51"]);
  assertEquals(frResolve("Bonjour Mme Homme."), ["bonjour:INTJ:52", "mme:name", "homme:name"]);
  const rules = lexicalRules(fr);
  const t = textTokens(["Bonjour M. Homme est là. Homme"], rules);
  assertEquals(t.map((x) => x.sentenceInitial), [true, false, false, false, false, true], "M. does not end the sentence");
  assertEquals(frResolve("Il est là. Homme."), ["il:PRON:3", "est:AUX:45", "là:ADV:51", "homme:NOUN:50"], "a real full stop: the sentence's capital");
  assertEquals(frResolve("Il est là m. Homme."), ["il:PRON:3", "est:AUX:45", "là:ADV:51", "m:oov", "homme:NOUN:50"], "a lower-case m. is not a title");
});

Deno.test("the window profile on the synthetic transcripts: ids, counts, bands, forms, rates (fr and xx)", () => {
  for (const { code } of languageRuns()) {
    const plugin = languagePlugin(code);
    const segments = transcript(40);
    const played = segmentsInWindow(segments, 30, 70); // 8 lines, 40 s
    const p = segmentsProfile(played, lex, { plugin, cfg: LEX_CFG });
    assertEquals(p.lemmaIds, [1, 11, 12, 13, 14, 15, 16, 17, 18, 19], code);
    assertEquals(p.counts, new Array(10).fill(8));
    assertEquals(p.bands, [1, 1, 1, 1, 4, 4, 4, 8, 8, 8]);
    assertEquals(p.forms, { alpha: 1, w1: 11, w2: 12, w3: 13, w4: 14, w5: 15, w6: 16, w7: 17, w8: 18, w9: 19 });
    assertEquals(p.stats, { words: 80, lemmas: 80, names: 0, numbers: 0, oov: 0, wps: 2 });
    assertAlmostEquals(p.sps!, 2.2, 1e-9, "alpha has 2 syllables, the rest 1: 11 syllables per 5 s");
    assertEquals(p.bandShares.map((s) => Math.round(s * 10)), [4, 0, 0, 3, 0, 0, 0, 3]);
    assertEquals(p.truncated, { lemmas: 0, forms: 0 });
    const wire = toWireLex(p);
    assertEquals(lexProblems("lex", wire), []);
    assert(!("ranks" in wire) && !("rank" in wire), "never a rank");
    assertEquals(segmentsLookupForms(played, plugin).length, 10);
  }
});

Deno.test("token classes: names, numbers and out-of-lexicon words; band shares count oov in band 8", () => {
  const p = lexicalProfile(["Aa Nn 12 bb aa."], lex, { plugin: xx, cfg: LEX_CFG, spanSeconds: 2 });
  assertEquals(p.stats, { words: 5, lemmas: 2, names: 1, numbers: 1, oov: 1, wps: 2.5 });
  assertEquals(p.lemmaIds, [3]);
  assertEquals(p.counts, [2]);
  assertEquals(p.bandShares.map((s) => Math.round(s * 3)), [0, 2, 0, 0, 0, 0, 0, 1]);
  assertEquals(p.bandTokens, [0, 2, 0, 0, 0, 0, 0, 0]);
  assertEquals(p.sps, null, "too few syllable counts (the name and the oov word have none)");
  const article = lexicalProfile(["Aa aa."], lex, { plugin: fr, cfg: LEX_CFG, spanSeconds: null });
  assertEquals([article.stats.wps, article.sps], [null, null], "an article has no rates");
  const empty = lexicalProfile([], lex, { plugin: fr, cfg: LEX_CFG, spanSeconds: null });
  assertEquals(lexProblems("lex", toWireLex(empty)), [], "an empty profile is still valid");
  assertEquals(empty.bandShares, new Array(8).fill(0));
});

Deno.test("the form map takes each form's most frequent lemma; the caps keep forms pointing into the ids", () => {
  const p = lexicalProfile(["Pp zz zz zz.", "Dt zz"], lex, { plugin: fr, cfg: LEX_CFG, spanSeconds: null });
  // "zz" after a pronoun → lemma 5 once; the other three "zz" → lemma 4.
  assertEquals(p.forms.zz, 4);
  assertEquals(new Set(p.lemmaIds), new Set([8, 5, 4, 9]));
  const small = { ...LEX_CFG, maxLemmasPerItem: 2, formMapMaxEntries: 1 };
  const capped = lexicalProfile(["Alpha alpha alpha w1 w1 w2 w3"], lex, { plugin: fr, cfg: small, spanSeconds: null });
  assertEquals(capped.lemmaIds, [1, 11]);
  assertEquals(capped.forms, { alpha: 1 });
  assertEquals(capped.truncated, { lemmas: 2, forms: 1 });
  assertEquals(lexProblems("lex", toWireLex(capped)), []);
  assertEquals(capped.stats.lemmas, 7, "stats and band counts cover every token, not only the kept lemmas");
});

Deno.test("rarity reads lemma bands: rare = above the rank threshold's band, plus oov (fr and xx edges)", () => {
  const p = segmentsProfile(segmentsInWindow(transcript(40), 30, 70), lex, { plugin: fr, cfg: LEX_CFG });
  for (const { code, cfg } of languageRuns()) {
    const edges = cfg.languages[code].bandEdges;
    // Bands 4 and 8 hold 6 of 10 lemmas → 0.6 under both the fr edges (band 3 ends at 2,000) and xx (band 3 ends at 1,800).
    assertAlmostEquals(rareShareOf(p, CONFIG.difficulty.rareRankThreshold, edges)!, 0.6, 1e-9, code);
  }
  assertEquals(rareShareOf(lexicalProfile(["12"], lex, { plugin: fr, cfg: LEX_CFG, spanSeconds: null }), 2_000, CONFIG.languages.fr.bandEdges), null);
  const d = estimateDifficulty(transcript(10), { lexiconRareShare: 0.6 });
  assertEquals(d.rarityProxy, "lexicon_bands");
  assertEquals(d.rareShare, 0.6);
  const fallback = estimateDifficulty(transcript(10), { lexiconRareShare: null });
  assertEquals(fallback.rarityProxy, "long_words", "no lexicon share → the language-neutral proxy");
});

Deno.test("profile columns match migration 0010's videos columns", () => {
  const p = lexicalProfile(["Alpha w1."], lex, { plugin: fr, cfg: LEX_CFG, spanSeconds: 1 });
  const cols = profileColumns(p, 3);
  assertEquals(Object.keys(cols).sort(), [
    "form_map", "freq_profile", "lemma_bands", "lemma_counts", "lemma_ids", "lex_stats", "lexicon_version", "syllables_per_second",
  ]);
  assertEquals(cols.lexicon_version, 3);
  const migration = Deno.readTextFileSync(new URL("../../../migrations/0010_lexicon.sql", import.meta.url));
  for (const c of Object.keys(cols)) assert(new RegExp(`add column if not exists ${c}\\b`).test(migration), `${c} in 0010`);
});

Deno.test("payload: a dense 60-second window's wire lex is ≤ 2 KB gzip", async () => {
  // 150 distinct synthetic lemmas with ids in the tens of thousands, 3 tokens each over 60 s.
  const rows = Array.from({ length: 150 }, (_, i) => ({ form: `f${i}x`, lemma_id: 20_000 + i * 37, share: 1, pos: "NOUN", band: 1 + (i % 8), syllables: 2 }));
  const big = new InMemoryLexicon(rows);
  const words = rows.flatMap((r) => [r.form, r.form, r.form]);
  const lines = Array.from({ length: 12 }, (_, i) => ({ start: i * 5, duration: 5, text: words.slice(i * 38, (i + 1) * 38).join(" ") }));
  const p = segmentsProfile(lines, big, { plugin: fr, cfg: LEX_CFG });
  assertEquals(p.lemmaIds.length, 150);
  const bytes = await wireLexGzipBytes(toWireLex(p));
  assert(bytes <= CONFIG.lexicon.itemPayloadMaxGzipBytes, `gzip ${bytes} B`);
});
