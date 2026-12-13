// entitlements.ts — who may get what (FE-7, owner decision 8 December 2026:
// "free means not committed yet"). Pure.
//
// Guests (no account) and free learners get the SHARED LEVEL VERSION of every
// article and story: one per original per (target language, level), shared by
// all. Per-learner rewrites are a paid feature. The tier a request claims
// (`entitlement` in the feed v2 contract and the rewrite request) is a hint for
// the app's own display only: the server reads the tier it can verify
// (`entitlement_tier`, migration 0014, written by the purchase flow) and never
// grants more than that.

import { CONFIG } from "./config.ts";
import type { EntitlementTier } from "./feed_v2_contract.ts";

/** Whether a verified tier gets per-learner rewrites. */
export function personalRewriteAllowed(verified: EntitlementTier, cfg: { personalRewriteTiers: readonly string[] } = CONFIG.entitlements): boolean {
  return cfg.personalRewriteTiers.includes(verified);
}

/**
 * The lessons and rewrite handlers share this ceiling. The free beta keeps both on shared content
 * even for legacy paid accounts. A purchase cannot authorize sending private words to generation.
 */
export function effectiveTier(claimed: EntitlementTier | null, verified: EntitlementTier): EntitlementTier {
  if (verified === "guest" || claimed === "guest") return "guest";
  return "free";
}
