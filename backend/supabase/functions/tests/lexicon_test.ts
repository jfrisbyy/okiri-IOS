// FE-5: the server lexicon's band arithmetic, shapes, store and wire mapping,
// run under the French and the synthetic "xx" configurations. Also holds the
// cross-file agreements: CONFIG band edges = migration 0010's, the universal
// part-of-speech tags = the migration's and the build tool's, and no rank ever
// reaches a lookup or the wire.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { lexProblems } from "../_shared/feed_v2_contract.ts";
import {
  bandEdgesProblems, bandForLemmaRank, commonBandCeiling, InMemoryLexicon, isRareBand, LEXICON_FLAGS, LEXICON_POS, normaliseForm,
  normaliseWritten, wireLexFromRow,
} from "../_shared/lexicon.ts";
import { LexiconCache, lexiconReady } from "../_shared/lexicon_store.ts";
import { languageRuns, XX } from "./support/synthetic_language.ts";
import { SYNTHETIC_ROWS } from "./support/synthetic_lexicon.ts";

const MIGRATION = Deno.readTextFileSync(new URL("../../../migrations/0010_lexicon.sql", import.meta.url));
const BUILD_TOOL = Deno.readTextFileSync(new URL("../../../../ios/tools/build_frequency_resource.py", import.meta.url));

Deno.test("bands at the edges, under each language's own edges", () => {
  for (const { code, cfg } of languageRuns()) {
    const edges = cfg.languages[code].bandEdges;
    assertEquals(bandEdgesProblems(edges), [], code);
    assertEquals(bandForLemmaRank(1, edges), 1);
    edges.forEach((edge, i) => {
      assertEquals(bandForLemmaRank(edge, edges), i + 1, `${code} rank ${edge}`);
      assertEquals(bandForLemmaRank(edge + 1, edges), i + 2, `${code} rank ${edge + 1}`);
    });
    assertEquals(bandForLemmaRank(10_000_000, edges), 8);
  }
  // The plan's table (§2.3): 1 = 1–500, 2 = 501–1k, 3 = 1–2k … 8 = 12k+.
  assertEquals([500, 501, 1_000, 1_001, 2_001, 3_001, 5_001, 8_001, 12_001].map((r) => bandForLemmaRank(r, CONFIG.languages.fr.bandEdges)),
    [1, 2, 2, 3, 4, 5, 6, 7, 8]);
  assertEquals(bandForLemmaRank(301, XX.bandEdges), 2, "xx's edges differ from French's");
});

Deno.test("band edges must be 1…7 ascending positive integers", () => {
  assertEquals(bandEdgesProblems([5, 3]).length, 1);
  assertEquals(bandEdgesProblems([]).length, 1);
  assertEquals(bandEdgesProblems([1, 2, 3, 4, 5, 6, 7, 8]).length, 1);
  assertEquals(bandEdgesProblems([0, 1.5]).length, 2);
  assertEquals(bandEdgesProblems("500").length, 1);
});

Deno.test("a rank threshold read through bands (difficulty's rareRankThreshold)", () => {
  assertEquals(commonBandCeiling(2_000, CONFIG.languages.fr.bandEdges), 3);
  assertEquals(commonBandCeiling(2_000, XX.bandEdges), 3, "xx: band 4 (1,801–3,600) straddles 2,000 and counts as rare");
  assertEquals(commonBandCeiling(100, CONFIG.languages.fr.bandEdges), 0);
  assert(!isRareBand(3, 2_000, CONFIG.languages.fr.bandEdges));
  assert(isRareBand(4, 2_000, CONFIG.languages.fr.bandEdges));
});

