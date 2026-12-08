// FE-22: follows, the pure half (follows.ts): parsing, the newest-wins merge with
// tombstones, the cap, the feed request merge, the round-robin order and the channel
// check. Every per-language test runs for French and the synthetic "xx" (FE-21).

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import {
  activeFollows, capIncoming, channelCheck, cleanLabel, fromDbRows, mergeFollows, orderFollowRows, parseFollowsRequest,
  refProblem, toDbRows, wins, withStoredFollows,
} from "../_shared/follows.ts";
import type { FollowEntry, FollowsSyncRequest } from "../_shared/follows.ts";
import { parseFeedRequestV2 } from "../_shared/feed_v2_select.ts";
import type { FeedV2Request } from "../_shared/feed_v2_contract.ts";
import { TOPIC_TREE } from "../_shared/topics.ts";
import { fixtureBytes, fixtureJson, FIXTURES_DIR, IOS_FIXTURES_DIR } from "./support/fixtures.ts";
import { configWithXx, languageRuns } from "./support/synthetic_language.ts";

const LANGUAGES = configWithXx().languages;
const NOW = new Date("2026-12-08T12:00:00.000Z");
const CH_A = "UCabcdefghijklmnopqrstuv";
const CH_B = "UCzyxwvutsrqponmlkjihgfe";

function entry(over: Partial<FollowEntry> = {}): FollowEntry {
  return {
    kind: "channel", ref: CH_A, label: "Channel A", createdAt: "2026-12-08T10:00:00.000Z",
    updatedAt: "2026-12-08T10:00:00.000Z", removed: false, ...over,
  };
}

function sync(code: string, entries: unknown[]): FollowsSyncRequest {
  const parsed = parseFollowsRequest({ v: 1, language: code, action: "sync", entries }, LANGUAGES, TOPIC_TREE, NOW);
  if (!parsed.ok) throw new Error(parsed.error);
  assert(parsed.value.action === "sync");
  return parsed.value as FollowsSyncRequest;
}

function feedRequest(code: string): FeedV2Request {
  const name = code === "fr" ? "feed_v2_request.json" : "feed_v2_request_xx.json";
  const parsed = parseFeedRequestV2(fixtureJson(name), LANGUAGES);
  if (!parsed.ok) throw new Error(parsed.error);
  return parsed.value;
}

// ---------------------------------------------------------------------------
// The shared wire fixture

Deno.test("fixture: the follows wire is byte-identical on device and server", () => {
  const name = "follows/sync_v1.json";
  assertEquals(fixtureBytes(name, IOS_FIXTURES_DIR), fixtureBytes(name, FIXTURES_DIR));
});

Deno.test("fixture: every request in the shared fixture parses (fr and xx)", () => {
  const doc = fixtureJson("follows/sync_v1.json");
  for (const r of doc.requests) {
    const parsed = parseFollowsRequest(r, LANGUAGES, TOPIC_TREE, NOW);
    assert(parsed.ok, JSON.stringify(r));
    if (parsed.value.action === "sync") assertEquals(parsed.value.entries.length, r.entries.length);
  }
  // The fixture's response entries round-trip through the database shape.
  const entries = doc.responses[0].entries as FollowEntry[];
  assertEquals(fromDbRows(toDbRows(entries).map((row) => ({ ...row, label: row.label as string })) as never), entries);
});

// ---------------------------------------------------------------------------
// Parsing

