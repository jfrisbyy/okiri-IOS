// first_open_mix.ts — the first sessions' source mix (wave 5, "First open: a full, live, easy
// feed", pass 3 notes 8 December 2026). Pure; `feed_v2_select.allocateQuotas` apportions the
// shares this returns. Kept apart from `first_open.ts` (which builds discover items and filters
// news) so `feed_v2_select.ts` can import it without an import cycle.
//
// Before any interest is known the feed must feel full from the first swipe: the curated A1/A2
// starter set, easy discover pieces, a little easy news, broad trending; the mix widens session
// by session (interest, adjacent, explore) as behaviour tells taste. No question is asked.
//
// Language-agnostic: nothing here names a language.

import { FIRST_OPEN_CONFIG } from "./config.ts";
import type { FeedV2Request } from "./feed_v2_contract.ts";

/** The configuration this file reads (tests pass variants of the same shape). */
export interface FirstOpenMixConfig {
  stageShares: readonly Readonly<Record<string, number>>[];
  followShare: number;
  discoverShare: number;
  maxStage: number;
}

const DEFAULT: FirstOpenMixConfig = FIRST_OPEN_CONFIG;

/** The request's first-open stage, clamped to the configured stages (absent = 0, the very first session). */
export function firstOpenStage(req: Pick<FeedV2Request, "starterStage">, cfg: FirstOpenMixConfig = DEFAULT): number {
  const raw = Number.isInteger(req.starterStage) ? (req.starterStage as number) : 0;
  const top = Math.max(0, Math.min(cfg.maxStage, cfg.stageShares.length - 1));
  return Math.max(0, Math.min(top, raw));
}

/**
 * The shares of a starter request's slots, by source (they need not sum to 1; the caller
 * apportions). `news` and `discover` only when news is asked for; video sources only when a video
 * kind is; `follows` only when the learner follows a channel or topic; `search` and `vocab` never
 * (the first sessions have neither). Unknown keys (a hook's `reverse`) pass through.
 */
export function firstOpenShares(
  req: Pick<FeedV2Request, "kinds" | "starterStage">,
  hasFollows: boolean,
  cfg: FirstOpenMixConfig = DEFAULT,
): Record<string, number> {
  const wantsNews = req.kinds.includes("news");
  const wantsVideo = req.kinds.some((k) => k !== "news");
  const stage = cfg.stageShares[firstOpenStage(req, cfg)] ?? {};
  const out: Record<string, number> = {};
  for (const [source, share] of Object.entries(stage)) {
    if (!(share > 0)) continue;
    const isArticle = source === "news" || source === "discover";
    if (isArticle ? !wantsNews : !wantsVideo) continue;
    out[source] = share;
  }
  if (hasFollows && wantsVideo && cfg.followShare > 0) out.follows = cfg.followShare;
  return out;
}
