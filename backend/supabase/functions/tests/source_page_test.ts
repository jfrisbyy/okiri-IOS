// Wave 5, source pages (pass 3 notes, 8 December 2026: "Source pages", "Moments inside episodes", "On demand,
// not mirrored", "Every source gets a page; only checked content shows"): the request, the level order, the
// layout by source kind, moments as chapters, the on-demand uploads' checks and cache, the first play, the
// handler over fakes (signed out, caps, the YouTube reserve), and the captions reuse that keeps paid work to
// once per video. French and the synthetic "xx" (FE-21). Titles are placeholders, never target-language text.

import { deepStrictEqual as assertEquals, ok as assert } from "node:assert/strict";
import { CONFIG, SOURCE_PAGE_CONFIG } from "../_shared/config.ts";
import type { CefrBand, Config } from "../_shared/config.ts";
import type { AnonLimiter } from "../_shared/anon_limits.ts";
import { feedV2ItemProblems } from "../_shared/feed_v2_contract.ts";
import type { NewsCandidateRow } from "../_shared/feed_v2_select.ts";
import type { DiscoverCandidateRow } from "../_shared/first_open.ts";
import type { OfficialCandidateRow } from "../_shared/official_accounts.ts";
import {
  bandRank, coverTopics, easeDistance, episodeSections, fetchPlan, inferLayout, isFresh, judgeUpload, levelRange, mergeEpisodes,
  mergeUploads, parsePlayRequest, parseSourcePageRequest, playDecision, poolEpisode, profileFrom, sourcePageReserveLeft,
  uploadContext, uploadEpisode,
} from "../_shared/source_page.ts";
import type { SourceEpisode, SourcePageCacheRow, SourcePageResponse, SourceVideoRow } from "../_shared/source_page.ts";
import { accountOf, handleSourcePage, officialRefs, PLAY_COUNTER } from "../_shared/source_page_handler.ts";
import type { ChannelInfo, SourcePageDeps } from "../_shared/source_page_handler.ts";
import { sourceCursorKey } from "../_shared/source_page_cursor.ts";
import { storedTranscript } from "../_shared/captions_reuse.ts";
import { TOPIC_TREE } from "../_shared/topics.ts";
import type { VideoRow, YTVideoItem } from "../_shared/types.ts";
import { configWithXx, languageRuns } from "./support/synthetic_language.ts";

const CH = "UC" + "a".repeat(22);
const CH2 = "UC" + "b".repeat(22);
const INSTALL = "11111111-2222-4333-8444-555555555555";
const NOW = new Date("2026-12-08T12:00:00Z");
const REFS = officialRefs();

const vid = (n: number) => `vid${String(n).padStart(8, "0")}`;

function upload(n: number, opts: Partial<{
  lang: string; seconds: number; kids: boolean; age: boolean; embeddable: boolean; views: number; category: string;
  published: string; allowed: string[]; blocked: string[]; channel: string; privacy: string;
}> = {}): YTVideoItem {
  const s = opts.seconds ?? 60;
  return {
    id: vid(n),
    snippet: {
      title: `Upload ${n}`, channelId: opts.channel ?? CH, channelTitle: "Channel", categoryId: opts.category ?? "24",
      defaultAudioLanguage: opts.lang ?? "fr", publishedAt: opts.published ?? `2026-12-0${(n % 7) + 1}T10:00:00Z`,
      liveBroadcastContent: "none",
    },
    contentDetails: {
      duration: `PT${Math.floor(s / 60)}M${s % 60}S`,
      ...(opts.age ? { contentRating: { ytRating: "ytAgeRestricted" } } : {}),
      ...(opts.allowed || opts.blocked ? { regionRestriction: { allowed: opts.allowed, blocked: opts.blocked } } : {}),
    },
    statistics: { viewCount: String(opts.views ?? 1000 * n) },
    status: { embeddable: opts.embeddable ?? true, privacyStatus: opts.privacy ?? "public", madeForKids: opts.kids ?? false },
  };
}

function poolRow(n: number, _language: string, opts: Partial<SourceVideoRow> = {}): SourceVideoRow {
  return {
    id: vid(n), kind: "clip", topic: "entertainment", title: `Pool ${n}`, channel_id: CH, channel_title: "Channel",
    duration_seconds: 1200, thumbnail_url: null, published_at: `2026-11-${String(10 + n).padStart(2, "0")}T10:00:00Z`,
    view_count: 500 * n, audio_match: "target", requires_target_transcript: false, clip_start: 100, clip_end: 160,
    estimated_band: "A2", difficulty_score: 0.3, words_per_second: 2.1, starter_band: null, learner_friendly: false,
    topics: [], pool_status: "ready", pool_role: "target",
    ...opts,
  };
}

class MemoryLimiter implements AnonLimiter {
  counts = new Map<string, number>();
  calls: string[] = [];
  consume(subject: string, service: string, windowStart: string, secs: number, cap: number): Promise<boolean> {
    this.calls.push(service);
    const key = `${subject}|${service}|${windowStart}|${secs}`;
    const n = this.counts.get(key) ?? 0;
    if (n >= cap) return Promise.resolve(false);
    this.counts.set(key, n + 1);
    return Promise.resolve(true);
  }
}

interface Fake {
  deps: SourcePageDeps;
  stored: SourcePageCacheRow[];
  reserved: number[];
  added: VideoRow[];
  played: string[];
  queued: string[][];
  ytCalls: string[];
  limiter: MemoryLimiter;
}

function fixtureCatalogue<T extends { published_at: string | null }>(
  rows: T[], p: Record<string, unknown>, wireId: (row: T) => string, prefix = "",
): T[] {
  if (p.catalogue !== true) return rows;
  const after = p.after as { id: string; publishedAt: string | null } | undefined;
  const when = (value: string | null) => value === null ? "" : value;
  return rows.filter((row) => (!p.entryId || p.entryId === wireId(row)) && (!after ||
    when(row.published_at) < when(after.publishedAt) ||
    (when(row.published_at) === when(after.publishedAt) && prefix + wireId(row) > after.id)))
    .sort((a, b) => when(b.published_at).localeCompare(when(a.published_at)) || wireId(a).localeCompare(wireId(b)))
    .slice(0, Number(p.limit));
}

