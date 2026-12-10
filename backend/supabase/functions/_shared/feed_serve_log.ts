// feed_serve_log.ts — what each v2 feed response contained (engine v3 item 1; design §6.3), the pure half.
//
// The `feed` function writes one `feed_serve_log` row (migration 0071) per response: the hints as sent
// (counts, and the topic nodes with their affinities), the slots planned and filled per source, the
// items in served order with source, score and propensity, and the versions in force. With the
// device's decision records this is the slate a later model, or an off-policy estimate, needs.
//
// What a row never holds: lemma ids, search text, followed channel or outlet ids, blocked creators,
// the exclude list, a country, an install id. `user_id` is set for a signed-in caller only, so the
// account's deletion removes the row; a guest's row has no identifier (its events carry the request id).
// Okiri Kids never calls `feed`, so it never has a row.

import { ENGINE_V3_CONFIG } from "./config.ts";
import type { FeedV2Request, FeedV2Response } from "./feed_v2_contract.ts";

type Logging = { serveLogEnabled: boolean; serveLogMaxItems: number; serveLogMaxTopics: number };

/** One `feed_serve_log` row (served_at is the database's clock). */
export interface ServeLogRow {
  request_id: string;
  user_id: string | null;
  language: string;
  level: string;
  first_open_stage: number | null;
  hints: Record<string, unknown>;
  source_counts: { planned: Record<string, number>; filled: Record<string, number> };
  items: Array<{ id: string; source: string; score: number; propensity: number }>;
  config_version: number;
  policy: Record<string, string | number | null>;
  arm: string | null;
}

const ARM_MAX = 200;

/** The request's experiment arms as one canonical string ("a=1;b=x"), or null without any. */
export function armLabel(arms: Readonly<Record<string, string | number | boolean>>): string | null {
  const keys = Object.keys(arms).sort();
  if (keys.length === 0) return null;
  return keys.map((k) => `${k}=${String(arms[k])}`).join(";").slice(0, ARM_MAX);
}

/** The hints as sent: counts everywhere, ids only for topic nodes. */
export function serveLogHints(req: FeedV2Request, cfg: Pick<Logging, "serveLogMaxTopics"> = ENGINE_V3_CONFIG.logging): Record<string, unknown> {
  const round = (x: number) => Math.round(x * 1000) / 1000;
  return {
    kinds: [...req.kinds],
    stretch: req.stretch,
    starter: req.starter,
    limit: req.limit,
    entitlement: req.entitlement ?? "guest",
    topics: req.topics.slice(0, cfg.serveLogMaxTopics).map((t) => ({ id: t.id, a: round(t.a) })),
    profileTopics: req.profileTopics.slice(0, cfg.serveLogMaxTopics).map((t) => ({ id: t.id, w: round(t.w) })),
    searchTopics: req.searchTopics.slice(0, cfg.serveLogMaxTopics),
    blockedTopics: req.blocked.topics.slice(0, cfg.serveLogMaxTopics),
    followTopics: req.follows.topics.slice(0, cfg.serveLogMaxTopics),
    counts: {
      topics: req.topics.length,
      profileTopics: req.profileTopics.length,
      domainSamples: Object.keys(req.domainSamples).length,
      blockedTopics: req.blocked.topics.length,
      blockedCreators: req.blocked.creators.length,
      followChannels: req.follows.channels.length,
      followOutlets: req.follows.outlets.length,
      followTopics: req.follows.topics.length,
      searchTopics: req.searchTopics.length,
      learningLemmas: req.learningLemmaIds.length,
      exclude: req.exclude.length,
      newsOutlets: req.news.outlets.length,
    },
    ...(req.reverseShare === undefined ? {} : { reverseShare: round(req.reverseShare) }),
  };
}

/**
 * The row for one response, or null when logging is off. `quotas` are the planned slots per source
 * (`planRequest`); `response` is the page as it was sent.
 */
export function serveLogRow(
  req: FeedV2Request,
  quotas: Readonly<Record<string, number | undefined>>,
  response: Pick<FeedV2Response, "items" | "countsBySource" | "rankerConfigVersion" | "lexiconVersion" | "v">,
  userId: string | null,
  versions: { priorVersion: number; priorN: number },
  cfg: Logging = ENGINE_V3_CONFIG.logging,
): ServeLogRow | null {
  if (!cfg.serveLogEnabled) return null;
  const planned: Record<string, number> = {};
  for (const [source, n] of Object.entries(quotas)) if (typeof n === "number" && n > 0) planned[source] = n;
  const filled: Record<string, number> = {};
  for (const [source, n] of Object.entries(response.countsBySource)) if (typeof n === "number" && n > 0) filled[source] = n;
  return {
    request_id: req.requestId,
    user_id: userId,
    language: req.language,
    level: req.level,
    first_open_stage: req.starter ? req.starterStage ?? 0 : null,
    hints: serveLogHints(req, cfg),
    source_counts: { planned, filled },
    items: response.items.slice(0, cfg.serveLogMaxItems).map((it) => ({
      id: it.id, source: it.origin.source, score: it.origin.score, propensity: it.origin.propensity,
    })),
    config_version: response.rankerConfigVersion,
    policy: { contract: response.v, priorVersion: versions.priorVersion, priorN: versions.priorN, lexiconVersion: response.lexiconVersion },
    arm: armLabel(req.arms),
  };
}