Deno.test("parse: refuses unknown fields, versions, languages and actions", () => {
  const base = { v: 1, language: "fr", action: "sync", entries: [] };
  assert(!parseFollowsRequest({ ...base, extra: 1 }, LANGUAGES, TOPIC_TREE, NOW).ok);
  assert(!parseFollowsRequest({ ...base, v: 2 }, LANGUAGES, TOPIC_TREE, NOW).ok);
  assert(!parseFollowsRequest({ ...base, language: "zz" }, LANGUAGES, TOPIC_TREE, NOW).ok);
  assert(!parseFollowsRequest({ ...base, action: "drop" }, LANGUAGES, TOPIC_TREE, NOW).ok);
  assert(!parseFollowsRequest({ ...base, entries: {} }, LANGUAGES, TOPIC_TREE, NOW).ok);
  assert(!parseFollowsRequest([], LANGUAGES, TOPIC_TREE, NOW).ok);
  const tooMany = Array.from({ length: CONFIG.follows.maxEntriesPerSync + 1 }, () => entry());
  assert(!parseFollowsRequest({ ...base, entries: tooMany }, LANGUAGES, TOPIC_TREE, NOW).ok);
  assert(!parseFollowsRequest({ v: 1, language: "fr", action: "check", channelId: "UCshort" }, LANGUAGES, TOPIC_TREE, NOW).ok);
});

Deno.test("parse: a malformed entry is dropped on its own and reported", () => {
  for (const { code } of languageRuns()) {
    const r = sync(code, [
      entry(),
      entry({ kind: "outlet", ref: "no-dot" }),
      entry({ kind: "topic", ref: "0" }),
      entry({ kind: "topic", ref: "999999" }),
      { ...entry(), extra: true },
      entry({ updatedAt: "yesterday" }),
      { kind: "playlist", ref: "x" },
    ]);
    assertEquals(r.entries.length, 1, code);
    assertEquals(r.dropped.map((d) => d.reason), ["malformed", "malformed", "unknown_topic", "malformed", "malformed", "malformed"], code);
  }
});

Deno.test("parse: clamps future changes, orders created ≤ updated, cleans labels, keeps the newest duplicate", () => {
  const r = sync("fr", [
    entry({ updatedAt: "2027-01-01T00:00:00.000Z", createdAt: "2027-02-01T00:00:00.000Z" }),
    entry({ kind: "outlet", ref: "news.example", label: "  Out\u0000let \n B  " }),
    entry({ kind: "topic", ref: "1203", updatedAt: "2026-12-08T09:00:00.000Z" }),
    entry({ kind: "topic", ref: "1203", updatedAt: "2026-12-08T11:00:00.000Z", removed: true }),
  ]);
  const ch = r.entries.find((e) => e.kind === "channel")!;
  assertEquals(ch.updatedAt, NOW.toISOString());
  assertEquals(ch.createdAt, NOW.toISOString());
  assertEquals(r.entries.find((e) => e.kind === "outlet")!.label, "Out let B");
  const topic = r.entries.filter((e) => e.kind === "topic");
  assertEquals(topic.length, 1);
  assert(topic[0].removed);
  assertEquals(cleanLabel("x".repeat(200), CONFIG.follows.maxLabelChars).length, CONFIG.follows.maxLabelChars);
});

Deno.test("refs: channel ids, outlet domains and taste nodes", () => {
  assertEquals(refProblem("channel", CH_A, TOPIC_TREE), null);
  assertEquals(refProblem("channel", "UC123", TOPIC_TREE), "malformed");
  assertEquals(refProblem("outlet", "cnn.com", TOPIC_TREE), null);
  assertEquals(refProblem("outlet", "CNN.com", TOPIC_TREE), "malformed");
  assertEquals(refProblem("outlet", "localhost", TOPIC_TREE), "malformed");
  assertEquals(refProblem("topic", "1203", TOPIC_TREE), null);
  assertEquals(refProblem("topic", "01203", TOPIC_TREE), "malformed");
});

// ---------------------------------------------------------------------------
// Merge, tombstones and the cap

