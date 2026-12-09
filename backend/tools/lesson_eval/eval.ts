// eval.ts — offline evaluation of lesson generation with an external writer and judge
// (session 6, 9 December 2026). OpenRouter is unfunded on purpose during the push, so the
// writer and the judge are stand-in models (Claude subagents) given the EXACT production
// prompts; everything between them is the production code path: `generationPrompt`,
// `extractJson`, `readGenerated` (with its repairs), `itemProblems` (+ the core-pack rule),
// `lessonJudgePrompt`, `parseJudge`, `mergeAlternatives`. Mirrors `generateItem` in
// _shared/lesson_library.ts: up to `generation.maxAttempts` tries, the retry naming the problems.
//
//   node --experimental-strip-types --no-warnings --import backend/tools/node-test-shim/hooks.mjs \
//        backend/tools/lesson_eval/eval.ts <command> <runDir> [attempt]
//
//   prompts <run> <a>  writes <case>.prompt.json for attempt a (a > 1: only cases that failed a-1,
//                      with that attempt's problems in the prompt)
//   check   <run> <a>  reads <case>.reply.txt (the writer's raw reply), runs the reader and rules,
//                      writes <case>.result.json and, when the rules pass, <case>.judge.prompt.json
//   judge   <run> <a>  reads <case>.judge.reply.txt, applies the production verdict rule
//   report  <run>      per-type pass rates across attempts → report.json and report.md
//   replay-judge <run> the judge on the 8 Dec replay items that are known to be wrong (negatives)

import fs from "node:fs";
import path from "node:path";
import { CONFIG } from "../../supabase/functions/_shared/config.ts";
import { extractJson } from "../../supabase/functions/_shared/llm.ts";
import type { LessonNeed, LibraryItem, LibrarySource } from "../../supabase/functions/_shared/lesson_contract.ts";
import { sourceRef } from "../../supabase/functions/_shared/lesson_contract.ts";
import { itemProblems, mergeAlternatives, readGenerated } from "../../supabase/functions/_shared/lesson_checks.ts";
import { generationPrompt, lessonJudgePrompt } from "../../supabase/functions/_shared/lesson_prompts.ts";
import { itemNativeLanguage, parseJudge } from "../../supabase/functions/_shared/lesson_library.ts";
import { corePackProblems } from "../../supabase/functions/_shared/core_packs.ts";
import type { ResolvedCorePack } from "../../supabase/functions/_shared/core_packs.ts";
import { normalizeTarget } from "../../supabase/functions/_shared/lesson_contract.ts";

const HERE = path.dirname(new URL(import.meta.url).pathname);
const golden = JSON.parse(fs.readFileSync(path.join(HERE, "golden.json"), "utf8"));

interface Case { id: string; need: LessonNeed & { packId?: string }; nativeLanguage: string }

function prepared(c: Case): { need: LessonNeed; native: string | null; sourceText: string | null; source: LibrarySource | null; pack: ResolvedCorePack | null } {
  const need: LessonNeed = { ...c.need, nativeLanguage: c.nativeLanguage };
  let pack: ResolvedCorePack | null = null;
  if (c.need.packId) {
    // As getCorePackItem: the pack's lemmas are the targets, no concept, theme or source.
    const ids = c.need.packId.split(":")[2].split(".").map(Number);
    pack = { packId: c.need.packId, language: need.language, lemmas: c.need.targets.map((t, i) => ({ lemmaId: ids[i], band: 0, target: normalizeTarget(t) })) };
    need.targets = pack.lemmas.map((l) => l.target);
    need.conceptId = null;
  }
  let sourceText: string | null = null, source: LibrarySource | null = null;
  if (need.source) {
    const ref = sourceRef(need.source);
    sourceText = golden.sources[ref] ?? null;
    if (sourceText === null) throw new Error(`no source text for ${ref}`);
    source = { kind: need.source.kind, ref, textHash: "eval" };
  }
  return { need, native: itemNativeLanguage(need), sourceText, source, pack };
}

const dir = (run: string, a: number) => path.join(run, `a${a}`);
const read = (p: string) => (fs.existsSync(p) ? fs.readFileSync(p, "utf8") : null);
const write = (p: string, v: unknown) => fs.writeFileSync(p, typeof v === "string" ? v : JSON.stringify(v, null, 1));

function cases(): Case[] {
  const only = process.env.CASES?.split(",");
  return (golden.cases as Case[]).filter((c) => !only || only.includes(c.id));
}

function cmdPrompts(run: string, a: number) {
  fs.mkdirSync(dir(run, a), { recursive: true });
  let n = 0;
  for (const c of cases()) {
    let problems: string[] = [];
    if (a > 1) {
      const prev = JSON.parse(read(path.join(dir(run, a - 1), `${c.id}.result.json`)) ?? "null");
      if (!prev || prev.final === "pass") continue;
      problems = prev.problems ?? [];
    }
    const p = prepared(c);
    const prompt = generationPrompt({ need: p.need, nativeLanguage: p.native, recurringErrors: [], sourceText: p.sourceText, attempt: a, problems });
    write(path.join(dir(run, a), `${c.id}.prompt.json`), { case: c.id, type: c.need.type, ...prompt });
    n++;
  }
  console.log(`attempt ${a}: ${n} prompts in ${dir(run, a)}`);
}

