// news_ingest — scheduled (hourly): Perplexity search → shared news originals (FE-7).
//
// POST /functions/v1/news_ingest   header x-okiri-cron-secret   [?wait=1] [?dry=1]
// Answers 202 and works in the background; ?wait=1 returns the stats; ?dry=1
// searches but writes nothing.
//
// Flow (see _shared/news_ingest.ts): plan searches (international; the countries,
// followed outlets and domains feed requests asked news for) → Sonar through
// OpenRouter (followed outlets as domain filters) → keep cited stories only →
// image from the results (credited to the outlet), else licensed stock → one
// shared original per story, its body the sourced notes. No outlet catalogue,
// no article extraction. Level versions are written later (`level_versions`).
//
// Wave 5 (task #39, docs/news-quality.md): homepages, section fronts, social posts and the owner's blocked
// outlets are dropped before storing; the `news_quality` job then judges each story, finds the article's own
// lead image (else stock) and writes the headline sandwich's lines.
//
// Secrets: OPENROUTER_API_KEY, CLIP_POOL_CRON_SECRET; optional UNSPLASH_ACCESS_KEY /
// PEXELS_API_KEY (stock images).

import { adminClient, deadline, finishRun, runScheduled, startRun } from "../_shared/runtime.ts";
import { CONFIG } from "../_shared/config.ts";
import { runNewsIngest } from "../_shared/news_ingest.ts";
import { SupabaseOriginals } from "../_shared/originals_store.ts";
import { meteredLlm, stockProviders } from "../_shared/originals_runtime.ts";
import { blockedNewsDomains } from "../_shared/news_quality_store.ts";
import { closingRun } from "../_shared/run_log.ts";

Deno.serve((req) =>
  runScheduled(req, "news_ingest", async () => {
    const dry = new URL(req.url).searchParams.get("dry") === "1";
    const db = adminClient();
    const now = () => new Date();
    const store = new SupabaseOriginals(db);
    const runId = dry ? null : await startRun(db, "news_ingest");
    // R3: a run that throws still closes its row (status 'error', the message in stats).
    const stats = await closingRun((status, s) => finishRun(db, runId, status, s), () => {
      const { llm, caps } = meteredLlm(db, now);
      return runNewsIngest({
        store,
        llm,
        stock: stockProviders(store, now),
        caps,
        now,
        timeLeft: deadline(CONFIG.newsIngest.runBudgetMs),
        dry,
        // Wave 5 (task #39): never store a non-article page or a blocked outlet's story; images come from the news_quality job.
        blockedDomains: () => blockedNewsDomains(db),
        deferStock: true,
      });
    }, (s) => s.stopped === "budget" && s.inserted === 0 ? "partial" : "ok");
    return { ...stats, dry };
  })
);
