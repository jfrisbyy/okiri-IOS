// news_ingest — scheduled (hourly): outlet feeds → article text → shared originals.
//
// POST /functions/v1/news_ingest   header x-okiri-cron-secret   [?wait=1] [?dry=1]
// Answers 202 and works in the background; ?wait=1 returns the stats; ?dry=1
// fetches and parses but writes nothing.
//
// Flow (see _shared/news_ingest.ts): outlets due → feed → dedupe → article
// (only where the owner allowed extraction and robots.txt permits) → lead image
// (outlet's own where allowed, else licensed stock) → topic/country tags →
// one shared original. Per-learner rewrites are never made here.
//
// Secrets: NEWS_BOT_CONTACT_URL, CLIP_POOL_CRON_SECRET; optional OPENROUTER_API_KEY
// (topic classifier fallback), UNSPLASH_ACCESS_KEY / PEXELS_API_KEY (stock images).

import { adminClient, deadline, finishRun, requireSecret, runScheduled, sleep, startRun } from "../_shared/runtime.ts";
import { CONFIG } from "../_shared/config.ts";
import { FetchHttp, runNewsIngest } from "../_shared/news_ingest.ts";
import { SupabaseCaps, SupabaseOriginals } from "../_shared/originals_store.ts";
import { meteredLlm, stockProviders } from "../_shared/originals_runtime.ts";
import type { LlmClient } from "../_shared/llm.ts";

Deno.serve((req) =>
  runScheduled(req, "news_ingest", async () => {
    const dry = new URL(req.url).searchParams.get("dry") === "1";
    const db = adminClient();
    const now = () => new Date();
    const store = new SupabaseOriginals(db);
    const runId = dry ? null : await startRun(db, "news_ingest");
    let llm: LlmClient | null = null;
    let caps = new SupabaseCaps(db);
    if (Deno.env.get("OPENROUTER_API_KEY")) {
      const m = meteredLlm(db, now);
      llm = m.llm;
      caps = m.caps;
    }
    const stats = await runNewsIngest({
      store,
      http: new FetchHttp(requireSecret("NEWS_BOT_CONTACT_URL")),
      stock: stockProviders(store, now),
      llm,
      caps,
      now,
      sleep,
      timeLeft: deadline(CONFIG.newsIngest.runBudgetMs),
      dry,
    });
    await finishRun(db, runId, stats.feedErrors > 0 && stats.inserted === 0 ? "partial" : "ok", { ...stats });
    return { ...stats, dry };
  })
);
