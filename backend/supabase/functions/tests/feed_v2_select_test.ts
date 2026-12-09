// FE-7: multi-source candidate generation v2, the pure half (feed_v2_select.ts).
// Every per-language test runs for French and the synthetic "xx" (FE-21).

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { feedV2ItemProblems, feedV2ResponseProblems, lexProblems } from "../_shared/feed_v2_contract.ts";
import type { CandidateSource, FeedV2Request } from "../_shared/feed_v2_contract.ts";
import {
  adjacentNodes, allocateQuotas, apportion, assemble, banditExploreDomains, buildResponse, candidateRejection, demandTopics, expandNodes,
  finalizeFeedPage, isDisliked, makeRoom, newsItemV2, newsSplit, parseFeedRequestV2, planRequest, POOL_SOURCES, sampleTopics, servableNews,
  toFeedItemV2,
} from "../_shared/feed_v2_select.ts";
import type { NewsCandidateRow, PoolCandidateRow } from "../_shared/feed_v2_select.ts";
import { withOfficialItems } from "../_shared/official_accounts.ts";
import type { OfficialCandidateRow } from "../_shared/official_accounts.ts";
import { withDiscoverItems } from "../_shared/first_open.ts";
import type { DiscoverCandidateRow } from "../_shared/first_open.ts";
import { withReverseItems } from "../_shared/reverse.ts";
import type { ReverseCandidateRow } from "../_shared/reverse.ts";
import { childrenOf, descendantsOf, TOPIC_TREE } from "../_shared/topics.ts";
import { fixtureJson } from "./support/fixtures.ts";
import { configWithXx, languageRuns } from "./support/synthetic_language.ts";

const LANGUAGES = configWithXx().languages;

function request(code: string, over: Partial<FeedV2Request> = {}): FeedV2Request {
  const name = code === "fr" ? "feed_v2_request.json" : "feed_v2_request_xx.json";
  const parsed = parseFeedRequestV2({ ...fixtureJson(name), ...over }, LANGUAGES);
  if (!parsed.ok) throw new Error(parsed.error);
  return parsed.value;
}

const sum = (q: Partial<Record<string, number>>) => Object.values(q).reduce((s: number, n) => s + (n ?? 0), 0);

// ---------------------------------------------------------------------------
// Parsing

Deno.test("both fixture requests parse, and the parse keeps them as sent", () => {
  for (const { code } of languageRuns()) {
    const raw = fixtureJson(code === "fr" ? "feed_v2_request.json" : "feed_v2_request_xx.json");
    const r = request(code);
    assertEquals(r.language, code);
    assertEquals(r.level, raw.level);
    assertEquals(r.topics, raw.topics);
    assertEquals(r.learningLemmaIds, raw.learningLemmaIds);
    assertEquals(r.limit, raw.limit);
    assertEquals(r.entitlement, raw.entitlement ?? "guest");
  }
});

Deno.test("the parser refuses unknown fields, unconfigured languages and malformed ids", () => {
  const base = fixtureJson("feed_v2_request.json");
  const bad = (over: Record<string, unknown>) => parseFeedRequestV2({ ...base, ...over }, LANGUAGES);
  assert(!bad({ query: "free text" }).ok, "an unknown text field");
  assert(!bad({ language: "zz" }).ok, "an unconfigured language");
  assert(!parseFeedRequestV2(fixtureJson("feed_v2_request_xx.json"), CONFIG.languages).ok, "xx is not shipped");
  assert(!bad({ nativeLanguage: "fr" }).ok, "native equals target");
  assert(!bad({ requestId: "nope" }).ok);
  assert(!bad({ level: "D1" }).ok);
  assert(!bad({ kinds: [] }).ok);
  assert(!bad({ kinds: ["podcast"] }).ok);
  assert(!bad({ topics: [{ id: "x", a: 1 }] }).ok);
  assert(!bad({ follows: "everything" }).ok);
  assert(!bad({ v: 1 }).ok);
});

