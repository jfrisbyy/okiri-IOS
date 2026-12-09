// ingest — the scheduled pool builder (pg_cron, hourly; see migration 0005).
//
// One run, cheapest sources first, all inside the day's ingest allowance
// (quota.ts) and a wall-clock budget:
//   1. trending charts per category in FR (videos.list chart=mostPopular, 1 unit
//      per page; items arrive with full details);
//   2. approved channels' uploads, longest-unpolled first (playlistItems.list,
//      1 unit per 50 uploads), then channels learners follow outside the approved
//      pool (FE-22: their uploads are for their followers until approved);
//   3. due query-bank searches (search.list, 100 units, safeSearch strict,
//      relevanceLanguage fr, regionCode FR);
//   4. details for every new id (videos.list, 1 unit per 50) — ids the pool or
//      the rejected list already holds are never re-fetched;
//   5. admission rules (youtube.ts), upsert, rejected ids recorded;
//   6. discovery: channels of admitted videos that are not yet known are
//      fetched (channels.list, 1 unit per 50) and inserted as 'pending' for the
//      owner's review — never approved automatically;
//   7. the spend is booked in quota_ledger and the run in ingest_runs.
// A quotaExceeded answer from YouTube stops the run at once.
//
// Secrets: YOUTUBE_API_KEY, CLIP_POOL_CRON_SECRET (+ the platform's own).

import { allowance, hoursUntilReset, listCalls, pacedSearches, QuotaBudget, quotaDay, searchesThatFit } from "../_shared/quota.ts";
import { pickQueries } from "../_shared/query_rotation.ts";
import { sourcePageReserveLeft } from "../_shared/source_page.ts";
import type { QueryBankRow } from "../_shared/query_rotation.ts";
import {
  adminClient, config, deadline, finishRun, preflight, recordSpend, requireSecret, runScheduled, spentToday, startRun,
} from "../_shared/runtime.ts";
import { errorMessage } from "../_shared/run_log.ts";
import type { Db } from "../_shared/runtime.ts";
import { admitAndStore, knownVideoIds, loadChannelSets } from "../_shared/pool_store.ts";
import type { AdmitInput } from "../_shared/pool_store.ts";
import {
  batches, channelRow, channelsByIds, chartPage, isValidChannelId, playlistVideoIds, searchVideoIds, topicForCategory,
  uploadsPlaylistFor, videosByIds,
} from "../_shared/youtube.ts";
import type { AdmitContext, YouTubeClient } from "../_shared/youtube.ts";
import type { FeedTopic, VideoSource, YTVideoItem } from "../_shared/types.ts";
import { jobLanguageOrThrow } from "../_shared/languages.ts";
import type { LanguageConfig } from "../_shared/config.ts";

// FE-21: `?language=<code>` picks the target language (pg_cron sends none: the default);
// an unconfigured language throws inside the job, which records the error and does nothing.
Deno.serve((req) => preflight(req) ?? runScheduled(req, "ingest", () => ingest(jobLanguageOrThrow(req.url, config()))));

interface Pending {
  source: VideoSource;
  sourceRef: string | null;
  fallbackTopic: FeedTopic | null;
}

