// discover_agent — scheduled (every 6 hours): the personal discovery engine's server half.
//
// POST /functions/v1/discover_agent   header x-okiri-cron-secret   [?wait=1] [?dry=1]
//
// Reads AGGREGATED interest buckets (topic, learner count, weight — no user ids),
// ideates evergreen subjects, researches them through a Perplexity search model
// on OpenRouter, writes Okiri's own short credited pieces (and, where learners
// like them, original short stories), checks overlap and faithfulness, and
// stores the result as shared originals with provenance. Daily caps and the LLM
// budget bound the spend (CONFIG.costCaps).
//
// Secrets: OPENROUTER_API_KEY, CLIP_POOL_CRON_SECRET; optional UNSPLASH_ACCESS_KEY / PEXELS_API_KEY.

import { adminClient, finishRun, runScheduled, startRun } from "../_shared/runtime.ts";
import { verifiedCommonsImages } from "../_shared/commons_images.ts";
import { runDiscover } from "../_shared/discover_agent.ts";
import { SupabaseJudgeLog, SupabaseOriginals } from "../_shared/originals_store.ts";
import { meteredLlm, researchClient, stockProviders } from "../_shared/originals_runtime.ts";
import { SearchModelResearch } from "../_shared/research.ts";
import { closingRun } from "../_shared/run_log.ts";

Deno.serve((req) =>
  runScheduled(req, "discover_agent", async () => {
    const dry = new URL(req.url).searchParams.get("dry") === "1";
    const db = adminClient();
    const now = () => new Date();
    const store = new SupabaseOriginals(db);
    const runId = dry ? null : await startRun(db, "discover_agent");
    // R3: a run that throws still closes its row (status 'error', the message in stats).
    const stats = await closingRun((status, s) => finishRun(db, runId, status, s), () => {
      const { llm, caps } = meteredLlm(db, now);
      // Research calls are metered too (they are the dearest calls).
      const research: SearchModelResearch = researchClient(llm);
      const judgeLog = dry ? undefined : new SupabaseJudgeLog(db);
      return runDiscover({ store, research, llm, stock: stockProviders(store, now), resolveImages: verifiedCommonsImages, caps, now, random: Math.random, dry, judgeLog });
    }, (s) => s.stopped ? "partial" : "ok");
    return { ...stats, dry };
  })
);