Deno.test("the parser clamps every number and list, and drops malformed entries", () => {
  const base = fixtureJson("feed_v2_request.json");
  const r = parseFeedRequestV2({
    ...base,
    limit: 10_000,
    topics: Array.from({ length: 30 }, (_, i) => ({ id: 1000 + i, a: i === 0 ? 7 : -9 })),
    learningLemmaIds: Array.from({ length: 40 }, (_, i) => i + 1),
    domainSamples: { sports: 3, "Not A Slug": 0.5 },
    news: { intl: 2, country: 1, interests: 1, countryCode: "us", outlets: ["cnn.com", "Not An Outlet!"] },
    exclude: ["yt:AAAAAAAAA01", "bad id with spaces"],
    arms: { holdout: true, variant: "b", note: "free text with spaces", "bad key": 1 },
    follows: { channels: ["UCfixtureChannel00000001", "not-a-channel"], outlets: [], topics: [12, -4] },
    entitlement: "platinum",
  }, LANGUAGES);
  assert(r.ok);
  if (!r.ok) return;
  const v = r.value;
  assertEquals(v.limit, CONFIG.feedV2.maxLimit);
  assertEquals(v.topics.length, 20);
  assertEquals(v.topics[0].a, 1);
  assertEquals(v.topics[1].a, -1);
  assertEquals(v.learningLemmaIds.length, 20);
  assertEquals(v.domainSamples, { sports: 1 });
  assertEquals(v.news.intl + v.news.country + v.news.interests, 1);
  assertEquals(v.news.intl, 0.5);
  assertEquals(v.news.countryCode, "US");
  assertEquals(v.news.outlets, ["cnn.com"]);
  assertEquals(v.exclude, ["yt:AAAAAAAAA01"]);
  assertEquals(v.arms, { holdout: true, variant: "b" });
  assertEquals(v.follows.channels, ["UCfixtureChannel00000001"]);
  assertEquals(v.follows.topics, [12]);
  assertEquals(v.entitlement, "guest", "an unknown tier reads as guest");
});

// ---------------------------------------------------------------------------
// Quotas

Deno.test("quotas sum to the limit, follows hold their share, news its cap", () => {
  for (const { code } of languageRuns()) {
    for (const limit of [1, 7, 30, 150, 200]) {
      const r = request(code, { limit });
      const q = allocateQuotas(r);
      assertEquals(sum(q), limit, `${code} limit ${limit}`);
      assert(Object.values(q).every((n) => Number.isInteger(n) && n! >= 0));
    }
  }
  const r = request("fr", { limit: 100 });
  const q = allocateQuotas(r);
  assertEquals(q.follows, 30, "followShare 0.3 when the learner follows a channel or topic");
  assertEquals(q.news, 15, "newsShareMax 0.15 (as FE-1's v2 double)");
  assert((q.interest ?? 0) > (q.adjacent ?? 0), "interest is the largest pool source");
  const noFollows = allocateQuotas(request("fr", { limit: 100, follows: { channels: [], outlets: ["cnn.com"], topics: [] } }));
  assertEquals(noFollows.follows, undefined, "an outlet follow alone is served through news");
  assertEquals(sum(noFollows), 100);
});

Deno.test("search is 0 without searchTopics, vocab 0 without learning lemmas; the starter mix; news alone", () => {
  const q = allocateQuotas(request("fr", { searchTopics: [], learningLemmaIds: [] }));
  assertEquals(q.search, undefined);
  assertEquals(q.vocab, undefined);
  const starter = allocateQuotas(request("fr", { starter: true, limit: 40 }));
  assertEquals(sum(starter), 40, "the first-open mix (wave 5) fills the page");
  assert((starter.starter ?? 0) >= 16, "the curated starter set leads the first page");
  assertEquals(allocateQuotas(request("fr", { kinds: ["news"], limit: 12 })), { news: 12 });
  assertEquals(allocateQuotas(request("fr", { kinds: ["short"], limit: 50 })).news, undefined);
});

Deno.test("apportion and the news mix split exactly; no country moves its share to intl", () => {
  assertEquals(apportion({ a: 1, b: 1, c: 1 }, 10), { a: 4, b: 3, c: 3 });
  assertEquals(sum(apportion({ a: 0.35, b: 0.1, c: 0.05 }, 17)), 17);
  const r = request("fr");
  const split = newsSplit(10, r.news);
  assertEquals(split.intl + split.country + split.interests, 10);
  const xx = request("xx");
  assertEquals(xx.news.countryCode, null);
  assertEquals(newsSplit(10, xx.news).country, 0);
});

// ---------------------------------------------------------------------------
// Node sets

Deno.test("explore opens only unexplored domains, highest bandit sample first, never a blocked one", () => {
  const r = request("fr", {
    topics: [{ id: 1203, a: 0.8 }],
    domainSamples: { sports: 0.99, food: 0.6, music: 0.9, travel: 0.2, politics: 0.95, learning: 1 },
    blocked: { topics: [31], creators: [] },
  });
  const domains = banditExploreDomains(TOPIC_TREE, r);
  assertEquals(domains, [20, 44, 51], "sports is known (an affinity below it), politics blocked, learning not a taste");
});

Deno.test("interest sampling is seeded, weighted, positive-only and never blocked", () => {
  const r = request("fr", {
    topics: [{ id: 1203, a: 0.9 }, { id: 2001, a: 0.5 }, { id: 4401, a: -0.8 }, { id: 3101, a: 0.7 }],
    blocked: { topics: [31], creators: [] },
    follows: { channels: [], outlets: [], topics: [] },
    profileTopics: [],
  });
  const a = sampleTopics(TOPIC_TREE, r, 42);
  assertEquals(a, sampleTopics(TOPIC_TREE, r, 42), "same seed, same sample");
  assertEquals(a.map((t) => t.id).sort(), [1203, 2001]);
  // Over many seeds the heavier node leads more often.
  let heavyFirst = 0;
  for (let s = 0; s < 400; s++) if (sampleTopics(TOPIC_TREE, r, s)[0].id === 1203) heavyFirst++;
  assert(heavyFirst > 220 && heavyFirst < 380, `affinity-weighted: ${heavyFirst}/400`);
});

