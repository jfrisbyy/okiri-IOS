// Wave 5, "First open: a full, live, easy feed" (pass 3 notes, 8 December 2026): the first-open mix
// (`first_open_mix.ts`, read by `allocateQuotas`), discover pieces as a v2 source and gentle news in
// the first sessions (`first_open.ts`). French and the synthetic "xx" (FE-21).

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG, FIRST_OPEN_CONFIG } from "../_shared/config.ts";
import { feedV2ItemProblems, feedV2ResponseProblems } from "../_shared/feed_v2_contract.ts";
import type { FeedV2Request, FeedV2Response } from "../_shared/feed_v2_contract.ts";
import { allocateQuotas, assemble, parseFeedRequestV2, planRequest } from "../_shared/feed_v2_select.ts";
import type { NewsCandidateRow } from "../_shared/feed_v2_select.ts";
import {
  discoverItemV2, discoverParams, discoverSlots, gentleNews, missingDiscoverVersions, toneLookup, toneQueryIds, wantsGentleNews,
  withDiscoverItems,
} from "../_shared/first_open.ts";
import type { DiscoverCandidateRow } from "../_shared/first_open.ts";
import { firstOpenShares, firstOpenStage } from "../_shared/first_open_mix.ts";
import { TOPIC_TREE } from "../_shared/topics.ts";
import { fixtureJson } from "./support/fixtures.ts";
import { configWithXx, languageRuns } from "./support/synthetic_language.ts";

const LANGUAGES = configWithXx().languages;
const sum = (q: Partial<Record<string, number>>) => Object.values(q).reduce((s: number, n) => s + (n ?? 0), 0);

function request(code: string, over: Record<string, unknown> = {}): FeedV2Request {
  const name = code === "fr" ? "feed_v2_request.json" : "feed_v2_request_xx.json";
  const parsed = parseFeedRequestV2({ ...fixtureJson(name), ...over }, LANGUAGES);
  if (!parsed.ok) throw new Error(parsed.error);
  return parsed.value;
}

/** A first-open request: nothing known yet (no follows, no topics, no searches, no lemmas). */
function firstOpen(code: string, over: Record<string, unknown> = {}): FeedV2Request {
  return request(code, {
    starter: true, level: "A1", kinds: ["short", "clip", "news"], follows: { channels: [], outlets: [], topics: [] }, topics: [], profileTopics: [],
    searchTopics: [], learningLemmaIds: [], domainSamples: {}, ...over,
  });
}

const SENSITIVE = [...TOPIC_TREE.nodes.values()].find((n) => n.sensitive)!.id;

function discoverRow(n: number, over: Partial<DiscoverCandidateRow> = {}): DiscoverCandidateRow {
  const id = `00000000-0000-4000-8000-${String(n).padStart(12, "0")}`;
  return {
    source_score: 1, original_id: id, kind: "discover", source_language: "en", source_headline: `Fixture piece ${n}`,
    published_at: null, topic_ids: [44], source_url: `https://en.example.org/piece-${n}`, source_host: "en.example.org",
    images: [{ url: "https://images.example.org/lead.jpg", lead: true, credit: "Photo: Example / Unsplash", creditUrl: null, origin: "stock", license: "unsplash" }],
    version_headline: `FIXTURE HEADLINE ${n}`, version_paragraphs: [`FIXTURE BODY ${n}. Placeholder text only.`],
    version_lex: { lemmaIds: [12, 77], counts: [2, 1], bands: [1, 1], forms: { tok012: 12, tok077: 77 } },
    ...over,
  };
}

function newsRow(n: number, over: Partial<NewsCandidateRow> = {}): NewsCandidateRow {
  return {
    bucket: "intl", source_score: 0.5, original_id: `00000000-0000-4000-9000-${String(n).padStart(12, "0")}`, source_language: "en",
    source_headline: `Fixture story ${n}`, published_at: null, countries: [], topic_ids: [1203], outlet_id: "fixture-outlet-1",
    outlet_name: "Fixture Outlet One", url: `https://example.com/story-${n}`, images: [],
    version_headline: `FIXTURE NEWS ${n}`, version_paragraphs: ["FIXTURE NEWS BODY. Placeholder text only."], version_lex: null,
    ...over,
  };
}

