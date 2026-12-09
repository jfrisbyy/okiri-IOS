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
//   replay-judge <run> the judge on the 21-row replay fixture (negatives; kept for round r1/r2)
//
// Writer adapter (roadmap §10.2 item 6, see writers.ts): a run directory names its writer and judge in run.json.
//   init   <run> --writer <spec> --judge <spec> [--judges N] [--cases <file>]
//   write  <run> <a>   asks the writer adapter for every reply still missing (openrouter:<model>); for an
//                      offline writer it lists the reply files an agent still has to write
//   judge-write <run> <a>  the same for the judge(s): <case>.judge.reply.txt, <case>.judge2.reply.txt, …
//   replay <outDir> [--sample N]  ALL stored production rejections (data/rejections_2026-12-08_all.json) through
//                      the current reader and checks: pass rate before/after per type, concept, native language
//                      and problem; --sample N writes judge prompts for a stratified sample of the rule passes
//   replay-verdicts <outDir>  reads the sample's judge replies and adds the judge stage to the replay report
//   compare <dir>...   pass rates per item type per writer, from each run's report.json / replay.json
//   cost   <run>       measured prompt and reply sizes of a run → USD per 1,000 items for the priced models
//
// CASES_FILE=<file> (or run.json "cases") replaces golden.json with another suite of the same shape.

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

import { adapter, costPerThousandSaved, PRICES } from "./writers.ts";

const HERE = path.dirname(new URL(import.meta.url).pathname);

