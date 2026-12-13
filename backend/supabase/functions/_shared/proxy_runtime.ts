// proxy_runtime.ts — wires the key proxies' real dependencies (Deno only; not imported by the unit tests).

import { CONFIG } from "./config.ts";
import { adminClient, callerUserId } from "./runtime.ts";
import type { ProxyDeps } from "./proxy.ts";
import { installReliabilitySink } from "./reliability_runtime.ts";

export function proxyDeps(): ProxyDeps {
  const db = adminClient();
  installReliabilitySink(db); // reliability layer: provider events and 401/402 alerts
  return {
    userId: (req) => callerUserId(req, db),
    async consume(userId, service, windowStartIso, windowSeconds, cap) {
      const { data, error } = await db.rpc("consume_proxy_allowance", {
        p_user_id: userId, p_service: service, p_window_start: windowStartIso, p_window_secs: windowSeconds, p_cap: cap,
      });
      if (error) throw new Error(error.message);
      return data === true;
    },
    secret: (name) => Deno.env.get(name),
    fetch: (input, init) => fetch(input, init),
    now: () => new Date(),
    // Daily budgets (security audit C1, M1, M2; migration 0020).
    async consumeAmount(kind, day, amount, cap) {
      const { data, error } = await db.rpc("consume_daily_amount", { p_kind: kind, p_day: day, p_amount: amount, p_cap: cap });
      if (error) throw new Error(error.message);
      return data === true;
    },
    async videoSeconds(videoId) {
      const { data, error } = await db.from("videos").select("duration_seconds").eq("id", videoId).eq("pool_status", "ready").maybeSingle();
      if (error) throw new Error(error.message);
      const secs = Number(data?.duration_seconds);
      return Number.isFinite(secs) && secs > 0 ? secs : null;
    },
    async reserveYouTube(day, units, kindCap, dayCeiling) {
      const { data, error } = await db.rpc("try_reserve_youtube_units", {
        p_day: day, p_kind: "proxy", p_units: units, p_kind_cap: kindCap, p_day_ceiling: dayCeiling,
      });
      if (error) throw new Error(error.message);
      return data === true;
    },
    async bookSupadata(day, credits) {
      const { error } = await db.rpc("record_quota_usage", { p_day: day, p_provider: "supadata", p_kind: "proxy", p_units: credits, p_calls: 1 });
      if (error) throw new Error(error.message);
    },
    async reserveLlm(day, microUsd, budget) {
      const { data, error } = await db.rpc("try_reserve_llm_spend", {
        p_day: day, p_task: CONFIG.security.llmBudget.proxyTask, p_micro_usd: microUsd, p_budget: budget,
      });
      if (error) throw new Error(error.message);
      return data === true;
    },
    async settleLlm(day, deltaMicroUsd, promptTokens, completionTokens) {
      const { error } = await db.rpc("settle_llm_spend", {
        p_day: day, p_task: CONFIG.security.llmBudget.proxyTask, p_delta_micro_usd: deltaMicroUsd,
        p_prompt_tokens: promptTokens, p_completion_tokens: completionTokens,
      });
      if (error) throw new Error(error.message);
    },
    async transcriptCacheGet(endpoint, videoId, lang) {
      const { data, error } = await db.from("transcript_cache").select("status, body, fetched_at")
        .eq("endpoint", endpoint).eq("video_id", videoId).eq("lang", lang).maybeSingle();
      if (error) throw new Error(error.message);
      return data ? { status: Number(data.status), body: String(data.body ?? ""), fetchedAt: String(data.fetched_at) } : null;
    },
    async transcriptCachePut(endpoint, videoId, lang, status, body) {
      const { error } = await db.from("transcript_cache").upsert({
        endpoint, video_id: videoId, lang, status, body, fetched_at: new Date().toISOString(),
      });
      if (error) throw new Error(error.message);
    },
    // Check current visibility and the player policy before reading even a warm cache.
    async allowsCaptions(videoId) {
      const { data, error } = await db.rpc("can_serve_video_transcript", { p_video_id: videoId });
      if (error) throw new Error("video eligibility unavailable");
      return data === true;
    },
  };
}