Deno.test("merge: the newest change wins, an unfollow wins a tie, labels and first follow time are kept", () => {
  const followed = entry();
  const older = entry({ updatedAt: "2026-12-08T09:00:00.000Z", removed: true });
  const tie = entry({ removed: true, label: "" });
  const newer = entry({ updatedAt: "2026-12-08T11:00:00.000Z", createdAt: "2026-12-08T11:00:00.000Z" });
  assert(wins(tie, followed));
  assert(!wins(followed, tie));
  assertEquals(mergeFollows([followed], [older])[0].removed, false);
  const tomb = mergeFollows([followed], [tie])[0];
  assert(tomb.removed);
  assertEquals(tomb.label, "Channel A");
  const back = mergeFollows([tomb], [newer])[0];
  assertEquals(back.removed, false);
  assertEquals(back.createdAt, followed.createdAt);
  // Order-independent: either side first gives the same result.
  assertEquals(mergeFollows([newer], [tie]), mergeFollows([tie], [newer]));
});

Deno.test("cap: a follow past the per-language limit is refused, unfollows always pass", () => {
  const max = 3;
  const stored = [0, 1, 2].map((i) => entry({ kind: "topic", ref: String([12, 1203, 20][i]), createdAt: `2026-12-0${i + 1}T00:00:00.000Z`, updatedAt: `2026-12-0${i + 1}T00:00:00.000Z` }));
  const add = entry({ updatedAt: "2026-12-08T11:00:00.000Z" });
  const capped = capIncoming(stored, [add], max);
  assertEquals(capped.accepted, []);
  assertEquals(capped.rejected, [{ kind: "channel", ref: CH_A, reason: "limit" }]);
  // Unfollowing one first makes room in the same sync.
  const drop = { ...stored[0], updatedAt: "2026-12-08T11:00:00.000Z", removed: true };
  const room = capIncoming(stored, [drop, add], max);
  assertEquals(room.accepted.length, 2);
  assertEquals(room.rejected, []);
  // The server's own limit matches the device's.
  assertEquals(CONFIG.follows.maxPerLanguage, 200);
});

Deno.test("rows: database rows and wire entries round-trip, unknown kinds are skipped", () => {
  const e = [entry(), entry({ kind: "outlet", ref: "news.example", removed: true, updatedAt: "2026-12-08T11:00:00.000Z" })];
  const rows = toDbRows(e);
  assertEquals(rows[1].removed_at, "2026-12-08T11:00:00.000Z");
  assertEquals(rows[0].removed_at, null);
  // deno-lint-ignore no-explicit-any
  const back = fromDbRows([...rows as any[], { kind: "playlist", ref: "x", label: null, created_at: "2026-12-08T10:00:00Z", updated_at: "2026-12-08T10:00:00Z", removed_at: null }]);
  assertEquals(back, e);
});

// ---------------------------------------------------------------------------
// The feed

Deno.test("feed: stored follows join the request's, blocked ones stay out, caps hold (fr and xx)", () => {
  for (const { code } of languageRuns()) {
    const req = feedRequest(code);
    const stored = [
      entry({ ref: CH_B }),
      entry({ kind: "outlet", ref: "news.example" }),
      entry({ kind: "topic", ref: "1203" }),
      entry({ kind: "topic", ref: "20", removed: true }),
    ];
    const merged = withStoredFollows({ ...req, blocked: { ...req.blocked, creators: [...req.blocked.creators, "news.example"] } }, stored);
    for (const c of req.follows.channels) assert(merged.follows.channels.includes(c), code);
    assert(merged.follows.channels.includes(CH_B), code);
    assert(!merged.follows.outlets.includes("news.example"), `${code}: a blocked outlet stays out`);
    assert(merged.follows.topics.includes(1203), code);
    assert(!merged.follows.topics.includes(20), `${code}: an unfollowed topic is not followed`);
    assertEquals(new Set(merged.follows.channels).size, merged.follows.channels.length, code);
    const many = Array.from({ length: 300 }, (_, i) => entry({ ref: `UC${String(i).padStart(22, "0")}` }));
    assertEquals(withStoredFollows(req, many).follows.channels.length, CONFIG.feedV2.maxFollowChannels, code);
  }
});