Deno.test("adjacent nodes are siblings and children of the top level-2 interests, never engaged ones", () => {
  const r = request("fr", { topics: [{ id: 1203, a: 0.9 }, { id: 1201, a: 0.2 }], blocked: { topics: [1204], creators: [] } });
  const adj = adjacentNodes(TOPIC_TREE, r);
  assert(adj.includes(12031), "a child of basketball");
  assert(adj.includes(1202), "a sibling of basketball");
  assert(!adj.includes(1203) && !adj.includes(1201), "engaged nodes are not adjacent");
  assert(!adj.includes(1204), "blocked");
  assertEquals(expandNodes(TOPIC_TREE, [1203]).sort(), [1203, ...descendantsOf(TOPIC_TREE, 1203)].sort());
});

Deno.test("the plan keeps blocked nodes out of every node set and over-fetches each source", () => {
  for (const { code, cfg } of languageRuns()) {
    const r = request(code, { blocked: { topics: [12], creators: [] } });
    const plan = planRequest(TOPIC_TREE, r, cfg.languages[code], null);
    const blocked = new Set(plan.params.blockedTopics);
    assert(blocked.has(1203) && blocked.has(12031), "a blocked domain blocks its subtree");
    for (const ids of [plan.params.interest.map((t) => t.id), plan.params.adjacent, plan.params.explore, plan.params.search, plan.params.followTopics]) {
      assert(ids.every((id) => !blocked.has(id)), `${code}: no blocked node`);
    }
    for (const [s, n] of Object.entries(plan.params.limits)) {
      const q = plan.quotas[s as CandidateSource] ?? 0;
      assert(n! >= q * CONFIG.feedV2.overFetchFactor, `${code}: ${s} over-fetches`);
    }
    assertEquals(plan.params.language, code);
    assertEquals(plan.params.kinds.includes("news" as never), false, "news is the news function's");
  }
});

// ---------------------------------------------------------------------------
// Assembly

type Row = { id: string; source_score: number; channel: string | null };
const rows = (prefix: string, n: number, channel: (i: number) => string | null = (i) => `ch${i}`): Row[] =>
  Array.from({ length: n }, (_, i) => ({ id: `${prefix}${i}`, source_score: 1 - i / 100, channel: channel(i) }));

Deno.test("assemble fills each quota, flows unfilled slots to interest, and propensities sum to 1", () => {
  const bySource = new Map<CandidateSource, Row[]>([
    ["interest", rows("i", 40)],
    ["trending", rows("t", 2)], // short by 3
    ["fresh", []], // empty
  ]);
  const asm = assemble(bySource, { interest: 10, trending: 5, fresh: 5 }, (r) => r.channel);
  assertEquals(asm.chosen.length, 20);
  assertEquals(asm.counts, { interest: 18, trending: 2 });
  const total = Object.values(asm.propensity).reduce((s, p) => s + p!, 0);
  assert(Math.abs(total - 1) < 1e-9);
  assertEquals(asm.propensity.trending, 0.1);
});

Deno.test("assemble never repeats an id and caps a channel", () => {
  const shared = rows("x", 5, () => "same");
  const bySource = new Map<CandidateSource, Row[]>([["follows", shared], ["interest", [...shared, ...rows("y", 10)]]]);
  const asm = assemble(bySource, { follows: 5, interest: 5 }, (r) => r.channel);
  const ids = asm.chosen.map((c) => c.row.id);
  assertEquals(new Set(ids).size, ids.length);
  assertEquals(asm.chosen.filter((c) => c.row.channel === "same").length, CONFIG.feedV2.maxPerChannelInResponse);
  assertEquals(asm.chosen.length, 10);
});

// ---------------------------------------------------------------------------
// Wire items

