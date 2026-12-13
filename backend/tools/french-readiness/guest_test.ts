import { deepStrictEqual, equal, ok } from "node:assert/strict";
import { CONFIG } from "../../supabase/functions/_shared/config.ts";
import { MemoryOutcomeVotes, recordUserOutcome, runStarterSet } from "../../supabase/functions/_shared/lesson_library.ts";
import { emptyStats } from "../../supabase/functions/_shared/lesson_quality.ts";
import { runPackPregen } from "../../supabase/functions/_shared/pack_pregen.ts";
import { fileProblems, type ImportFile, type PlanCase } from "../lesson_import/validate.ts";
import { guestLibrary, guestLookup, rehearse } from "./guest.ts";

function read(path: string) {
  return JSON.parse(Deno.readTextFileSync(new URL("../lesson_import/" + path, import.meta.url)));
}
const { cases }: { cases: PlanCase[] } = read("plan-fr-en.json");
const lemmas = read("data/lemmas_fr_bands1-2.json");

Deno.test("the offline plan is reachable for guests at its planned levels and gaps stay empty", async () => {
  const files = new Map<string, ImportFile>();
  for (const e of Deno.readDirSync(new URL("../lesson_import/items/fr-en", import.meta.url))) {
    if (!e.name.endsWith(".json")) continue;
    const f: ImportFile = read("items/fr-en/" + e.name);
    equal(f.case + ".json", e.name);
    deepStrictEqual(fileProblems(f, cases.find((c) => c.id === f.case)), []);
    files.set(f.case, f);
  }
  const r = await rehearse(cases, files, lemmas);
  equal(r.atPlannedLevel.reused, files.size);
  ok(r.atPlannedLevel.reused >= 222);
  equal(r.firstPacks[0].missing.length, 0);
  const packs = [...files.values()].filter((f) => f.item.type === "word_pack");
  for (const { level, reused } of r.packLookupsByLearnerLevel) {
    equal(reused, packs.filter(({ item }) => level === "B1" ? item.level !== "A1" : true).length);
  }
});

Deno.test("starter and pack jobs reuse existing French slots without calling a model", async () => {
  const deps = guestLibrary(lemmas);
  for (const key of ["pack-b1-000", "ml-definite-articles"]) {
    const { item, judge }: ImportFile = read("items/fr-en/" + key + ".json");
    await deps.store.insert(item, emptyStats(judge.score));
  }
  const starter = await runStarterSet(deps, {
    language: "fr", natives: ["en"], types: ["micro_lesson"], concepts: [{ id: "definite-articles", level: "A1" }],
  }, () => 1_000);
  equal(starter.present, 1);
  const pack = await runPackPregen(deps, { language: "fr", bands: [1], packsPerBand: 1 }, () => 1_000);
  equal(pack.present, 1);
  equal(starter.generated + pack.generated, 0);
  // The saved file cannot override a withdrawal from the lexicon.
  deps.corePacks.retired.add(1);
  const c = cases.find((c) => c.id === "pack-b1-000")!;
  deepStrictEqual(await guestLookup(deps, c), { ok: false, error: "pack_not_found" });
});

Deno.test("duplicate reports count once, retirement removes the item and restoring a snapshot recovers it", async () => {
  const deps = guestLibrary(lemmas);
  const votes = new MemoryOutcomeVotes(deps.store);
  const c = cases.find((c) => c.id === "ml-definite-articles")!;
  const { item, judge }: ImportFile = read("items/fr-en/" + c.id + ".json");
  await deps.store.insert(item, emptyStats(judge.score));
  const snapshot = (await deps.store.get(item.id))!;
  const report = (user: string) => recordUserOutcome(deps, votes, user, item.id, {
    completed: false, answered: 0, correct: 0, closeEnough: 0, retained: null, report: true,
  });
  for (let n = 0; n < CONFIG.lessonLibrary.variants.retireReports; n++) {
    ok((await guestLookup(deps, c)).ok);
    await report("fixture" + n);
    const duplicate = await report("fixture" + n);
    ok(duplicate.ok && !duplicate.counted);
  }
  deepStrictEqual(await guestLookup(deps, c), { ok: false, error: "no_shared_item" });
  const restored = guestLibrary(lemmas);
  await restored.store.insert(snapshot.item, snapshot.stats);
  const recovered = await guestLookup(restored, c);
  ok(recovered.ok && recovered.reused && recovered.item.id === item.id);
});
