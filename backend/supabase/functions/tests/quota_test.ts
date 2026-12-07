// YouTube quota budgeting: the Pacific quota day, each consumer's allowance,
// the in-run budget and the configuration overrides.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG, loadConfig } from "../_shared/config.ts";
import {
  allowance, describeDailyPlan, hoursUntilReset, listCalls, pacedSearches, QuotaBudget, quotaDay, searchesThatFit, totalSpent, utcDay,
} from "../_shared/quota.ts";

const Q = CONFIG.quota;

Deno.test("the quota day is the Pacific date", () => {
  // 7 December 2026 is in PST (UTC−8): midnight Pacific is 08:00 UTC.
  assertEquals(quotaDay(new Date("2026-12-07T07:59:59Z")), "2026-12-06");
  assertEquals(quotaDay(new Date("2026-12-07T08:00:00Z")), "2026-12-07");
  // July is PDT (UTC−7).
  assertEquals(quotaDay(new Date("2026-07-01T06:59:00Z")), "2026-06-30");
  assertEquals(quotaDay(new Date("2026-07-01T07:00:00Z")), "2026-07-01");
  assertEquals(utcDay(new Date("2026-12-07T07:59:59Z")), "2026-12-07");
});

Deno.test("a fresh day splits into margin, reserves and the ingest allowance", () => {
  assertEquals(allowance("ingest", {}), Q.dailyUnits - Q.safetyMarginUnits - Q.userSearchReserveUnits - Q.refreshReserveUnits);
  assertEquals(allowance("ingest", {}), 6_700);
  assertEquals(allowance("user_search", {}), 2_500);
  assertEquals(allowance("refresh", {}), 300);
});

Deno.test("hourly ingest runs share one daily allowance", () => {
  assertEquals(allowance("ingest", { chart: 18, channel_uploads: 1_000, video_details: 300 }), 6_700 - 1_318);
  assertEquals(allowance("ingest", { search_bank: 6_700 }), 0);
});

Deno.test("ingest never eats the unspent reserves, but may use what they no longer need", () => {
  // Learners already used 1,000 of their 2,500: ingest's share is unchanged.
  assertEquals(allowance("ingest", { user_search: 1_000 }), 6_700);
  // Learners used all of theirs: still unchanged (their spend came out of their reserve).
  assertEquals(allowance("ingest", { user_search: 2_500 }), 6_700);
  assertEquals(allowance("user_search", { user_search: 2_500 }), 0);
});

Deno.test("nobody passes the day's ceiling", () => {
  // Spend recorded before a config change (e.g. a lower daily quota) is still respected.
  assertEquals(allowance("user_search", { chart: 9_400 }), 100);
  assertEquals(allowance("refresh", { chart: 9_500 }), 0);
  assertEquals(totalSpent({ chart: 1, refresh: 2 }), 3);
});

Deno.test("the in-run budget refuses an overspend and tallies by kind", () => {
  const b = new QuotaBudget(205);
  assert(b.trySpend("search_bank", 100));
  assert(b.trySpend("search_bank", 100));
  assert(!b.trySpend("search_bank", 100), "a third search does not fit");
  assert(b.trySpend("video_details", 1));
  assertEquals(b.remaining, 4);
  assertEquals(b.tally(), { search_bank: 200, video_details: 1 });
  assert(!new QuotaBudget(-5).canSpend(1));
});

Deno.test("search and list arithmetic", () => {
  assertEquals(searchesThatFit(1_000), 9, "101 units each: the search and its details call");
  assertEquals(searchesThatFit(100), 0);
  assertEquals(listCalls(0), 0);
  assertEquals(listCalls(50), 1);
  assertEquals(listCalls(51), 2);
});

Deno.test("the documented daily plan: 1,000 channels and the searches left", () => {
  const plan = describeDailyPlan(1_000, Q, 18);
  assertEquals(plan.ingestAllowance, 6_700);
  assertEquals(plan.channelPolls, 1_000);
  assertEquals(plan.detailCallsReserved, 1_000);
  assertEquals(plan.searches, 46);       // (6,700 − 1,000 − 1,000 − 18) / 101
  assertEquals(plan.userSearches, 24);   // 2,500 / 101
});

Deno.test("numeric overrides from secrets", () => {
  const env: Record<string, string> = { YOUTUBE_DAILY_QUOTA: "1000000", USER_SEARCH_DAILY_CAP: "abc", SUPADATA_DAILY_CAP: "-3" };
  const cfg = loadConfig((name) => env[name]);
  assertEquals(cfg.quota.dailyUnits, 1_000_000);
  assertEquals(cfg.search.perUserDailyCap, CONFIG.search.perUserDailyCap, "not a number: ignored");
  assertEquals(cfg.enrich.dailyTranscriptCap, CONFIG.enrich.dailyTranscriptCap, "negative: ignored");
  assertEquals(CONFIG.quota.dailyUnits, 10_000, "the defaults are not mutated");
  assertEquals(allowance("ingest", {}, cfg.quota), 1_000_000 - 500 - 2_500 - 300);
});

Deno.test("hours until the Pacific reset", () => {
  assertEquals(hoursUntilReset(new Date("2026-12-07T08:00:00Z")), 24, "just after midnight PST");
  assertEquals(hoursUntilReset(new Date("2026-12-07T20:00:00Z")), 12, "noon PST");
  assertEquals(hoursUntilReset(new Date("2026-12-08T07:30:00Z")), 0.5);
});

Deno.test("searches are paced over the rest of the quota day", () => {
  assertEquals(pacedSearches(46, 24, 8), 2, "early in the day: an even share");
  assertEquals(pacedSearches(46, 3, 8), 8, "late in the day: spend what is left, up to the cap");
  assertEquals(pacedSearches(1, 24, 8), 1, "at least one when one is affordable");
  assertEquals(pacedSearches(0, 5, 8), 0);
  assertEquals(pacedSearches(5, 0.5, 8), 5);
});
