// Roadmap §10.2 item 6 (session 6, 9 December 2026): the full replay of production's stored rejections, the
// writer adapter and the offline import's checks. The replay data is real output of the production writer,
// kept verbatim as evidence and never served.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { extractJson } from "../_shared/llm.ts";
import type { LessonNeed } from "../_shared/lesson_contract.ts";
import { itemProblems, readGenerated } from "../_shared/lesson_checks.ts";
import { adapter, costPerThousandSaved, PRICES } from "../../../tools/lesson_eval/writers.ts";
import { fileProblems, importId, planPack } from "../../../tools/lesson_import/validate.ts";
import type { ImportFile, PlanCase } from "../../../tools/lesson_import/validate.ts";
import { fixtureItem } from "./support/lesson_stub.ts";

const text = (rel: string) => Deno.readTextFileSync(new URL(rel, import.meta.url));

Deno.test("replay: 316 of production's 366 stored candidates pass the current reader and rules (0 did)", () => {
  const doc = JSON.parse(text("../../../tools/lesson_eval/data/rejections_2026-12-08_all.json"));
  assertEquals(doc.rows.length, 366);
  let pass = 0;
  const left: Record<string, number> = {};
  for (const r of doc.rows) {
    const json = typeof r.candidate === "string" ? extractJson(r.candidate) : r.candidate;
    const need: LessonNeed = { type: "micro_lesson", language: "fr", nativeLanguage: json?.nativeLanguage ?? "en", level: "A1", conceptId: r.conceptId, targets: [], theme: null, source: null };
    const item = json ? readGenerated(json, { id: `replay-${r.id}`, need, nativeLanguage: need.nativeLanguage, source: null, personal: false, now: new Date("2026-12-08T00:00:00Z") }) : null;
    const problems = item ? itemProblems(item) : ["unreadable_reply"];
    if (!problems.length) pass++;
    for (const p of problems) left[p.replace(/^q\d+/, "qN")] = (left[p.replace(/^q\d+/, "qN")] ?? 0) + 1;
  }
  assertEquals(pass, 316, JSON.stringify(left));
  // The duplicate and wrong-field shapes that sank prompt version 1 are all repaired by the reader.
  for (const code of ["qN:accepted_duplicate", "qN:close_enough_duplicate", "qN:close_enough_not_containing_answer", "qN:hint_reveals_answer", "qN:accepted_does_not_fit_blank", "qN:fill_blank_count"]) {
    assertEquals(left[code] ?? 0, 0, code);
  }
});

Deno.test("writer adapter: specs, and the cost of 1,000 saved items", () => {
  assertEquals(adapter("offline:claude-sonnet-5-5").kind, "offline");
  assertEquals(adapter("openrouter:openai/gpt-4o-mini").model, "openai/gpt-4o-mini");
  for (const bad of ["openrouter:", "mystery:model"]) {
    let threw = false;
    try { adapter(bad); } catch { threw = true; }
    assert(threw, bad);
  }
  const sizes = { writerIn: 7000, writerOut: 2500, judgeIn: 4500, judgeOut: 200, judges: 1 };
  const good = costPerThousandSaved("openai/gpt-4o-mini", "openai/gpt-4o-mini", { ...sizes, rulesPass: 1, firstPass: 1, saved: 1 })!;
  const poor = costPerThousandSaved("openai/gpt-4o-mini", "openai/gpt-4o-mini", { ...sizes, rulesPass: 1, firstPass: 0.1, saved: 0.2 })!;
  assert(good.perThousandSaved > 0 && good.perThousandSaved < 5);
  // A writer that rarely passes costs more per SAVED item than its price per call suggests.
  assert(poor.perThousandSaved > 5 * good.perThousandSaved);
  assertEquals(costPerThousandSaved("unknown/model", "openai/gpt-4o-mini", { ...sizes, rulesPass: 1, firstPass: 1, saved: 1 }), null);
  assert(Object.values(PRICES).every(([i, o]) => i > 0 && o > i));
});

