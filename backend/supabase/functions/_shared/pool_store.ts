// pool_store.ts — reading and writing the pool for ingest and search
// (database glue; the rules themselves live in youtube.ts).

import type { Db } from "./runtime.ts";
import { admit } from "./youtube.ts";
import type { AdmitContext } from "./youtube.ts";
import type { RejectReason, VideoRow, VideoSource, YTVideoItem } from "./types.ts";
import { recordLikeRatios } from "./item_prior_store.ts";

const IN_CHUNK = 200;

/** Channel sets the admission rules need. */
export async function loadChannelSets(db: Db, language: string): Promise<{ approvedTarget: Set<string>; rejected: Set<string>; known: Set<string> }> {
  const approvedTarget = new Set<string>();
  const rejected = new Set<string>();
  const known = new Set<string>();
  const pageSize = 1000;
  for (let from = 0; ; from += pageSize) {
    const { data, error } = await db.from("channels").select("id, status, language").order("id").range(from, from + pageSize - 1);
    if (error) throw new Error(`channels read failed: ${error.message}`);
    for (const c of data ?? []) {
      known.add(c.id);
      if (c.status === "approved" && c.language === language) approvedTarget.add(c.id);
      if (c.status === "rejected") rejected.add(c.id);
    }
    if (!data || data.length < pageSize) break;
  }
  return { approvedTarget, rejected, known };
}

/** The same sets, restricted to a few channel ids (one search's results). */
export async function channelSetsFor(db: Db, ids: string[], language: string): Promise<{ approvedTarget: Set<string>; rejected: Set<string> }> {
  const approvedTarget = new Set<string>();
  const rejected = new Set<string>();
  if (ids.length === 0) return { approvedTarget, rejected };
  const { data, error } = await db.from("channels").select("id, status, language").in("id", [...new Set(ids)].slice(0, IN_CHUNK));
  if (error) throw new Error(`channels read failed: ${error.message}`);
  for (const c of data ?? []) {
    if (c.status === "approved" && c.language === language) approvedTarget.add(c.id);
    if (c.status === "rejected") rejected.add(c.id);
  }
  return { approvedTarget, rejected };
}

/** The ids among `ids` the database already holds (pool or rejected), so their details are not re-fetched. */
export async function knownVideoIds(db: Db, ids: string[]): Promise<Set<string>> {
  const known = new Set<string>();
  for (let i = 0; i < ids.length; i += IN_CHUNK) {
    const chunk = ids.slice(i, i + IN_CHUNK);
    const [pool, rejected] = await Promise.all([
      db.from("videos").select("id").in("id", chunk),
      db.from("rejected_videos").select("id").in("id", chunk),
    ]);
    if (pool.error) throw new Error(`videos read failed: ${pool.error.message}`);
    if (rejected.error) throw new Error(`rejected_videos read failed: ${rejected.error.message}`);
    for (const r of pool.data ?? []) known.add(r.id);
    for (const r of rejected.data ?? []) known.add(r.id);
  }
  return known;
}

export interface AdmitInput {
  item: YTVideoItem;
  ctx: AdmitContext;
}

export interface StoreResult {
  admitted: VideoRow[];
  inserted: number;
  rejected: Array<{ id: string; reason: RejectReason }>;
}

/** Applies the admission rules to fetched videos and stores the outcome. */
export async function admitAndStore(db: Db, inputs: AdmitInput[]): Promise<StoreResult> {
  const admitted = new Map<string, VideoRow & { requires_target_transcript: boolean }>();
  const rejected = new Map<string, { id: string; reason: RejectReason; source: VideoSource }>();
  for (const { item, ctx } of inputs) {
    const a = admit(item, ctx);
    if (a.ok) {
      if (!admitted.has(a.row.id)) admitted.set(a.row.id, { ...a.row, requires_target_transcript: a.requiresTargetTranscript });
    } else if (a.id) {
      rejected.set(a.id, { id: a.id, reason: a.reason, source: ctx.source });
    }
  }
  // A video admitted from one source wins over a rejection from another (e.g. channel rules).
  for (const id of admitted.keys()) rejected.delete(id);

  let inserted = 0;
  const rows = [...admitted.values()];
  for (let i = 0; i < rows.length; i += IN_CHUNK) {
    const { data, error } = await db.rpc("upsert_pool_videos", { p_rows: rows.slice(i, i + IN_CHUNK) });
    if (error) throw new Error(`upsert_pool_videos failed: ${error.message}`);
    inserted += Number(data ?? 0);
  }
  // Engine v3 item 2 (0072): likes per view for the admitted videos, while YouTube's answer is in hand (best effort).
  await recordLikeRatios(db, inputs.map((i) => i.item).filter((item) => !!item.id && admitted.has(item.id)));
  const rejectedRows = [...rejected.values()].map((r) => ({ ...r, rejected_at: new Date().toISOString() }));
  for (let i = 0; i < rejectedRows.length; i += IN_CHUNK) {
    const { error } = await db.from("rejected_videos").upsert(rejectedRows.slice(i, i + IN_CHUNK), { onConflict: "id" });
    if (error) console.error(`rejected_videos upsert failed: ${error.message}`);
  }
  return { admitted: rows, inserted, rejected: [...rejected.values()] };
}
