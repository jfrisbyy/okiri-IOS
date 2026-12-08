// 0026 (docs/unavailable-videos.md): never serve a video the learner cannot play.
// The YouTube mapping of `contentDetails.regionRestriction`, the learner's country,
// the region rule and the report threshold (the TypeScript mirrors of the SQL that
// backend/tools/pg-check/availability_check.sql runs), and the v2 request's
// optional `country`. Synthetic ids only.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import {
  availabilityParams, countryCode, excludedByReports, headerCountry, learnerCountry, playableIn, unplayableReports,
} from "../_shared/availability.ts";
import type { StoredReport } from "../_shared/availability.ts";
import { admit, isBlockedEverywhere, refreshColumns, regionColumns, stillAllowed } from "../_shared/youtube.ts";
import type { AdmitContext } from "../_shared/youtube.ts";
import type { YTVideoItem } from "../_shared/types.ts";
import { parseFeedRequestV2 } from "../_shared/feed_v2_select.ts";
import { feedV2RequestProblems } from "../_shared/feed_v2_contract.ts";
import { validateBatch, eventsV2Options } from "../_shared/events_validation.ts";
import { EVENTS_V2 } from "../_shared/events_v2_catalog.ts";
import { fixtureJson } from "./support/fixtures.ts";

const VIDEO = "abcdefghijk";

function item(region?: { allowed?: string[]; blocked?: string[] }): YTVideoItem {
  return {
    id: VIDEO,
    snippet: { title: "t", channelId: "UC" + "a".repeat(22), channelTitle: "c", categoryId: "27", defaultAudioLanguage: "fr", liveBroadcastContent: "none" },
    contentDetails: { duration: "PT10M", contentRating: {}, ...(region ? { regionRestriction: region } : {}) },
    statistics: { viewCount: "10" },
    status: { embeddable: true, privacyStatus: "public" },
  };
}

function ctx(): AdmitContext {
  return {
    language: "fr", source: "chart", sourceRef: "chart:27", fallbackTopic: null,
    approvedTargetChannels: new Set(), rejectedChannels: new Set(), now: "2026-12-08T12:00:00Z",
    admitUncertainAudioClips: true, durations: CONFIG.durations, descriptionMaxChars: 5000,
  };
}

// MARK: - youtube.ts mapping

Deno.test("regionRestriction maps to region_allowed / region_blocked (null when unrestricted)", () => {
  assertEquals(regionColumns(item()), { region_allowed: null, region_blocked: null });
  assertEquals(regionColumns(item({ blocked: ["us", "CA", "US", "bad", "XYZ"] })), { region_allowed: null, region_blocked: ["CA", "US"] },
    "upper-cased, de-duplicated, sorted, malformed codes dropped");
  assertEquals(regionColumns(item({ allowed: ["FR", "BE"] })), { region_allowed: ["BE", "FR"], region_blocked: null });
  assertEquals(regionColumns(item({ blocked: [] })), { region_allowed: null, region_blocked: null }, "an empty block list blocks nothing");
  assertEquals(regionColumns(item({ allowed: [] })), { region_allowed: [], region_blocked: null }, "an empty allow-list stays empty: nowhere");
  assert(isBlockedEverywhere(item({ allowed: [] })));
  assert(!isBlockedEverywhere(item({ blocked: ["US"] })));
});

Deno.test("ingest stores the region lists; a video that plays nowhere is turned away", () => {
  const blocked = admit(item({ blocked: ["US"] }), ctx());
  assert(blocked.ok);
  if (blocked.ok) {
    assertEquals(blocked.row.region_blocked, ["US"]);
    assertEquals(blocked.row.region_allowed, null);
  }
  const open = admit(item(), ctx());
  assert(open.ok && open.row.region_allowed === null && open.row.region_blocked === null);
  assertEquals(admit(item({ allowed: [] }), ctx()), { ok: false, id: VIDEO, reason: "blocked_everywhere" });
});

Deno.test("refresh rewrites the region lists and deletes a video that now plays nowhere", () => {
  const cols = refreshColumns(item({ allowed: ["FR"] }), "2026-12-08T00:00:00Z", 10);
  assertEquals(cols.region_allowed, ["FR"]);
  assertEquals(cols.region_blocked, null);
  assertEquals(refreshColumns(item(), "2026-12-08T00:00:00Z", 10).region_allowed, null, "a lifted restriction clears the column");
  assertEquals(stillAllowed(item({ blocked: ["US"] })), { ok: true }, "a region block alone keeps it (served elsewhere)");
  assertEquals(stillAllowed(item({ allowed: [] })), { ok: false, reason: "blocked_everywhere" });
});

