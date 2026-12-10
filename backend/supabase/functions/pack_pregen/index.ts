// pack_pregen — the first core word packs written before anyone asks (wave 5, first open; task #39;
// docs/news-quality.md, "Packs"). Run by the owner or the lead after the language's lexicon is loaded
// (backend/tools/lexicon/seed_lexicon.sh), and again whenever the track grows.
//
// POST /functions/v1/pack_pregen   header x-okiri-cron-secret   [?wait=1]
//   { "language": "<code>", "bands"?: [1, 2], "packsPerBand"?: 12, "natives"?: ["en"] }
// Answers 202 and works in the background; ?wait=1 returns the stats. A guest only reuses saved
// packs (lessons, H3/H4), so this is what makes the core track work signed out. Present packs are
// skipped; bounded by PACK_PREGEN_CONFIG.maxPerRun, the run's time budget, the library's daily
// generation cap (`lesson_generate`) and the daily LLM budget. Without a loaded lexicon: `no_lexicon`.
//
// Secrets: OPENROUTER_API_KEY, CLIP_POOL_CRON_SECRET.

import { adminClient, deadline, finishRun, isScheduler, json, runScheduled, startRun } from "../_shared/runtime.ts";
import { PACK_PREGEN_CONFIG } from "../_shared/config.ts";
import { libraryDeps } from "../_shared/lesson_runtime.ts";
import { parsePregenPlan, runPackPregen } from "../_shared/pack_pregen.ts";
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
  const plan = parsePregenPlan(body);
  if (!plan.ok) return json({ error: plan.error }, 400);
  return runScheduled(req, "pack_pregen", async () => {
    const db = adminClient();
    const now = () => new Date();
    const runId = await startRun(db, "pack_pregen");
    // R3: a run that throws still closes its row (status 'error', the message in stats).
    const stats = await closingRun(
      (status, s) => finishRun(db, runId, status, s),
      () => runPackPregen(libraryDeps(db, now), plan.value, deadline(PACK_PREGEN_CONFIG.runBudgetMs)),
      (s) => s.stopped === "done" || s.stopped === "max_per_run" ? "ok" : "partial",
    );
    return { ...stats };
  });
});