function poolRow(over: Partial<PoolCandidateRow> = {}): PoolCandidateRow {
  return {
    source: "interest", source_score: 0.5, id: "AAAAAAAAB01", kind: "clip", topic: "sports", title: "FIXTURE CLIP TITLE B01",
    channel_id: "UCfixtureChannel00000001", channel_title: "Fixture Channel One", duration_seconds: 612,
    thumbnail_url: "https://img.youtube.com/vi/AAAAAAAAB01/mqdefault.jpg", published_at: "2026-12-06T12:00:00Z", audio_match: "target",
    requires_target_transcript: false, clip_start: 104.5, clip_end: 146.0, estimated_band: "A2", difficulty_score: 0.31, words_per_second: 2.1,
    lemma_ids: [12, 512, 1877, 9001], lemma_counts: [5, 2, 1, 1], lemma_bands: [1, 2, 3, 8],
    form_map: { tok012a: 12, tok012b: 12, tok512: 512, tok1877: 1877, tok9001: 9001 }, syllables_per_second: null, lex_stats: { wps: 2.1 },
    starter_band: null, learner_friendly: false, topics: [{ id: 12, w: 0.3 }, { id: 1203, w: 0.7 }],
    item_counts: { impressions: 180, completions: 74, fastSkips: 40, likes: 9, saves: 4, shares: 2, notInterested: 1 }, channel_counts: null,
    ...over,
  };
}

function newsRow(over: Partial<NewsCandidateRow> = {}): NewsCandidateRow {
  return {
    bucket: "country", source_score: 0.66, original_id: "fixture-story-0001", source_language: "en",
    source_headline: "Fixture original headline 0001", published_at: "2026-12-07T08:00:00Z", countries: ["US"], topic_ids: [1203],
    outlet_id: "fixture-outlet-1", outlet_name: "Fixture Outlet One", url: "https://example.com/fixture-outlet-1/story-0001",
    images: [{ url: "https://images.example.com/lead.jpg", lead: true, afterParagraph: null, credit: "Image: Fixture Outlet One", creditUrl: "https://example.com/fixture-outlet-1/story-0001", origin: "search_result", license: "source" }],
    version_headline: "FIXTURE SUMMARY HEADLINE 0001",
    version_paragraphs: ["FIXTURE SUMMARY BODY 0001. Placeholder text only: fixtures carry no target-language prose."],
    version_lex: { lemmaIds: [12, 77, 512], counts: [6, 2, 1], bands: [1, 1, 2], forms: { tok012a: 12, tok077: 77, tok512: 512 } },
    ...over,
  };
}

Deno.test("toFeedItemV2 matches the FE-0 fixture item (priors come from the stats)", () => {
  const fixture = fixtureJson("feed_v2_response.json").items.find((i: { id: string }) => i.id === "yt:AAAAAAAAB01");
  const item = toFeedItemV2(TOPIC_TREE, poolRow(), "follows", 0.3, "fr");
  const { priors, ...rest } = item;
  const { priors: _fixturePriors, ...want } = fixture;
  assertEquals({ ...rest, origin: { ...rest.origin, score: 0.93 } }, want);
  assertEquals(priors!.n, 180);
  assertEquals(feedV2ItemProblems(item), []);
});

Deno.test("a pool item without a profile carries lex null; never a rank; a Short plays whole", () => {
  for (const { code } of languageRuns()) {
    const item = toFeedItemV2(TOPIC_TREE, poolRow({ lemma_ids: null, lemma_counts: null, lemma_bands: null, form_map: null }), "interest", 0.2, code);
    assertEquals(item.lex, null);
    assertEquals(item.language, code);
    assertEquals(feedV2ItemProblems(item), []);
    const short = toFeedItemV2(TOPIC_TREE, poolRow({ kind: "short", clip_start: 1, clip_end: 9 }), "interest", 0.2, code);
    assertEquals([short.video!.clipStart, short.video!.clipEnd], [null, null]);
    assertEquals(feedV2ItemProblems(short), []);
    const withLex = toFeedItemV2(TOPIC_TREE, poolRow(), "interest", 0.2, code);
    assertEquals(lexProblems("lex", withLex.lex), []);
    assert(!JSON.stringify(withLex).includes("rank"));
  }
});

Deno.test("wave 2: a news item carries the story's own publication date into the wire item, and none when the story has none", () => {
  assertEquals(newsItemV2(TOPIC_TREE, newsRow(), 0.1, "fr", "A2")!.publishedAt, "2026-12-07T08:00:00Z");
  const undated = newsItemV2(TOPIC_TREE, newsRow({ published_at: null }), 0.1, "fr", "A2")!;
  assertEquals(undated.publishedAt, null);
  assertEquals(feedV2ItemProblems(undated, "items[0]"), [], "an undated item is valid on the wire");
});

Deno.test("newsItemV2 matches the FE-0 news fixture, with its image; Okiri is the creator, never the outlet", () => {
  const fixture = fixtureJson("feed_v2_response.json").items.find((i: { kind: string }) => i.kind === "news");
  const item = newsItemV2(TOPIC_TREE, newsRow(), 0.1, "fr", "A2")!;
  const { priors, nativeHeadline, targetLine, ...rest } = item;
  // Wave 5: the headline sandwich's optional fields come from the news pipeline once it writes them.
  const { priors: _p, nativeHeadline: _n, targetLine: _t, ...want } = fixture;
  assertEquals(rest, want);
  assert(priors !== null);
  assert(nativeHeadline === undefined || typeof nativeHeadline === "string" || nativeHeadline === null);
  assert(targetLine === undefined || typeof targetLine === "string" || targetLine === null);
  assertEquals(item.source.creator, "Okiri");
  assertEquals(item.news!.image!.credit, "Image: Fixture Outlet One");
  assertEquals(feedV2ItemProblems(item), []);
});