function emptyResponse(req: FeedV2Request): FeedV2Response {
  return {
    v: 2, requestId: req.requestId, language: req.language, level: req.level, seed: req.seed,
    rankerConfigVersion: CONFIG.feedV2.rankerConfigVersion, lexiconVersion: null, countsBySource: {}, items: [], packs: [],
  };
}

// ---------------------------------------------------------------------------
// The mix

Deno.test("first open: stage 0 is full and gentle — the starter set leads, discover and easy news from the first page", () => {
  for (const { code } of languageRuns()) {
    for (const limit of [12, 40, 150]) {
      const q = allocateQuotas(firstOpen(code, { limit }));
      assertEquals(sum(q), limit, `${code} ${limit}: every slot is someone's`);
      assert((q.starter ?? 0) >= Math.floor(limit * 0.4), `${code} ${limit}: the starter set leads`);
      assert((q.discover ?? 0) >= 1, `${code} ${limit}: discover pieces from the first page`);
      assert((q.news ?? 0) >= 1, `${code} ${limit}: a little news from the first page`);
      assertEquals(q.search, undefined);
      assertEquals(q.vocab, undefined);
      assertEquals(q.follows, undefined, "nothing followed yet");
    }
  }
});

Deno.test("first open: the mix widens stage by stage (less starter, more interest), then the ordinary mix", () => {
  for (const { code } of languageRuns()) {
    const at = (stage: number) => allocateQuotas(firstOpen(code, { limit: 150, starterStage: stage }));
    const [s0, s1, s2] = [at(0), at(1), at(2)];
    assert(s0.starter! > s1.starter! && s1.starter! > s2.starter!, "the starter share shrinks");
    assert((s0.interest ?? 0) < (s1.interest ?? 0) && (s1.interest ?? 0) < (s2.interest ?? 0), "interest grows");
    assert((s0.news ?? 0) <= (s2.news ?? 0), "news widens");
    assertEquals(at(9), s2, "a stage beyond the last reads as the last");
    assertEquals(firstOpenStage({ starterStage: -3 }), 0);
    assertEquals(firstOpenStage({}), 0);
  }
});

Deno.test("first open: kinds and follows shape the mix", () => {
  for (const { code } of languageRuns()) {
    const videoOnly = allocateQuotas(firstOpen(code, { kinds: ["short", "clip"], limit: 50 }));
    assertEquals(videoOnly.news, undefined);
    assertEquals(videoOnly.discover, undefined);
    assertEquals(sum(videoOnly), 50);
    const newsOnly = allocateQuotas(firstOpen(code, { kinds: ["news"], limit: 20 }));
    assertEquals(Object.keys(newsOnly).sort(), ["discover", "news"]);
    assertEquals(sum(newsOnly), 20);
    const follows = allocateQuotas(firstOpen(code, { follows: { channels: ["UCfixtureChannel00000001"], outlets: [], topics: [] }, limit: 100 }));
    assert((follows.follows ?? 0) > 0 && (follows.follows ?? 0) < 30, "a follow made in the first session counts, below the ordinary share");
  }
});

Deno.test("first open: the reverse package's hook — a share added to a stage is apportioned like any source", () => {
  const cfg = { ...FIRST_OPEN_CONFIG, stageShares: [{ ...FIRST_OPEN_CONFIG.stageShares[0], reverse: 0.35 }] };
  const shares = firstOpenShares({ kinds: ["short", "clip", "news"], starterStage: 0 }, false, cfg);
  assertEquals(shares.reverse, 0.35);
});

Deno.test("first open: an ordinary request that asks for news carries a small discover share; one without news none", () => {
  for (const { code } of languageRuns()) {
    const q = allocateQuotas(request(code, { starter: false, limit: 100, kinds: ["short", "clip", "news"] }));
    assert((q.discover ?? 0) >= 1 && (q.discover ?? 0) <= 6);
    assertEquals(sum(q), 100);
    assertEquals(allocateQuotas(request(code, { starter: false, kinds: ["short"], limit: 50 })).discover, undefined);
  }
});

Deno.test("first open: starterStage parses as an optional integer; anything else reads as 0", () => {
  assertEquals(request("fr", { starter: true, starterStage: 2 }).starterStage, 2);
  assertEquals(request("fr", { starter: true, starterStage: "two" }).starterStage, 0);
  assertEquals(request("fr", { starter: true }).starterStage, 0);
});

