// Task #35: the official Okiri accounts in the feed, the pure half (official_accounts.ts):
// accounts and follow refs, the share cap (larger when followed), the SQL plan, the wire
// item (labelled as Okiri's own, a valid v2 item), the followed-first round-robin order,
// and the merge into a v2 response (dedupe, room, propensities summing to 1). Also the
// retired news-proxy (410). Every per-language test runs for French and "xx" (FE-21).

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { NEWS_PROXY_RETIRED, OFFICIAL_CONFIG } from "../_shared/config.ts";
import { feedV2ItemProblems, feedV2ResponseProblems } from "../_shared/feed_v2_contract.ts";
import type { FeedV2Request, FeedV2Response } from "../_shared/feed_v2_contract.ts";
import { parseFeedRequestV2 } from "../_shared/feed_v2_select.ts";
import {
  accountForType, followedAccounts, isOfficialFollowRef, officialAccount, officialItemV2, officialLevels, officialParams,
  officialRowBlocked, officialSlots, orderOfficialRows, withOfficialItems,
} from "../_shared/official_accounts.ts";
import type { OfficialCandidateRow } from "../_shared/official_accounts.ts";
import { retiredResponse } from "../_shared/retired_function.ts";
import { childrenOf, isTasteNode, TOPIC_TREE } from "../_shared/topics.ts";
import { fixtureJson } from "./support/fixtures.ts";
import { configWithXx } from "./support/synthetic_language.ts";

const LANGUAGES = configWithXx().languages;
const CODES = ["fr", "xx"];
const NODE = [...TOPIC_TREE.nodes.keys()].find((id) => isTasteNode(TOPIC_TREE, id))!;

function request(code: string, over: Record<string, unknown> = {}): FeedV2Request {
  const name = code === "fr" ? "feed_v2_request.json" : "feed_v2_request_xx.json";
  const parsed = parseFeedRequestV2({ ...fixtureJson(name), ...over }, LANGUAGES);
  if (!parsed.ok) throw new Error(parsed.error);
  return parsed.value;
}

function response(code: string): FeedV2Response {
  return structuredClone(fixtureJson(code === "fr" ? "feed_v2_response.json" : "feed_v2_response_xx.json"));
}

function row(over: Partial<OfficialCandidateRow> = {}): OfficialCandidateRow {
  return {
    account: "okiri", video_id: "offVideo001", channel_id: "UCofficial000000000000aa", duration_seconds: 30, is_short: true,
    title: "Title", thumbnail_url: null, level: "A2", topics: [{ id: NODE, w: 1 }], target_language_audio: true,
    published_at: "2026-12-08T10:00:00Z", source_score: 20430.4, ...over,
  };
}

Deno.test("accounts: four official accounts, each followed by a reserved okiri.app outlet ref", () => {
  assertEquals(Object.keys(OFFICIAL_CONFIG.accounts).sort(), ["news", "okiri", "sports", "stories"]);
  for (const key of Object.keys(OFFICIAL_CONFIG.accounts)) {
    const a = officialAccount(key)!;
    assert(a.name.startsWith("Okiri"), "every account is labelled as Okiri's own");
    assert(isOfficialFollowRef(a.followRef), a.followRef);
    // A valid FE-22 outlet ref (domain-shaped), so follows, sync and the SQL constraint take it unchanged.
    assert(/^[a-z0-9][a-z0-9.-]{0,98}[a-z0-9]$/.test(a.followRef) && a.followRef.includes("."));
  }
  assertEquals(officialAccount("someone"), null);
  assert(!isOfficialFollowRef("cnn.com"));
  assert(!isOfficialFollowRef("notokiri.app"));
  assertEquals(accountForType("news"), "news");
  assertEquals(accountForType("story"), "stories");
  assertEquals(accountForType("viral"), "okiri");
});

Deno.test("slots: a small share, larger when an account is followed, none without video kinds", () => {
  for (const code of CODES) {
    const base = request(code, { limit: 150, follows: { channels: [], outlets: [], topics: [] } });
    assertEquals(officialSlots(base), Math.floor(150 * OFFICIAL_CONFIG.shareMax));
    const followed = request(code, { limit: 150, follows: { channels: [], outlets: ["sports.okiri.app"], topics: [] } });
    assertEquals(followedAccounts(followed), ["sports"]);
    assertEquals(officialSlots(followed), Math.min(OFFICIAL_CONFIG.maxPerResponse, Math.floor(150 * OFFICIAL_CONFIG.followedShareMax)));
    assertEquals(officialSlots(request(code, { kinds: ["news"] })), 0);
    assertEquals(officialParams(request(code, { kinds: ["news"] }), null), null);
    assert(officialSlots(base) <= OFFICIAL_CONFIG.maxPerResponse);
  }
});