Deno.test("a news version that names its outlet, has no link or no version is never served", () => {
  assertEquals(newsItemV2(TOPIC_TREE, newsRow({ version_paragraphs: ["As Fixture Outlet One reports, placeholder."] }), 0.1, "fr", "A2"), null);
  assertEquals(newsItemV2(TOPIC_TREE, newsRow({ url: null }), 0.1, "fr", "A2"), null);
  assertEquals(newsItemV2(TOPIC_TREE, newsRow({ version_headline: null, version_paragraphs: null }), 0.1, "fr", "A2"), null);
  const noTopic = newsItemV2(TOPIC_TREE, newsRow({ topic_ids: [] }), 0.1, "xx", "B1")!;
  assertEquals(noTopic.topic, "news");
  assertEquals(noTopic.id, "news:fixture-story-0001:xx:B1");
  assertEquals(feedV2ItemProblems(noTopic), []);
});

Deno.test("buildResponse: a valid v2 response in both languages, origin on every item, missing versions queued", () => {
  for (const { code, cfg } of languageRuns()) {
    const r = request(code, { limit: 30, kinds: ["short", "clip", "news"], starter: false });
    const plan = planRequest(TOPIC_TREE, r, cfg.languages[code], null);
    const pool: PoolCandidateRow[] = [];
    const sources = ["follows", "interest", "adjacent", "trending", "fresh", "explore", "search", "vocab"] as const;
    sources.forEach((s, si) => {
      for (let i = 0; i < 12; i++) {
        const id = `${String.fromCharCode(65 + si)}${String(i).padStart(10, "0")}`;
        pool.push(poolRow({ source: s, id, channel_id: `UCchannel${String((si * 12 + i) % 40).padStart(15, "0")}`, source_score: 1 - i / 20 }));
      }
    });
    const news: NewsCandidateRow[] = [];
    for (let i = 0; i < 8; i++) {
      news.push(newsRow({ bucket: i % 2 ? "intl" : "interests", original_id: `story-${i}`, outlet_id: `outlet${i}.example.com`, outlet_name: `Outlet ${i}`,
        ...(i < 3 ? { version_headline: null, version_paragraphs: null } : {}) }));
    }
    const { response, missingVersions } = buildResponse(TOPIC_TREE, r, plan, pool, news, cfg.languages[code].lexiconVersion);
    assertEquals(feedV2ResponseProblems(response), [], code);
    assertEquals(response.items.length, 30, `${code}: the page is full`);
    assert(response.items.every((i) => i.language === code && i.origin.propensity > 0));
    assert(missingVersions.length > 0, "stories without a version are queued");
    assert(response.items.filter((i) => i.kind === "news").length <= plan.quotas.news!);
    assertEquals(response.packs, []);
    assertEquals(response.rankerConfigVersion, CONFIG.feedV2.rankerConfigVersion);
    const perChannel = new Map<string, number>();
    for (const it of response.items) if (it.channelId) perChannel.set(it.channelId, (perChannel.get(it.channelId) ?? 0) + 1);
    assert([...perChannel.values()].every((n) => n <= CONFIG.feedV2.maxPerChannelInResponse));
  }
});

Deno.test("news demand counts level-1 domains of positive interests only", () => {
  const r = request("fr", { topics: [{ id: 1203, a: 0.9 }, { id: 12011, a: 0.5 }, { id: 2001, a: 0.4 }, { id: 4401, a: -0.5 }] });
  assertEquals(demandTopics(TOPIC_TREE, r), [12, 20]);
});

