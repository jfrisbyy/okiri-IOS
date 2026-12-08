// news_guard.ts — who may steer shared news (security audit H5, 8 December 2026). Pure.
//
// Feed v2 counts what news learners ask for (`news_demand`) and news_ingest searches the most
// requested outlets first, as domain filters; the stories it finds are shared with every learner.
// Before this guard, an anonymous loop of feed requests naming any domain put that site's stories
// and hot-linked images into everyone's news. Two rules close it:
//   1. demand is counted only for signed-in learners, at most CONFIG.security.newsDemandPerUserDaily
//      times per learner per UTC day (counter `news_demand:<user>`);
//   2. demand (requests or follows) never makes an outlet searchable on its own: an outlet desk
//      narrows to a domain only when the owner approved it (CONFIG.security.newsOutlets.allowedDomains
//      or `news_sources.approved`, migration 0020) or when Okiri's own unsteered searches
//      (international, country, topic) already cite it (`minOrganicStories`). Those stories are
//      already served to everyone, so narrowing to such an outlet widens nothing.

import { CONFIG } from "./config.ts";

/** What Okiri knows of an outlet domain (`news_sources`). */
export interface OutletStanding {
  id: string;
  /** Stories cited from it so far. */
  stories: number;
  /** The owner's approval. */
  approved: boolean;
}

/** The store side of rule 2 (SupabaseOriginals and MemoryOriginals implement it). */
export interface OutletStandingSource {
  outletStanding?(ids: string[]): Promise<OutletStanding[]>;
}

export type NewsOutletsConfig = { readonly allowedDomains: readonly string[]; readonly minOrganicStories: number };

/** Is `domain` the allowed domain or below it ("sport.example.com" under "example.com")? */
function underAny(domain: string, allowed: readonly string[]): boolean {
  return allowed.some((d) => domain === d || domain.endsWith(`.${d}`));
}

/** Rule 2 on known standings: the requested domains that may become a domain-filtered search, in request order. */
export function eligibleOutlets(requested: string[], standing: OutletStanding[], cfg: NewsOutletsConfig = CONFIG.security.newsOutlets): string[] {
  const known = new Map(standing.map((s) => [s.id, s]));
  return requested.filter((d) => {
    if (underAny(d, cfg.allowedDomains)) return true;
    const s = known.get(d);
    return s !== undefined && (s.approved || s.stories >= cfg.minOrganicStories);
  });
}

/** Rule 2 against the store. A store that cannot tell (no method, or a failed read) leaves only the owner's list. */
export async function filterOutletDemand(
  store: OutletStandingSource, requested: string[], cfg: NewsOutletsConfig = CONFIG.security.newsOutlets,
): Promise<string[]> {
  if (requested.length === 0) return [];
  let standing: OutletStanding[] = [];
  if (store.outletStanding) {
    try {
      standing = await store.outletStanding(requested);
    } catch (e) {
      console.error(`outlet standing read failed: ${e instanceof Error ? e.message : String(e)}`);
    }
  }
  return eligibleOutlets(requested, standing, cfg);
}

/**
 * Rule 1: whether this feed request's news demand is counted. Guests never; a signed-in learner up to the daily
 * allowance (`consume` is the global daily counter). A failing counter counts nothing (demand is a hint, never a gate).
 */
export async function mayRecordNewsDemand(
  userId: string | null, day: string, consume: (kind: string, day: string, cap: number) => Promise<boolean>,
  perUserDaily: number = CONFIG.security.newsDemandPerUserDaily,
): Promise<boolean> {
  if (!userId || perUserDaily <= 0) return false;
  try {
    return await consume(`news_demand:${userId}`, day, perUserDaily);
  } catch (e) {
    console.error(`news demand counter failed: ${e instanceof Error ? e.message : String(e)}`);
    return false;
  }
}