function cmdCheck(run: string, a: number) {
  let judged = 0;
  for (const c of cases()) {
    const d = dir(run, a);
    const reply = read(path.join(d, `${c.id}.reply.txt`));
    if (reply === null) continue;
    const p = prepared(c);
    const json = extractJson(reply);
    const item = json ? readGenerated(json, { id: `eval-${c.id}`, need: p.need, nativeLanguage: p.native, source: p.source, personal: false, now: new Date("2026-12-09T00:00:00Z") }) : null;
    const withPack = item && p.pack ? { ...item, packId: p.pack.packId } : item;
    const problems = withPack ? [...itemProblems(withPack), ...(p.pack ? corePackProblems(withPack, p.pack) : [])] : ["unreadable_reply"];
    const result = { case: c.id, type: c.need.type, attempt: a, stage: !withPack ? "parse" : problems.length ? "rules" : "judge", problems, final: problems.length ? "fail" : "pending", item: withPack };
    write(path.join(d, `${c.id}.result.json`), result);
    if (!problems.length && withPack) {
      write(path.join(d, `${c.id}.judge.prompt.json`), { case: c.id, ...lessonJudgePrompt(withPack, p.sourceText) });
      judged++;
    }
  }
  console.log(`attempt ${a}: ${judged} items passed the rules and await the judge`);
}

function cmdJudge(run: string, a: number) {
  for (const c of cases()) {
    const d = dir(run, a);
    const rp = path.join(d, `${c.id}.result.json`);
    const result = JSON.parse(read(rp) ?? "null");
    if (!result || result.stage !== "judge") continue;
    const reply = read(path.join(d, `${c.id}.judge.reply.txt`));
    if (reply === null) continue;
    const { judge, alternatives } = parseJudge(reply, "eval-judge");
    result.judge = judge;
    if (judge.ok) {
      result.final = "pass";
      result.item = mergeAlternatives(result.item as LibraryItem, alternatives);
    } else {
      result.final = "fail";
      result.problems = judge.issues.map((i) => (i.question ? `${i.question}:${i.code}` : i.code));
      if (!result.problems.length) result.problems = ["judge_low_score"];
    }
    write(rp, result);
  }
}

function cmdReport(run: string) {
  const maxA = CONFIG.lessonLibrary.generation.maxAttempts;
  const byType: Record<string, { cases: number; firstRules: number; firstPass: number; pass: number; problems: Record<string, number> }> = {};
  const rows: string[] = [];
  for (const c of cases()) {
    const t = (byType[c.need.type] ??= { cases: 0, firstRules: 0, firstPass: 0, pass: 0, problems: {} });
    t.cases++;
    let outcome = "missing";
    for (let a = 1; a <= maxA; a++) {
      const r = JSON.parse(read(path.join(dir(run, a), `${c.id}.result.json`)) ?? "null");
      if (!r) break;
      if (a === 1 && r.stage === "judge") t.firstRules++;
      if (a === 1 && r.final === "pass") t.firstPass++;
      for (const p of r.problems ?? []) {
        const k = String(p).replace(/^q\d+/, "qN");
        t.problems[k] = (t.problems[k] ?? 0) + 1;
      }
      outcome = `a${a}:${r.final}${r.final === "fail" ? `(${r.stage}: ${(r.problems ?? []).slice(0, 4).join(", ")})` : r.judge ? ` score ${r.judge.score}` : ""}`;
      if (r.final === "pass") {
        t.pass++;
        break;
      }
    }
    rows.push(`| ${c.id} | ${c.need.type} | ${outcome} |`);
  }
  const md = [
    "| Type | Cases | Rules pass, 1st try | Judge pass, 1st try | Saved within 2 tries |",
    "|---|---|---|---|---|",
    ...Object.entries(byType).map(([k, v]) => `| ${k} | ${v.cases} | ${v.firstRules}/${v.cases} | ${v.firstPass}/${v.cases} | ${v.pass}/${v.cases} |`),
    "",
    "| Case | Type | Outcome |",
    "|---|---|---|",
    ...rows,
  ].join("\n");
  write(path.join(run, "report.json"), byType);
  write(path.join(run, "report.md"), md + "\n");
  console.log(md);
}

/** The known-bad 8 December items (after the reader's repairs) as judge prompts: the judge must fail each. */
function cmdReplayJudge(run: string) {
  const doc = JSON.parse(fs.readFileSync(path.join(HERE, "../../supabase/functions/tests/fixtures/lessons/rejections_2026-12-08.json"), "utf8"));
  const d = path.join(run, "replay");
  fs.mkdirSync(d, { recursive: true });
  const mode = process.argv[4] ?? "prompts";
  for (const row of doc.rows) {
    const need: LessonNeed = { type: "micro_lesson", language: "fr", nativeLanguage: row.native, level: "A1", conceptId: row.conceptId, targets: [], theme: null, source: null };
    const item = readGenerated(row.reply, { id: `replay-${row.id}`, need, nativeLanguage: row.native, source: null, personal: false, now: new Date("2026-12-08T00:00:00Z") });
    if (!item || itemProblems(item).length) continue;
    if (mode === "prompts") write(path.join(d, `${row.id}.judge.prompt.json`), { case: String(row.id), ...lessonJudgePrompt(item, null) });
    else {
      const reply = read(path.join(d, `${row.id}.judge.reply.txt`));
      if (reply === null) continue;
      const { judge } = parseJudge(reply, "eval-judge");
      console.log(`${row.id} ${judge.ok ? "PASSED (judge let it through)" : "rejected"} score=${judge.score} ${judge.issues.map((i) => `${i.question}:${i.code}`).join(" ")}`);
    }
  }
}

const [cmd, run, aRaw] = process.argv.slice(2);
const a = Number(aRaw ?? 1);
switch (cmd) {
  case "prompts": cmdPrompts(run, a); break;
  case "check": cmdCheck(run, a); break;
  case "judge": cmdJudge(run, a); break;
  case "report": cmdReport(run); break;
  case "replay-judge": cmdReplayJudge(run); break;
  default: console.error("usage: eval.ts prompts|check|judge|report|replay-judge <runDir> [attempt]"); process.exit(2);
}