async function ingest(lang: LanguageConfig): Promise<Record<string, unknown>> {
  const cfg = config();
  const db = adminClient();
  const yt: YouTubeClient = { key: requireSecret("YOUTUBE_API_KEY"), timeoutMs: cfg.youtube.requestTimeoutMs };
  const now = new Date();
  const nowIso = now.toISOString();
  const day = quotaDay(now, cfg.quota.resetTimeZone);
  const timeLeft = deadline(cfg.ingest.runTimeBudgetMs);
  const stats: Record<string, number | string | boolean> = {
    charts: 0, chartItems: 0, channelsPolled: 0, searches: 0, newIds: 0, detailCalls: 0,
    admitted: 0, inserted: 0, rejected: 0, channelsDiscovered: 0, stoppedByQuota: false,
  };

  const spent = await spentToday(db, day, "youtube");
  // Wave 5 (source pages): the unspent part of the source pages' daily reserve is never ingest's.
  const budget = new QuotaBudget(allowance("ingest", spent, cfg.quota) - sourcePageReserveLeft(spent));
  stats.allowance = budget.limit;
  const calls: Record<string, number> = {};
  const spend = (kind: Parameters<QuotaBudget["trySpend"]>[0], units: number) => {
    const ok = budget.trySpend(kind, units);
    if (ok) calls[kind] = (calls[kind] ?? 0) + 1;
    return ok;
  };

  const channelSets = await loadChannelSets(db, lang.code);
  const baseCtx = (p: Pending): AdmitContext => ({
    language: lang.code,
    source: p.source,
    sourceRef: p.sourceRef,
    fallbackTopic: p.fallbackTopic,
    approvedTargetChannels: channelSets.approvedTarget,
    rejectedChannels: channelSets.rejected,
    now: nowIso,
    admitUncertainAudioClips: cfg.ingest.admitUncertainAudioClips,
    durations: cfg.durations,
    descriptionMaxChars: cfg.ingest.descriptionMaxChars,
  });

  const withDetails: AdmitInput[] = [];   // items that already carry details (charts)
  const pending = new Map<string, Pending>(); // ids still needing details
  let stopped = false;
  // Keep enough units for the details of what has been collected so far.
  const detailReserve = () => listCalls(pending.size + cfg.ingest.channelUploadsPageSize, cfg.quota.listBatchSize);

  // Opened after the reads above, so a failing read never leaves a run row open (R3).
  const runId = await startRun(db, "ingest");
  try {
    // 1. Charts.
    const { data: chartRows } = await db.from("chart_state").select("chart_key, last_run_at").eq("region_code", lang.regionCode);
    const lastChartRun = new Map((chartRows ?? []).map((r) => [r.chart_key as string, r.last_run_at as string | null]));
    for (const categoryId of lang.chartCategoryIds) {
      if (stopped || timeLeft() <= 0) break;
      const key = categoryId ?? "all";
      const last = lastChartRun.get(key);
      if (last && now.getTime() - Date.parse(last) < cfg.ingest.chartIntervalHours * 3_600_000) continue;
      let token: string | null = null;
      let count = 0;
      for (let page = 0; page < cfg.ingest.chartPagesPerRun; page++) {
        if (!spend("chart", cfg.quota.listCost)) break;
        const r = await chartPage(yt, categoryId, lang.regionCode, cfg.ingest.chartPageSize, token);
        if (!r.ok) {
          if (r.quotaExceeded) stopped = true;
          console.error(`chart ${key}: ${r.reason}`);
          break;
        }
        const items = r.value.items ?? [];
        count += items.length;
        const ctx = baseCtx({ source: "chart", sourceRef: `chart:${key}`, fallbackTopic: topicForCategory(categoryId) });
        for (const item of items) withDetails.push({ item, ctx });
        token = r.value.nextPageToken ?? null;
        if (!token) break;
      }
      stats.charts = Number(stats.charts) + 1;
      stats.chartItems = Number(stats.chartItems) + count;
      await db.from("chart_state").upsert({ chart_key: key, region_code: lang.regionCode, last_run_at: nowIso, last_count: count });
    }

    // 2. Approved channels' uploads.
    const pollBefore = new Date(now.getTime() - cfg.ingest.channelPollIntervalHours * 3_600_000).toISOString();
    const { data: channels, error: chErr } = await db
      .from("channels")
      .select("id, uploads_playlist_id, last_polled_at, newest_upload_at")
      .eq("status", "approved")
      .eq("language", lang.code)
      .or(`last_polled_at.is.null,last_polled_at.lt."${pollBefore}"`)
      .order("last_polled_at", { ascending: true, nullsFirst: true })
      .limit(cfg.ingest.maxChannelsPerRun);
    if (chErr) throw new Error(`channels read failed: ${chErr.message}`);
    // FE-22: channels learners follow outside the approved pool are polled the same way;
    // their uploads go through every admission rule and are served to their followers only
    // until the owner approves the channel (`videos.visibility`, migration 0018).
    const { data: followed, error: fErr } = await db
      .from("followed_channels")
      .select("id, uploads_playlist_id, last_polled_at, newest_upload_at")
      .eq("language", lang.code)
      .or(`last_polled_at.is.null,last_polled_at.lt."${pollBefore}"`)
      .order("last_polled_at", { ascending: true, nullsFirst: true })
      .limit(cfg.follows.maxFollowedChannelsPerRun);
    if (fErr) console.error(`followed channels read failed: ${fErr.message}`); // approved channels are still polled
    for (const ch of [...(channels ?? []), ...(fErr ? [] : followed ?? [])]) {
      if (stopped || timeLeft() <= 0) break;
      if (!budget.canSpend(cfg.quota.listCost + detailReserve())) break;
      const playlist = ch.uploads_playlist_id ?? uploadsPlaylistFor(ch.id);
      if (!playlist) continue;
      spend("channel_uploads", cfg.quota.listCost);
      const r = await playlistVideoIds(yt, playlist, cfg.ingest.channelUploadsPageSize);
      if (!r.ok) {
        if (r.quotaExceeded) { stopped = true; break; }
        console.error(`channel ${ch.id}: ${r.reason}`);
        // A missing playlist (channel gone) is still a poll: move on, refresh will catch it.
      } else {
        for (const id of r.value.ids) {
          if (!pending.has(id)) pending.set(id, { source: "channel", sourceRef: ch.id, fallbackTopic: null });
        }
      }
      stats.channelsPolled = Number(stats.channelsPolled) + 1;
      await db.from("channels").update({
        last_polled_at: nowIso,
        uploads_playlist_id: playlist,
        ...(r.ok && r.value.newest ? { newest_upload_at: r.value.newest } : {}),
      }).eq("id", ch.id);
    }

    // 3. Query-bank searches.
    if (!stopped && timeLeft() > 0) {
      const affordable = searchesThatFit(budget.remaining - detailReserve(), cfg.quota);
      const count = pacedSearches(affordable, hoursUntilReset(now, cfg.quota.resetTimeZone), cfg.ingest.maxSearchesPerRun);
      stats.searchesPlanned = count;
      if (count > 0) {
        const { data: bank, error: qbErr } = await db
          .from("query_bank")
          .select("id, query, topic, level, language, priority, last_run_at, refresh_days, status, video_duration, run_count")
          .eq("language", lang.code)
          .eq("status", "active")
          .order("last_run_at", { ascending: true, nullsFirst: true })
          .limit(5_000);
        if (qbErr) throw new Error(`query_bank read failed: ${qbErr.message}`);
        const picked = pickQueries((bank ?? []) as QueryBankRow[], now, count, lang.code, cfg.ingest.queryRefreshDays);
        for (const q of picked) {
          if (stopped || timeLeft() <= 0) break;
          if (!budget.canSpend(cfg.quota.searchCost + detailReserve())) break;
          spend("search_bank", cfg.quota.searchCost);
          const r = await searchVideoIds(yt, {
            q: q.query,
            regionCode: lang.regionCode,
            relevanceLanguage: lang.relevanceLanguage,
            safeSearch: cfg.ingest.safeSearch,
            maxResults: cfg.ingest.searchPageSize,
            videoDuration: q.video_duration ?? "any",
          });
          if (!r.ok) {
            if (r.quotaExceeded) { stopped = true; break; }
            console.error(`query ${q.id}: ${r.reason}`);
            continue;
          }
          for (const id of r.value) {
            if (!pending.has(id)) pending.set(id, { source: "search_bank", sourceRef: String(q.id), fallbackTopic: (q.topic as FeedTopic) ?? null });
          }
          stats.searches = Number(stats.searches) + 1;
          await db.from("query_bank").update({
            last_run_at: nowIso,
            last_result_count: r.value.length,
            last_admitted_count: 0, // raised below once the hits are admitted
            run_count: (q.run_count ?? 0) + 1,
          }).eq("id", q.id);
        }
      }
    }

    // 4. Details for ids not yet known.
    const chartIds = new Set(withDetails.map((w) => w.item.id).filter((x): x is string => !!x));
    const candidateIds = [...pending.keys()].filter((id) => !chartIds.has(id));
    const known = await knownVideoIds(db, candidateIds);
    const newIds = candidateIds.filter((id) => !known.has(id));
    stats.newIds = newIds.length;
    for (const batch of batches(newIds, cfg.quota.listBatchSize)) {
      if (stopped || timeLeft() <= 0) break;
      if (!spend("video_details", cfg.quota.listCost)) break;
      const r = await videosByIds(yt, batch);
      if (!r.ok) {
        if (r.quotaExceeded) { stopped = true; break; }
        console.error(`details: ${r.reason}`);
        continue;
      }
      stats.detailCalls = Number(stats.detailCalls) + 1;
      for (const item of (r.value.items ?? []) as YTVideoItem[]) {
        const p = item.id ? pending.get(item.id) : undefined;
        if (p) withDetails.push({ item, ctx: baseCtx(p) });
      }
    }

    // 5. Admit and store.
    const stored = await admitAndStore(db, withDetails);
    stats.admitted = stored.admitted.length;
    stats.inserted = stored.inserted;
    stats.rejected = stored.rejected.length;
    // How many of each searched query's hits the rules admitted (for pruning weak queries).
    const admittedByQuery = new Map<string, number>();
    for (const v of stored.admitted) {
      if (v.source === "search_bank" && v.source_ref) admittedByQuery.set(v.source_ref, (admittedByQuery.get(v.source_ref) ?? 0) + 1);
    }
    for (const [queryId, n] of admittedByQuery) {
      await db.from("query_bank").update({ last_admitted_count: n }).eq("id", Number(queryId));
    }

    // 6. Discovery: unknown channels of admitted videos, proposed for review.
    if (!stopped) {
      stats.channelsDiscovered = await discoverChannels(db, yt, stored.admitted, channelSets.known, cfg, lang.code, nowIso, spend, () => !stopped && timeLeft() > 0);
    }
  } catch (e) {
    stats.error = errorMessage(e); // R3: a run that throws closes its row as 'error', the message in stats.
    throw e;
  } finally {
    stats.stoppedByQuota = stopped;
    stats.unitsSpent = budget.spent;
    await recordSpend(db, day, "youtube", budget.tally(), calls);
    await finishRun(db, runId, stats.error !== undefined ? "error" : stopped ? "partial" : "ok", stats);
  }
  return stats;
}