function fixtureArticles<T extends NewsCandidateRow | DiscoverCandidateRow>(rows: T[], p: Record<string, unknown>): T[] {
  const candidates = p.catalogue === true ? rows.filter((row) =>
    Boolean(row.version_headline && row.version_paragraphs?.length) !== (p.pending === true)) : rows;
  return fixtureCatalogue(candidates, p, (row) => `news:${row.original_id}:${p.language}:${p.level}`, "article:");
}

function fake(cfg: Config, over: Partial<{
  channel: ChannelInfo | null; pool: SourceVideoRow[]; cache: SourcePageCacheRow | null; uploads: YTVideoItem[];
  reserve: boolean; inPool: string[]; excluded: string[]; news: NewsCandidateRow[]; official: OfficialCandidateRow[];
  discover: DiscoverCandidateRow[]; youtube: boolean; dailyOk: boolean;
}> = {}): Fake {
  const f: Fake = { stored: [], reserved: [], added: [], played: [], queued: [], ytCalls: [], limiter: new MemoryLimiter(), deps: null as unknown as SourcePageDeps };
  let cache = over.cache ?? null;
  const uploads = over.uploads ?? [];
  f.deps = {
    cfg,
    page: SOURCE_PAGE_CONFIG,
    tree: TOPIC_TREE,
    now: () => NOW,
    channel: () => Promise.resolve(over.channel === undefined ? { status: "approved", language: "fr", title: "Channel", subscriber_count: 1234, description: null } : over.channel),
    poolVideos: (p) => Promise.resolve(fixtureCatalogue(over.pool ?? [], p, (row) => row.id)),
    exclusions: (ids) => Promise.resolve(new Set(ids.filter((id) => (over.excluded ?? []).includes(id)))),
    newsItems: (p) => Promise.resolve(fixtureArticles(over.news ?? [], p)),
    officialItems: (p) => Promise.resolve(fixtureCatalogue(over.official ?? [], p, (row) => row.video_id, "episode:")),
    discoverItems: (p) => Promise.resolve(fixtureArticles(over.discover ?? [], p)),
    queueVersions: (_l, _lv, ids) => {
      f.queued.push(ids);
      return Promise.resolve();
    },
    cached: () => Promise.resolve(cache),
    store: (row) => {
      f.stored.push(row);
      cache = row;
      return Promise.resolve();
    },
    youtube: over.youtube === false ? null : {
      channel: (id) => {
        f.ytCalls.push(`channel:${id}`);
        return Promise.resolve({ ok: true, value: { snippet: { title: "Fetched name", thumbnails: { high: { url: "https://yt3.example/p.jpg" } } }, statistics: { subscriberCount: "5000" } } });
      },
      uploads: (playlist, token) => {
        f.ytCalls.push(`uploads:${playlist}:${token ?? ""}`);
        return Promise.resolve({ ok: true, value: { ids: uploads.map((u) => u.id!), next: token ? null : "NEXT" } });
      },
      videos: (ids) => {
        f.ytCalls.push(`videos:${ids.length}`);
        return Promise.resolve({ ok: true, value: uploads.filter((u) => ids.includes(u.id!)) });
      },
    },
    reserveUnits: (units) => {
      if (over.reserve === false) return Promise.resolve(false);
      f.reserved.push(units);
      return Promise.resolve(true);
    },
    consumeDaily: () => Promise.resolve(over.dailyOk ?? true),
    limiter: f.limiter,
    ipSalt: "test",
    cursorKey: () => sourceCursorKey("synthetic-source-cursor-key"),
    inPool: (id) => Promise.resolve((over.inPool ?? []).includes(id)),
    addToPool: (row) => {
      f.added.push(row);
      return Promise.resolve(true);
    },
    markPlayed: (id) => {
      f.played.push(id);
      return Promise.resolve();
    },
  };
  return f;
}

function get(query: string, install = true): Request {
  const headers: Record<string, string> = { "x-forwarded-for": "203.0.113.7" };
  if (install) headers["x-okiri-install"] = INSTALL;
  return new Request(`https://x.example/functions/v1/source?${query}`, { headers });
}

function play(body: unknown, install = true): Request {
  const headers: Record<string, string> = { "content-type": "application/json", "x-forwarded-for": "203.0.113.7" };
  if (install) headers["x-okiri-install"] = INSTALL;
  return new Request("https://x.example/functions/v1/source", { method: "POST", headers, body: JSON.stringify(body) });
}

function freshCache(items: YTVideoItem[], fetchedAt = "2026-12-08T06:00:00Z", next: string | null = "NEXT"): SourcePageCacheRow {
  return { kind: "video", source_id: CH, profile: { title: "Cached name", pictureUrl: null, subscriberCount: 42, description: null }, uploads: items, next_page_token: next, fetched_at: fetchedAt };
}

const channelV2 = `kind=video&id=${CH}&lang=fr&pageVersion=2`;

Deno.test("source v2: a capped store walks tied and null-dated pool rows before proven provider exhaustion", async () => {
  const sameTime = "2026-12-07T10:00:00.000002Z";
  const f = fake(CONFIG, {
    pool: [poolRow(3, "fr", { published_at: null }), poolRow(2, "fr", { published_at: sameTime }),
      poolRow(1, "fr", { published_at: sameTime })],
    cache: freshCache([], undefined, null), youtube: false,
  });
  const reads: Record<string, unknown>[] = [];
  const read = f.deps.poolVideos;
  f.deps.poolVideos = (p) => {
    reads.push(p);
    return read(p);
  };
  f.deps.page = { ...SOURCE_PAGE_CONFIG, latestCount: 1, maxPoolVideos: 2 };
  const first = await page(await handleSourcePage(get(channelV2), f.deps));
  assert(first.pagination?.state === "more");
  const second = await page(await handleSourcePage(get(`${channelV2}&cursor=${first.pagination.cursor}`), f.deps));
  assert(second.pagination?.state === "more");
  const third = await page(await handleSourcePage(get(`${channelV2}&cursor=${second.pagination.cursor}`), f.deps));
  assertEquals([first, second, third].flatMap((payload) => payload.episodes.map((episode) => episode.videoId)), [vid(1), vid(2), vid(3)]);
  assertEquals(third.pagination, { state: "end" });
  assertEquals(reads.map((params) => [params.limit, params.after]), [
    [2, undefined], [2, { id: vid(1), publishedAt: sameTime }], [2, { id: vid(2), publishedAt: sameTime }],
  ]);
});

