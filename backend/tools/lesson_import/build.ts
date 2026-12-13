// build.ts — turns an eval run of the import plan into import files (one JSON per saved item).
//
//   node --experimental-strip-types --no-warnings --import ./backend/tools/node-test-shim/hooks.mjs \
//        backend/tools/lesson_import/build.ts <runDir> [plan file] [items dir]
//
// Only items whose final result is "pass" (reader, rule checks, every judge) are written; each gets its stable
// import id. Files of needs that no longer pass are removed, so the directory always mirrors the run.

import fs from "node:fs";
import path from "node:path";
import process from "node:process";
import { CONFIG } from "../../supabase/functions/_shared/config.ts";
import type { LibraryItem } from "../../supabase/functions/_shared/lesson_contract.ts";
import { fileProblems, importId } from "./validate.ts";
import type { ImportFile, PlanCase } from "./validate.ts";

const HERE = path.dirname(new URL(import.meta.url).pathname);
const [run, planArg, itemsArg] = process.argv.slice(2);
if (!run) { console.error("usage: build.ts <runDir> [plan file] [items dir]"); process.exit(2); }
const planFile = planArg ?? path.join(HERE, "plan-fr-en.json");
const plan = JSON.parse(fs.readFileSync(planFile, "utf8")) as { cases: PlanCase[] };
const itemsDir = itemsArg ?? path.join(HERE, "items", path.basename(planFile, ".json").replace(/^plan-/, ""));
const meta = JSON.parse(fs.readFileSync(path.join(run, "run.json"), "utf8"));
const refused: string[] = [];
const keep = new Map<string, ImportFile>();
for (const c of plan.cases) {
  for (let a = 1; a <= CONFIG.lessonLibrary.generation.maxAttempts; a++) {
    const p = path.join(run, `a${a}`, `${c.id}.result.json`);
    if (!fs.existsSync(p)) break;
    const r = JSON.parse(fs.readFileSync(p, "utf8"));
    if (r.final !== "pass") continue;
    const item: LibraryItem = { ...r.item, id: importId(c), createdAt: "2026-12-09T00:00:00.000Z" };
    const file: ImportFile = { case: c.id, writerModel: meta.writer, judge: r.judge, judges: r.judges ?? [r.judge], attempt: a, item };
    const problems = fileProblems(file, c);
    if (problems.length) { refused.push(`${c.id}: ${problems.join(" ")}`); break; }
    keep.set(`${c.id}.json`, file);
    break;
  }
}
// A broken run (for example, a single recorded judge) must not replace an
// existing batch with the subset that happened to validate.
if (refused.length) throw new Error(`Import files unchanged. Refused by validate.ts:\n${refused.join("\n")}`);
fs.mkdirSync(itemsDir, { recursive: true });
for (const [name, file] of keep) fs.writeFileSync(path.join(itemsDir, name), JSON.stringify(file, null, 1) + "\n");
for (const f of fs.readdirSync(itemsDir)) if (f.endsWith(".json") && !keep.has(f)) fs.rmSync(path.join(itemsDir, f));
console.log(`${keep.size} import files in ${itemsDir}; ${plan.cases.length - keep.size} needs of the plan have no item`);
