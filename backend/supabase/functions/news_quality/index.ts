// news_quality — scheduled (every 10 minutes; migration 0034): news worth a learner's swipe, and the
// first-open content seeded before anyone asks (wave 5, task #39; docs/news-quality.md).
//
// POST /functions/v1/news_quality   header x-okiri-cron-secret   [?wait=1]
// Answers 202 and works in the background; ?wait=1 returns the stats.
//
// Steps (_shared/news_quality_job.ts): judge new stories (page shape, then the classifier's kind,
// tone and relevance; a story that is not served is expired at once) → the article's own lead image
// for served stories (og:image, robots.txt obeyed, hotlinked and credited "Image: <outlet>"), else
// licensed stock → queue the A1/A2 shared level versions of live stories, discover pieces and
// stories for every configured feed language → write the headline sandwich's lines. Bounded by
// per-step limits, daily counters (`news_classify`, `headline_lines`) and the daily LLM budget.
//
// Secrets: OPENROUTER_API_KEY, CLIP_POOL_CRON_SECRET; optional UNSPLASH_ACCESS_KEY / PEXELS_API_KEY.

import { adminClient, deadline, finishRun, runScheduled, startRun } from "../_shared/runtime.ts";
import { NEWS_QUALITY_CONFIG } from "../_shared/config.ts";
import { runNewsQuality } from "../_shared/news_quality_job.ts";
import { SupabaseNewsQuality } from "../_shared/news_quality_store.ts";
import { SupabaseJudgeLog, SupabaseOriginals } from "../_shared/originals_store.ts";
import { meteredLlm, stockProviders } from "../_shared/originals_runtime.ts";
import { closingRun } from "../_shared/run_log.ts";

Deno.serve((req) =>
  runScheduled(req, "news_quality", async () => {
    const db = adminClient();
    const now = () => new Date();
    const runId = await startRun(db, "news_quality");
    // R3: a run that throws still closes its row (status 'error', the message in stats).
    const stats = await closingRun((status, s) => finishRun(db, runId, status, s), () => {
      const { llm, caps } = meteredLlm(db, now);
      return runNewsQuality({
        store: new SupabaseNewsQuality(db),
        llm,
        caps,
        fetch: (input, init) => fetch(input, init),
        stock: stockProviders(new SupabaseOriginals(db), now),
        now,
        judgeLog: new SupabaseJudgeLog(db),
      }, deadline(NEWS_QUALITY_CONFIG.job.runBudgetMs));
    }, (s) => s.stopped === null ? "ok" : "partial");
    return { ...stats };
  })
);