Deno.test("source v2: overlapping provider pages produce a retryable scoped delta and preserve both chapters", async () => {
  const withdrawn: string[] = [];
  const f = fake(configWithXx(), {
    pool: [poolRow(1, "fr", { clip_start: 12, clip_end: 37 }), poolRow(1, "fr", { clip_start: 49, clip_end: 95 })],
    cache: freshCache([upload(1), upload(2)]), uploads: [upload(1), upload(2), upload(3), upload(4)], excluded: withdrawn,
  });
  let viewer = "viewer-A";
  f.deps.viewer = () => Promise.resolve(viewer);
  const first = await page(await handleSourcePage(get(channelV2), f.deps));
  assertEquals(first.v, 1);
  assertEquals(first.followHandle, { kind: "channel", ref: CH });
  assertEquals(first.episodes.map((episode) => episode.videoId).sort(), [vid(1), vid(2)]);
  assertEquals(first.episodes.find((episode) => episode.videoId === vid(1))?.moments.map((moment) => moment.start), [12, 49]);
  assert(first.pagination?.state === "more");
  const token = first.pagination.cursor;
  const nextURL = `${channelV2}&cursor=${token}`;
  assert(!JSON.stringify(first).includes('"NEXT"'));
  for (const mismatch of [nextURL.replace(CH, CH2), nextURL.replace("lang=fr", "lang=xx"), `${nextURL}&country=CA`,
    `${nextURL}&scope=personal`, `${nextURL}&workspaceId=personal`]) {
    const rejected = await handleSourcePage(get(mismatch), f.deps);
    assertEquals(rejected.status, 400);
    assertEquals(await rejected.json(), { status: "invalid_cursor" });
  }
  viewer = "viewer-B";
  assertEquals((await handleSourcePage(get(nextURL), f.deps)).status, 400);
  viewer = "viewer-A";
  const provider = f.deps.youtube;
  f.deps.youtube = null;
  const unavailable = await page(await handleSourcePage(get(nextURL), f.deps));
  assertEquals(unavailable.episodes, []);
  assertEquals(unavailable.pagination, { state: "unavailable", cursor: token });
  withdrawn.push(vid(4));
  f.deps.youtube = provider;
  const next = await page(await handleSourcePage(get(nextURL), f.deps));
  assertEquals(next.episodes.map((episode) => episode.videoId), [vid(3)]);
  assertEquals(next.pagination, { state: "end" });
  const repeat = await page(await handleSourcePage(get(nextURL), f.deps));
  assertEquals(repeat, next);
  const cachedEntry = get(`${channelV2}&entryId=episode:${vid(2)}`);
  assertEquals((await handleSourcePage(cachedEntry, f.deps)).status, 200);
  withdrawn.push(vid(2));
  assertEquals((await handleSourcePage(cachedEntry, f.deps)).status, 404);
  assertEquals(f.ytCalls.length, 2, "one provider page and one details call");
});

Deno.test("source v2: a known singleton ends while unavailable cache never supplies stale uploads", async () => {
  const f = fake(CONFIG, { pool: [poolRow(1, "fr")], cache: freshCache([], undefined, null), youtube: false });
  const singleton = await page(await handleSourcePage(get(channelV2), f.deps));
  assertEquals(singleton.episodes.map((episode) => episode.videoId), [vid(1)]);
  assertEquals(singleton.pagination, { state: "end" });
  f.deps.cached = () => Promise.resolve(freshCache([upload(2)], "2026-12-05T06:00:00Z"));
  const stale = await page(await handleSourcePage(get(channelV2), f.deps));
  assertEquals(stale.episodes.map((episode) => episode.videoId), [vid(1)]);
  assertEquals(stale.uploads, "stale");
  assertEquals(stale.pagination, { state: "unavailable" });
});

Deno.test("source v2: class reads and first plays fail closed before catalogue or provider ports", async () => {
  const f = fake(CONFIG, { cache: freshCache([upload(1)]), inPool: [vid(1)] });
  f.deps.channel = () => { throw new Error("unexpected catalogue"); };
  f.deps.inPool = () => { throw new Error("unexpected pool lookup"); };
  for (const suffix of ["&scope=class&classId=class-A", "&scope=class&classId=class-B", "&scope=public&class_id=class-A",
    "&workspaceId=a0000000-0000-4000-8000-00000000000a", "&workspaceId=personal&workspaceId=a0000000-0000-4000-8000-00000000000b"]) {
    assertEquals((await handleSourcePage(get(channelV2 + suffix), f.deps)).status, 403);
  }
  for (const explicitClass of [{ scope: "class" }, { scope: { kind: "class", id: "class-A" } }, { classId: "class-B" },
    { workspaceId: "a0000000-0000-4000-8000-00000000000a" }]) {
    const response = await handleSourcePage(play({ action: "play", videoId: vid(1), channelId: CH, language: "fr", ...explicitClass }), f.deps);
    assertEquals(response.status, 403);
  }
  assertEquals(f.limiter.calls, []);
  assertEquals(f.ytCalls, []);
});