Deno.test("import: stable ids, and a file is refused unless every rule and every judge passes", () => {
  const c: PlanCase = { id: "ml-definite-articles", need: { type: "micro_lesson", language: "fr", nativeLanguage: "en", level: "A1", conceptId: "definite-articles", targets: [], theme: null, source: null }, nativeLanguage: "en" };
  assertEquals(importId(c), importId({ ...c }));
  assert(importId(c) !== importId({ ...c, nativeLanguage: "es" }));
  const ok = { ok: true, score: 0.9, issues: [], model: "judge" };
  // The sample response belongs to a different concept and has already been
  // profiled. Build an unprofiled candidate using this plan case, as eval.ts does.
  const item = readGenerated({ ...fixtureItem("micro_lesson") }, {
    id: importId(c), need: c.need, nativeLanguage: c.nativeLanguage, source: null, personal: false, now: new Date(0),
  })!;
  const file: ImportFile = { case: c.id, writerModel: "offline:test", judge: ok, judges: [ok, ok], attempt: 1, item };
  assertEquals(fileProblems(file, c), []);
  assertEquals(fileProblems(file, undefined), ["not_in_plan"]);
  assert(fileProblems({ ...file, writerModel: "openai/gpt-4o-mini" }, c).includes("writer_model"));
  assert(fileProblems({ ...file, judges: [ok, { ...ok, ok: false, score: 0.5 }], judge: { ...ok, score: 0.5 } }, c).includes("judge"));
  assert(fileProblems({ ...file, judges: [ok, { ...ok, issues: [{ question: "q1", code: "ambiguous" }] }] }, c).includes("judge"));
  assert(fileProblems({ ...file, item: { ...item, id: "00000000-0000-4000-8000-000000000001" } }, c).includes("id"));
  assert(fileProblems({ ...file, item: { ...item, personal: true } }, c).includes("not_a_plain_shared_item"));
  assert(fileProblems({ ...file, item: { ...item, questions: item.questions.slice(0, 1) } }, c).length > 0);
  const pack: PlanCase = { id: "pack-b1-000", need: { type: "word_pack", language: "fr", nativeLanguage: "en", level: "A1", conceptId: null, targets: ["être", "je", "de", "avoir", "le"], theme: null, source: null, packId: "core:fr:1.2.3.4.5" }, nativeLanguage: "en" };
  assertEquals(planPack(pack)!.lemmas.map((l) => l.lemmaId), [1, 2, 3, 4, 5]);
  assertEquals(planPack(c), null);
});

Deno.test("import: every prepared French item file passes every check again, and ids are unique", () => {
  const dir = new URL("../../../tools/lesson_import/items/fr-en/", import.meta.url);
  const plan = JSON.parse(text("../../../tools/lesson_import/plan-fr-en.json")) as { cases: PlanCase[] };
  const byCase = new Map(plan.cases.map((c) => [c.id, c]));
  const ids = new Set<string>();
  let n = 0;
  for (const e of Deno.readDirSync(dir)) {
    if (!e.name.endsWith(".json")) continue;
    const file = JSON.parse(Deno.readTextFileSync(new URL(e.name, dir))) as ImportFile;
    assertEquals(fileProblems(file, byCase.get(file.case)), [], e.name);
    assert(!ids.has(file.item.id), e.name);
    ids.add(file.item.id);
    assertEquals(file.judges.length, 2, e.name);
    n++;
  }
  assert(n >= 200, `${n} item files`);
});

Deno.test("lesson-only models: the writer and judge of library items follow lessonLibrary.generation, defaulting to the shared ones", async () => {
  const { harness } = await import("./support/lesson_stub.ts");
  const { runStarterSet } = await import("../_shared/lesson_library.ts");
  const plan = { language: "fr", concepts: [{ id: "negation", level: "A1" as const }], natives: ["en"] };
  const plain = harness();
  await runStarterSet(plain.deps, plan, () => 1_000);
  assert(plain.stub.calls.length >= 2 && plain.stub.calls.every((c) => c.model === undefined), "default: no override");
  assertEquals(CONFIG.lessonLibrary.generation.writerModel, null);
  assertEquals(CONFIG.lessonLibrary.generation.judgeModel, null);
  const h = harness();
  h.deps.cfg = { ...CONFIG.lessonLibrary, generation: { ...CONFIG.lessonLibrary.generation, writerModel: "writer/x", judgeModel: "judge/y" } };
  await runStarterSet(h.deps, plan, () => 1_000);
  assertEquals(h.stub.calls.find((c) => c.task === "piece")?.model, "writer/x");
  assertEquals(h.stub.calls.find((c) => c.task === "judge")?.model, "judge/y");
});
