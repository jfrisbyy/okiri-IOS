// item_prior_store.ts — the database half of content-derived priors (engine v3 item 2, migration 0072).
//
// `refreshItemPriors` is one step of the `enrich` job: it reads the pool videos whose prior is due
// (`item_prior_queue`: no prior yet, an older formula version, statistics refreshed since, or older
// than `recomputeAfterDays`), computes each one with `_shared/item_prior.ts` and stores the derived
// number (`upsert_item_priors`). `recordLikeRatios` is called by `ingest` and `refresh` while
// YouTube's answer is in hand: it stores likes per view on the video row (the same 30-day clock as
// every other YouTube field), never the like count.
//
// Both are best effort: a failure is logged and counted, and never fails the job that called them
// (before migration 0072 is applied the functions do not exist; the job goes on as before).

import { ENGINE_V3_CONFIG } from "./config.ts";
import type { Config } from "./config.ts";
import { likeRatioRows, priorRowForVideo } from "./item_prior.ts";
import type { ItemPriorConfig, PriorQueueRow } from "./item_prior.ts";

/** The part of the Supabase client these steps use. */
export interface PriorDb {
  rpc(name: string, args: Record<string, unknown>): PromiseLike<{ data: unknown; error: { message: string } | null }>;
}

const CHUNK = 200;

/** Computes and stores the priors that are due for one language. Returns counts for the run's stats. */
export async function refreshItemPriors(
  db: PriorDb,
  language: string,
  cfg: Pick<Config, "stats">,
  timeLeft: () => number = () => 1,
  prior: ItemPriorConfig = ENGINE_V3_CONFIG.itemPrior,
): Promise<{ due: number; stored: number; error?: string }> {
  const out: { due: number; stored: number; error?: string } = { due: 0, stored: 0 };
  if (!(prior.pseudoImpressions > 0) || prior.maxPerRun <= 0) return out;
  try {
    const { data, error } = await db.rpc("item_prior_queue", {
      p: {
        language, version: prior.version, ageExponent: prior.youtube.ageExponent, recomputeDays: prior.recomputeAfterDays,
        limit: prior.maxPerRun,
      },
    });
    if (error) throw new Error(`item_prior_queue failed: ${error.message}`);
    const queue = (Array.isArray(data) ? data : []) as PriorQueueRow[];
    out.due = queue.length;
    for (let i = 0; i < queue.length && timeLeft() > 0; i += CHUNK) {
      const rows = queue.slice(i, i + CHUNK).map((r) => priorRowForVideo({ ...r, language: r.language ?? language }, cfg.stats, prior));
      const { data: n, error: upErr } = await db.rpc("upsert_item_priors", { p_rows: rows });
      if (upErr) throw new Error(`upsert_item_priors failed: ${upErr.message}`);
      out.stored += Number(n ?? rows.length);
    }
  } catch (e) {
    out.error = e instanceof Error ? e.message : String(e);
    console.error(`item priors: ${out.error}`);
  }
  return out;
}

/** Stores likes per view for the videos YouTube just returned (only rows that exist are touched). */
export async function recordLikeRatios(
  db: PriorDb,
  items: ReadonlyArray<{ id?: string; statistics?: { viewCount?: string; likeCount?: string } }>,
  prior: ItemPriorConfig = ENGINE_V3_CONFIG.itemPrior,
): Promise<number> {
  if (!(prior.pseudoImpressions > 0)) return 0;
  const rows = likeRatioRows(items, prior.youtube);
  let stored = 0;
  try {
    for (let i = 0; i < rows.length; i += CHUNK) {
      const { data, error } = await db.rpc("record_video_like_ratios", { p_rows: rows.slice(i, i + CHUNK) });
      if (error) throw new Error(error.message);
      stored += Number(data ?? 0);
    }
  } catch (e) {
    console.error(`record_video_like_ratios failed: ${e instanceof Error ? e.message : String(e)}`);
  }
  return stored;
}

/**
 * Engine v3 item 1 (migration 0071): snapshots the Okiri-derived features of ready videos that have none at
 * the current feature version, so they outlive the 30-day item row. Best effort, like the steps above.
 */
export async function snapshotItemFeatures(
  db: PriorDb,
  language: string,
  logging: { featureSnapshotVersion: number; featureSnapshotMaxPerRun: number } = ENGINE_V3_CONFIG.logging,
  prior: Pick<ItemPriorConfig, "pseudoImpressions"> = ENGINE_V3_CONFIG.itemPrior,
): Promise<{ stored: number; error?: string }> {
  if (logging.featureSnapshotMaxPerRun <= 0) return { stored: 0 };
  try {
    const { data, error } = await db.rpc("snapshot_item_features", {
      p: { language, version: logging.featureSnapshotVersion, limit: logging.featureSnapshotMaxPerRun, requirePrior: prior.pseudoImpressions > 0 },
    });
    if (error) throw new Error(`snapshot_item_features failed: ${error.message}`);
    return { stored: Number(data ?? 0) };
  } catch (e) {
    const message = e instanceof Error ? e.message : String(e);
    console.error(`item feature snapshots: ${message}`);
    return { stored: 0, error: message };
  }
}