async function discoverChannels(
  db: Db,
  yt: YouTubeClient,
  admitted: Array<{ channel_id: string | null; source: VideoSource }>,
  knownChannels: Set<string>,
  cfg: ReturnType<typeof config>,
  languageCode: string,
  nowIso: string,
  spend: (kind: "channel_details", units: number) => boolean,
  mayContinue: () => boolean,
): Promise<number> {
  const seen = new Map<string, { count: number; via: VideoSource }>();
  for (const v of admitted) {
    if (!v.channel_id || !isValidChannelId(v.channel_id) || knownChannels.has(v.channel_id)) continue;
    const s = seen.get(v.channel_id) ?? { count: 0, via: v.source };
    s.count++;
    seen.set(v.channel_id, s);
  }
  const ids = [...seen.entries()]
    .filter(([, s]) => s.count >= cfg.ingest.channelDiscoveryMinVideos)
    .sort((a, b) => b[1].count - a[1].count)
    .slice(0, cfg.ingest.maxChannelDiscoveriesPerRun)
    .map(([id]) => id);
  let inserted = 0;
  for (const batch of batches(ids, cfg.quota.listBatchSize)) {
    if (!mayContinue() || !spend("channel_details", cfg.quota.listCost)) break;
    const r = await channelsByIds(yt, batch);
    if (!r.ok) {
      console.error(`channel details: ${r.reason}`);
      break;
    }
    const rows = (r.value.items ?? [])
      .filter((c) => isValidChannelId(c.id))
      .map((c) => ({ ...channelRow(c, languageCode, seen.get(c.id!)!.via, nowIso), status: "pending" }));
    if (rows.length === 0) continue;
    // ignoreDuplicates: an existing row (any status) is never overwritten by discovery.
    const { error } = await db.from("channels").upsert(rows, { onConflict: "id", ignoreDuplicates: true });
    if (error) console.error(`channels insert failed: ${error.message}`);
    else inserted += rows.length;
  }
  return inserted;
}
