// quota.ts — YouTube Data API quota budgeting (pure).
//
// The key has 10,000 units a day (CONFIG.quota.dailyUnits), reset at midnight
// Pacific time. Costs: search.list 100 units; videos.list, playlistItems.list
// and channels.list 1 unit per call of up to 50 items.
//
// The day is split so no consumer can starve another:
//   daily units
//   − safety margin            (never spent)
//   − user search reserve      (only the search function spends it)
//   − refresh reserve          (only the refresh function spends it)
//   = ingest allowance         (ingest spends it, hour by hour)
// Each consumer's allowance is computed against what the ledger says that
// consumer (and everyone) already spent today, so hourly runs share one budget.

import { CONFIG } from "./config.ts";

export type QuotaConfig = typeof CONFIG.quota;

/** Ledger kinds for YouTube spend (quota_ledger.kind where provider = 'youtube'). */
export type YouTubeSpendKind =
  | "chart"            // videos.list chart=mostPopular
  | "channel_uploads"  // playlistItems.list on an uploads playlist
  | "channel_details"  // channels.list
  | "search_bank"      // search.list for a query-bank query
  | "video_details"    // videos.list id=… for ingest
  | "user_search"      // search.list + videos.list for a learner's search
  | "refresh";         // videos.list / channels.list for the monthly refresh

export type Consumer = "ingest" | "user_search" | "refresh";

/** Units spent today, by ledger kind. */
export type SpendByKind = Partial<Record<YouTubeSpendKind, number>>;

const CONSUMER_KINDS: Record<Consumer, YouTubeSpendKind[]> = {
  ingest: ["chart", "channel_uploads", "channel_details", "search_bank", "video_details"],
  user_search: ["user_search"],
  refresh: ["refresh"],
};

/** The quota day ("YYYY-MM-DD") of an instant: the date in the reset time zone. */
export function quotaDay(now: Date, timeZone: string = CONFIG.quota.resetTimeZone): string {
  // en-CA formats dates as YYYY-MM-DD.
  return new Intl.DateTimeFormat("en-CA", { timeZone, year: "numeric", month: "2-digit", day: "2-digit" }).format(now);
}

/** The UTC day ("YYYY-MM-DD") of an instant (per-user search caps, Supadata caps). */
export function utcDay(now: Date): string {
  return now.toISOString().slice(0, 10);
}

function sum(spent: SpendByKind, kinds: YouTubeSpendKind[]): number {
  return kinds.reduce((a, k) => a + Math.max(0, spent[k] ?? 0), 0);
}

/** Units spent today across every kind. */
export function totalSpent(spent: SpendByKind): number {
  return sum(spent, Object.keys(spent) as YouTubeSpendKind[]);
}

/**
 * Units `consumer` may still spend today. A consumer may use its own share;
 * nobody may push the day's total past daily − margin, and ingest may never
 * eat into what is still unspent of the other two reserves.
 */
export function allowance(consumer: Consumer, spent: SpendByKind, cfg: QuotaConfig = CONFIG.quota): number {
  const ceiling = cfg.dailyUnits - cfg.safetyMarginUnits;
  const headroom = ceiling - totalSpent(spent);
  const own = sum(spent, CONSUMER_KINDS[consumer]);
  let share: number;
  switch (consumer) {
    case "user_search":
      share = cfg.userSearchReserveUnits - own;
      break;
    case "refresh":
      share = cfg.refreshReserveUnits - own;
      break;
    case "ingest": {
      const userLeft = Math.max(0, cfg.userSearchReserveUnits - sum(spent, CONSUMER_KINDS.user_search));
      const refreshLeft = Math.max(0, cfg.refreshReserveUnits - sum(spent, CONSUMER_KINDS.refresh));
      share = headroom - userLeft - refreshLeft;
      break;
    }
  }
  return Math.max(0, Math.min(share, headroom));
}

/** Calls of `batchSize` items needed for `items` ids. */
export function listCalls(items: number, batchSize: number = CONFIG.quota.listBatchSize): number {
  return items <= 0 ? 0 : Math.ceil(items / batchSize);
}

/**
 * An in-memory budget for one run: starts from the allowance, refuses any
 * spend that would exceed it, and tallies the spend by kind for the ledger.
 */
export class QuotaBudget {
  readonly limit: number;
  private used = 0;
  private byKind: SpendByKind = {};

  constructor(limit: number) {
    this.limit = Math.max(0, Math.floor(limit));
  }

  get remaining(): number {
    return this.limit - this.used;
  }

  get spent(): number {
    return this.used;
  }

  /** True when `units` more fit. */
  canSpend(units: number): boolean {
    return units >= 0 && this.used + units <= this.limit;
  }

  /** Books `units` under `kind` when they fit; false (and nothing booked) otherwise. */
  trySpend(kind: YouTubeSpendKind, units: number): boolean {
    if (!this.canSpend(units)) return false;
    this.used += units;
    this.byKind[kind] = (this.byKind[kind] ?? 0) + units;
    return true;
  }

  /** The spend by kind, for the ledger. */
  tally(): SpendByKind {
    return { ...this.byKind };
  }
}

/**
 * How many query-bank searches still fit, keeping one list call per search
 * for the hits' details (search 100 + details 1 per search).
 */
export function searchesThatFit(remaining: number, cfg: QuotaConfig = CONFIG.quota): number {
  const perSearch = cfg.searchCost + cfg.listCost;
  return Math.max(0, Math.floor(remaining / perSearch));
}

/** Hours left (0 < h ≤ 24) before the quota resets at midnight in `timeZone`. */
export function hoursUntilReset(now: Date, timeZone: string = CONFIG.quota.resetTimeZone): number {
  const parts = new Intl.DateTimeFormat("en-GB", { timeZone, hour: "2-digit", minute: "2-digit", hourCycle: "h23" })
    .formatToParts(now);
  const hour = Number(parts.find((p) => p.type === "hour")?.value ?? 0);
  const minute = Number(parts.find((p) => p.type === "minute")?.value ?? 0);
  return Math.max(1 / 60, 24 - (hour + minute / 60));
}

/**
 * Searches one hourly run may spend: the affordable searches spread evenly over
 * the hours left in the quota day (so the first runs of a day do not spend
 * what the later chart and channel runs need), at least one when one is
 * affordable, never more than the per-run cap.
 */
export function pacedSearches(affordable: number, hoursLeft: number, maxPerRun: number): number {
  if (affordable <= 0 || maxPerRun <= 0) return 0;
  const share = Math.ceil(affordable / Math.max(1, Math.ceil(hoursLeft)));
  return Math.min(maxPerRun, affordable, Math.max(1, share));
}

/**
 * The day's plan in numbers, for the docs and the ingest log: what the ingest
 * allowance buys if spent on channels first, then searches.
 */
export function describeDailyPlan(channels: number, cfg: QuotaConfig = CONFIG.quota, chartCalls = 0) {
  const ingest = allowance("ingest", {}, cfg);
  const channelUnits = Math.min(channels, ingest);
  // New uploads need details: at most one videos.list per channel poll's page of 50.
  const detailUnits = Math.min(channels, Math.max(0, ingest - channelUnits));
  const afterChannels = Math.max(0, ingest - channelUnits - detailUnits - chartCalls);
  return {
    ingestAllowance: ingest,
    channelPolls: channelUnits,
    detailCallsReserved: detailUnits,
    chartCalls,
    searches: searchesThatFit(afterChannels, cfg),
    userSearches: Math.floor(cfg.userSearchReserveUnits / (cfg.searchCost + cfg.listCost)),
  };
}
