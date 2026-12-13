// import.ts — imports offline-written French items into `lesson_library` (roadmap §10.2 item 6d).
//
// *** Owner decision O-LES1. Nothing here runs against production without it. The backend deploy session
// *** (session 4) runs it; session 6 only ever ran the offline dry run.
//
// Three modes:
//   offline dry run (no database; Node or Deno): every file is validated again (validate.ts) and the report is printed.
//     deno run --no-config --cached-only --allow-read backend/tools/lesson_import/import.ts --offline
//     node --experimental-strip-types --no-warnings --import ./backend/tools/node-test-shim/hooks.mjs \
//          backend/tools/lesson_import/import.ts [--items <dir>] [--plan <file>] [--report <file.md>]
//   live dry run (Deno, SUPABASE_URL and a service key set, no --execute): also READS the database: which ids are
//     already there, which needs already have a shared item, and whether every pack's lemmas are still the
//     lexicon's. Writes nothing.
//     deno run --allow-read --allow-env --allow-net backend/tools/lesson_import/import.ts
//   execute (Deno, the same, plus --execute and LESSON_IMPORT_APPROVAL=O-LES1): profiles each item against the
//     lexicon (bandCounts, as generateItem does) and inserts it with the store's own insert. Idempotent: an id
//     that exists is skipped, as is a need that already has a shared item.
//
// For recovery record the exact newly inserted ids. An offline: prefix alone
// also matches unrelated runs. Never retire an existing or skipped item.

import fs from "node:fs";
import path from "node:path";
import { CONFIG } from "../../supabase/functions/_shared/config.ts";
import { fileProblems, planPack } from "./validate.ts";
import type { ImportFile, PlanCase } from "./validate.ts";

// deno-lint-ignore no-explicit-any
const g = globalThis as any;
const argv: string[] = g.Deno ? g.Deno.args : g.process.argv.slice(2);
const env = (k: string): string | undefined => (g.Deno ? g.Deno.env.get(k) : g.process.env[k]);
const flag = (name: string) => { const i = argv.indexOf(`--${name}`); return i >= 0 ? argv[i + 1] ?? null : null; };
const HERE = path.dirname(new URL(import.meta.url).pathname);
const planFile = flag("plan") ?? path.join(HERE, "plan-fr-en.json");
const itemsDir = flag("items") ?? path.join(HERE, "items", path.basename(planFile, ".json").replace(/^plan-/, ""));
const execute = argv.includes("--execute");
const offline = argv.includes("--offline");
if (offline && execute) throw new Error("--offline and --execute cannot be combined");
const live = Boolean(!offline && g.Deno && env("SUPABASE_URL"));

const plan = JSON.parse(fs.readFileSync(planFile, "utf8")) as { cases: PlanCase[] };
const byCase = new Map(plan.cases.map((c) => [c.id, c]));
if (byCase.size !== plan.cases.length) throw new Error("Duplicate plan case");
const files: ImportFile[] = fs.readdirSync(itemsDir).filter((f) => f.endsWith(".json")).sort()
  .map((f) => JSON.parse(fs.readFileSync(path.join(itemsDir, f), "utf8")));

interface Row { file: ImportFile; c: PlanCase | undefined; problems: string[]; action: "insert" | "skip" | "refuse"; why: string }
const rows: Row[] = files.map((file) => {
  const c = byCase.get(file.case);
  const problems = fileProblems(file, c);
  return { file, c, problems, action: problems.length ? "refuse" : "insert", why: problems.join(" ") };
});
const ids = new Map<string, Row>();
for (const r of rows) {
  if (!r.file.item?.id) continue;
  const previous = ids.get(r.file.item.id);
  if (previous) {
    previous.action = r.action = "refuse";
    previous.why = r.why = "duplicate_id";
  }
  ids.set(r.file.item.id, r);
}

if (execute && !live) throw new Error("--execute needs Deno with SUPABASE_URL and a service key");
if (execute && env("LESSON_IMPORT_APPROVAL") !== "O-LES1") throw new Error("--execute needs the owner's approval: set LESSON_IMPORT_APPROVAL=O-LES1 once decision O-LES1 is recorded");
if (execute && rows.some((r) => r.action === "refuse")) throw new Error("Resolve refused files in the offline dry run before executing");