Deno.test("source v2: entry checks validate a fresh upload and exact moment, without fetching or writing", async () => {
  const item = poolRow(1, "fr", { clip_start: 49, clip_end: 95 });
  const f = fake(CONFIG, {
    pool: [item], cache: freshCache([upload(2), upload(3), upload(4, { privacy: "unlisted" }), upload(5, { privacy: "private" }),
      upload(6, { channel: CH2 })]),
    excluded: [vid(3)],
  });
  const moment = `${channelV2}&entryId=episode:${vid(1)}&start=49&end=95`;
  const results = await Promise.all([
    handleSourcePage(get(moment), f.deps),
    handleSourcePage(get(moment.replace("start=49", "start=50")), f.deps),
    handleSourcePage(get(`${channelV2}&entryId=episode:${vid(2)}`), f.deps),
    handleSourcePage(get(`${channelV2}&entryId=episode:${vid(3)}`), f.deps),
    handleSourcePage(get(`${channelV2}&entryId=episode:${vid(4)}`), f.deps),
    handleSourcePage(get(`${channelV2}&entryId=episode:${vid(5)}`), f.deps),
    handleSourcePage(get(`${channelV2}&entryId=episode:${vid(6)}`), f.deps),
  ]);
  assertEquals(results.map((response) => response.status), [200, 404, 200, 404, 404, 404, 404]);
  assertEquals(await results[0].json(), { status: "available" });
  f.deps.poolVideos = () => Promise.resolve([]);
  assertEquals((await handleSourcePage(get(moment), f.deps)).status, 404);
  assertEquals(f.ytCalls, []);
  assertEquals(f.stored, []);
});

// MARK: - Request

Deno.test("source page: the request is checked by kind (channel id, outlet domain, official ref)", () => {
  const ok = parseSourcePageRequest(new URLSearchParams(`kind=video&id=${CH}&lang=fr&level=b1&native=en&country=fr&more=1`), CONFIG, REFS);
  assert(ok.ok);
  if (ok.ok) {
    assertEquals(ok.value, { kind: "video", id: CH, language: "fr", level: "B1", native: "en", country: "FR", more: true });
  }
  assert(!parseSourcePageRequest(new URLSearchParams("kind=video&id=nope&lang=fr"), CONFIG, REFS).ok);
  assert(parseSourcePageRequest(new URLSearchParams("kind=news&id=LeMonde.fr&lang=fr"), CONFIG, REFS).ok);
  assert(!parseSourcePageRequest(new URLSearchParams("kind=news&id=okiri.app&lang=fr"), CONFIG, REFS).ok, "an official ref is not an outlet");
  assert(parseSourcePageRequest(new URLSearchParams("kind=official&id=news.okiri.app&lang=fr"), CONFIG, REFS).ok);
  assert(!parseSourcePageRequest(new URLSearchParams("kind=story&id=evil.example&lang=fr"), CONFIG, REFS).ok);
  assert(!parseSourcePageRequest(new URLSearchParams(`kind=video&id=${CH}&lang=zz`), CONFIG, REFS).ok);
  assert(!parseSourcePageRequest(new URLSearchParams(`kind=video&id=${CH}&level=Z9`), CONFIG, REFS).ok);
  const news = parseSourcePageRequest(new URLSearchParams("kind=news&id=lemonde.fr&lang=fr&more=1&native=fr"), CONFIG, REFS);
  assert(news.ok && !news.value.more && news.value.native === null, "more is for channels; native equal to target is dropped");
  assertEquals(accountOf("stories.okiri.app"), "stories");
  assertEquals(accountOf("elsewhere.example"), null);
});

Deno.test("source page: a first play names a video, its channel and a configured language", () => {
  assert(parsePlayRequest({ action: "play", videoId: vid(1), channelId: CH, language: "fr" }, CONFIG).ok);
  assert(!parsePlayRequest({ action: "open", videoId: vid(1), channelId: CH }, CONFIG).ok);
  assert(!parsePlayRequest({ action: "play", videoId: "short", channelId: CH }, CONFIG).ok);
  assert(!parsePlayRequest({ action: "play", videoId: vid(1), channelId: "x" }, CONFIG).ok);
  assert(!parsePlayRequest([], CONFIG).ok);
});

// MARK: - Levels and order

Deno.test("source page: ease distance prefers the learner's band, then one below, then one above", () => {
  assertEquals(easeDistance("A2", "A2"), 0);
  assertEquals(easeDistance("A1", "A2"), 1);
  assertEquals(easeDistance("B1", "A2"), 1.5);
  assertEquals(easeDistance("B2", "A2"), 3);
  assertEquals(bandRank(null), 0);
});

Deno.test("source page: the level range is the central share of levelled items ('mostly A2–B1')", () => {
  assertEquals(levelRange([]), null);
  assertEquals(levelRange([null, null]), null);
  assertEquals(levelRange(["B1"]), { low: "B1", high: "B1" });
  const bands: (CefrBand | null)[] = ["A1", "A2", "A2", "A2", "B1", "B1", "B1", "B1", "A2", "C2", null];
  assertEquals(levelRange(bands), { low: "A2", high: "B1" });
  assertEquals(levelRange(bands, 1), { low: "A1", high: "C2" });
});

Deno.test("source page: 'Easy for you' leads, then Latest and Popular; unlevelled items are never 'easy'", () => {
  const eps: SourceEpisode[] = [
    poolEpisode(poolRow(1, "fr", { estimated_band: "B2", view_count: 10 }), null),
    poolEpisode(poolRow(2, "fr", { estimated_band: "A2", view_count: 5 }), null),
    poolEpisode(poolRow(3, "fr", { estimated_band: "B1", view_count: 99 }), null),
    poolEpisode(poolRow(4, "fr", { estimated_band: "A1", view_count: 1 }), null),
    uploadEpisode(judgeOk(upload(9, { views: 1_000_000 }), "fr")),
  ];
  const sections = episodeSections(eps, "A2");
  assertEquals(sections.map((s) => s.id), ["easy", "latest", "popular"]);
  assertEquals(sections[0].ids, [vid(2), vid(4), vid(3)], "own band, then one below (1), then one above (1.5); B2 is too far");
  assertEquals(sections[2].ids[0], vid(9), "popular by views, unprocessed uploads included");
  assert(!sections[0].ids.includes(vid(9)), "level appears after first watch: never in 'easy'");
});