Deno.test("feed: active follows are listed oldest first, by kind", () => {
  const a = activeFollows([
    entry({ ref: CH_B, createdAt: "2026-12-08T11:00:00.000Z" }),
    entry({ createdAt: "2026-12-08T09:00:00.000Z" }),
    entry({ kind: "topic", ref: "1203" }),
  ]);
  assertEquals(a, { channels: [CH_A, CH_B], outlets: [], topics: [1203] });
});

Deno.test("feed: the follows source keeps its round-robin order, other sources are untouched", () => {
  const rows = [
    { source: "interest", source_score: 0.9, id: "i1" },
    { source: "follows", source_score: 0.5011, id: "b2" },
    { source: "interest", source_score: 0.1, id: "i2" },
    { source: "follows", source_score: 1.0002, id: "a1" },
    { source: "follows", source_score: 1.0009, id: "b1" },
  ];
  const ordered = orderFollowRows(rows);
  assertEquals(ordered.filter((r) => r.source === "follows").map((r) => r.id), ["b1", "a1", "b2"]);
  assertEquals(ordered.filter((r) => r.source === "interest").map((r) => r.id), ["i1", "i2"]);
});

// ---------------------------------------------------------------------------
// The follow sheet's channel check

Deno.test("check: target, other-language, unavailable and unknown channels (fr and xx)", () => {
  for (const { code } of languageRuns()) {
    const other = code === "fr" ? "xx" : "fr";
    const link = { linked_channel_id: CH_B, linked_title: "Linked" };
    assertEquals(channelCheck(CH_A, code, { language: code, status: "approved", topic_ids: [1203] }, link, TOPIC_TREE).status, "target");
    assertEquals(channelCheck(CH_A, code, { language: code, status: "approved", topic_ids: [] }, link, TOPIC_TREE).linked, null);
    const o = channelCheck(CH_A, code, { language: other, status: "approved", topic_ids: [1203, 999999, 12, 20, 21] }, link, TOPIC_TREE);
    assertEquals(o.status, "other_language");
    assertEquals(o.channelLanguage, other);
    assertEquals(o.linked, { channelId: CH_B, title: "Linked" });
    assertEquals(o.topics, [1203, 12, 20].slice(0, CONFIG.follows.maxSuggestedTopics));
    assertEquals(channelCheck(CH_A, code, { language: code, status: "rejected", topic_ids: [] }, null, TOPIC_TREE).status, "unavailable");
    const unknown = channelCheck(CH_A, code, null, null, TOPIC_TREE);
    assertEquals(unknown, { channelId: CH_A, status: "unknown", channelLanguage: null, linked: null, topics: [] });
  }
});

Deno.test("check: the shared fixture's answer is what channelCheck builds", () => {
  const doc = fixtureJson("follows/sync_v1.json");
  const want = doc.responses[1].check;
  const got = channelCheck(want.channelId, "xx", { language: "fr", status: "pending", topic_ids: [1203] },
    { linked_channel_id: want.linked.channelId, linked_title: want.linked.title }, TOPIC_TREE);
  assertEquals(got, want);
});

// ---------------------------------------------------------------------------
// Device and server agree

Deno.test("constants: the device's follow limits and share match the server's", () => {
  const tuning = Deno.readTextFileSync(new URL("../../../../ios/Okiri/Services/Tuning.swift", import.meta.url));
  const num = (name: string) => {
    const m = new RegExp(`static let ${name}(?::\\s*[A-Za-z]+)?\\s*=\\s*([0-9_.]+)`).exec(tuning);
    assert(m, `${name} not found`);
    return Number(m[1].replaceAll("_", ""));
  };
  assertEquals(num("followMaxPerLanguage"), CONFIG.follows.maxPerLanguage);
  assertEquals(num("followTombstoneDays"), CONFIG.follows.tombstoneDays);
  assertEquals(num("followSyncWireVersion"), CONFIG.follows.wireVersion);
  assertEquals(num("feedFollowShare"), CONFIG.feedV2.followShare);
});