Deno.test("final supply keeps a Spanish twin eligible after French withdrawal and rejects a late French item", () => {
  const spanish = { ...LANGUAGES.xx, code: "es", displayName: "Spanish" };
  const french = request("fr", { kinds: ["clip"], exclude: ["yt:SAMEVIDEO01"], blocked: { topics: [], creators: ["UCfixtureChannel00000001"] } });
  const spanishRequest = { ...french, language: "es", exclude: [], blocked: { topics: [], creators: [] } };
  const frenchPlan = planRequest(TOPIC_TREE, french, LANGUAGES.fr, null);
  const spanishPlan = planRequest(TOPIC_TREE, spanishRequest, spanish, null);
  const twin = poolRow({ id: "SAMEVIDEO01", kind: "clip", channel_id: "UCfixtureChannel00000001" });
  const wrong = toFeedItemV2(TOPIC_TREE, poolRow({ id: "WRONGVIDEO1" }), "interest", 1, "fr");
  const frenchResponse = buildResponse(TOPIC_TREE, french, frenchPlan, [], [], null).response;
  const beforeWithdrawal = toFeedItemV2(TOPIC_TREE, twin, "official", 1, "fr");
  const blocked = toFeedItemV2(TOPIC_TREE, { ...twin, id: "BLOCKVIDEO1" }, "reverse", 1, "fr");
  const screenFrench = candidateRejection(french, frenchPlan);
  assertEquals([screenFrench(beforeWithdrawal), screenFrench(blocked)], ["excluded-item", "blocked-creator"]);
  const empty = finalizeFeedPage(french, frenchPlan, { ...frenchResponse, items: [beforeWithdrawal, blocked] });
  assertEquals(empty.response.items.map(({ id }) => id), []);
  assertEquals(empty.response.countsBySource, {});
  assertEquals(empty.rejected, { "excluded-item": 1, "blocked-creator": 1 });

  const spanishTwin = toFeedItemV2(TOPIC_TREE, twin, "interest", 0.5, "es");
  const spanishResponse = buildResponse(TOPIC_TREE, spanishRequest, spanishPlan, [], [], null).response;
  const sparse = finalizeFeedPage(spanishRequest, spanishPlan, { ...spanishResponse, items: [spanishTwin, wrong] });
  assertEquals(sparse.response.items.map(({ id, language }) => [id, language]), [["yt:SAMEVIDEO01", "es"]]);
  assertEquals(sparse.response.countsBySource, { interest: 1 });
  assertEquals(sparse.rejected, { "wrong-language": 1 });
});

// ---------------------------------------------------------------------------
// Engine accuracy audit (D1, D4, D5, D6): feed assembly keeps every source's slots

const countBy = (items: readonly { origin: { source: string } }[]) => {
  const m: Record<string, number> = {};
  for (const i of items) m[i.origin.source] = (m[i.origin.source] ?? 0) + 1;
  return m;
};
const page = (sources: string[]) => sources.map((source, i) => ({ id: `i${i}`, origin: { source } }));

Deno.test("D1 makeRoom: interest's slack goes first, then the broad sources evenly; news, search and vocab last; order kept", () => {
  const p = page(["follows", "interest", "interest", "explore", "fresh", "interest", "search", "vocab", "news", "news"]);
  assertEquals(makeRoom(p, 0).map((x) => x.id), p.map((x) => x.id));
  // Interest holds the most: its last items go first.
  assertEquals(makeRoom(p, 2).map((x) => x.id), ["i0", "i1", "i3", "i4", "i6", "i7", "i8", "i9"]);
  // Once level with the others, the broad sources give evenly (ties in interest, explore, fresh… order).
  assertEquals(countBy(makeRoom(p, 4)), { follows: 1, fresh: 1, search: 1, vocab: 1, news: 2 });
  assertEquals(countBy(makeRoom(p, 5)), { follows: 1, search: 1, vocab: 1, news: 2 });
  // With no broad source left: follows, then search, then vocab, then news (its last story first).
  assertEquals(countBy(makeRoom(p, 6)), { search: 1, vocab: 1, news: 2 });
  assertEquals(makeRoom(p, 9).map((x) => x.id), ["i8"]);
  assertEquals(makeRoom(p, 10), []);
});

function d1Pool(): PoolCandidateRow[] {
  const out: PoolCandidateRow[] = [];
  POOL_SOURCES.forEach((s, si) => {
    for (let i = 0; i < 60; i++) {
      const id = `${String.fromCharCode(65 + si)}${String(i).padStart(10, "0")}`;
      out.push(poolRow({ source: s, id, channel_id: `UC${String(si * 100 + i).padStart(22, "0")}`, source_score: 1 - i / 100 }));
    }
  });
  return out;
}
const d1Story = (n: number, over: Partial<NewsCandidateRow> = {}) =>
  newsRow({
    bucket: "intl", original_id: `00000000-0000-4000-9000-${String(n).padStart(12, "0")}`, outlet_id: `outlet${n}.example.com`,
    outlet_name: `Outlet ${n}`, url: `https://example.com/${n}`, ...over,
  });
const d1Official = (i: number, level: string): OfficialCandidateRow => ({
  account: "okiri", video_id: `off${String(i).padStart(8, "0")}`, channel_id: "UCokiriokiriokiriokiriok", duration_seconds: 40, is_short: true,
  title: `Official ${i}`, thumbnail_url: null, level, topics: null, target_language_audio: true, published_at: "2026-12-01T00:00:00Z", source_score: 1,
});
const d1Discover = (n: number): DiscoverCandidateRow => ({
  source_score: 1, original_id: `00000000-0000-4000-8000-${String(n).padStart(12, "0")}`, kind: "discover", source_language: "en",
  source_headline: `D${n}`, published_at: null, topic_ids: [44], source_url: `https://en.example.org/${n}`, source_host: "en.example.org",
  images: [], version_headline: `DH${n}`, version_paragraphs: [`DB${n}`], version_lex: null,
});
const d1Reverse = (i: number): ReverseCandidateRow => ({
  id: `rev${String(i).padStart(8, "0")}`, title: "R", topic: "film", channel_id: `UCrev${String(i).padStart(19, "0")}`, channel_title: "R",
  duration_seconds: 60, thumbnail_url: null, published_at: null, source_score: 0.5,
});

