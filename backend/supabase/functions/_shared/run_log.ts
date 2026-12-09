// run_log.ts — R3: a scheduled run's `ingest_runs` row is always closed. A run that throws closes its row
// with status 'error' (one of the values the 0002 check allows: ok, partial, error) and the error message
// in its stats, so no row stays with a NULL status. Pure (no Supabase import) so the unit tests use it.

export type RunStatus = "ok" | "partial" | "error";

/** Writes a run row's final status and stats (`runtime.ts` `finishRun`, bound to the run's id). */
export type FinishRun = (status: RunStatus, stats: Record<string, unknown>) => Promise<void>;

/** A thrown value as a short message for the run's stats. */
export function errorMessage(e: unknown): string {
  return (e instanceof Error ? e.message : String(e)).slice(0, 500);
}

/**
 * Runs `work` and closes the run row: `statusOf(stats)` with the stats when it returns; when it throws,
 * `error` with `{ error: <message> }`, then rethrows (runScheduled logs it and answers with the error).
 */
export async function closingRun<T extends object>(finish: FinishRun, work: () => Promise<T>, statusOf: (stats: T) => RunStatus): Promise<T> {
  let stats: T;
  try {
    stats = await work();
  } catch (e) {
    await finish("error", { error: errorMessage(e) });
    throw e;
  }
  await finish(statusOf(stats), { ...stats } as Record<string, unknown>);
  return stats;
}