Deno.test("source page: our moments are chapters of the full video; Shorts have none; reverse videos carry no level", () => {
  const ep = poolEpisode(poolRow(1, "fr"), null);
  assertEquals(ep.moments, [{ start: 100, end: 160, level: "A2" }]);
  assertEquals(ep.durationSeconds, 1200);
  assertEquals(poolEpisode(poolRow(2, "fr", { kind: "short", duration_seconds: 40, clip_start: null, clip_end: null }), null).moments, []);
  const pending = poolEpisode(poolRow(3, "fr", { estimated_band: null, pool_status: "candidate" }), null);
  assert(pending.levelPending && pending.inPool);
  const rev = poolEpisode(poolRow(4, "fr", { pool_role: "reverse" }), null);
  assert(rev.reverse && rev.level === null && !rev.levelPending);
});

Deno.test("source page: the layout follows the kind of source", () => {
  const short = (n: number) => uploadEpisode(judgeOk(upload(n, { seconds: 40 }), "fr"));
  const long = (n: number, s: number, category = "24") => uploadEpisode(judgeOk(upload(n, { seconds: s, category }), "fr"));
  assertEquals(inferLayout("video", [short(1), short(2), short(3), long(4, 600)], 0), "shorts");
  assertEquals(inferLayout("video", [long(1, 300, "10"), long(2, 400, "10"), long(3, 500)], 0), "music");
  assertEquals(inferLayout("video", [long(1, 3600), long(2, 2400), long(3, 600)], 0), "podcast");
  assertEquals(inferLayout("video", [long(1, 600), long(2, 900)], 0), "shows");
  assertEquals(inferLayout("video", [], 0), "shows");
  assertEquals(inferLayout("news", [], 5), "news");
  assertEquals(inferLayout("story", [], 5), "articles");
  assertEquals(inferLayout("official", [long(1, 600)], 5), "articles");
  assertEquals(coverTopics(["music", "sports", "music", null, "film", "sports", "music"]), ["music", "sports", "film"]);
});

// MARK: - On-demand uploads

function judgeOk(item: YTVideoItem, language: string): VideoRow {
  const ctx = uploadContext(language, CH, "approved", language, CONFIG, NOW);
  const out = judgeUpload(item, ctx, null, new Set());
  if (!out.ok) throw new Error(`not admitted: ${out.reason}`);
  return out.row;
}

for (const { code, cfg } of languageRuns()) {
  Deno.test(`source page (${code}): uploads pass the feed's own checks for the target language and country`, () => {
    const ctx = uploadContext(code, CH, "pending", null, cfg, NOW);
    const judge = (item: YTVideoItem, country: string | null = null, excluded: string[] = []) =>
      judgeUpload(item, ctx, country, new Set(excluded));
    assert(judge(upload(1, { lang: code })).ok);
    assertEquals((judge(upload(2, { lang: code, kids: true })) as { reason: string }).reason, "made_for_kids");
    assertEquals((judge(upload(3, { lang: code, age: true })) as { reason: string }).reason, "age_restricted");
    assertEquals((judge(upload(4, { lang: code, embeddable: false })) as { reason: string }).reason, "not_embeddable");
    assert(!judge(upload(5, { lang: code === "fr" ? "en" : "fr" })).ok, "another language's audio is not this page's");
    assertEquals((judge(upload(6, { lang: code, blocked: ["DE"] }), "DE") as { reason: string }).reason, "region");
    assert(judge(upload(6, { lang: code, blocked: ["DE"] }), "FR").ok);
    assertEquals((judge(upload(7, { lang: code }), null, [vid(7)]) as { reason: string }).reason, "excluded");
    assertEquals((judge(upload(8, { lang: code, seconds: 200 })) as { reason: string }).reason, "between_bands");
    const rejected = uploadContext(code, CH, "rejected", code, cfg, NOW);
    assertEquals((judgeUpload(upload(9, { lang: code }), rejected, null, new Set()) as { reason: string }).reason, "channel_rejected");
  });
}

Deno.test("source page: cached 24 h, refreshed when stale, more on scroll while a next page exists", () => {
  const fresh = freshCache([upload(1)]);
  assert(isFresh(fresh, NOW));
  assert(!isFresh(freshCache([], "2026-12-07T11:00:00Z"), NOW));
  assert(!isFresh(null, NOW));
  assertEquals(fetchPlan(null, false, NOW).kind, "refresh");
  assertEquals(fetchPlan(fresh, false, NOW), { kind: "none" });
  assertEquals(fetchPlan(fresh, true, NOW), { kind: "more", units: SOURCE_PAGE_CONFIG.unitsPerMore, pageToken: "NEXT" });
  assertEquals(fetchPlan(freshCache([upload(1)], undefined, null), true, NOW), { kind: "none" });
  const merged = mergeUploads([upload(3), upload(1)], [upload(1), upload(2)], false);
  assertEquals(merged.map((u) => u.id), [vid(3), vid(1), vid(2)]);
  assertEquals(mergeUploads([upload(3)], [upload(1)], true).map((u) => u.id), [vid(1), vid(3)]);
  assertEquals(mergeUploads([upload(1), upload(2), upload(3)], [], false, 2).length, 2);
  assertEquals(profileFrom({ snippet: { title: " Name ", thumbnails: { default: { url: "http://insecure" } } }, statistics: { hiddenSubscriberCount: true, subscriberCount: "9" } }),
    { title: "Name", pictureUrl: null, subscriberCount: null, description: null });
  assertEquals(sourcePageReserveLeft({}), SOURCE_PAGE_CONFIG.dailyYouTubeUnits);
  assertEquals(sourcePageReserveLeft({ source_page: SOURCE_PAGE_CONFIG.dailyYouTubeUnits + 5 }), 0);
});

