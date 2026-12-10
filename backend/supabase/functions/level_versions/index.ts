// level_versions — scheduled (every 10 minutes): writes the shared level versions
// that feed requests queued (FE-7).
//
// POST /functions/v1/level_versions   header x-okiri-cron-secret   [?wait=1]
// Answers 202 and works in the background; ?wait=1 returns the stats.
//
// Each queued (original, target language, level) — most requested first — gets ONE
// version, written from the original's sourced text at the level, checked (never
// word for word, no outlet name, no label or link), judged for faithfulness (the
// verdict recorded in `judge_verdicts`), profiled with the language's lexicon when
// it has one, and stored in `original_level_versions` for every learner at that
// level. A failed version is retried up to CONFIG.levelVersions.maxAttempts times.
// Bounded by CONFIG.levelVersions.dailyCap and the daily LLM budget.
//
// Secrets: OPENROUTER_API_KEY, CLIP_POOL_CRON_SECRET.

import { adminClient, deadline, finishRun, runScheduled, startRun } from "../_shared/runtime.ts";
import { CONFIG } from "../_shared/config.ts";
import { runLevelVersions } from "../_shared/rewrite_service.ts";
import { SupabaseJudgeLog, SupabaseLevelVersions, SupabaseOriginals, SupabaseRewriteCache } from "../_shared/originals_store.ts";
import { lexProfiler, meteredLlm } from "../_shared/originals_runtime.ts";
import { closingRun } from "../_shared/run_log.ts";

Deno.serve((req) =>
  runScheduled(req, "level_versions", async () => {
    const db = adminClient();
    const now = () => new Date();
    const runId = await startRun(db, "level_versions");
    // R3: a run that throws still closes its row (status 'error', the message in stats).
    const stats = await closingRun((status, s) => finishRun(db, runId, status, s), () => {
      const { llm, caps } = meteredLlm(db, now);
      return runLevelVersions({
        store: new SupabaseOriginals(db), cache: new SupabaseRewriteCache(db), caps, llm, now, judgeLog: new SupabaseJudgeLog(db),
        levels: new SupabaseLevelVersions(db), lexProfile: lexProfiler(db),
      }, deadline(CONFIG.levelVersions.runBudgetMs));
    }, (s) => s.stopped === "budget" || s.stopped === "global_cap" ? "partial" : "ok");
    return { ...stats };
  })
);
