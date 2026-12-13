// reverse_store.ts — wave 5, reverse videos: the `reverse` job's real ports (Deno only; not imported by
// the unit tests). YouTube through youtube.ts, Supadata through supadata.ts inside the shared Supadata
// day, the LLM through the metered client (originals_runtime.ts: the day's budget and ledger), and the
// tables of migrations 0002 (videos, chart_state), 0025 (video_captions) and 0030 (pool_role,
// video_ai_subtitles, reverse_subtitle_work).

import { rowFor } from "./captions.ts";
import { CONFIG, REVERSE_CONFIG } from "./config.ts";
import type { ReverseNativeConfig } from "./config.ts";
import { meteredLlm } from "./originals_runtime.ts";
import { capFrom } from "./proxy.ts";
import { allowance, quotaDay } from "./quota.ts";
import { storeModeOn } from "./remote_config.ts";
import type { ReverseJobPorts, WorkRow } from "./reverse_job.ts";
import { adminClient, config, deadline, recordSpend, requireSecret, spentToday } from "./runtime.ts";
import type { Db } from "./runtime.ts";
import { fetchNativeTranscript } from "./supadata.ts";
import type { StoredSegment } from "./captions.ts";
import type { VideoRow } from "./types.ts";
import { chartPage, searchVideoIds, videosByIds } from "./youtube.ts";
import type { YouTubeClient } from "./youtube.ts";

const IN_CHUNK = 200;

/** The natives a run covers: `?native=<code>` narrows to one; an unknown code covers none. */
export function nativesFor(url: string): ReverseNativeConfig[] {
  const only = new URL(url).searchParams.get("native");
  const all = Object.values(REVERSE_CONFIG.natives) as ReverseNativeConfig[];
  return only === null ? all : all.filter((n) => n.code === only);
}