Deno.test("params: language, level window, kinds, rights, exclusions and the seen window", () => {
  for (const code of CODES) {
    const req = request(code, { level: "A2", stretch: false, kinds: ["short"], exclude: ["yt:abcdefghijk", "news:s1:fr:A2"] });
    const p = officialParams(req, "11111111-1111-4111-8111-111111111111")!;
    assertEquals(p.language, code);
    assertEquals(p.levels, ["A1", "A2", "B1"]);
    assertEquals(p.kinds, ["short"]);
    assertEquals(p.exclude, ["yt:abcdefghijk"]);
    assertEquals(p.rights, [...OFFICIAL_CONFIG.inAppRightsTiers]);
    assert(!p.rights.includes("copyrighted_music"));
    assertEquals(p.limit, officialSlots(req) * OFFICIAL_CONFIG.overFetchFactor);
  }
  assertEquals(officialLevels("C2", true), ["B2", "C1", "C2"]);
  assertEquals(officialLevels("A1", true), ["A1", "A2", "B1"]);
});

Deno.test("wire item: a valid v2 video credited to the account, never a person, with the official tag", () => {
  for (const code of CODES) {
    const item = officialItemV2(TOPIC_TREE, row({ account: "sports" }), 0.04, code)!;
    assertEquals(feedV2ItemProblems(item, "item"), []);
    assertEquals(item.id, "yt:offVideo001");
    assertEquals(item.kind, "short");
    assertEquals(item.language, code);
    assertEquals(item.source.creator, "Okiri Sports");
    assertEquals(item.official, { account: "sports", name: "Okiri Sports", followRef: "sports.okiri.app" });
    assertEquals(item.origin.source, "official");
    assertEquals(item.levelIsEstimate, true);
    const clip = officialItemV2(TOPIC_TREE, row({ is_short: false, duration_seconds: 420, level: null }), 0.04, code)!;
    assertEquals(feedV2ItemProblems(clip, "item"), []);
    assertEquals(clip.kind, "clip");
    assertEquals(clip.level, null);
    assertEquals(clip.levelIsEstimate, false);
  }
  assertEquals(officialItemV2(TOPIC_TREE, row({ account: "unknown" }), 0, "fr"), null);
  assertEquals(officialItemV2(TOPIC_TREE, row({ video_id: "bad" }), 0, "fr"), null);
  assertEquals(officialItemV2(TOPIC_TREE, row({ title: "  " }), 0, "fr"), null);
  assertEquals(officialItemV2(TOPIC_TREE, row({ channel_id: "nope" }), 0, "fr")!.channelId, null);
});

Deno.test("order: followed accounts first, then round-robin across accounts, newest first", () => {
  const rows = [
    row({ account: "okiri", video_id: "okiri000001", published_at: "2026-12-08T10:00:00Z" }),
    row({ account: "okiri", video_id: "okiri000002", published_at: "2026-12-08T11:00:00Z" }),
    row({ account: "okiri", video_id: "okiri000003", published_at: "2026-12-08T12:00:00Z" }),
    row({ account: "news", video_id: "news0000001", published_at: "2026-12-08T09:00:00Z" }),
    row({ account: "sports", video_id: "sport000001", published_at: "2026-12-07T09:00:00Z" }),
  ];
  assertEquals(orderOfficialRows(rows, []).map((r) => r.video_id),
    ["news0000001", "okiri000003", "sport000001", "okiri000002", "okiri000001"]);
  assertEquals(orderOfficialRows(rows, ["sports"]).map((r) => r.video_id)[0], "sport000001");
});

Deno.test("merge: within the cap, deduped, the page kept at its limit, propensities sum to 1", () => {
  for (const code of CODES) {
    const res = response(code);
    const req = request(code, { limit: 100, follows: { channels: [], outlets: ["okiri.app"], topics: [] } });
    const slots = officialSlots(req);
    const rows = Array.from({ length: 12 }, (_, i) => row({ video_id: `offVideo${String(i).padStart(3, "0")}` }));
    // One row is a video the page already carries: it is skipped, never doubled.
    const dupe = res.items.find((i) => i.kind !== "news");
    if (dupe) rows.unshift(row({ video_id: dupe.id.slice(3) }));
    const merged = withOfficialItems(TOPIC_TREE, res, rows, req);
    const official = merged.items.filter((i) => i.origin.source === "official");
    assertEquals(official.length, Math.min(slots, 12));
    assert(merged.items.length <= req.limit);
    assertEquals(new Set(merged.items.map((i) => i.id)).size, merged.items.length);
    const props = new Map(merged.items.map((i) => [i.origin.source, i.origin.propensity]));
    const total = [...props.values()].reduce((s, p) => s + p, 0);
    assert(Math.abs(total - 1) < 0.011, `propensities sum to ${total}`);
    assertEquals(merged.countsBySource.official, official.length);
    assertEquals(feedV2ResponseProblems(merged), []);
    // No rows, or a news-only request: the page is unchanged.
    assertEquals(withOfficialItems(TOPIC_TREE, res, [], req), res);
    const newsOnly = request(code, { kinds: ["news"] });
    assertEquals(withOfficialItems(TOPIC_TREE, res, rows, newsOnly), res);
  }
});

