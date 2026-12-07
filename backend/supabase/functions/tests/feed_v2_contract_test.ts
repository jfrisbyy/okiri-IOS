// FE-0: the v2 feed contract. Both lanes test against the same bytes: the
// fixtures here and their copies in the iOS test target must be identical and
// match MANIFEST.json, and every fixture must satisfy the structural checkers.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import {
  CANDIDATE_SOURCES, FEED_CONTRACT_VERSION, feedV2ItemProblems, feedV2RequestProblems, feedV2ResponseProblems, lexProblems,
} from "../_shared/feed_v2_contract.ts";
import { FIXTURE_FILES, fixtureBytes, fixtureJson, IOS_FIXTURES_DIR, sha256Hex } from "./support/fixtures.ts";

Deno.test("the manifest lists exactly the contract fixtures, at the contract version", () => {
  const manifest = fixtureJson("MANIFEST.json");
  assertEquals(manifest.v, FEED_CONTRACT_VERSION);
  assertEquals(Object.keys(manifest.files).sort(), [...FIXTURE_FILES].sort());
  for (const name of FIXTURE_FILES) assertEquals(fixtureJson(name).v, FEED_CONTRACT_VERSION, `${name} "v"`);
});

Deno.test("every backend fixture matches its manifest hash", async () => {
  const manifest = fixtureJson("MANIFEST.json");
  for (const name of FIXTURE_FILES) assertEquals(await sha256Hex(fixtureBytes(name)), manifest.files[name], name);
});

Deno.test("the iOS copies are byte-identical, manifest included (run ios/tools/sync_feed_fixtures.py)", () => {
  for (const name of [...FIXTURE_FILES, "MANIFEST.json"]) {
    const a = fixtureBytes(name);
    const b = fixtureBytes(name, IOS_FIXTURES_DIR);
    assertEquals(a.length, b.length, `${name} length`);
    assert(a.every((x, i) => x === b[i]), `${name} differs between backend and iOS`);
  }
});

Deno.test("the requests conform, in French and in the synthetic language", () => {
  for (const name of ["feed_v2_request.json", "feed_v2_request_xx.json"]) {
    assertEquals(feedV2RequestProblems(fixtureJson(name)), [], name);
  }
  assertEquals(fixtureJson("feed_v2_request.json").language, "fr");
  assertEquals(fixtureJson("feed_v2_request_xx.json").language, "xx");
});

Deno.test("the responses conform, echo their request, and cover every kind of item", () => {
  for (const [req, res] of [["feed_v2_request.json", "feed_v2_response.json"], ["feed_v2_request_xx.json", "feed_v2_response_xx.json"]]) {
    const q = fixtureJson(req);
    const r = fixtureJson(res);
    assertEquals(feedV2ResponseProblems(r), [], res);
    assertEquals(r.requestId, q.requestId);
    assertEquals(r.language, q.language);
    assertEquals(r.level, q.level);
    assertEquals(r.seed, q.seed);
  }
  const fr = fixtureJson("feed_v2_response.json");
  const kinds = new Set(fr.items.map((i: { kind: string }) => i.kind));
  for (const k of ["short", "clip", "news"]) assert(kinds.has(k), `the French response has a ${k}`);
  assert(kinds.has("podcast"), "an unknown kind clients must skip");
  assert(fr.items.some((i: { lex: unknown }) => i.lex === null), "an item still being prepared (no lexical profile)");
  assert(fr.items.some((i: Record<string, unknown>) => "x-futureField" in i), "an extra field clients must ignore");
  assert(fr.packs.length > 0, "packs are listed apart from items");
  const news = fr.items.find((i: { kind: string }) => i.kind === "news");
  for (const k of ["summary", "sourceOutlet", "originalUrl", "summaryLevel"]) assert(k in news.news, `news.${k}`);
  for (const s of new Set(fr.items.map((i: { origin: { source: string } }) => i.origin.source))) {
    assert((CANDIDATE_SOURCES as readonly unknown[]).includes(s));
  }
});

Deno.test("the checkers catch what the contract forbids", () => {
  const request = fixtureJson("feed_v2_request.json");
  assert(feedV2RequestProblems({ ...request, language: "French" }).length > 0, "language is a code");
  assert(feedV2RequestProblems({ ...request, nativeLanguage: request.language }).length > 0, "native ≠ target");
  assert(feedV2RequestProblems({ ...request, learningLemmaIds: Array.from({ length: 21 }, (_, i) => i) }).length > 0, "≤ 20 learning lemmas");
  assert(feedV2RequestProblems({ ...request, news: { ...request.news, intl: 0.9 } }).length > 0, "the news mix sums to 1");
  assert(feedV2RequestProblems({ ...request, v: 1 }).length > 0, "a v1 body is not v2");

  const item = structuredClone(fixtureJson("feed_v2_response.json").items[0]);
  assertEquals(feedV2ItemProblems(item), []);
  assert(lexProblems("lex", { ...item.lex, ranks: [1, 2, 3, 4] }).some((p) => p.includes("ranks never leave")), "no ranks on the wire");
  assert(lexProblems("lex", { ...item.lex, bands: [1, 2, 3, 9] }).length > 0, "bands are 1…8");
  assert(lexProblems("lex", { ...item.lex, counts: [1, 2] }).length > 0, "parallel arrays");
  assert(lexProblems("lex", { ...item.lex, forms: { tok: 4242 } }).length > 0, "forms point into lemmaIds");
  assert(feedV2ItemProblems({ ...item, origin: { ...item.origin, source: "magic" } }).length > 0, "a known source");
  assert(feedV2ItemProblems({ ...item, topics: [{ id: 1, w: 0.5 }] }).length > 0, "topic weights sum to 1");
  assert(feedV2ItemProblems({ ...item, video: { ...item.video, isShort: true } }).length > 0, "isShort matches kind");

  const news = structuredClone(fixtureJson("feed_v2_response.json").items.find((i: { kind: string }) => i.kind === "news"));
  assertEquals(feedV2ItemProblems(news), []);
  const attributed = { ...news, source: { ...news.source, creator: news.news.sourceOutlet.name } };
  assert(feedV2ItemProblems(attributed).some((p) => p.includes("never the outlet")), "a summary is never attributed to the outlet");
  const naming = { ...news, news: { ...news.news, summary: `${news.news.sourceOutlet.name} says` } };
  assert(feedV2ItemProblems(naming).some((p) => p.includes("names the outlet")), "the label is never inside generated text");

  const response = fixtureJson("feed_v2_response.json");
  assert(feedV2ResponseProblems({ ...response, countsBySource: { ...response.countsBySource, follows: 5 } }).length > 0, "counts match items");
  const foreign = structuredClone(response);
  foreign.items[0].language = "xx";
  assert(feedV2ResponseProblems(foreign).some((p) => p.includes("differs from the response")), "one language per response");
});
