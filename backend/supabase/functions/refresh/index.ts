// refresh — keep the pool inside YouTube's API terms (pg_cron, daily; see 0005).
//
// YouTube's Developer Policies let an API client store API data only if it is
// refreshed (or deleted) at least every 30 days. One run:
//   1. re-fetches videos whose metadata is older than metadataMaxAgeDays
//      (videos.list, 1 unit per 50, from the refresh reserve) and rewrites it;
//      a video no longer returned (deleted, private) or no longer allowed
//      (not embeddable, not public, age-restricted) is deleted;
//   2. deletes videos of channels the owner rejected;
//   3. deletes anything still older than metadataHardLimitDays (a refresh that
//      could not run — quota, outage — must not leave stale data stored);
//   4. refreshes channel statistics the same way; a pending channel YouTube no
//      longer returns is deleted, an approved one is marked rejected with a note;
//   5. drops rejected-id records and per-user search counters past retention.
//
// 0026 (docs/unavailable-videos.md): every re-fetch also stores
// `contentDetails.regionRestriction` (`region_allowed` / `region_blocked`), and a video
// YouTube now plays nowhere is deleted like any other no-longer-allowed one.
// One-off backfill: `?backfill=regions` (scheduler secret, like every run; add `&wait=1`
// to get the stats back) re-fetches EVERY pool video, stale or not, in batches of 50
// (1 unit each: ~14 units for ~700 videos) and skips steps 2–5.
//
// Secrets: YOUTUBE_API_KEY, CLIP_POOL_CRON_SECRET.

import { allowance, QuotaBudget, quotaDay } from "../_shared/quota.ts";
import { adminClient, config, deadline, finishRun, preflight, recordSpend, requireSecret, runScheduled, spentToday, startRun } from "../_shared/runtime.ts";
import { errorMessage } from "../_shared/run_log.ts";
import type { Db } from "../_shared/runtime.ts";
import { batches, channelRow, channelsByIds, refreshColumns, stillAllowed, videosByIds } from "../_shared/youtube.ts";
import type { YouTubeClient } from "../_shared/youtube.ts";
import type { YTVideoItem } from "../_shared/types.ts";
import { jobLanguageOrThrow } from "../_shared/languages.ts";
import type { LanguageConfig } from "../_shared/config.ts";
import { recordLikeRatios } from "../_shared/item_prior_store.ts";

// FE-21: `?language=<code>` picks the target language (pg_cron sends none: the default);
// an unconfigured language throws inside the job, which records the error and does nothing.
Deno.serve((req) =>
  preflight(req) ?? runScheduled(req, "refresh", () =>
    refresh(jobLanguageOrThrow(req.url, config()), { backfillRegions: new URL(req.url).searchParams.get("backfill") === "regions" }))
);

const DAY_MS = 86_400_000;