Deno.test("source page: the first play adds a checked upload to the pool, never an unknown or failing one", () => {
  const ctx = uploadContext("fr", CH, "approved", "fr", CONFIG, NOW);
  assertEquals(playDecision(vid(1), true, null, ctx, new Set()).kind, "in_pool");
  assertEquals(playDecision(vid(1), false, null, ctx, new Set()), { kind: "refused", reason: "not_on_page" });
  const cache = freshCache([upload(1), upload(2, { kids: true })]);
  const add = playDecision(vid(1), false, cache, ctx, new Set());
  assert(add.kind === "add" && add.row.source === "channel" && add.row.source_ref === CH && add.row.language === "fr");
  assertEquals(playDecision(vid(2), false, cache, ctx, new Set()), { kind: "refused", reason: "made_for_kids" });
  assertEquals(playDecision(vid(1), false, cache, ctx, new Set([vid(1)])), { kind: "refused", reason: "excluded" });
});

Deno.test("source page: merged episodes keep the pool's version and are newest first", () => {
  const pool = [poolEpisode(poolRow(1, "fr", { published_at: "2026-12-01T00:00:00Z" }), null)];
  const ups = [uploadEpisode(judgeOk(upload(1), "fr")), uploadEpisode(judgeOk(upload(2, { published: "2026-12-05T00:00:00Z" }), "fr"))];
  const merged = mergeEpisodes(pool, ups);
  assertEquals(merged.map((e) => e.videoId), [vid(2), vid(1)]);
  assert(merged[1].inPool, "the pool's episode wins");
});

// MARK: - Handler

async function page(res: Response): Promise<SourcePageResponse> {
  assertEquals(res.status, 200);
  return await res.json() as SourcePageResponse;
}

for (const { code, cfg } of languageRuns()) {
  Deno.test(`source handler (${code}): a channel page serves checked pool videos and fresh uploads, signed out`, async () => {
    const f = fake(cfg, {
      channel: { status: "approved", language: code, title: "Channel", subscriber_count: 1234, description: null },
      pool: [poolRow(1, code), poolRow(2, code, { kind: "short", duration_seconds: 40, clip_start: null, clip_end: null, estimated_band: "A1" })],
      cache: freshCache([upload(3, { lang: code }), upload(4, { lang: code, kids: true }), upload(1, { lang: code })]),
    });
    const body = await page(await handleSourcePage(get(`kind=video&id=${CH}&lang=${code}&level=A2`), f.deps));
    assertEquals(body.v, 1);
    assertEquals(body.language, code);
    assertEquals(body.uploads, "fresh");
    assertEquals(body.episodes.map((e) => e.videoId).sort(), [vid(1), vid(2), vid(3)], "made-for-kids upload never listed; pool version wins");
    const up = body.episodes.find((e) => e.videoId === vid(3))!;
    assert(up.levelPending && !up.inPool && up.item === null);
    const clip = body.episodes.find((e) => e.videoId === vid(1))!;
    assertEquals(clip.moments.length, 1);
    assert(clip.item !== null);
    assertEquals(feedV2ItemProblems(clip.item), []);
    assertEquals(clip.item!.origin.source, "source_page");
    assertEquals(body.profile.name, "Cached name");
    assertEquals(body.profile.followerCount, 42);
    assertEquals(body.sections[0].id, "easy");
    assert(body.more);
    assertEquals(f.ytCalls, [], "a fresh page spends nothing");
  });

  Deno.test(`source handler (${code}): a stale page is refreshed on open inside the reserve, and cached`, async () => {
    const f = fake(cfg, { cache: freshCache([upload(1, { lang: code })], "2026-12-06T00:00:00Z"), uploads: [upload(5, { lang: code }), upload(6, { lang: code })] });
    const body = await page(await handleSourcePage(get(`kind=video&id=${CH}&lang=${code}`), f.deps));
    assertEquals(f.reserved, [SOURCE_PAGE_CONFIG.unitsPerRefresh]);
    assertEquals(f.ytCalls[0], `channel:${CH}`);
    assertEquals(f.ytCalls[1], `uploads:UU${CH.slice(2)}:`);
    assertEquals(f.stored.length, 1);
    assertEquals(f.stored[0].uploads.map((u) => u.id), [vid(5), vid(6), vid(1)]);
    assertEquals(body.profile.name, "Fetched name");
    assertEquals(body.profile.pictureUrl, "https://yt3.example/p.jpg");
    assertEquals(body.uploads, "fresh");
    // more on scroll
    const more = await page(await handleSourcePage(get(`kind=video&id=${CH}&lang=${code}&more=1`), f.deps));
    assertEquals(f.reserved, [SOURCE_PAGE_CONFIG.unitsPerRefresh, SOURCE_PAGE_CONFIG.unitsPerMore]);
    assertEquals(f.ytCalls.at(-2), `uploads:UU${CH.slice(2)}:NEXT`);
    assertEquals(more.more, false, "no next page after the last one");
  });
}

Deno.test("source handler: no install id, a spent reserve or no key → the page is served without fetching", async () => {
  const stale = freshCache([upload(1)], "2026-12-06T00:00:00Z");
  const noInstall = fake(CONFIG, { cache: stale });
  const a = await page(await handleSourcePage(get(`kind=video&id=${CH}&lang=fr`, false), noInstall.deps));
  assertEquals(a.uploads, "stale");
  assertEquals(noInstall.ytCalls, []);
  assertEquals(a.episodes.length, 1);
  const spent = fake(CONFIG, { cache: stale, reserve: false });
  assertEquals((await page(await handleSourcePage(get(`kind=video&id=${CH}&lang=fr`), spent.deps))).uploads, "stale");
  assertEquals(spent.ytCalls, []);
  const noKey = fake(CONFIG, { cache: null, youtube: false, pool: [poolRow(1, "fr")] });
  const c = await page(await handleSourcePage(get(`kind=video&id=${CH}&lang=fr`), noKey.deps));
  assertEquals(c.uploads, "unavailable");
  assertEquals(c.episodes.length, 1);
});

