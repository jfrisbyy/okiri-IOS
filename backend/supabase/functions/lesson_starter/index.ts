// lesson_starter — the starter-set batch job (wave 2): a small set of shared, checked library
// items per concept per language, so day one is not empty and test probes stay consistent
// (pass-3 notes, 8 December 2026). Run per language by the owner or CI with the language's
// concept list from its map (docs/curriculum/<code>.md); the server holds no concept map.
//
// POST /functions/v1/lesson_starter   header x-okiri-cron-secret   [?wait=1]
//   { "language": "<code>", "concepts": [{ "id": "<concept id>", "level": "A1" }, ...],
//     "natives"?: ["en", ...], "types"?: ["micro_lesson", ...] }
// Answers 202 and works in the background; ?wait=1 returns the stats. Items already present are
// skipped, so re-running is cheap. Bounded by CONFIG.lessonLibrary.starter.maxPerRun, the run's
// time budget, the daily generation cap and the daily LLM budget.
//
// Secrets: OPENROUTER_API_KEY, CLIP_POOL_CRON_SECRET.

import { adminClient, deadline, finishRun, isScheduler, json, runScheduled, startRun } from "../_shared/runtime.ts";
import { CONFIG } from "../_shared/config.ts";
import { isNativeLanguage, isTargetLanguage } from "../_shared/languages.ts";
import { parseStarterPlan } from "../_shared/lesson_contract.ts";
import { runStarterSet } from "../_shared/lesson_library.ts";
import { libraryDeps } from "../_shared/lesson_runtime.ts";
import { closingRun } from "../_shared/run_log.ts";

Deno.serve(async (req) => {
  if (req.method !== "POST") return json({ error: "method not allowed" }, 405);
  if (!isScheduler(req)) return json({ error: "forbidden" }, 403);
  let body: unknown = null;
  try {
    body = await req.json();
  } catch {
    return json({ error: "body must be JSON" }, 400);
  }
  const plan = parseStarterPlan(body, isTargetLanguage, isNativeLanguage);
  if (!plan.ok) return json({ error: plan.error }, 400);
  return runScheduled(req, "lesson_starter", async () => {
    const db = adminClient();
    const now = () => new Date();
    const runId = await startRun(db, "lesson_starter");
    // R3: a run that throws still closes its row (status 'error', the message in stats).
    const stats = await closingRun(
      (status, s) => finishRun(db, runId, status, s),
      () => runStarterSet(libraryDeps(db, now), plan.value, deadline(CONFIG.lessonLibrary.starter.runBudgetMs)),
      (s) => s.stopped === "done" || s.stopped === "max_per_run" ? "ok" : "partial",
    );
    return { ...stats };
  });
});