let inserted = 0;
if (live) {
  const { adminClient } = await import("../../supabase/functions/_shared/runtime.ts");
  const { SupabaseLessonLibrary } = await import("../../supabase/functions/_shared/lesson_store.ts");
  const { SupabaseCorePacks, bandProfiler } = await import("../../supabase/functions/_shared/lesson_runtime.ts");
  const { resolveCorePack } = await import("../../supabase/functions/_shared/core_packs.ts");
  const { targetLanguageText } = await import("../../supabase/functions/_shared/lesson_checks.ts");
  const { emptyStats } = await import("../../supabase/functions/_shared/lesson_quality.ts");
  const db = adminClient();
  const store = new SupabaseLessonLibrary(db);
  const packs = new SupabaseCorePacks(db);
  const profile = bandProfiler(db);
  for (const r of rows) {
    if (r.action !== "insert" || !r.c) continue;
    const item = r.file.item;
    if (await store.get(item.id)) { r.action = "skip"; r.why = "already_imported"; continue; }
    if (item.packId) {
      // The pack must still be the lexicon's: same lemma ids, same words.
      const now = await resolveCorePack(packs, item.language, item.packId);
      const planned = planPack(r.c)!;
      if (!now || now.lemmas.length !== planned.lemmas.length || now.lemmas.some((l, i) => l.target !== planned.lemmas[i].target)) { r.action = "refuse"; r.why = "lexicon_changed"; continue; }
      const { data, error } = await db.from("lesson_library").select("id").eq("language", item.language).eq("type", "word_pack").eq("personal", false)
        .eq("native_language", item.nativeLanguage).neq("status", "retired").eq("item->>packId", item.packId).limit(1);
      if (error) throw new Error(`lesson_library read failed: ${error.message}`);
      if (data?.length) { r.action = "skip"; r.why = "pack_present"; continue; }
    } else if (item.conceptId) {
      const have = await store.countShared({ language: item.language, type: item.type, conceptId: item.conceptId, level: item.level, nativeLanguage: item.nativeLanguage });
      if (have >= CONFIG.lessonLibrary.starter.perConcept) { r.action = "skip"; r.why = "concept_present"; continue; }
    }
    if (!execute) continue;
    const bandCounts = await profile(item.language, targetLanguageText(item));
    const saved = { ...item, bandCounts, createdAt: new Date().toISOString() };
    await store.insert(saved, emptyStats(r.file.judge.score), { writerModel: r.file.writerModel, judge: r.file.judge });
    console.error(`Inserted ${r.file.case} ${item.id}`);
    inserted++;
  }
}

// ---------------------------------------------------------------------------
// The report

const count = (f: (r: Row) => boolean) => rows.filter(f).length;
const types = [...new Set(plan.cases.map((c) => c.need.type))];
const mode = execute ? "EXECUTE" : live ? "live dry run (database read, nothing written)" : "offline dry run (no database)";
const lines = [
  `# Lesson import: ${mode}`, "",
  `Plan \`${path.basename(planFile)}\`: ${plan.cases.length} needs. Import files: ${rows.length}. Would insert: ${count((r) => r.action === "insert")}. Skipped: ${count((r) => r.action === "skip")}. Refused: ${count((r) => r.action === "refuse")}.` +
  (execute ? ` Inserted: ${inserted}.` : ""), "",
  "| Item type | Needs in the plan | Import files | Would insert | Needs with no item |", "|---|---|---|---|---|",
  ...types.map((t) => {
    const needs = plan.cases.filter((c) => c.need.type === t);
    const has = new Set(rows.filter((r) => r.c?.need.type === t).map((r) => r.file.case));
    return `| ${t} | ${needs.length} | ${has.size} | ${count((r) => r.c?.need.type === t && r.action === "insert")} | ${needs.length - has.size} |`;
  }), "",
];
const packCases = plan.cases.filter((c) => c.need.packId);
for (const band of [1, 2]) {
  const inBand = packCases.filter((c) => c.id.startsWith(`pack-b${band}-`));
  if (!inBand.length) continue;
  const ok = new Set(rows.filter((r) => r.action === "insert").map((r) => r.file.case));
  const firstGap = inBand.findIndex((c) => !ok.has(c.id));
  lines.push(`Band ${band}: ${inBand.filter((c) => ok.has(c.id)).length} of ${inBand.length} packs; the track is unbroken up to pack ${firstGap < 0 ? inBand.length : firstGap} (0-based ordinal of the first gap${firstGap < 0 ? ": none" : ""}).`);
}
const scores = rows.filter((r) => r.action === "insert").map((r) => r.file.judge.score);
if (scores.length) lines.push("", `Judge scores of the items to insert (lowest of each item's judges): min ${Math.min(...scores)}, mean ${(scores.reduce((a, b) => a + b, 0) / scores.length).toFixed(3)}. Second attempts: ${count((r) => r.action === "insert" && r.file.attempt > 1)}.`);
const missing = plan.cases.filter((c) => !rows.some((r) => r.file.case === c.id)).map((c) => c.id);
if (missing.length) lines.push("", `Needs with no item (left to the funded writer): ${missing.join(", ")}.`);
const bad = rows.filter((r) => r.action !== "insert");
if (bad.length) lines.push("", "| Case | Action | Why |", "|---|---|---|", ...bad.map((r) => `| ${r.file.case} | ${r.action} | ${r.why} |`));
const md = lines.join("\n") + "\n";
console.log(md);
const report = flag("report");
if (report) fs.writeFileSync(report, md);

// Make the explicit offline command usable in release checks without parsing Markdown.
if (offline && rows.some((r) => r.action === "refuse")) {
  if (g.Deno) g.Deno.exitCode = 1;
  else g.process.exitCode = 1;
}