Deno.test("videos.list asks for the parts the rules read (contentDetails carries regionRestriction)", () => {
  const parts = CONFIG.youtube.videoParts.split(",");
  for (const p of ["snippet", "contentDetails", "status"]) assert(parts.includes(p), p);
});

// MARK: - The learner's country

Deno.test("country codes: ISO alpha-2 upper-cased; XX and T1 are unknown", () => {
  assertEquals(countryCode("us"), "US");
  assertEquals(countryCode(" fr "), "FR");
  assertEquals(countryCode("XX"), null);
  assertEquals(countryCode("T1"), null);
  assertEquals(countryCode("USA"), null);
  assertEquals(countryCode(42), null);
});

Deno.test("the learner's country: explicit field, then news.countryCode, then a header, else none", () => {
  const headers = new Headers({ "cf-ipcountry": "DE" });
  assertEquals(learnerCountry({ country: "US", news: { countryCode: "FR" } }, headers), "US");
  assertEquals(learnerCountry({ country: null, news: { countryCode: "fr" } }, headers), "FR");
  assertEquals(learnerCountry({ news: { countryCode: null } }, headers), "DE");
  assertEquals(learnerCountry({ news: { countryCode: null } }, new Headers({ "cf-ipcountry": "XX", "x-country": "ca" })), "CA",
    "an unknown first header falls through to the next");
  assertEquals(learnerCountry({ news: { countryCode: null } }, new Headers()), null, "none: no region filtering");
  assertEquals(learnerCountry({}, null), null);
  assertEquals(headerCountry(new Headers({ "x-vercel-ip-country": "JP" })), "JP");
});

Deno.test("the v2 request accepts an optional country (no version bump; malformed reads as absent)", () => {
  const base = fixtureJson("feed_v2_request.json");
  const languages = CONFIG.languages;
  const plain = parseFeedRequestV2(base, languages);
  assert(plain.ok);
  if (plain.ok) assertEquals(plain.value.country, null, "old apps send none");
  const withCountry = parseFeedRequestV2({ ...base, country: "us" }, languages);
  assert(withCountry.ok && withCountry.value.country === "US");
  const bad = parseFeedRequestV2({ ...base, country: "United States" }, languages);
  assert(bad.ok && bad.value.country === null);
  assertEquals(feedV2RequestProblems({ ...base, country: "US" }), []);
  assertEquals(feedV2RequestProblems({ ...base, country: null }), []);
  assert(feedV2RequestProblems({ ...base, country: "usa" }).length > 0);
});

// MARK: - The region rule (feed_v2_eligible)

Deno.test("region rule: blocked lists, allow-lists, unknown country, nowhere", () => {
  const open = { region_allowed: null, region_blocked: null };
  const blockedUs = { region_allowed: null, region_blocked: ["CA", "US"] };
  const franceOnly = { region_allowed: ["BE", "FR"], region_blocked: null };
  const nowhere = { region_allowed: [], region_blocked: null };
  assert(playableIn(open, "US") && playableIn(open, null));
  assert(!playableIn(blockedUs, "US"));
  assert(playableIn(blockedUs, "FR"));
  assert(playableIn(blockedUs, null), "no country: no region filtering");
  assert(!playableIn(franceOnly, "US"));
  assert(playableIn(franceOnly, "FR"));
  assert(playableIn(franceOnly, null));
  assert(!playableIn(nowhere, "FR") && !playableIn(nowhere, null), "an empty allow-list plays nowhere");
});

// MARK: - Reports and the threshold

const NOW = new Date("2026-12-08T12:00:00Z");
const day = (n: number) => new Date(NOW.getTime() - n * 86_400_000);
const install = (n: number) => `${n}1111111-1111-4111-8111-111111111111`;
const report = (n: number, country: string, code: number, lastDaysAgo = 1): StoredReport =>
  ({ video_id: VIDEO, install_id: install(n), country, code, last_at: day(lastDaysAgo) });

Deno.test("report threshold: N distinct installs (default 2)", () => {
  assertEquals(CONFIG.availability.reportMinInstalls, 2);
  assert(!excludedByReports([report(1, "US", 150)], "US", NOW), "one install is not enough");
  assert(!excludedByReports([report(1, "US", 150), report(1, "US", 150)], "US", NOW), "the same install twice is one");
  assert(excludedByReports([report(1, "US", 150), report(2, "US", 150)], "US", NOW));
  assert(excludedByReports([report(1, "US", 150)], "US", NOW, { ...CONFIG.availability, reportMinInstalls: 1 }));
});