Deno.test("D1: after the official, discover and reverse merges the page keeps its news quota, search, vocab and its length", () => {
  for (const level of ["A1", "B1"] as const) {
    const r = request("fr", {
      level, limit: 30, kinds: ["short", "clip", "news"], starter: false,
      news: { intl: 1, country: 0, interests: 0, countryCode: null, outlets: [] },
    });
    const plan = planRequest(TOPIC_TREE, r, LANGUAGES.fr, null);
    const news = Array.from({ length: 12 }, (_, i) => d1Story(i + 1));
    const { response } = buildResponse(TOPIC_TREE, r, plan, d1Pool(), news, null);
    const a = withOfficialItems(TOPIC_TREE, response, Array.from({ length: 5 }, (_, i) => d1Official(i, level)), r);
    const d = withDiscoverItems(TOPIC_TREE, a, [1, 2, 3].map(d1Discover), r, plan.quotas);
    const out = withReverseItems(d, Array.from({ length: 20 }, (_, i) => d1Reverse(i)), r, plan.quotas);
    const n = countBy(out.items);
    assertEquals(out.items.length, 30, level);
    assertEquals(n.news, plan.quotas.news, `${level}: the planned news quota survives`);
    assertEquals(n.official, 1, level);
    assertEquals(n.discover, 1, level);
    assert((n.reverse ?? 0) > 0, level);
    assert((n.search ?? 0) >= 1 && (n.vocab ?? 0) >= 1, `${level}: search and vocab are never cut from the tail`);
    assertEquals(n.follows, plan.quotas.follows, `${level}: follows keep their quota`);
    assert((n.interest ?? 0) >= 1, `${level}: interest gives its slack, not every slot`);
    assertEquals(new Set(out.items.map((i) => i.id)).size, 30);
    assertEquals(feedV2ResponseProblems(out), []);
    assertEquals(sum(out.countsBySource), 30);
    const props = new Map(out.items.map((i) => [i.origin.source, i.origin.propensity]));
    const total = [...props.values()].reduce((s, x) => s + x, 0);
    assert(Math.abs(total - 1) < 0.011, `propensities sum to ${total}`);
  }
});

Deno.test("D4: a story ranked in two news buckets takes one slot; the bucket goes on to its next story", () => {
  const r = request("fr", {
    level: "B1", limit: 40, kinds: ["short", "clip", "news"], starter: false,
    news: { intl: 1, country: 1, interests: 0, countryCode: "FR", outlets: [] },
  });
  const rows = [
    d1Story(1, { bucket: "country" }), d1Story(2, { bucket: "country" }), d1Story(3, { bucket: "country" }),
    d1Story(1), d1Story(4), d1Story(5), d1Story(6), d1Story(7),
  ];
  const { servable } = servableNews(TOPIC_TREE, r, { newsSlots: { country: 3, interests: 0, intl: 3 } }, rows);
  assertEquals(servable.map((x) => Number(x.original_id.slice(-2))), [1, 2, 3, 4, 5, 6]);
  // The same in the whole response: as many distinct stories as the news quota.
  const plan = planRequest(TOPIC_TREE, r, LANGUAGES.fr, null);
  const { response } = buildResponse(TOPIC_TREE, r, plan, d1Pool(), rows, null);
  const ids = response.items.filter((i) => i.kind === "news").map((i) => i.news!.storyId);
  assertEquals(ids.length, plan.quotas.news);
  assertEquals(new Set(ids).size, ids.length);
});

