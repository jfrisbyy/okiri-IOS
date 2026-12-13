// Deno 2, no network. All mutations are to in-memory copies of checked-in files.
import { deepStrictEqual, ok } from "node:assert/strict";
import { CONFIG } from "../../supabase/functions/_shared/config.ts";
import { type ImportFile, fileProblems, type PlanCase } from "./validate.ts";

const plan = JSON.parse(Deno.readTextFileSync(new URL("./plan-fr-en.json", import.meta.url)));
const c: PlanCase = plan.cases.find((x: PlanCase) => x.id === "pack-b1-000");
const original: ImportFile = JSON.parse(Deno.readTextFileSync(new URL("./items/fr-en/pack-b1-000.json", import.meta.url)));

function reject(changes: (file: ImportFile) => void) {
  const file = structuredClone(original);
  changes(file);
  ok(fileProblems(file, c).length, changes.toString());
}

Deno.test("a shared import needs two recorded passes and their actual combined verdict", () => {
  deepStrictEqual(fileProblems(original, c), []);
  reject((f) => { f.judges = [f.judge]; });
  reject((f) => { f.judge.ok = false; });
  reject((f) => { f.judge.model = ""; });
  reject((f) => { f.judge.model = "unrelated"; });
  reject((f) => { f.judge.issues.push({ question: null, code: "wrong_key" }); });
  reject((f) => { f.judges[0].issues.push({ question: null, code: "other" }); });
  reject((f) => { f.judges[0].score = 1.1; });
  reject((f) => { f.judges[0].ok = "false" as unknown as boolean; });
  reject((f) => { f.judges[0].issues = null as never; });
  reject((f) => { f.judges[0].issues.push({ question: null, code: CONFIG.lessonLibrary.judge.blockingIssues[0] }); });
  reject((f) => { f.writerModel = "offline:unrecorded"; });
  reject((f) => { f.attempt = 0; });
});

Deno.test("import fields must agree with the production reader, including evidence and lookup keys", () => {
  reject((f) => { f.case = "different"; });
  reject((f) => { f.item.targets = []; });
  reject((f) => { f.item.questions[0].evidence = "recall"; });
  reject((f) => { f.item.questions[0].conceptId = "different"; });
  reject((f) => { f.item.personal = null as never; });
});