Deno.test("source handler: a rejected channel gets no page; an unknown channel with nothing checked gets none", async () => {
  const rejected = fake(CONFIG, { channel: { status: "rejected", language: "fr", title: "X", subscriber_count: null, description: null }, pool: [poolRow(1, "fr")] });
  assertEquals((await handleSourcePage(get(`kind=video&id=${CH}&lang=fr`), rejected.deps)).status, 404);
  const unknown = fake(CONFIG, { channel: null, youtube: false });
  assertEquals((await handleSourcePage(get(`kind=video&id=${CH2}&lang=fr`), unknown.deps)).status, 404);
  const pending = fake(CONFIG, { channel: { status: "pending", language: "fr", title: "P", subscriber_count: null, description: null }, pool: [poolRow(1, "fr")], youtube: false });
  assertEquals((await page(await handleSourcePage(get(`kind=video&id=${CH}&lang=fr`), pending.deps))).episodes.length, 1);
});

Deno.test("source handler: page opens are capped per install", async () => {
  const f = fake(CONFIG, { pool: [poolRow(1, "fr")], youtube: false });
  for (let i = 0; i < SOURCE_PAGE_CONFIG.opensPerMinute; i++) {
    assertEquals((await handleSourcePage(get(`kind=video&id=${CH}&lang=fr`), f.deps)).status, 200);
  }
  const res = await handleSourcePage(get(`kind=video&id=${CH}&lang=fr`), f.deps);
  assertEquals(res.status, 429);
  assert(res.headers.get("retry-after"));
});

function newsRow(n: number, version: boolean): NewsCandidateRow {
  return {
    bucket: "intl", source_score: 0.5, original_id: `00000000-0000-4000-8000-00000000000${n}`, source_language: "en",
    source_headline: `Source headline ${n}`, published_at: `2026-12-0${n}T08:00:00Z`, countries: [], topic_ids: [],
    outlet_id: "outlet.example", outlet_name: "Outlet", url: `https://outlet.example/${n}`, images: [],
    version_headline: version ? `Level headline ${n}` : null, version_paragraphs: version ? [`Level paragraph ${n}.`] : null, version_lex: null,
  };
}

Deno.test("source v2: publisher uses stable outlet credit, pages ties and rechecks the exact article", async () => {
  const sameTime = "2026-12-01T00:00:00Z";
  const f = fake(CONFIG, { news: [3, 2, 1].map((n) => ({ ...newsRow(n, true), published_at: sameTime, outlet_name: "Le Phare" })) });
  f.deps.page = { ...SOURCE_PAGE_CONFIG, latestCount: 2 };
  const query = "kind=news&id=outlet.example&lang=fr&level=B1&pageVersion=2";
  const first = await page(await handleSourcePage(get(query), f.deps));
  const id = (n: number) => `news:${newsRow(n, true).original_id}:fr:B1`;
  assertEquals(first.articles.map((article) => article.id), [id(1), id(2)]);
  assertEquals(first.profile.name, "Le Phare");
  assertEquals(first.followHandle, { kind: "outlet", ref: "outlet.example" });
  assert(first.pagination?.state === "more");
  const second = await page(await handleSourcePage(get(`${query}&cursor=${first.pagination.cursor}`), f.deps));
  assertEquals(second.articles.map((article) => article.id), [id(3)]);
  assertEquals(second.pagination, { state: "end" });
  const open = `${query}&entryId=article:${id(3)}`;
  assertEquals((await handleSourcePage(get(open), f.deps)).status, 200);
  f.deps.newsItems = () => Promise.resolve([newsRow(3, false)]);
  assertEquals((await handleSourcePage(get(open), f.deps)).status, 404);
  assertEquals(f.queued, []);
});

for (const { code, cfg } of languageRuns()) {
  Deno.test(`source handler (${code}): an outlet's page is its stories at the learner's level; missing versions are queued`, async () => {
    const f = fake(cfg, { news: [newsRow(1, true), newsRow(2, false), newsRow(3, true)] });
    const body = await page(await handleSourcePage(get(`kind=news&id=outlet.example&lang=${code}&level=B1`), f.deps));
    assertEquals(body.layout, "news");
    assertEquals(body.profile.name, "Outlet");
    assertEquals(body.profile.platform, "news");
    assertEquals(body.articles.length, 2);
    for (const a of body.articles) {
      assertEquals(feedV2ItemProblems(a), []);
      assertEquals(a.language, code);
      assertEquals(a.level, "B1");
      assertEquals(a.origin.source, "source_page");
    }
    const id = (n: number) => `news:${newsRow(n, true).original_id}:${code}:B1`;
    assertEquals(body.sections, [{ id: "latest", ids: [id(3), id(1)] }], "newest first");
    assertEquals(f.queued, [[newsRow(2, false).original_id]]);
  });
}

Deno.test("source handler: an unknown outlet has no page", async () => {
  const f = fake(CONFIG, { news: [] });
  assertEquals((await handleSourcePage(get("kind=news&id=nobody.example&lang=fr"), f.deps)).status, 404);
});

Deno.test("source handler: an official account's page shows its videos and Okiri's pieces", async () => {
  const official: OfficialCandidateRow = {
    account: "stories", video_id: vid(7), channel_id: null, duration_seconds: 60, is_short: true, title: "Official 7",
    thumbnail_url: null, level: "A2", topics: [], target_language_audio: true, published_at: "2026-12-07T00:00:00Z", source_score: 1,
  };
  const piece: DiscoverCandidateRow = {
    source_score: 1, original_id: "00000000-0000-4000-8000-0000000000aa", kind: "story", source_language: "en", source_headline: "S",
    published_at: "2026-12-06T00:00:00Z", topic_ids: [], source_url: "https://en.wikipedia.org/wiki/X", source_host: "en.wikipedia.org",
    images: [], version_headline: "Story headline", version_paragraphs: ["Story paragraph."], version_lex: null,
  };
  const f = fake(CONFIG, { official: [official], discover: [piece] });
  const body = await page(await handleSourcePage(get("kind=story&id=stories.okiri.app&lang=fr&level=A2"), f.deps));
  assertEquals(body.profile.name, "Okiri Stories");
  assertEquals(body.profile.platform, "okiri");
  assertEquals(body.episodes.map((e) => e.videoId), [vid(7)]);
  assertEquals(body.articles.length, 1);
  assertEquals(feedV2ItemProblems(body.episodes[0].item), []);
});