Deno.test("D5: a story refused at serve time (no link, outlet named, no outlet) is replaced by the next one; versionless ones are queued", () => {
  const r = request("fr", {
    level: "A2", limit: 20, kinds: ["news"], starter: false,
    news: { intl: 1, country: 0, interests: 0, countryCode: null, outlets: [] },
  });
  const plan = planRequest(TOPIC_TREE, r, LANGUAGES.fr, null);
  assertEquals(plan.quotas.news, 20);
  const rows = Array.from({ length: 32 }, (_, i) => d1Story(i + 1));
  rows[0] = d1Story(1, { version_paragraphs: ["As Outlet 1 reports, placeholder."] });
  rows[1] = d1Story(2, { url: null });
  rows[2] = d1Story(3, { outlet_name: null, outlet_id: null });
  rows[3] = d1Story(4, { version_headline: null, version_paragraphs: null });
  const { response, missingVersions } = buildResponse(TOPIC_TREE, r, plan, [], rows, null);
  assertEquals(response.items.length, 20, "the page is full");
  assertEquals(response.items[0].news!.storyId, rows[4].original_id);
  assertEquals(missingVersions, [rows[3].original_id]);
  // Too few servable stories in a bucket: the other buckets' rows fill the news slots.
  const spill = servableNews(TOPIC_TREE, r, { newsSlots: { country: 2, interests: 0, intl: 2 } }, [
    d1Story(1, { bucket: "country", url: null }), d1Story(2, { bucket: "country" }), d1Story(3), d1Story(4), d1Story(5),
  ]);
  assertEquals(spill.servable.map((x) => Number(x.original_id.slice(-2))), [2, 3, 4, 5]);
});

Deno.test("D6: a disliked child is never nominated under its liked parent; a session dislike beats a profile weight", () => {
  const parent = 1201;
  const kids = childrenOf(TOPIC_TREE, parent);
  assert(kids.length > 1, "the fixture parent has children");
  const child = kids[0];
  const base = { follows: { channels: [], outlets: [], topics: [] }, blocked: { topics: [], creators: [] }, profileTopics: [], domainSamples: {} };
  const liked = request("fr", { ...base, topics: [{ id: parent, a: 0.9 }, { id: child, a: -1 }] });
  const plan = planRequest(TOPIC_TREE, liked, LANGUAGES.fr, null);
  const interest = plan.params.interest.map((t) => t.id);
  assert(interest.includes(parent), "the liked parent is nominated");
  assert(interest.includes(kids[1]), "its other children still are");
  for (const id of [child, ...descendantsOf(TOPIC_TREE, child)]) assert(!interest.includes(id), `disliked ${id} is not nominated`);
  assert(!plan.params.adjacent.includes(child) && !plan.params.explore.includes(child));
  assert(!plan.news || !plan.news.interestTopics.includes(child), "nor used to pick news");
  // A session dislike vetoes the declared interest, on the node and below it.
  const vetoed = request("fr", { ...base, topics: [{ id: parent, a: -0.9 }], profileTopics: [{ id: parent, w: 0.6 }, { id: child, w: 0.6 }] });
  assertEquals(sampleTopics(TOPIC_TREE, vetoed, 1), []);
  // Without a dislike the profile weight still counts.
  const kept = request("fr", { ...base, topics: [], profileTopics: [{ id: parent, w: 0.6 }] });
  assertEquals(sampleTopics(TOPIC_TREE, kept, 1), [{ id: parent, a: 0.6 }]);
  // The nearest explicit affinity decides: a liked niche under a disliked topic stays liked.
  const aff = new Map([[parent, -0.9], [child, 0.8]]);
  assertEquals(isDisliked(TOPIC_TREE, child, aff), false);
  assertEquals(isDisliked(TOPIC_TREE, parent, aff), true);
  assertEquals(isDisliked(TOPIC_TREE, kids[1], aff), true);
  const niche = request("fr", { ...base, topics: [{ id: parent, a: -0.9 }, { id: child, a: 0.8 }] });
  assertEquals(sampleTopics(TOPIC_TREE, niche, 1).map((t) => t.id), [child]);
  assert(planRequest(TOPIC_TREE, niche, LANGUAGES.fr, null).params.interest.some((t) => t.id === child));
});

Deno.test("D18: exclude is in priority order (held, then newest seen); the cap keeps the first maxExclude ids", () => {
  const ids = Array.from({ length: CONFIG.feedV2.maxExclude + 50 }, (_, i) => `yt:${String(i).padStart(11, "0")}`);
  const v = request("fr", { exclude: ids });
  assertEquals(v.exclude.length, CONFIG.feedV2.maxExclude);
  assertEquals(v.exclude[0], ids[0], "the newest (first) ids are kept");
  assertEquals(v.exclude.at(-1), ids[CONFIG.feedV2.maxExclude - 1]);
});

Deno.test("D16: news and discover candidates treat a story seen at any level as seen (migration 0070)", () => {
  const sql = Deno.readTextFileSync(new URL("../../../migrations/0070_news_seen_any_level.sql", import.meta.url));
  for (const fn of ["news_candidates_v2", "discover_candidates_v2"]) {
    const at = sql.indexOf(`create or replace function public.${fn}(p jsonb)`);
    assert(at >= 0, `${fn} is re-created`);
    const body = sql.slice(at, sql.indexOf("$$;", at));
    assert(body.includes("starts_with(s.item_id, 'news:' || o.id::text || ':' || prm.language || ':')"), `${fn} matches the level-free prefix`);
    assert(!body.includes("':' || prm.level\n"), `${fn} no longer matches one level only`);
  }
});