Deno.test("migration 0010 holds the same band edges, tags and flags as the code", () => {
  const fr = /set band_edges = '\{([\d,]+)\}'\s+where code = 'fr'/.exec(MIGRATION);
  assert(fr, "0010 seeds the fr edges");
  assertEquals(fr![1].split(",").map(Number), CONFIG.languages.fr.bandEdges, "languages.band_edges = CONFIG.languages.fr.bandEdges");
  const posLists = [...MIGRATION.matchAll(/check \(pos in \(([^)]+)\)\)/g)].map((m) => m[1].split(",").map((s) => s.trim().replace(/'/g, "")));
  assertEquals(posLists.length, 2);
  for (const list of posLists) assertEquals(list, [...LEXICON_POS]);
  const flags = /flags <@ array\[([^\]]+)\]/.exec(MIGRATION);
  assertEquals(flags![1].split(",").map((s) => s.trim().replace(/'/g, "")), [...LEXICON_FLAGS]);
  const toolPos = /UNIVERSAL_POS = \(([^)]+)\)/.exec(BUILD_TOOL);
  assertEquals(toolPos![1].split(",").map((s) => s.trim().replace(/"/g, "")).filter(Boolean), [...LEXICON_POS], "build tool tags");
  const toolFlags = /^FLAGS = \(([^)]+)\)/m.exec(BUILD_TOOL);
  assertEquals(toolFlags![1].split(",").map((s) => s.trim().replace(/"/g, "")).filter(Boolean), [...LEXICON_FLAGS], "build tool flags");
});

Deno.test("no rank leaves the database: the lookup's columns, the wire, the client grants", () => {
  const lookup = /function public\.lexicon_lookup[\s\S]*?returns table \(([^)]*)\)/.exec(MIGRATION);
  assert(lookup);
  assert(!/\brank\b/.test(lookup![1]), "lexicon_lookup returns no rank");
  assert(/revoke all on public\.lemmas, public\.lemma_forms[^;]*from public, anon, authenticated/.test(MIGRATION), "no client grants");
  assert(!/grant [^;]* on public\.(lemmas|lemma_forms)[^;]* to (anon|authenticated)/.test(MIGRATION));
  for (const r of SYNTHETIC_ROWS) assert(!("rank" in r));
});

Deno.test("an in-memory lexicon sorts readings by share and normalises forms", () => {
  const lex = new InMemoryLexicon(SYNTHETIC_ROWS);
  assertEquals(lex.readings("zz").map((r) => r.lemmaId), [4, 5]);
  assertEquals(lex.readings("ZZ").length, 2);
  assertEquals(lex.readings("L’").map((r) => r.lemmaId), [2], "typographic apostrophe and case");
  assertEquals(normaliseForm("Ä’B"), "ä'b");
  lex.add([{ form: "zz", lemma_id: 4, share: 0.5, pos: "NOUN", band: 2, syllables: 1 }]);
  assertEquals(lex.readings("zz").length, 2, "a repeated reading is kept once");
  lex.markMissing(["nope"]);
  assert(lex.knows("nope") && lex.readings("nope").length === 0);
});

Deno.test("ligatures fold as the build tool stores them (œ → oe, æ → ae); the written form keeps them (audit D2)", () => {
  assertEquals(normaliseForm("Cœur"), "coeur");
  assertEquals(normaliseForm("ŒUF"), "oeuf");
  assertEquals(normaliseForm("Æther"), "aether");
  assertEquals(normaliseForm("aa‑bb"), "aa-bb", "non-breaking hyphen → -");
  assertEquals(normaliseForm("aa‐bb"), "aa-bb", "Unicode hyphen → -");
  assertEquals(normaliseWritten("Cœur"), "cœur", "the written form keeps the ligature (form map keys match what the learner sees)");
  const lex = new InMemoryLexicon([{ form: "coeur", lemma_id: 7, share: 1, pos: "NOUN", band: 2, syllables: 1 }]);
  assertEquals(lex.readings("cœur").map((r) => r.lemmaId), [7]);
  assertEquals(lex.readings("CŒUR").map((r) => r.lemmaId), [7]);
  assertEquals(lex.readings("coeur").map((r) => r.lemmaId), [7]);
  // The build tool folds the same way (ios/tools/build_frequency_resource.py norm; its own test checks the cases above).
  assert(/def norm\(s: str\) -> str:[\s\S]*?\.lower\(\)\s*\n\s*return s\.replace\("œ", "oe"\)\.replace\("æ", "ae"\)/.test(BUILD_TOOL));
});

Deno.test("the lexicon cache asks the database for the stored spelling of a ligature form", async () => {
  const asked: string[] = [];
  const db = {
    rpc(_name: string, args: Record<string, unknown>) {
      asked.push(...(args.p_forms as string[]));
      return Promise.resolve({ data: [{ form: "coeur", lemma_id: 7, share: 1, pos: "NOUN", band: 2, syllables: 1 }], error: null });
    },
  };
  const cache = new LexiconCache(db, "fr", 10);
  await cache.ensure(["cœur", "Cœur", "coeur"]);
  assertEquals(asked, ["coeur"]);
  assertEquals(cache.readings("cœur").map((r) => r.lemmaId), [7]);
});

Deno.test("the lexicon cache fetches each form once, in batches, and remembers misses", async () => {
  for (const { code } of languageRuns()) {
    const calls: Array<{ name: string; args: Record<string, unknown> }> = [];
    const db = {
      rpc(name: string, args: Record<string, unknown>) {
        calls.push({ name, args });
        const forms = args.p_forms as string[];
        return Promise.resolve({ data: SYNTHETIC_ROWS.filter((r) => forms.includes(r.form)), error: null });
      },
    };
    const cache = new LexiconCache(db, code, 2);
    await cache.ensure(["aa", "zz", "nope", "aa"]);
    assertEquals(calls.length, 2, `${code}: 3 distinct forms in batches of 2`);
    assertEquals(calls.every((c) => c.name === "lexicon_lookup" && c.args.p_language === code), true);
    await cache.ensure(["aa", "nope"]);
    assertEquals(calls.length, 2, "known forms and misses are not asked again");
    assertEquals(cache.readings("zz").length, 2);
  }
  const failing = { rpc: () => Promise.resolve({ data: null, error: { message: "down" } }) };
  let thrown = false;
  try { await new LexiconCache(failing, "fr", 10).ensure(["aa"]); } catch { thrown = true; }
  assert(thrown, "a failed lookup is an error, not an empty lexicon");
});

Deno.test("a lexicon is ready only when its configured version is loaded", async () => {
  const db = (loaded: unknown) => ({ rpc: () => Promise.resolve({ data: loaded, error: null }) });
  for (const { code, cfg } of languageRuns()) {
    const lang = cfg.languages[code];
    assertEquals(await lexiconReady(db(1), { ...lang, lexiconVersion: null }), false, `${code}: no configured version (lexiconVersion null) → off`);
    const on = { ...lang, lexiconVersion: 2 };
    assertEquals(await lexiconReady(db(2), on), true);
    assertEquals(await lexiconReady(db(3), on), true, "a newer load serves an older config");
    assertEquals(await lexiconReady(db(1), on), false, "an older load waits");
    assertEquals(await lexiconReady(db(null), on), false, "nothing loaded");
    assertEquals(await lexiconReady({ rpc: () => Promise.resolve({ data: null, error: { message: "x" } }) }, on), false);
  }
});

Deno.test("a pool row's lexical columns map to the wire lex, or to null when broken", () => {
  const row = {
    lemma_ids: [12, 512], lemma_counts: [3, 1], lemma_bands: [1, 2], form_map: { a1: 12, a2: 512, stray: 9 },
    syllables_per_second: 3.1, lex_stats: { wps: 2.2 }, words_per_second: 1.9,
  };
  const wire = wireLexFromRow(row)!;
  assertEquals(wire, { lemmaIds: [12, 512], counts: [3, 1], bands: [1, 2], forms: { a1: 12, a2: 512 }, wps: 2.2, sps: 3.1 });
  assertEquals(lexProblems("lex", wire), [], "a form pointing outside the ids is dropped, never served");
  assertEquals(wireLexFromRow({ ...row, lex_stats: null })!.wps, 1.9, "falls back to the difficulty's rate");
  assertEquals(wireLexFromRow({ ...row, lemma_bands: [1] }), null);
  assertEquals(wireLexFromRow({}), null, "no profile → no lex");
});
