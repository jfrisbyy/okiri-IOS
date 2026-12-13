// reverse — the scheduled reverse-video job (wave 5; pass 3 notes, 8 December 2026, "Reverse videos: how
// they work"). Hourly from pg_cron (migration 0030, `reverse-videos`), authorised by the scheduler
// secret (x-okiri-cron-secret) in code (`runScheduled`), never by a user JWT.
//
// One run (`_shared/reverse_job.ts`): familiar native-language content from the native region's trending
// charts and searches (never songs) joins the pool as reverse videos; their native captions are fetched
// once (Supadata, the shared Supadata day) and turned into checked target-language subtitles, simple and
// natural, for every configured target language (metered LLM, the day's budget), stored in
// `video_ai_subtitles` and served by `captions?…&variant=`. `?native=<code>` narrows a manual run;
// `?wait=1` returns the stats.
//
// Secrets: YOUTUBE_API_KEY, CLIP_POOL_CRON_SECRET; SUPADATA_API_KEY and OPENROUTER_API_KEY (without them
// the run only ingests).

import type { LanguageConfig } from "../_shared/config.ts";
import { runReverseJob } from "../_shared/reverse_job.ts";
import { jobCosts, nativesFor, reversePorts } from "../_shared/reverse_store.ts";
import { adminClient, config, finishRun, preflight, runScheduled, startRun } from "../_shared/runtime.ts";

Deno.serve((req) => preflight(req) ?? runScheduled(req, "reverse", async () => {
  const db = adminClient();
  const runId = await startRun(db, "reverse");
  try {
    const stats = await runReverseJob(reversePorts(db), {
      natives: nativesFor(req.url),
      targets: Object.values(config().languages) as LanguageConfig[],
      ...jobCosts(),
    });
    const partial = stats.budgetStop || stats.ingestError || stats.configError || stats.missingLlm ||
      stats.missingTranscriptProvider || stats.transcriptCapReached || stats.subtitleCapReached ||
      stats.llmErrors || stats.subtitleWriteErrors;
    await finishRun(db, runId, partial ? "partial" : "ok", stats);
    return stats;
  } catch (e) {
    await finishRun(db, runId, "error", { error: e instanceof Error ? e.message : String(e) });
    throw e;
  }
}));