Deno.test("first open: the curated starter set fills its slots; a missing one falls back, never an empty page", () => {
  for (const { code } of languageRuns()) {
    const r = firstOpen(code, { limit: 40 });
    const q = allocateQuotas(r);
    const rows = (p: string, n: number) => Array.from({ length: n }, (_, i) => ({ id: `${p}${i}`, source_score: 1, ch: `${p}c${i}` }));
    const full = assemble(new Map([["starter", rows("s", 40)], ["trending", rows("t", 40)], ["fresh", rows("f", 40)]] as const), q, (x) => x.ch);
    assertEquals(full.counts.starter, q.starter);
    const empty = assemble(new Map([["starter", []], ["trending", rows("t", 40)], ["fresh", rows("f", 40)]] as const), q, (x) => x.ch);
    assertEquals(empty.chosen.length, 40 - (q.discover ?? 0), "every slot but discover's (its own query) is filled");
    const plan = planRequest(TOPIC_TREE, r, LANGUAGES[code], null);
    assert((plan.params.limits.starter ?? 0) > 0);
  }
});

// ---------------------------------------------------------------------------
// Discover as a source

Deno.test("discover: the SQL arguments follow the quota; none without news", () => {
  for (const { code } of languageRuns()) {
    const r = firstOpen(code, { exclude: ["news:00000000-0000-4000-8000-000000000001:fr:A1", "yt:abc"] });
    const q = allocateQuotas(r);
    const p = discoverParams(r, q, null, [44], [31], 30)!;
    assertEquals(p.language, code);
    assertEquals(p.level, "A1");
    assertEquals(p.exclude, ["00000000-0000-4000-8000-000000000001"]);
    assertEquals(p.limit, discoverSlots(q) * FIRST_OPEN_CONFIG.discoverOverFetch);
    assertEquals(p.kinds, ["discover", "story"]);
    assertEquals(discoverParams(r, { starter: 10 }, null, [], [], 30), null);
  }
});

Deno.test("discover: a row builds into a valid summary card at the request's level, crediting the source page", () => {
  for (const { code } of languageRuns()) {
    const item = discoverItemV2(TOPIC_TREE, discoverRow(1), 0.1, code, "A1")!;
    assertEquals(feedV2ItemProblems(item, "item"), []);
    assertEquals(item.id, `news:00000000-0000-4000-8000-000000000001:${code}:A1`);
    assertEquals(item.kind, "news");
    assertEquals(item.news!.bucket, "discover");
    assertEquals(item.origin.source, "discover");
    assertEquals(item.news!.sourceOutlet, { id: "en.example.org", name: "en.example.org" });
    assertEquals(item.news!.originalUrl, "https://en.example.org/piece-1");
    assertEquals(item.news!.image!.origin, "stock");
    assertEquals(item.title, "FIXTURE HEADLINE 1", "the shared version's own headline, never generated here");
    assertEquals(discoverItemV2(TOPIC_TREE, discoverRow(2, { kind: "story" }), 0, code, "A1")!.news!.bucket, "story");
  }
});

Deno.test("discover: no card without a ready version, an https source page or a host; news kinds never", () => {
  assertEquals(discoverItemV2(TOPIC_TREE, discoverRow(1, { version_headline: null }), 0, "fr", "A1"), null);
  assertEquals(discoverItemV2(TOPIC_TREE, discoverRow(1, { source_url: null }), 0, "fr", "A1"), null);
  assertEquals(discoverItemV2(TOPIC_TREE, discoverRow(1, { source_url: "http://insecure.example.org" }), 0, "fr", "A1"), null);
  assertEquals(discoverItemV2(TOPIC_TREE, discoverRow(1, { source_host: "" }), 0, "fr", "A1"), null);
  assertEquals(discoverItemV2(TOPIC_TREE, discoverRow(1, { kind: "news" }), 0, "fr", "A1"), null);
  assertEquals(missingDiscoverVersions([discoverRow(1), discoverRow(2, { version_headline: null }), discoverRow(3, { version_paragraphs: [] })], 5),
    ["00000000-0000-4000-8000-000000000002", "00000000-0000-4000-8000-000000000003"]);
  assertEquals(missingDiscoverVersions([discoverRow(2, { version_headline: null }), discoverRow(3, { version_headline: null })], 1).length, 1);
});