export function reversePorts(db: Db = adminClient()): ReverseJobPorts {
  const cfg = config();
  const yt: YouTubeClient = { key: requireSecret("YOUTUBE_API_KEY"), timeoutMs: cfg.youtube.requestTimeoutMs };
  const supadataKey = Deno.env.get("SUPADATA_API_KEY")?.trim();
  const hasLlm = !!Deno.env.get("OPENROUTER_API_KEY")?.trim();
  const now = () => new Date();
  const timeLeft = deadline(REVERSE_CONFIG.runTimeBudgetMs);
  return {
    now,
    timeLeft,
    async storeMode() {
      const { data, error } = await db.rpc("remote_config_snapshot");
      if (error) throw new Error(`remote_config_snapshot failed: ${error.message}`);
      const raw = (data ?? {}) as { version?: unknown; values?: unknown };
      const values = raw.values && typeof raw.values === "object" && !Array.isArray(raw.values) ? raw.values as Record<string, unknown> : {};
      return storeModeOn({ version: Number(raw.version) || 0, values });
    },
    async youtubeAllowance() {
      const spent = await spentToday(db, quotaDay(now(), cfg.quota.resetTimeZone), "youtube");
      const own = Number((spent as Record<string, number>).reverse ?? 0);
      return Math.min(REVERSE_CONFIG.dailyYouTubeUnits - own, allowance("ingest", spent, cfg.quota));
    },
    chartPage: (category, region, size) => chartPage(yt, category, region, size),
    searchIds: (spec) => searchVideoIds(yt, spec),
    videosByIds: (ids) => videosByIds(yt, ids),
    recordYouTube: (units, calls) => recordSpend(db, quotaDay(now(), cfg.quota.resetTimeZone), "youtube", { reverse: units }, { reverse: calls }),
    async lastRun(key, region) {
      const { data } = await db.from("chart_state").select("last_run_at").eq("chart_key", key).eq("region_code", region).maybeSingle();
      return (data?.last_run_at as string | null | undefined) ?? null;
    },
    async markRun(key, region, count) {
      const { error } = await db.from("chart_state").upsert({ chart_key: key, region_code: region, last_run_at: now().toISOString(), last_count: count });
      if (error) console.error(`chart_state upsert ${key}/${region} failed: ${error.message}`);
    },
    async knownIds(ids) {
      const known = new Set<string>();
      for (let i = 0; i < ids.length; i += IN_CHUNK) {
        const { data, error } = await db.from("videos").select("id").in("id", ids.slice(i, i + IN_CHUNK));
        if (error) throw new Error(`videos read failed: ${error.message}`);
        for (const r of data ?? []) known.add(r.id as string);
      }
      return known;
    },
    async rejectedChannels() {
      const { data, error } = await db.from("channels").select("id").eq("status", "rejected");
      if (error) throw new Error(`channels read failed: ${error.message}`);
      return new Set((data ?? []).map((r) => r.id as string));
    },
    async admittedToday(native) {
      const start = `${now().toISOString().slice(0, 10)}T00:00:00Z`;
      const { count, error } = await db.from("videos").select("id", { count: "exact", head: true })
        .eq("pool_role", "reverse").eq("language", native).gte("fetched_at", start);
      if (error) throw new Error(`videos count failed: ${error.message}`);
      return count ?? 0;
    },
    async storeReverse(rows: VideoRow[]) {
      let stored = 0;
      for (let i = 0; i < rows.length; i += IN_CHUNK) {
        const chunk = rows.slice(i, i + IN_CHUNK);
        const { data, error } = await db.rpc("upsert_pool_videos", { p_rows: chunk.map((r) => ({ ...r, requires_target_transcript: false })) });
        if (error) throw new Error(`upsert_pool_videos failed: ${error.message}`);
        stored += Number(data ?? 0);
        // Marked reverse and out of enrich's queue (enrich only reads 'candidate' rows).
        const { error: upErr } = await db.from("videos").update({ pool_role: "reverse", pool_status: "ready" })
          .in("id", chunk.map((r) => r.id)).eq("language", chunk[0].language);
        if (upErr) throw new Error(`videos reverse mark failed: ${upErr.message}`);
      }
      return stored;
    },
    async work(p) {
      const { data, error } = await db.rpc("reverse_subtitle_work", { p });
      if (error) throw new Error(`reverse_subtitle_work failed: ${error.message}`);
      return (data ?? []) as WorkRow[];
    },
    async nativeCaptions(videoId, native) {
      const at = now();
      const { data, error } = await db.from("video_captions").select("segments, source")
        .eq("video_id", videoId).eq("lang", native)
        .gt("fetched_at", new Date(at.getTime() - cfg.refresh.metadataHardLimitDays * 86_400_000).toISOString())
        .lte("fetched_at", at.toISOString()).maybeSingle();
      if (error) throw new Error(`video_captions read failed: ${error.message}`);
      return data?.source === "native" && Array.isArray(data.segments) && data.segments.length > 0 ? data.segments as StoredSegment[] : null;
    },
    fetchTranscript: supadataKey
      ? (videoId, language) => fetchNativeTranscript({ key: supadataKey, timeoutMs: cfg.enrich.requestTimeoutMs }, videoId, language)
      : null,
    async consume(kind, day, cap) {
      const { data, error } = await db.rpc("consume_daily_counter", { p_kind: kind, p_day: day, p_cap: cap });
      if (error) throw new Error(`consume_daily_counter failed: ${error.message}`);
      return data === true;
    },
    supadataDailyCredits: capFrom({ secret: (name) => Deno.env.get(name) }, cfg.security.proxyCapSecrets.supadataCredits,
      cfg.proxy.transcript.globalDailyCredits),
    recordSupadata: (credits, calls) => recordSpend(db, now().toISOString().slice(0, 10), "supadata", { reverse: credits }, { reverse: calls }),
    async saveTranscript(videoId, native, outcome) {
      const row = rowFor(videoId, native, outcome, now(), cfg);
      if (row) {
        const { error } = await db.from("video_captions").upsert(row, { onConflict: "video_id,lang" });
        if (error) console.error(`video_captions upsert ${videoId}/${native} failed: ${error.message}`);
      }
      const status = outcome.kind === "segments" ? "native" : outcome.kind === "none" ? "none"
        : outcome.kind === "gone" || outcome.kind === "restricted" ? "failed" : "retry";
      const { error } = await db.from("videos").update({
        transcript_status: status,
        transcript_lang: outcome.kind === "segments" ? outcome.lang : null,
        transcript_checked_at: now().toISOString(),
        transcript_error: "reason" in outcome ? outcome.reason : null,
      }).eq("id", videoId);
      if (error) console.error(`videos transcript update ${videoId} failed: ${error.message}`);
    },
    async saveSubtitles(row) {
      const { error } = await db.from("video_ai_subtitles").upsert(row, { onConflict: "video_id,lang,variant" });
      if (error) throw new Error(`video_ai_subtitles upsert ${row.video_id}/${row.lang}/${row.variant} failed: ${error.message}`);
    },
    llm: hasLlm ? meteredLlm(db, now).llm : null,
  };
}

/** Quota costs and the safe-search level the job reads from CONFIG. */
export function jobCosts() {
  return { listCost: CONFIG.quota.listCost, searchCost: CONFIG.quota.searchCost, safeSearch: CONFIG.ingest.safeSearch };
}