async function refresh(lang: LanguageConfig, opts: { backfillRegions: boolean } = { backfillRegions: false }): Promise<Record<string, unknown>> {
  const cfg = config();
  const db = adminClient();
  const yt: YouTubeClient = { key: requireSecret("YOUTUBE_API_KEY"), timeoutMs: cfg.youtube.requestTimeoutMs };
  const now = new Date();
  const nowIso = now.toISOString();
  const day = quotaDay(now, cfg.quota.resetTimeZone);
  const timeLeft = deadline(cfg.refresh.runTimeBudgetMs);
  const budget = new QuotaBudget(allowance("refresh", await spentToday(db, day, "youtube"), cfg.quota));
  // Opened after the ledger read, so a failing read never leaves a run row open (R3).
  const runId = await startRun(db, "refresh");
  const stats: Record<string, number | boolean> = {
    videosChecked: 0, videosRefreshed: 0, videosDeleted: 0, channelRejectedDeleted: 0, hardLimitDeleted: 0,
    channelsRefreshed: 0, channelsGone: 0, rejectedPurged: 0, searchUsagePurged: 0, stoppedByQuota: false,
    backfillRegions: opts.backfillRegions, regionRestricted: 0, incompleteStatus: 0,
  };
  let calls = 0;
  let stopped = false;
  let failed: string | null = null;

  try {
    // 1. Videos.
    const staleBefore = new Date(now.getTime() - cfg.refresh.metadataMaxAgeDays * DAY_MS).toISOString();
    // 0026 backfill: every video (oldest metadata first), not only the stale ones.
    const query = db.from("videos").select("id");
    const { data: stale, error } = await (opts.backfillRegions ? query : query.lt("metadata_refreshed_at", staleBefore))
      .order("metadata_refreshed_at", { ascending: true })
      .limit(opts.backfillRegions ? cfg.availability.backfillMaxVideos : cfg.refresh.maxVideosPerRun);
    if (error) throw new Error(`videos read failed: ${error.message}`);
    for (const batch of batches((stale ?? []).map((r) => r.id as string), cfg.quota.listBatchSize)) {
      if (timeLeft() <= 0 || !budget.trySpend("refresh", cfg.quota.listCost)) break;
      calls++;
      const r = await videosByIds(yt, batch);
      if (!r.ok) {
        if (r.quotaExceeded) { stopped = true; break; }
        console.error(`refresh details: ${r.reason}`);
        continue;
      }
      if (!Array.isArray(r.value.items)) {
        console.error("refresh details: invalid video list, skipping batch");
        continue;
      }
      const byId = new Map(r.value.items.map((i: YTVideoItem) => [i.id, i]));
      const keep = [];
      const retry: string[] = [];
      const drop: Array<{ id: string; reason: string }> = [];
      for (const id of batch) {
        const item = byId.get(id);
        const verdict = stillAllowed(item);
        if (verdict.ok) {
          const row = refreshColumns(item!, nowIso, cfg.ingest.descriptionMaxChars);
          if (row.region_allowed !== null || row.region_blocked !== null) stats.regionRestricted = Number(stats.regionRestricted) + 1;
          keep.push(row);
        } else if (verdict.reason === "incomplete_status") retry.push(id);
        else drop.push({ id, reason: verdict.reason });
      }
      if (retry.length) {
        // Hide uncertain rows without advancing the refresh clock or removing their derivatives.
        const { error } = await db.from("videos").update({ privacy_status: null }).in("id", retry);
        if (error) throw new Error(`quarantine incomplete video status failed: ${error.message}`);
        stats.incompleteStatus = Number(stats.incompleteStatus) + retry.length;
      }
      stats.videosChecked = Number(stats.videosChecked) + batch.length;
      if (keep.length) {
        const { data, error: upErr } = await db.rpc("apply_video_refresh", { p_rows: keep });
        if (upErr) console.error(`apply_video_refresh failed: ${upErr.message}`);
        else stats.videosRefreshed = Number(stats.videosRefreshed) + Number(data ?? 0);
        // Engine v3 item 2 (0072, owner decision D3): likes per view, refreshed on the same 30-day clock (best effort).
        const kept = new Set(keep.map((k) => k.id));
        await recordLikeRatios(db, (r.value.items ?? []).filter((i: YTVideoItem) => !!i.id && kept.has(i.id)));
      }
      stats.videosDeleted = Number(stats.videosDeleted) + await deleteVideos(db, drop, nowIso);
    }

    if (opts.backfillRegions) return stats;   // the one-off backfill touches videos only (finally still books the spend)

    // 2. Videos of rejected channels.
    const { data: rejectedChannels } = await db.from("channels").select("id").eq("status", "rejected");
    const rejectedIds = (rejectedChannels ?? []).map((c) => c.id as string);
    for (let i = 0; i < rejectedIds.length; i += 200) {
      const { count } = await db.from("videos").delete({ count: "exact" }).in("channel_id", rejectedIds.slice(i, i + 200));
      stats.channelRejectedDeleted = Number(stats.channelRejectedDeleted) + (count ?? 0);
    }

    // 3. The hard limit: nothing older than metadataHardLimitDays stays stored.
    const hardBefore = new Date(now.getTime() - cfg.refresh.metadataHardLimitDays * DAY_MS).toISOString();
    const { count: hard } = await db.from("videos").delete({ count: "exact" }).lt("metadata_refreshed_at", hardBefore);
    stats.hardLimitDeleted = hard ?? 0;

    // 4. Channels (pending and approved).
    if (!stopped && timeLeft() > 0) {
      const channelBefore = new Date(now.getTime() - cfg.refresh.channelMaxAgeDays * DAY_MS).toISOString();
      const { data: chans } = await db.from("channels").select("id, status")
        .in("status", ["pending", "approved"])
        .or(`metadata_refreshed_at.is.null,metadata_refreshed_at.lt."${channelBefore}"`)
        .limit(cfg.refresh.maxVideosPerRun);
      for (const batch of batches(chans ?? [], cfg.quota.listBatchSize)) {
        if (timeLeft() <= 0 || !budget.trySpend("refresh", cfg.quota.listCost)) break;
        calls++;
        const r = await channelsByIds(yt, batch.map((c) => c.id));
        if (!r.ok) {
          if (r.quotaExceeded) { stopped = true; break; }
          continue;
        }
        const returned = new Map((r.value.items ?? []).map((c) => [c.id, c]));
        for (const c of batch) {
          const item = returned.get(c.id);
          if (item) {
            const row = channelRow(item, lang.code, "owner", nowIso);
            // Only YouTube's own fields are rewritten; the owner's status, language and tags stay.
            const { language: _l, discovered_via: _d, id: _i, ...fields } = row;
            await db.from("channels").update(fields).eq("id", c.id);
            stats.channelsRefreshed = Number(stats.channelsRefreshed) + 1;
          } else if (c.status === "pending") {
            await db.from("channels").delete().eq("id", c.id);
            stats.channelsGone = Number(stats.channelsGone) + 1;
          } else {
            await db.from("channels").update({
              status: "rejected",
              review_note: `channel no longer returned by YouTube (${nowIso.slice(0, 10)})`,
              title: null, description: null, subscriber_count: null, video_count: null, view_count: null,
            }).eq("id", c.id);
            stats.channelsGone = Number(stats.channelsGone) + 1;
          }
        }
      }
    }

    // 5. Retention of ids and counters.
    const rejectedBefore = new Date(now.getTime() - cfg.refresh.rejectedRetentionDays * DAY_MS).toISOString();
    const { count: purged } = await db.from("rejected_videos").delete({ count: "exact" }).lt("rejected_at", rejectedBefore);
    stats.rejectedPurged = purged ?? 0;
    const usageBefore = new Date(now.getTime() - cfg.refresh.searchUsageRetentionDays * DAY_MS).toISOString().slice(0, 10);
    const { count: usage } = await db.from("search_usage").delete({ count: "exact" }).lt("day", usageBefore);
    stats.searchUsagePurged = usage ?? 0;
  } catch (e) {
    failed = errorMessage(e); // R3: a run that throws closes its row as 'error', the message in stats.
    throw e;
  } finally {
    stats.stoppedByQuota = stopped;
    await recordSpend(db, day, "youtube", budget.tally(), { refresh: calls });
    await finishRun(db, runId, failed !== null ? "error" : stopped ? "partial" : "ok", failed !== null ? { ...stats, error: failed } : stats);
  }
  return stats;
}

async function deleteVideos(db: Db, drop: Array<{ id: string; reason: string }>, nowIso: string): Promise<number> {
  if (drop.length === 0) return 0;
  await db.from("rejected_videos").upsert(
    drop.map((d) => ({ id: d.id, reason: d.reason, source: "refresh", rejected_at: nowIso })),
    { onConflict: "id" },
  );
  const { count, error } = await db.from("videos").delete({ count: "exact" }).in("id", drop.map((d) => d.id));
  if (error) console.error(`videos delete failed: ${error.message}`);
  return count ?? 0;
}