Deno.test("code 100 excludes everywhere; 101/150 and other country codes only in that country", () => {
  const global = [report(1, "DE", 100), report(2, "JP", 100)];
  assert(excludedByReports(global, "FR", NOW), "100 from two countries: excluded in a third");
  assert(excludedByReports(global, null, NOW), "and without a country");
  const regionish = [report(1, "US", 150), report(2, "US", 101)];
  assert(excludedByReports(regionish, "US", NOW), "101/150 from two US installs: excluded in the US");
  assert(!excludedByReports(regionish, "FR", NOW), "but not in France, where it may play");
  const badId = [report(1, "FR", 2), report(2, "FR", 2)];
  assert(excludedByReports(badId, "FR", NOW), "code 2 from two French installs: excluded in France");
  assert(!excludedByReports(badId, "DE", NOW), "but not in Germany");
  assert(!excludedByReports(badId, null, NOW), "nor without a country");
  const device = [report(1, "US", 5), report(2, "US", 153), report(3, "US", 5)];
  assert(!excludedByReports(device, "US", NOW), "5 (HTML5) and 153 (player configuration) never exclude");
});

Deno.test("reports older than the window count for nothing", () => {
  const old = [report(1, "US", 100, 60), report(2, "US", 100, 60)];
  assert(!excludedByReports(old, "US", NOW));
  assert(excludedByReports([report(1, "US", 100, 60), report(2, "US", 100, 29), report(3, "US", 100, 1)], "US", NOW));
});

Deno.test("playback_unavailable events become report rows (known codes, valid ids, deduped, capped)", () => {
  const ev = (install_id: string, properties: Record<string, unknown>) => ({ event_name: "playback_unavailable", install_id, properties });
  const rows = [
    ev(install(1), { videoId: VIDEO, code: 150, country: "us" }),
    ev(install(1), { videoId: VIDEO, code: 150, country: "US" }),            // duplicate
    ev(install(2), { videoId: VIDEO, code: 100 }),                          // no country: the header's
    ev(install(3), { videoId: "bad", code: 100 }),                          // bad id
    ev(install(3), { videoId: VIDEO, code: 999 }),                          // unknown code
    { event_name: "feed_card_view", install_id: install(4), properties: { videoId: VIDEO, code: 100 } },
  ];
  assertEquals(unplayableReports(rows, "DE"), [
    { video_id: VIDEO, install_id: install(1), country: "US", code: 150 },
    { video_id: VIDEO, install_id: install(2), country: "DE", code: 100 },
  ]);
  assertEquals(unplayableReports([ev(install(2), { videoId: VIDEO, code: 153 })], null),
    [{ video_id: VIDEO, install_id: install(2), country: "", code: 153 }], "unknown country stored as ''");
  const many = Array.from({ length: 40 }, (_, i) => ev(install(1), { videoId: VIDEO, code: 150, country: i % 2 ? "US" : "FR" }))
    .concat(Array.from({ length: 40 }, (_, i) => ev(`${String(i).padStart(8, "0")}-1111-4111-8111-111111111111`, { videoId: VIDEO, code: 100 })));
  assertEquals(unplayableReports(many, null).length, CONFIG.availability.maxReportsPerBatch);
});

Deno.test("the feed's availability parameters match the SQL keys", () => {
  assertEquals(availabilityParams("US"), {
    country: "US", unplayableMinInstalls: 2, unplayableDays: 30, unplayableGlobalCodes: [100],
    unplayableCountryCodes: [2, 100, 101, 150],
  });
  assertEquals(availabilityParams(null).country, null);
});

// MARK: - The events contract

Deno.test("playback events are catalogued and validate as v2 events", () => {
  assert("playback_unavailable" in EVENTS_V2.catalog);
  assert("playback_first_frame" in EVENTS_V2.catalog);
  const contract = fixtureJson("events_v2.json");
  const events = contract.batch.events.filter((e: { name: string }) => e.name.startsWith("playback_"));
  assertEquals(events.length, 2);
  const r = validateBatch({ events }, new Date("2026-12-07T12:00:00Z"), CONFIG.events, eventsV2Options(CONFIG));
  assert(r.ok);
  if (r.ok) {
    assertEquals(r.rejected, []);
    assertEquals(unplayableReports(r.rows, null).map((x) => x.code), [150]);
  }
});
