// plan.ts — the needs of the offline French import (roadmap §10.2 item 6d, owner decision O-LES1): one suite
// file in the shape eval.ts reads, so the import items go through the same prompts, reader, checks and judge.
//
//   node --experimental-strip-types --no-warnings --import ./backend/tools/node-test-shim/hooks.mjs \
//        backend/tools/lesson_import/plan.ts
//
// Core packs: every pack of French bands 1–2, cut by production's own `chunkTrack` from the lexicon's teaching
// order (data/lemmas_fr_bands1-2.json: `select id, lemma, band from lemmas where language = 'fr' and band in (1, 2)
// and retired_at is null and teaching_rank is not null order by band, teaching_rank`, read from production on
// 9 December 2026), written for the natives and at the level `pack_pregen` uses.
// Concepts: every A1 and A2 concept of the French course map except the pronunciation ones (a typed question
// cannot test a sound: lesson-quality report, finding 3), one micro lesson each, as `lesson_starter` asks.

import fs from "node:fs";
import path from "node:path";
import { PACK_PREGEN_CONFIG } from "../../supabase/functions/_shared/config.ts";
import { chunkTrack } from "../../supabase/functions/_shared/core_packs.ts";
import { levelForBand } from "../../supabase/functions/_shared/pack_pregen.ts";

const HERE = path.dirname(new URL(import.meta.url).pathname);
const LANGUAGE = "fr";
const NATIVE = PACK_PREGEN_CONFIG.natives[0];
const lemmas: [number, string, number][] = JSON.parse(fs.readFileSync(path.join(HERE, "data/lemmas_fr_bands1-2.json"), "utf8"));
const briefs = JSON.parse(fs.readFileSync(path.join(HERE, "../../supabase/functions/_shared/concept_briefs.json"), "utf8")).languages[LANGUAGE] as Record<string, [string, string, string, string]>;

const cases: unknown[] = [];
const skipped: string[] = [];
for (const band of [1, 2]) {
  const rows = lemmas.filter((l) => l[2] === band).map(([id, lemma, b]) => ({ id, lemma, band: b }));
  const byId = new Map(rows.map((r) => [r.id, r.lemma]));
  const packs = chunkTrack(LANGUAGE, band, 0, rows, true);
  for (const p of packs) {
    cases.push({
      id: `pack-b${band}-${String(p.ordinal).padStart(3, "0")}`,
      need: { type: "word_pack", language: LANGUAGE, level: levelForBand(band), conceptId: null, targets: p.lemmaIds.map((id) => byId.get(id)), theme: null, source: null, packId: p.packId },
      nativeLanguage: NATIVE,
    });
  }
}
for (const [id, [, level, category]] of Object.entries(briefs).sort()) {
  if (level !== "A1" && level !== "A2") continue;
  if (category === "pronunciation") { skipped.push(id); continue; }
  cases.push({ id: `ml-${id}`, need: { type: "micro_lesson", language: LANGUAGE, level, conceptId: id, targets: [], theme: null, source: null }, nativeLanguage: NATIVE });
}
const doc = {
  about: `Needs of the offline French import (O-LES1): bands 1-2 core packs and the A1-A2 concepts, learner's language ${NATIVE}. Built by plan.ts; do not edit by hand.`,
  skippedPronunciationConcepts: skipped, sources: {}, cases,
};
fs.writeFileSync(path.join(HERE, `plan-${LANGUAGE}-${NATIVE}.json`), JSON.stringify(doc, null, 1) + "\n");
console.log(`${cases.length} needs (${cases.filter((c: any) => c.need.packId).length} packs, ${cases.filter((c: any) => !c.need.packId).length} concepts); ${skipped.length} pronunciation concepts skipped`);