Deno.test("source handler: the first play adds the video once, inside the caps; a pool video costs nothing", async () => {
  const cache = freshCache([upload(1), upload(2, { kids: true })]);
  const f = fake(CONFIG, { cache, inPool: [vid(9)] });
  const inPool = await handleSourcePage(play({ action: "play", videoId: vid(9), channelId: CH, language: "fr" }), f.deps);
  assertEquals(await inPool.json(), { status: "in_pool" });
  assertEquals(f.played, [vid(9)]);
  assertEquals(f.limiter.calls, [], "no cap is spent for a video already shared");
  const added = await handleSourcePage(play({ action: "play", videoId: vid(1), channelId: CH, language: "fr" }), f.deps);
  assertEquals(await added.json(), { status: "added" });
  assertEquals(f.added.map((r) => r.id), [vid(1)]);
  assertEquals(f.played, [vid(9), vid(1)]);
  const kids = await handleSourcePage(play({ action: "play", videoId: vid(2), channelId: CH, language: "fr" }), f.deps);
  assertEquals(kids.status, 422);
  const anon = await handleSourcePage(play({ action: "play", videoId: vid(1), channelId: CH, language: "fr" }, false), f.deps);
  assertEquals(anon.status, 422);
  const capped = fake(CONFIG, { cache, dailyOk: false });
  assertEquals((await handleSourcePage(play({ action: "play", videoId: vid(1), channelId: CH, language: "fr" }), capped.deps)).status, 503);
  assertEquals(capped.added, []);
  assertEquals(PLAY_COUNTER, "source_page_plays");
});

// MARK: - Paid work once

Deno.test("captions reuse: enrich reads captions a first play already fetched, for free", () => {
  const row = {
    video_id: vid(1), lang: "fr", segments: [{ start: 0, dur: 2, text: "one" }, { start: 2, dur: 2, text: " " }], source: "native" as const,
    track_lang: "fr-CA", fetched_at: "2026-12-08T00:00:00Z", expires_at: "2027-01-08T00:00:00Z",
  };
  assertEquals(storedTranscript(row, NOW), { kind: "segments", segments: [{ text: "one", start: 0, duration: 2 }], lang: "fr-CA", credits: 0 });
  assertEquals(storedTranscript({ ...row, source: "none", segments: [] }, NOW), { kind: "none", availableLangs: [], credits: 0 });
  assertEquals(storedTranscript({ ...row, source: "unavailable", segments: [] }, NOW), null);
  assertEquals(storedTranscript({ ...row, expires_at: "2026-12-01T00:00:00Z" }, NOW), null);
  assertEquals(storedTranscript(null, NOW), null);
  const legacy = { ...row, expires_at: null };
  for (const fetched_at of ["invalid", "2026-12-08T12:00:01Z", "2026-11-08T12:00:00Z"]) {
    assertEquals(storedTranscript({ ...legacy, fetched_at }, NOW), null, "no renewal on expiry or malformed clocks");
  }
  assertEquals(storedTranscript({ ...legacy, expires_at: "bad-date" }, NOW), null);
  assertEquals(storedTranscript({ ...legacy, fetched_at: "2026-11-08T12:00:01Z" }, NOW)?.kind, "segments");
});

Deno.test("source v2: a missing catalogue RPC never falls back to legacy or cached uploads", async () => {
  const f = fake(CONFIG, { cache: freshCache([upload(1)]) });
  const reads: Record<string, unknown>[] = [];
  f.deps.poolVideos = (params) => {
    reads.push(params);
    return Promise.reject(new Error("missing source_video_catalogue(p)"));
  };
  for (const suffix of ["", `&entryId=episode:${vid(1)}`]) {
    const response = await handleSourcePage(get(channelV2 + suffix), f.deps);
    assertEquals(response.status, 503);
    assertEquals(await response.json(), { status: "unavailable" });
  }
  assertEquals(reads.map((p) => p.catalogue), [true, true]);
  assertEquals(f.stored, []);
  assertEquals(f.ytCalls, []);
});

Deno.test("source: held or unverified uploads cannot re-enter through listings and first play", async () => {
  const noPrivacy = { ...upload(1), status: { embeddable: true } };
  const noEmbedding = { ...upload(2), status: { privacyStatus: "public" } };
  const cache = freshCache([noPrivacy, noEmbedding, upload(3), upload(4)]);
  cache.profile.staleUploadIds = [vid(3)];
  const f = fake(CONFIG, { cache, youtube: false });
  for (const query of [channelV2, `kind=video&id=${CH}&lang=fr`]) {
    const result = await page(await handleSourcePage(get(query), f.deps));
    assertEquals(result.episodes.map((episode) => episode.videoId), [vid(4)]);
  }
  const first = (id: number) => play({ action: "play", videoId: vid(id), channelId: CH, language: "fr" });
  for (const id of [1, 2, 3]) {
    assertEquals((await handleSourcePage(first(id), f.deps)).status, 422);
  }
  const old = fake(CONFIG, { cache: freshCache([upload(4)], "2026-10-01T00:00:00Z"), youtube: false });
  const result = await page(await handleSourcePage(get(`kind=video&id=${CH}&lang=fr`), old.deps));
  assertEquals(result.episodes, []);
  assertEquals((await handleSourcePage(first(4), old.deps)).status, 422);
  assertEquals([...f.added, ...old.added], []);
});