Deno.test("discover: pieces join the response on their own quota; the contract holds and propensities sum to 1", () => {
  for (const { code } of languageRuns()) {
    const r = firstOpen(code, { limit: 20 });
    const q = allocateQuotas(r);
    const rows = Array.from({ length: 10 }, (_, i) => discoverRow(i + 1));
    const out = withDiscoverItems(TOPIC_TREE, emptyResponse(r), rows, r, q);
    assertEquals(out.items.length, q.discover);
    assertEquals(feedV2ResponseProblems(out), []);
    assertEquals(out.countsBySource.discover, q.discover);
    const total = out.items.reduce((s, it) => s + it.origin.propensity, 0) / (q.discover ?? 1);
    assert(Math.abs(total - 1) < 1e-3);
    // Already present: never twice.
    const again = withDiscoverItems(TOPIC_TREE, out, rows, r, q);
    assertEquals(new Set(again.items.map((i) => i.id)).size, again.items.length);
  }
});

Deno.test("discover: a first-session page leaves sensitive pieces out; an ordinary page may carry them", () => {
  const r = firstOpen("fr", { limit: 40 });
  const rows = [discoverRow(1, { topic_ids: [SENSITIVE] }), discoverRow(2)];
  const first = withDiscoverItems(TOPIC_TREE, emptyResponse(r), rows, r, { discover: 2 });
  assertEquals(first.items.map((i) => i.news!.storyId), ["00000000-0000-4000-8000-000000000002"]);
  const later = request("fr", { starter: false, limit: 40, kinds: ["short", "clip", "news"] });
  assertEquals(withDiscoverItems(TOPIC_TREE, emptyResponse(later), rows, later, { discover: 2 }).items.length, 2);
});

Deno.test("discover: buildResponse fills the discover slots from the pool, and the pieces then make room", () => {
  for (const { code } of languageRuns()) {
    const r = firstOpen(code, { limit: 20 });
    const plan = planRequest(TOPIC_TREE, r, LANGUAGES[code], null);
    assertEquals(plan.quotas.discover !== undefined, true);
    const full = { ...emptyResponse(r), items: Array.from({ length: 20 }, (_, i) => discoverItemV2(TOPIC_TREE, discoverRow(100 + i), 0, code, "A1")!) };
    const out = withDiscoverItems(TOPIC_TREE, full, [discoverRow(1)], r, plan.quotas);
    assertEquals(out.items.length, 20, "the page keeps its length");
    assertEquals(out.items[19].id, `news:00000000-0000-4000-8000-000000000001:${code}:A1`);
  }
});

// ---------------------------------------------------------------------------
// Gentle news in the first sessions

Deno.test("gentle news: a first-session page drops tone-flagged and sensitive stories; absent flags read as true", () => {
  for (const { code } of languageRuns()) {
    const r = firstOpen(code);
    assert(wantsGentleNews(r));
    const rows = [newsRow(1), newsRow(2), newsRow(3, { topic_ids: [SENSITIVE] }), newsRow(4)];
    const flags = toneLookup([{ original_id: rows[1].original_id.toUpperCase(), tone_ok: false }, { original_id: rows[3].original_id, tone_ok: null }]);
    assertEquals(gentleNews(TOPIC_TREE, rows, r, flags).map((x) => x.original_id), [rows[0].original_id, rows[3].original_id]);
    // The row's own field, when the news package's query returns it, wins.
    const own = { ...newsRow(5), tone_ok: false } as NewsCandidateRow;
    assertEquals(gentleNews(TOPIC_TREE, [own], r, new Map()).length, 0);
    // An ordinary page is unchanged.
    const later = request(code, { starter: false, kinds: ["short", "clip", "news"] });
    assert(!wantsGentleNews(later));
    assertEquals(gentleNews(TOPIC_TREE, rows, later, flags).length, 4);
    assertEquals(toneQueryIds([...rows, newsRow(9, { original_id: "fixture-story-0001" })]).length, 4, "uuid ids only");
  }
});