interface RunMeta { writer: string; judge: string; judges: number; cases?: string }
function runMeta(run: string | undefined): RunMeta {
  const p = run ? path.join(run, "run.json") : "";
  const m = p && fs.existsSync(p) ? JSON.parse(fs.readFileSync(p, "utf8")) : {};
  return { writer: m.writer ?? "offline:unrecorded", judge: m.judge ?? "offline:unrecorded", judges: Math.max(1, Number(m.judges ?? 1)), cases: m.cases };
}
const META = runMeta(process.argv[3]);
const casesFile = process.env.CASES_FILE ?? META.cases ?? path.join(HERE, "golden.json");
const golden = JSON.parse(fs.readFileSync(casesFile, "utf8"));
const judgeFile = (id: string, k: number) => `${id}.judge${k > 1 ? k : ""}.reply.txt`;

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
  const judgeModel = adapter(META.judge).model;
  for (const c of cases()) {
    const d = dir(run, a);
    const rp = path.join(d, `${c.id}.result.json`);
    const result = JSON.parse(read(rp) ?? "null");
    if (!result || (result.stage !== "judge")) continue;
    const replies: string[] = [];
    for (let k = 1; k <= META.judges; k++) {
      const reply = read(path.join(d, judgeFile(c.id, k)));
      if (reply !== null) replies.push(reply);
    }
    if (replies.length < META.judges) continue;
    // Every judge must pass the item (production runs one; shared imports run two, report finding 2).
    const parsed = replies.map((r) => parseJudge(r, judgeModel));
    const ok = parsed.every((p) => p.judge.ok);
    const issues = parsed.flatMap((p) => p.judge.issues);
    const judge = { ok, score: Math.min(...parsed.map((p) => p.judge.score)), issues, model: judgeModel };
    // Extra accepted answers: with several judges only those every judge proposed.
    const alternatives: Record<string, unknown> = {};
    for (const [qid, list] of Object.entries(parsed[0].alternatives)) {
      if (!Array.isArray(list)) continue;
      alternatives[qid] = list.filter((x) => parsed.every((p) => Array.isArray(p.alternatives[qid]) && (p.alternatives[qid] as unknown[]).includes(x)));
    }
    result.judge = judge;
    result.judges = parsed.map((p) => p.judge);
    if (judge.ok) {
      result.final = "pass";
      result.item = mergeAlternatives(result.item as LibraryItem, alternatives);
    } else {
      result.final = "fail";
      result.problems = [...new Set(issues.map((i) => (i.question ? `${i.question}:${i.code}` : i.code)))];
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
  write(path.join(run, "report.json"), { writer: META.writer, judge: META.judge, judges: META.judges, cases: path.basename(casesFile), byType });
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

// ---------------------------------------------------------------------------
// The writer adapter: init, write, judge-write

function flag(name: string): string | null {
  const i = process.argv.indexOf(`--${name}`);
  return i > 0 && process.argv[i + 1] ? process.argv[i + 1] : null;
}

function cmdInit(run: string) {
  fs.mkdirSync(run, { recursive: true });
  const meta: RunMeta = { writer: flag("writer") ?? "offline:unrecorded", judge: flag("judge") ?? "offline:unrecorded", judges: Number(flag("judges") ?? 1) };
  adapter(meta.writer), adapter(meta.judge);
  const c = flag("cases");
  if (c) meta.cases = path.resolve(c);
  write(path.join(run, "run.json"), meta);
  console.log(`run ${run}: writer ${meta.writer}, judge ${meta.judge} ×${meta.judges}`);
}

async function cmdWrite(run: string, a: number, role: "writer" | "judge") {
  const model = adapter(role === "writer" ? META.writer : META.judge);
  const d = dir(run, a);
  const missing: string[] = [];
  let done = 0;
  for (const c of cases()) {
    const promptPath = path.join(d, role === "writer" ? `${c.id}.prompt.json` : `${c.id}.judge.prompt.json`);
    const prompt = JSON.parse(read(promptPath) ?? "null");
    if (!prompt) continue;
    for (let k = 1; k <= (role === "writer" ? 1 : META.judges); k++) {
      const replyPath = path.join(d, role === "writer" ? `${c.id}.reply.txt` : judgeFile(c.id, k));
      const reply = await model.complete({ task: role === "writer" ? "piece" : "judge", system: prompt.system, user: prompt.user }, replyPath);
      if (reply === null) missing.push(path.basename(replyPath));
      else done++;
    }
  }
  console.log(`${role} ${model.spec}, attempt ${a}: ${done} replies present, ${missing.length} missing`);
  if (missing.length) console.log(missing.join("\n"));
}

// ---------------------------------------------------------------------------
// The replay of everything production stored

const REPLAY_DATA = path.join(HERE, "data/rejections_2026-12-08_all.json");
const codeOf = (p: string) => p.replace(/^q\d+/, "qN");
const pct = (n: number, d: number) => (d ? `${Math.round((100 * n) / d)}%` : "–");

interface ReplayRow { id: number; conceptId: string; native: string; stage: string; before: string[]; after: string[]; item: LibraryItem | null }

function replayRows(): { doc: { writer: string; promptVersion: number; need: { type: string; language: string; level: string } }; rows: ReplayRow[] } {
  const doc = JSON.parse(fs.readFileSync(REPLAY_DATA, "utf8"));
  const rows: ReplayRow[] = [];
  for (const r of doc.rows) {
    // A row stored at the parse stage holds the raw reply; one stored at the rules stage holds the item reader v1 read.
    const json = typeof r.candidate === "string" ? extractJson(r.candidate) : r.candidate as Record<string, unknown>;
    const native = typeof json?.nativeLanguage === "string" ? json.nativeLanguage : "unknown";
    const need: LessonNeed = { type: doc.need.type, language: doc.need.language, nativeLanguage: native === "unknown" ? "en" : native, level: doc.need.level, conceptId: r.conceptId, targets: [], theme: null, source: null };
    const item = json ? readGenerated(json, { id: `replay-${r.id}`, need, nativeLanguage: need.nativeLanguage, source: null, personal: false, now: new Date("2026-12-08T00:00:00Z") }) : null;
    rows.push({ id: r.id, conceptId: r.conceptId, native, stage: r.stage, before: r.problems, after: item ? itemProblems(item) : ["unreadable_reply"], item });
  }
  return { doc, rows };
}

function tally<T>(rows: T[], key: (r: T) => string, pass: (r: T) => boolean): Record<string, { n: number; pass: number }> {
  const out: Record<string, { n: number; pass: number }> = {};
  for (const r of rows) {
    const t = (out[key(r)] ??= { n: 0, pass: 0 });
    t.n++;
    if (pass(r)) t.pass++;
  }
  return out;
}

function cmdReplay(out: string) {
  fs.mkdirSync(out, { recursive: true });
  const { doc, rows } = replayRows();
  const passes = (r: ReplayRow) => r.after.length === 0;
  const passing = rows.filter(passes);
  // Per problem: rows that had the code under the v1 checks, how many of those now pass every rule, and rows that still carry the code.
  const problems: Record<string, { before: number; nowPass: number; after: number }> = {};
  for (const r of rows) {
    for (const k of new Set(r.before.map(codeOf))) {
      const p = (problems[k] ??= { before: 0, nowPass: 0, after: 0 });
      p.before++;
      if (passes(r)) p.nowPass++;
    }
    for (const k of new Set(r.after.map(codeOf))) (problems[k] ??= { before: 0, nowPass: 0, after: 0 }).after++;
  }
  const report = {
    writer: `stored:${doc.writer}`, promptVersion: doc.promptVersion, rows: rows.length, rulesPassBefore: 0, rulesPassAfter: passing.length,
    byType: tally(rows, () => doc.need.type, passes), byConcept: tally(rows, (r) => r.conceptId, passes), byNative: tally(rows, (r) => r.native, passes),
    problems, stillFailing: rows.filter((r) => !passes(r)).map((r) => ({ id: r.id, problems: r.after })),
    judge: null as null | Record<string, unknown>,
  };
  const sample = Number(flag("sample") ?? 0);
  if (sample > 0) {
    // Stratified and deterministic: within each (concept, native language) cell the rows are taken at even steps in id order.
    const cells = new Map<string, ReplayRow[]>();
    for (const r of passing) cells.set(`${r.conceptId}|${r.native}`, [...(cells.get(`${r.conceptId}|${r.native}`) ?? []), r]);
    const picked: ReplayRow[] = [];
    for (const list of cells.values()) {
      const want = Math.max(1, Math.round((sample * list.length) / passing.length));
      for (let i = 0; i < want; i++) picked.push(list[Math.floor((i * list.length) / want)]);
    }
    const d = path.join(out, "judge");
    fs.mkdirSync(d, { recursive: true });
    for (const r of picked) write(path.join(d, `r${r.id}.judge.prompt.json`), { case: `r${r.id}`, ...lessonJudgePrompt(r.item!, null) });
    report.judge = { sampled: picked.map((r) => r.id) };
    console.log(`${picked.length} judge prompts in ${d}`);
  }
  write(path.join(out, "replay.json"), report);
  writeReplayMd(out, report);
}

function cmdReplayVerdicts(out: string) {
  const report = JSON.parse(fs.readFileSync(path.join(out, "replay.json"), "utf8"));
  const { rows } = replayRows();
  const byId = new Map(rows.map((r) => [r.id, r]));
  const verdicts: { id: number; conceptId: string; native: string; ok: boolean; score: number; issues: string[] }[] = [];
  for (const id of report.judge?.sampled ?? []) {
    const reply = read(path.join(out, "judge", `r${id}.judge.reply.txt`));
    if (reply === null) continue;
    const { judge } = parseJudge(reply, adapter(META.judge).model);
    const r = byId.get(id)!;
    verdicts.push({ id, conceptId: r.conceptId, native: r.native, ok: judge.ok, score: judge.score, issues: judge.issues.map((i) => i.code) });
  }
  const issues: Record<string, number> = {};
  for (const v of verdicts) for (const c of new Set(v.issues)) issues[c] = (issues[c] ?? 0) + 1;
  report.judge = {
    ...report.judge, model: META.judge, judged: verdicts.length, pass: verdicts.filter((v) => v.ok).length,
    byConcept: tally(verdicts, (v) => v.conceptId, (v) => v.ok), byNative: tally(verdicts, (v) => v.native, (v) => v.ok), issues, verdicts,
  };
  write(path.join(out, "replay.json"), report);
  writeReplayMd(out, report);
}

// deno-lint-ignore no-explicit-any
function writeReplayMd(out: string, r: any) {
  const table = (title: string, t: Record<string, { n: number; pass: number }>) => [
    `| ${title} | Rows | Passed the rules before | Pass the rules now |`, "|---|---|---|---|",
    ...Object.entries(t).sort().map(([k, v]) => `| ${k} | ${v.n} | 0 | ${v.pass} (${pct(v.pass, v.n)}) |`), "",
  ];
  const md = [
    `Writer: ${r.writer}, prompt version ${r.promptVersion}. ${r.rows} stored candidates; ${r.rulesPassBefore} passed the rule checks when written, ${r.rulesPassAfter} (${pct(r.rulesPassAfter, r.rows)}) pass the current reader and checks.`, "",
    ...table("Item type", r.byType), ...table("Concept", r.byConcept), ...table("Learner's language", r.byNative),
    "| Problem (v1 checks) | Rows that had it | Of those, pass every rule now | Rows that still have it |", "|---|---|---|---|",
    // deno-lint-ignore no-explicit-any
    ...Object.entries(r.problems as Record<string, any>).sort((a, b) => b[1].before - a[1].before || b[1].after - a[1].after)
      .map(([k, v]) => `| ${k} | ${v.before} | ${v.before ? `${v.nowPass} (${pct(v.nowPass, v.before)})` : "–"} | ${v.after} |`),
    "",
  ];
  if (r.judge?.judged) {
    const j = r.judge;
    md.push(
      `Judge (${j.model}) on a stratified sample of ${j.judged} of the ${r.rulesPassAfter} rule passes: ${j.pass} pass (${pct(j.pass, j.judged)}).`, "",
      "| Concept | Judged | Judge pass |", "|---|---|---|",
      // deno-lint-ignore no-explicit-any
      ...Object.entries(j.byConcept as Record<string, any>).sort().map(([k, v]) => `| ${k} | ${v.n} | ${v.pass} (${pct(v.pass, v.n)}) |`), "",
      "| Learner's language | Judged | Judge pass |", "|---|---|---|",
      // deno-lint-ignore no-explicit-any
      ...Object.entries(j.byNative as Record<string, any>).sort().map(([k, v]) => `| ${k} | ${v.n} | ${v.pass} (${pct(v.pass, v.n)}) |`), "",
      "| Judge issue | Items |", "|---|---|",
      ...Object.entries(j.issues as Record<string, number>).sort((a, b) => b[1] - a[1]).map(([k, v]) => `| ${k} | ${v} |`), "",
    );
  }
  write(path.join(out, "replay.md"), md.join("\n"));
  console.log(md.join("\n"));
}

// ---------------------------------------------------------------------------
// Per item type per writer

function cmdCompare(dirs: string[]) {
  const types = ["micro_lesson", "lesson_set", "word_pack", "phrase_pack", "scenario_pack", "comprehension_check"];
  const lines = ["| Writer | Judge | Stage | " + types.join(" | ") + " |", "|---|---|---|" + types.map(() => "---|").join("")];
  for (const d of dirs) {
    const cell = (f: (t: string) => string) => types.map(f).join(" | ");
    if (fs.existsSync(path.join(d, "replay.json"))) {
      const r = JSON.parse(fs.readFileSync(path.join(d, "replay.json"), "utf8"));
      lines.push(`| ${r.writer} (prompt v${r.promptVersion}, replay) | – | rules, 1st try | ${cell((t) => (r.byType[t] ? `${r.byType[t].pass}/${r.byType[t].n} (${pct(r.byType[t].pass, r.byType[t].n)})` : "–"))} |`);
      if (r.judge?.judged) lines.push(`| | ${r.judge.model} | judge, of a sample of rule passes | ${cell((t) => (t === Object.keys(r.byType)[0] ? `${r.judge.pass}/${r.judge.judged} (${pct(r.judge.pass, r.judge.judged)})` : "–"))} |`);
      continue;
    }
    const r = JSON.parse(fs.readFileSync(path.join(d, "report.json"), "utf8"));
    const by = r.byType ?? r;
    const j = `${r.judge ?? "offline:unrecorded"}${(r.judges ?? 1) > 1 ? ` ×${r.judges}` : ""}`;
    const w = `${r.writer ?? "offline:unrecorded"} (${path.basename(d)})`;
    lines.push(`| ${w} | ${j} | rules, 1st try | ${cell((t) => (by[t] ? `${by[t].firstRules}/${by[t].cases}` : "–"))} |`);
    lines.push(`| | | saved, 1st try | ${cell((t) => (by[t] ? `${by[t].firstPass}/${by[t].cases}` : "–"))} |`);
    lines.push(`| | | saved within ${CONFIG.lessonLibrary.generation.maxAttempts} tries | ${cell((t) => (by[t] ? `${by[t].pass}/${by[t].cases} (${pct(by[t].pass, by[t].cases)})` : "–"))} |`);
  }
  console.log(lines.join("\n"));
}

// ---------------------------------------------------------------------------
// Cost per 1,000 items

function cmdCost(run: string) {
  const sizes = { writerIn: [0, 0], writerOut: [0, 0], judgeIn: [0, 0], judgeOut: [0, 0] } as Record<string, number[]>;
  const add = (k: string, n: number) => { sizes[k][0] += n; sizes[k][1]++; };
  let needs = 0, firstRules = 0, firstPass = 0, saved = 0;
  for (const c of cases()) {
    needs++;
    for (let a = 1; a <= CONFIG.lessonLibrary.generation.maxAttempts; a++) {
      const d = dir(run, a);
      const p = JSON.parse(read(path.join(d, `${c.id}.prompt.json`)) ?? "null");
      const reply = read(path.join(d, `${c.id}.reply.txt`));
      if (p && reply !== null) { add("writerIn", p.system.length + p.user.length); add("writerOut", reply.length); }
      const jp = JSON.parse(read(path.join(d, `${c.id}.judge.prompt.json`)) ?? "null");
      const jr = read(path.join(d, judgeFile(c.id, 1)));
      if (jp && jr !== null) { add("judgeIn", jp.system.length + jp.user.length); add("judgeOut", jr.length); }
      const r = JSON.parse(read(path.join(d, `${c.id}.result.json`)) ?? "null");
      if (!r) break;
      if (a === 1 && r.stage === "judge") firstRules++;
      if (a === 1 && r.final === "pass") firstPass++;
      if (r.final === "pass") { saved++; break; }
    }
  }
  const mean = (k: string) => (sizes[k][1] ? sizes[k][0] / sizes[k][1] : 0);
  const num = (name: string, fallback: number) => (flag(name) !== null ? Number(flag(name)) : fallback);
  const input = {
    writerIn: mean("writerIn"), writerOut: mean("writerOut"), judgeIn: mean("judgeIn"), judgeOut: mean("judgeOut"),
    rulesPass: num("rules-pass", firstRules / needs), firstPass: num("first-pass", firstPass / needs), saved: num("saved", saved / needs),
    judges: num("judges", META.judges),
  };
  console.log(`sizes (characters): writer prompt ${Math.round(input.writerIn)}, writer reply ${Math.round(input.writerOut)}, judge prompt ${Math.round(input.judgeIn)}, judge reply ${Math.round(input.judgeOut)}`);
  console.log(`rates: rules pass 1st try ${input.rulesPass.toFixed(2)}, saved 1st try ${input.firstPass.toFixed(2)}, saved within ${CONFIG.lessonLibrary.generation.maxAttempts} ${input.saved.toFixed(2)}, judge passes per item ${input.judges}`);
  console.log("| Writer | Judge | USD per 1,000 needs | USD per 1,000 saved items |\n|---|---|---|---|");
  const judges = (flag("judge-models") ?? Object.keys(PRICES).join(",")).split(",");
  for (const w of (flag("writer-models") ?? Object.keys(PRICES).join(",")).split(",")) {
    for (const j of judges) {
      const c = costPerThousandSaved(w, j, input);
      if (c) console.log(`| ${w} | ${j} | ${c.perThousandNeeds.toFixed(2)} | ${c.perThousandSaved.toFixed(2)} |`);
    }
  }
}

const [cmd, run, aRaw] = process.argv.slice(2);
const a = Number(aRaw ?? 1);
switch (cmd) {
  case "init": cmdInit(run); break;
  case "write": await cmdWrite(run, a, "writer"); break;
  case "judge-write": await cmdWrite(run, a, "judge"); break;
  case "replay": cmdReplay(run); break;
  case "replay-verdicts": cmdReplayVerdicts(run); break;
  case "compare": cmdCompare(process.argv.slice(3)); break;
  case "cost": cmdCost(run); break;
  case "prompts": cmdPrompts(run, a); break;
  case "check": cmdCheck(run, a); break;
  case "judge": cmdJudge(run, a); break;
  case "report": cmdReport(run); break;
  case "replay-judge": cmdReplayJudge(run); break;
  default: console.error("usage: eval.ts init|prompts|write|check|judge-write|judge|report|replay|replay-verdicts|compare|cost|replay-judge <runDir> [attempt]"); process.exit(2);
}