Deno.test("merge: a full page makes room from its slack (interest first, never the news) and stays at its limit", () => {
  for (const code of CODES) {
    const res = response(code);
    const cfg = { ...OFFICIAL_CONFIG, shareMax: 0.5, followedShareMax: 0.5 };
    const req = request(code, { limit: res.items.length });
    const rows = Array.from({ length: 5 }, (_, i) => row({ video_id: `offVideo${String(i).padStart(3, "0")}` }));
    const merged = withOfficialItems(TOPIC_TREE, res, rows, req, cfg);
    assertEquals(merged.items.length, res.items.length);
    assertEquals(merged.items.filter((i) => i.origin.source === "official").length, Math.floor(res.items.length * 0.5));
    // The head of the page is kept in order, and the page's news item is never what makes room (D1).
    assertEquals(merged.items[0].id, res.items[0].id);
    for (const it of res.items.filter((i) => i.kind === "news")) assert(merged.items.some((i) => i.id === it.id), `${it.id} kept`);
  }
});

Deno.test("D7: official items honour blocked topics (and the nodes below them), blocked channels and blocked accounts", () => {
  const parent = 1201;
  const child = childrenOf(TOPIC_TREE, parent)[0];
  const free = NODE === parent || NODE === child ? 2001 : NODE;
  for (const code of CODES) {
    const req = request(code, { limit: 100, blocked: { topics: [parent], creators: ["UCblockedChannel00000000", "sports.okiri.app"] } });
    // The SQL arguments carry both lists (topics expanded to every node below a blocked one) and leave the blocked account out.
    const p = officialParams(req, null)!;
    assert(p.blockedTopics.includes(parent) && p.blockedTopics.includes(child));
    assertEquals(p.blockedCreators, ["UCblockedChannel00000000", "sports.okiri.app"]);
    assert(!p.accounts.includes("sports") && p.accounts.includes("okiri"));
    const rows = [
      row({ video_id: "blkTopic001", topics: [{ id: child, w: 1 }] }),
      row({ video_id: "blkChan0001", channel_id: "UCblockedChannel00000000" }),
      row({ video_id: "blkAcct0001", account: "sports" }),
      row({ video_id: "okVideo0001", topics: [{ id: free, w: 1 }] }),
    ];
    assertEquals(rows.map((r) => officialRowBlocked(TOPIC_TREE, r, req)), [true, true, true, false]);
    const merged = withOfficialItems(TOPIC_TREE, response(code), rows, req);
    assertEquals(merged.items.filter((i) => i.origin.source === "official").map((i) => i.id), ["yt:okVideo0001"]);
    // Nothing blocked: every row may be served.
    const open = request(code, { blocked: { topics: [], creators: [] } });
    assert(!rows.some((r) => officialRowBlocked(TOPIC_TREE, r, open)));
  }
  // Every account blocked: no call at all.
  const all = Object.values(OFFICIAL_CONFIG.accounts).map((a) => a.followRef);
  assertEquals(officialParams(request("fr", { blocked: { topics: [], creators: all } }), null), null);
  // The SQL (migration 0069) filters the same two lists.
  const sql = Deno.readTextFileSync(new URL("../../../migrations/0069_official_blocks.sql", import.meta.url));
  assert(sql.includes("create or replace function public.official_candidates(p jsonb)"));
  assert(sql.includes("o.channel_id = any (prm.blocked_creators)"));
  assert(sql.includes("(t ->> 'id') = any (prm.blocked_topics)"));
});

Deno.test("merge: a shorts-only request never gets an official clip", () => {
  const res = response("fr");
  const req = request("fr", { kinds: ["short"] });
  const merged = withOfficialItems(TOPIC_TREE, res, [row({ is_short: false, duration_seconds: 400, video_id: "longVideo01" })], req);
  assertEquals(merged.items.filter((i) => i.origin.source === "official").length, 0);
});

Deno.test("news-proxy is retired: 410 Gone naming the feed, preflight still answers", async () => {
  const gone = retiredResponse(new Request("https://x.test/functions/v1/news-proxy?q=a&language=fr"));
  assertEquals(gone.status, 410);
  assertEquals(NEWS_PROXY_RETIRED.status, 410);
  const body = await gone.json();
  assertEquals(body.replacement, "feed");
  assertEquals(gone.headers.get("cache-control"), "no-store");
  const pre = retiredResponse(new Request("https://x.test/functions/v1/news-proxy", { method: "OPTIONS" }));
  assertEquals(pre.status, 204);
});
