// Wave 5, reverse videos (pass 3 notes, 8 December 2026, "Reverse videos: how they work"): admission
// (`reverse.ts`), the feed share and its merge, the checked subtitles (`reverse_subtitles.ts`), the
// `captions` AI-subtitle answer (`reverse_captions.ts`) and one job run over fakes (`reverse_job.ts`).
// French and the synthetic "xx" (FE-21). Target-language lines here are placeholders ("TGT …"), never
// real target text.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG, REVERSE_CONFIG } from "../_shared/config.ts";
import type { Config, LanguageConfig, ReverseNativeConfig } from "../_shared/config.ts";
import { handleCaptions } from "../_shared/captions.ts";
import type { CaptionsDeps, StoredSegment } from "../_shared/captions.ts";
import { feedV2ItemProblems, feedV2RequestProblems, feedV2ResponseProblems } from "../_shared/feed_v2_contract.ts";
import type { FeedV2Request, FeedV2Response } from "../_shared/feed_v2_contract.ts";
import { parseFeedRequestV2 } from "../_shared/feed_v2_select.ts";
import { StubLlm } from "../_shared/llm.ts";
import type { LlmRequest } from "../_shared/llm.ts";
import { BudgetExceeded } from "../_shared/metered_llm.ts";
import {
  admitReverse, defaultReverseShare, reverseAdmitContext, reverseItemV2, reverseNative, reverseParams, reverseShare, reverseSlots,
  variantForLevel, withReverseItems,
} from "../_shared/reverse.ts";
import type { ReverseCandidateRow } from "../_shared/reverse.ts";
import { aiSubtitlesBody, pickSubtitles, reverseCaptions, servedVariants } from "../_shared/reverse_captions.ts";
import type { AiSubtitleRow, ReverseCaptionsDeps } from "../_shared/reverse_captions.ts";
import { runReverseJob } from "../_shared/reverse_job.ts";
import type { AiSubtitleWrite, ReverseJobPorts, WorkRow } from "../_shared/reverse_job.ts";
import { checkPrompt, cutLine, makeSubtitles, parseCheck, parseTranslations, prepareLines, translatePrompt } from "../_shared/reverse_subtitles.ts";
import type { SubtitleJob } from "../_shared/reverse_subtitles.ts";
import type { VideoRow, YTVideoItem } from "../_shared/types.ts";
import { fixtureJson } from "./support/fixtures.ts";
import { configWithXx, XX } from "./support/synthetic_language.ts";

const EN = REVERSE_CONFIG.natives.en as ReverseNativeConfig;
const LANGUAGES = configWithXx().languages;
const NOW = "2026-12-08T12:00:00.000Z";

function request(code: string, over: Record<string, unknown> = {}): FeedV2Request {
  const name = code === "fr" ? "feed_v2_request.json" : "feed_v2_request_xx.json";
  const parsed = parseFeedRequestV2({ ...fixtureJson(name), nativeLanguage: "en", kinds: ["short", "clip", "news"], starter: false, ...over }, LANGUAGES);
  if (!parsed.ok) throw new Error(parsed.error);
  return parsed.value;
}

function ytItem(id: string, over: { audio?: string | null; category?: string; title?: string; seconds?: number; views?: number; kids?: boolean } = {}): YTVideoItem {
  const seconds = over.seconds ?? 60;
  return {
    id,
    snippet: {
      title: over.title ?? `Fixture clip ${id}`, channelId: "UCaaaaaaaaaaaaaaaaaaaaaa", channelTitle: "Fixture Channel",
      categoryId: over.category ?? "24", defaultAudioLanguage: over.audio === null ? undefined : over.audio ?? "en-US",
      publishedAt: "2026-12-01T00:00:00Z", liveBroadcastContent: "none",
    },
    contentDetails: { duration: `PT${Math.floor(seconds / 60)}M${seconds % 60}S` },
    statistics: { viewCount: String(over.views ?? 5_000_000) },
    status: { embeddable: true, privacyStatus: "public", madeForKids: over.kids ?? false },
  } as YTVideoItem;
}

const ctx = () => reverseAdmitContext(EN, "chart", "reverse:US:all", null, new Set(), NOW);

// ---------------------------------------------------------------------------
// Admission

Deno.test("reverse admission: native-audio, whole-play, familiar, never music or songs, every youtube rule kept", () => {
  const ok = admitReverse(ytItem("aaaaaaaaaaa"), ctx(), EN);
  assert(ok.ok, "a native-audio entertainment Short is admitted");
  if (ok.ok) {
    assertEquals(ok.row.language, "en", "a reverse row is keyed by its audio's (native) language");
    assertEquals(ok.row.kind, "short");
    assertEquals(ok.row.audio_match, "target", "its audio matches the native language");
  }
  const reasons = (item: YTVideoItem) => {
    const a = admitReverse(item, ctx(), EN);
    return a.ok ? "ok" : a.reason;
  };
  assertEquals(reasons(ytItem("bbbbbbbbbbb", { audio: "fr" })), "short_not_target_audio", "other audio is not this native language's");
  assertEquals(reasons(ytItem("ccccccccccc", { audio: null })), "short_not_target_audio", "no audio tag: nothing vouches for it");
  assertEquals(reasons(ytItem("ddddddddddd", { category: "10" })), "music_category", "no songs (lyric rights)");
  assertEquals(reasons(ytItem("eeeeeeeeeee", { title: "Artist - Song (Official Music Video)" })), "song_title");
  assertEquals(reasons(ytItem("fffffffffff", { seconds: 600 })), "between_bands", "longer than the reverse maximum");
  assertEquals(reasons(ytItem("ggggggggggg", { seconds: 5 })), "too_short");
  assertEquals(reasons(ytItem("hhhhhhhhhhh", { views: 1_000 })), "too_few_views");
  assertEquals(reasons(ytItem("iiiiiiiiiii", { kids: true })), "made_for_kids", "AS-7 Y9 still applies");
  assert(REVERSE_CONFIG.excludedCategoryIds.includes("10"));
  for (const native of Object.values(REVERSE_CONFIG.natives)) {
    assert(!native.chartCategoryIds.includes("10"), `${native.code}: the music chart is never read`);
  }
});

// ---------------------------------------------------------------------------
// Share and slots

for (const code of ["fr", "xx"]) {
  Deno.test(`reverse share by level and first-open stage, bounded per learner (${code})`, () => {
    assertEquals(defaultReverseShare({ level: "A1", starter: true, starterStage: 0 }), 0.35, "the first session ~35%");
    assertEquals(defaultReverseShare({ level: "A1", starter: false }), 0.25);
    assertEquals(defaultReverseShare({ level: "A2", starter: false }), 0.15);
    assertEquals(defaultReverseShare({ level: "B1", starter: false }), 0.075);
    assertEquals(defaultReverseShare({ level: "B2", starter: false }), 0, "B2+ only if liked");
    assertEquals(reverseShare(request(code, { level: "A2" })), 0.15);
    assertEquals(reverseShare(request(code, { level: "A2", reverseShare: 0.05 })), 0.05, "skips lower it");
    assertEquals(reverseShare(request(code, { level: "A2", reverseShare: 0.9 })), 0.15 * REVERSE_CONFIG.feed.maxMultiplier, "bounded above");
    assertEquals(reverseShare(request(code, { level: "B2" })), 0);
    assertEquals(reverseShare(request(code, { level: "B2", reverseShare: 0.3 })), REVERSE_CONFIG.feed.likedShare, "a B2 learner who liked them");
    assertEquals(reverseShare(request(code, { nativeLanguage: "pt" })), 0, "no reverse source for that native language");
    assertEquals(reverseShare(request(code, { kinds: ["clip", "news"] })), 0, "reverse cards play whole: Shorts must be on");
    const req = request(code, { level: "A1", limit: 40 });
    assertEquals(reverseSlots(req, { news: 8 }), Math.round(32 * 0.25));
    assertEquals(feedV2RequestProblems({ ...fixtureJson(code === "fr" ? "feed_v2_request.json" : "feed_v2_request_xx.json"), reverseShare: 2 }).length, 1);
  });

  Deno.test(`reverse params, items and the merge keep the contract (${code})`, () => {
    const req = request(code, { level: "A1", limit: 12, exclude: ["yt:aaaaaaaaaaa", "news:x"], blocked: { topics: [], creators: ["UCbbbbbbbbbbbbbbbbbbbbbb"] } });
    const avail = { country: "FR", unplayableMinInstalls: 2, unplayableDays: 30, unplayableGlobalCodes: [100], unplayableCountryCodes: [2] };
    const p = reverseParams(req, {}, null, { ...avail, language: "zz", exclude: ["nope"] } as typeof avail, 30, 30)!;
    assertEquals(p.native, "en");
    assertEquals(p.language, code, "the pool caller's own fields never override the reverse ones");
    assertEquals(p.exclude, ["aaaaaaaaaaa"]);
    assertEquals(p.variant, "simple");
    assertEquals(p.variants, ["simple"]);
    assertEquals(reverseParams(request(code, { level: "B1" }), {}, null, avail, 30, 30)!.variants, ["natural", "simple"]);
    assertEquals(reverseParams(request(code, { level: "B2" }), {}, null, avail, 30, 30), null, "no room, no call");

    const row = (n: number, channel = "UCaaaaaaaaaaaaaaaaaaaaaa"): ReverseCandidateRow => ({
      id: `rev${String(n).padStart(8, "0")}`, title: `Familiar clip ${n}`, topic: "film", channel_id: channel, channel_title: "Fixture",
      duration_seconds: 90, thumbnail_url: null, published_at: null, source_score: 0.7,
    });
    const item = reverseItemV2(row(1), req, 0.2)!;
    assertEquals(feedV2ItemProblems(item), []);
    assertEquals(item.origin.source, "reverse");
    assertEquals(item.video!.isTargetLanguageAudio, false);
    assertEquals(item.video!.requiresTargetTranscript, true, "never played without target subtitles");
    assertEquals(item.language, code);

    const base: FeedV2Response = fixtureJson(code === "fr" ? "feed_v2_response.json" : "feed_v2_response_xx.json");
    const page: FeedV2Response = { ...base, items: base.items.slice(0, Math.min(base.items.length, 12)) };
    const merged = withReverseItems(page, [row(1), row(2, "UCbbbbbbbbbbbbbbbbbbbbbb"), row(3), row(1)], req, {});
    assertEquals(feedV2ResponseProblems(merged), []);
    const rev = merged.items.filter((i) => i.origin.source === "reverse");
    assertEquals(rev.map((i) => i.id), ["yt:rev00000001", "yt:rev00000003"], "blocked creators and duplicates are left out");
    assert(merged.items.length <= req.limit);
    assert(merged.items.findIndex((i) => i.origin.source === "reverse") > 0 || merged.items.length <= 2, "spread, not stacked first");
    assertEquals(withReverseItems(page, [], req, {}), page);
  });
}

// ---------------------------------------------------------------------------
// Subtitles

const NATIVE_LINES: StoredSegment[] = [
  { start: 0, dur: 1.5, text: "Hello everyone" },
  { start: 1.5, dur: 1, text: "[Music]" },
  { start: 2.5, dur: 2, text: "This is the big moment" },
  { start: 4.5, dur: 2, text: "  " },
  { start: 6.5, dur: 1.8, text: "We did it" },
  { start: 8.3, dur: 1.2, text: "Thank you" },
];

function job(target: LanguageConfig, variant = "simple"): SubtitleJob {
  return { videoId: "aaaaaaaaaaa", nativeName: "English", targetName: target.displayName, variant, lines: prepareLines(NATIVE_LINES)! };
}

/** A translator that answers every asked index with a placeholder line, and a checker refusing `refuse` once. */
function stub(refuseOnce: number[] = [], refuseAlways: number[] = []) {
  const refused = new Set<number>();
  const asked = (req: LlmRequest) => req.user.split("\n").map((l) => /^(\d+): /.exec(l)?.[1]).filter(Boolean).map(Number);
  return new StubLlm({
    rewrite: (req) => JSON.stringify({ lines: asked(req).map((i) => ({ i, t: `TGT line ${i}` })) }),
    judge: (req) => {
      const ids = req.user.split("\n\n").map((b) => Number(b.split("\n")[0]));
      const bad = ids.filter((i) => refuseAlways.includes(i) || (refuseOnce.includes(i) && !refused.has(i)));
      for (const i of bad) refused.add(i);
      return JSON.stringify({ bad });
    },
  });
}

Deno.test("subtitle lines: sound tags and empty lines dropped, timings kept, bounds enforced", () => {
  const lines = prepareLines(NATIVE_LINES)!;
  assertEquals(lines.map((l) => l.text), ["Hello everyone", "This is the big moment", "We did it", "Thank you"]);
  assertEquals(lines[1], { start: 2.5, dur: 2, text: "This is the big moment" });
  assertEquals(prepareLines(NATIVE_LINES.slice(0, 2)), null, "too few lines");
  assertEquals(prepareLines(NATIVE_LINES.map((s) => ({ ...s, dur: 0 }))), null, "nothing can be displayed");
  assertEquals(cutLine("one two three four", 9), "one two");
});

for (const target of [LANGUAGES.fr, XX]) {
  Deno.test(`subtitles are translated line by line, checked, and keep their timings (${target.code})`, async () => {
    const llm = stub();
    const out = await makeSubtitles(llm, job(target));
    assert(out.ok);
    if (!out.ok) return;
    assertEquals(out.segments.map((s) => [s.start, s.dur]), [[0, 1.5], [2.5, 2], [6.5, 1.8], [8.3, 1.2]]);
    assertEquals(out.segments[0].text, "TGT line 0");
    assertEquals(out.dropped, 0);
    assert(llm.calls.every((c) => c.task === "rewrite" || c.task === "judge"), "only the metered tasks");
    assert(llm.calls.some((c) => c.task === "judge"), "every line goes past the checker");
    assert(translatePrompt(job(target), [0]).system.includes(target.displayName));
    assert(translatePrompt(job(target, "natural"), [0]).system.includes("NATURAL"));
    assert(checkPrompt(job(target), [{ i: 0, t: "TGT" }]).user.includes("Hello everyone"));
  });

  Deno.test(`a refused line is redone once, then dropped; too many drops fail the version (${target.code})`, async () => {
    const once = await makeSubtitles(stub([2]), job(target));
    assert(once.ok && once.dropped === 0, "redone and accepted on the retry");
    const many = await makeSubtitles(stub([], [0, 2]), job(target));
    assert(!many.ok, "2 of 4 lines refused twice: more than the allowed share");
    const cfg = { ...REVERSE_CONFIG.subtitles, maxDroppedShare: 0.5 };
    const tolerated = await makeSubtitles(stub([], [2]), job(target), cfg);
    assert(tolerated.ok && tolerated.dropped === 1 && tolerated.segments.length === 3, "a dropped line leaves a gap, never invented text");
  });
}

Deno.test("translation and checker replies are read strictly (fail closed)", () => {
  const lines = prepareLines(NATIVE_LINES)!;
  const r = parseTranslations(JSON.stringify({ lines: [{ i: 0, t: "TGT a" }, { i: 1, t: "This is the big moment" }, { i: 9, t: "x" }, { i: 2, t: "" }] }), [0, 1, 2, 3], lines);
  assertEquals([...r.got.keys()], [0], "unchanged source, unknown index and empty lines are not translations");
  assertEquals(r.missing, [1, 2, 3]);
  assertEquals(parseTranslations("not json", [0], lines).missing, [0]);
  assertEquals([...parseCheck("garbage", [1, 2])], [1, 2], "an unreadable verdict refuses everything");
  assertEquals([...parseCheck(JSON.stringify({ bad: [{ i: 1 }] }), [1, 2])], [1, 2], "malformed refusals cannot approve a batch");
  assertEquals([...parseCheck(JSON.stringify({ bad: [2, 7] }), [1, 2])], [2]);
});

Deno.test("the day's LLM budget refusing a call propagates (the job stops)", async () => {
  const llm = { complete: () => Promise.reject(new BudgetExceeded()) };
  let threw = false;
  try {
    await makeSubtitles(llm, job(LANGUAGES.fr));
  } catch (e) {
    threw = e instanceof BudgetExceeded;
  }
  assert(threw);
});

// ---------------------------------------------------------------------------
// The captions answer

const VID = "aaaaaaaaaaa";
const READY = (variant: string, lang = "fr"): AiSubtitleRow => ({ video_id: VID, lang, variant, status: "ready", segments: [{ start: 1, dur: 2, text: "TGT" }] });

function reverseDeps(rows: AiSubtitleRow[], role = "reverse", language = "en"): ReverseCaptionsDeps {
  return {
    pool: () => Promise.resolve({ id: VID, language, pool_role: role }),
    subtitles: (_id, lang) => Promise.resolve(rows.filter((r) => r.lang === lang)),
  };
}

Deno.test("AI subtitles: the requested variant, natural falls back to simple, never the other way", () => {
  assertEquals(servedVariants("simple"), ["simple"]);
  assertEquals(servedVariants("natural"), ["natural", "simple"]);
  assertEquals(servedVariants("other"), []);
  assertEquals(pickSubtitles([READY("simple")], "natural")?.variant, "simple");
  assertEquals(pickSubtitles([READY("natural")], "simple"), null);
  assertEquals(pickSubtitles([{ ...READY("simple"), status: "failed" }], "simple"), null);
  const body = aiSubtitlesBody(VID, "fr", "simple", READY("simple"));
  assertEquals(body.status, "ok");
  assertEquals(body.source, "ai");
  assertEquals(body.label, "AI subtitles");
  assertEquals((body.segments as { duration: number }[])[0].duration, 2);
});

Deno.test("AI subtitles: corrupt or mismatched tracks are never returned as checked", async () => {
  const broken = { ...READY("natural"), segments: [{ start: 0, dur: 0, text: "TGT" }] };
  const answer = await reverseCaptions(reverseDeps([broken, READY("simple")]), VID, "fr", "natural");
  assertEquals(answer.body.variant, "simple", "a corrupt natural track does not mask a usable simple version");
  for (const row of [
    { ...READY("simple"), video_id: "bbbbbbbbbbb" },
    READY("simple", "xx"),
    { ...READY("simple"), segments: [{ start: -1, dur: 2, text: "TGT" }] },
    { ...READY("simple"), segments: [{ start: 1, dur: 2, text: "   " }] },
  ]) {
    const deps = { ...reverseDeps([]), subtitles: () => Promise.resolve([row]) };
    const result = await reverseCaptions(deps, VID, "fr", "simple");
    assertEquals(result.body.status, "none");
    assertEquals(result.body.segments, []);
  }
});

for (const { code, cfg } of [{ code: "fr", cfg: CONFIG }, { code: "xx", cfg: configWithXx() }] as { code: string; cfg: Config }[]) {
  Deno.test(`captions ?variant= serves stored AI subtitles only, for reverse videos only (${code})`, async () => {
    const deps: CaptionsDeps = {
      cfg, pool: () => Promise.resolve(null), cached: () => Promise.resolve(null), store: () => Promise.resolve(),
      consume: () => Promise.resolve(true), fetchTranscript: null, supadataDailyCredits: 10, recordSpend: () => Promise.resolve(),
      trusted: () => false, now: () => new Date(NOW), reverse: reverseDeps([READY("simple", code)]),
    };
    const get = (qs: string) => new Request(`https://x/captions?${qs}`);
    const ok = await handleCaptions(get(`videoId=${VID}&lang=${code}&variant=simple`), deps);
    assertEquals(ok.status, 200);
    const body = await ok.json();
    assertEquals(body.status, "ok");
    assertEquals(body.lang, code);
    assertEquals(body.trackLang, code, "the app reads trackLang as the lines' language");
    assertEquals((await (await handleCaptions(get(`videoId=${VID}&lang=${code}&variant=natural`), deps)).json()).variant, "simple");
    assertEquals((await handleCaptions(get(`videoId=${VID}&lang=${code}&variant=bogus`), deps)).status, 400);
    assertEquals((await reverseCaptions(reverseDeps([], "target"), VID, code, "simple")).status, 404, "an ordinary pool video");
    assertEquals((await reverseCaptions(reverseDeps([], "reverse", code), VID, code, "simple")).status, 404, "its audio is this language");
    assertEquals((await reverseCaptions(reverseDeps([]), VID, code, "simple")).body.status, "none", "not subtitled yet: the app drops the card");
    const without: CaptionsDeps = { ...deps, reverse: undefined };
    assertEquals((await handleCaptions(get(`videoId=${VID}&lang=${code}&variant=simple`), without)).status, 404);
  });
}

// ---------------------------------------------------------------------------
// One job run over fakes

function fakePorts(over: Partial<ReverseJobPorts> = {}) {
  const stored: VideoRow[] = [];
  const subtitles: AiSubtitleWrite[] = [];
  const counters = new Map<string, number>();
  const marks: string[] = [];
  let ytUnits = 0;
  const captions = new Map<string, StoredSegment[]>();
  const ports: ReverseJobPorts = {
    now: () => new Date(NOW),
    timeLeft: () => 60_000,
    youtubeAllowance: () => Promise.resolve(200),
    chartPage: (category) => Promise.resolve({
      ok: true, value: { items: category === null ? [ytItem("aaaaaaaaaaa"), ytItem("bbbbbbbbbbb", { category: "10" }), ytItem("ccccccccccc")] : [] },
    }),
    searchIds: () => Promise.resolve({ ok: true, value: ["ddddddddddd"] }),
    videosByIds: (ids) => Promise.resolve({ ok: true, value: { items: ids.map((id) => ytItem(id)) } }),
    recordYouTube: (units) => {
      ytUnits += units;
      return Promise.resolve();
    },
    lastRun: () => Promise.resolve(null),
    markRun: (key, region) => {
      marks.push(`${region}/${key}`);
      return Promise.resolve();
    },
    knownIds: (ids) => Promise.resolve(new Set(ids.filter((id) => id === "ccccccccccc"))),
    rejectedChannels: () => Promise.resolve(new Set()),
    admittedToday: () => Promise.resolve(0),
    storeReverse: (rows) => {
      stored.push(...rows);
      return Promise.resolve(rows.length);
    },
    work: (p) => Promise.resolve(stored.flatMap((v) => p.targets.flatMap((lang) => p.variants.map((variant): WorkRow => ({
      video_id: v.id, lang, variant, transcript_status: captions.has(v.id) ? "native" : "pending",
    }))))),
    nativeCaptions: (id) => Promise.resolve(captions.get(id) ?? null),
    fetchTranscript: () => Promise.resolve({ kind: "segments", segments: NATIVE_LINES.map((s) => ({ text: s.text, start: s.start, duration: s.dur })), lang: "en", credits: 1 }),
    consume: (kind, _day, cap) => {
      const used = (counters.get(kind) ?? 0) + 1;
      if (used > cap) return Promise.resolve(false);
      counters.set(kind, used);
      return Promise.resolve(true);
    },
    supadataDailyCredits: 100,
    recordSupadata: () => Promise.resolve(),
    saveTranscript: (id, _native, outcome) => {
      if (outcome.kind === "segments") captions.set(id, outcome.segments.map((s) => ({ start: s.start, dur: s.duration, text: s.text })));
      return Promise.resolve();
    },
    saveSubtitles: (row) => {
      subtitles.push(row);
      return Promise.resolve();
    },
    llm: stub(),
    ...over,
  };
  return { ports, stored, subtitles, counters, marks, units: () => ytUnits };
}

const COSTS = { listCost: 1, searchCost: 100, safeSearch: "strict" as const };

Deno.test("reverse job: exhausted Supadata credits still permit a cached video later in the queue", async () => {
  let attempts = 0;
  const h = fakePorts({
    youtubeAllowance: () => Promise.resolve(0),
    work: () => Promise.resolve([
      { video_id: "bbbbbbbbbbb", lang: "fr", variant: "simple", transcript_status: "pending" },
      { video_id: "ccccccccccc", lang: "fr", variant: "simple", transcript_status: "retry" },
      { video_id: VID, lang: "fr", variant: "simple", transcript_status: "native" },
    ]),
    nativeCaptions: () => Promise.resolve(NATIVE_LINES),
    consume: (kind) => {
      if (kind !== "supadata_credits") return Promise.resolve(true);
      attempts++;
      return Promise.resolve(false);
    },
    fetchTranscript: () => Promise.reject(new Error("no transcript credits")),
  });
  const stats = await runReverseJob(h.ports, { natives: [EN], targets: [LANGUAGES.fr], ...COSTS });
  assertEquals(attempts, 1, "a cap refusal applies to the remaining pending rows");
  assertEquals(stats.transcripts, 0);
  assertEquals(stats.subtitled, 1);
  assertEquals(stats.transcriptCapReached, true);
  assertEquals(stats.cachedTranscripts, 1);
  const result = await reverseCaptions(reverseDeps(h.subtitles), VID, "fr", "natural");
  assertEquals(result.body.status, "ok");
  assertEquals(result.body.variant, "simple");
  assertEquals((result.body.segments as { start: number; duration: number }[]).map((s) => [s.start, s.duration]),
    [[0, 1.5], [2.5, 2], [6.5, 1.8], [8.3, 1.2]]);
});

Deno.test("reverse job: SQL's alphabetical order cannot spend the last budget on natural before simple", async () => {
  const llm = stub();
  const h = fakePorts({
    youtubeAllowance: () => Promise.resolve(0),
    work: () => Promise.resolve(["natural", "simple"].map((variant) =>
      ({ video_id: VID, lang: "fr", variant, transcript_status: "native" }))),
    nativeCaptions: () => Promise.resolve(NATIVE_LINES),
    llm: { complete: (req) => llm.calls.length >= 2 ? Promise.reject(new BudgetExceeded()) : llm.complete(req) },
  });
  const stats = await runReverseJob(h.ports, { natives: [EN], targets: [LANGUAGES.fr], ...COSTS });
  assertEquals(stats.budgetStop, true);
  assertEquals(h.subtitles.map((s) => s.variant), ["simple"]);
  assertEquals(h.counters.get("reverse_subtitles:fr"), 1);
});

Deno.test("reverse job: missing LLM or a zero transcript cap spends no transcript credits", async () => {
  for (const over of [{ llm: null }, { supadataDailyCredits: 0 }]) {
    const h = fakePorts({ ...over, consume: () => Promise.reject(new Error("counter must not be used")) });
    const stats = await runReverseJob(h.ports, { natives: [EN], targets: [LANGUAGES.fr], ...COSTS });
    assertEquals(stats.transcripts, 0);
    assertEquals(stats.subtitled, 0);
    assertEquals(stats.subtitleFailures, 0);
  }
});

Deno.test("reverse job: a failed subtitle write does not count as ready or as a checker refusal", async () => {
  const h = fakePorts({
    saveSubtitles: () => Promise.reject(new Error("database unavailable")),
  });
  const stats = await runReverseJob(h.ports, { natives: [EN], targets: [LANGUAGES.fr], ...COSTS });
  assertEquals(stats.subtitled, 0);
  assertEquals(stats.subtitleFailures, 0);
  assertEquals(stats.subtitleWriteErrors, 4);
  assertEquals(stats.llmErrors, 0);
  assertEquals(h.subtitles, []);
});

Deno.test("reverse job: charts and a search admitted, captions once, two checked versions per target (fr and xx)", async () => {
  const h = fakePorts();
  const stats = await runReverseJob(h.ports, { natives: [EN], targets: [LANGUAGES.fr, XX], ...COSTS });
  assertEquals(h.stored.map((r) => r.id).sort(), ["aaaaaaaaaaa", "ddddddddddd"], "music refused, a known id skipped");
  assert(h.stored.every((r) => r.language === "en"));
  assertEquals(stats.transcripts, 2, "one Supadata credit per video, once");
  assertEquals(h.counters.get("supadata_credits"), 2, "inside the shared Supadata day");
  const ready = h.subtitles.filter((s) => s.status === "ready");
  assertEquals(ready.length, 2 * 2 * 2, "2 videos × 2 targets × simple and natural");
  assert(ready.every((s) => s.segments.length === 4 && s.native_lang === "en"));
  assertEquals(new Set(ready.map((s) => s.lang)), new Set(["fr", "xx"]));
  assertEquals(h.counters.get("reverse_subtitles:fr"), 2, "the per-target daily cap counts videos, not versions");
  assert(h.units() <= 200 && h.units() > 0, "within the reverse allowance, booked once");
  assert(h.marks.includes("US/reverse:all"));
});

Deno.test("reverse job: no allowance → no YouTube call; the LLM budget ends the run without failing a video", async () => {
  let calls = 0;
  const h = fakePorts({
    youtubeAllowance: () => Promise.resolve(0),
    chartPage: () => {
      calls++;
      return Promise.resolve({ ok: true, value: { items: [] } });
    },
  });
  await runReverseJob(h.ports, { natives: [EN], targets: [LANGUAGES.fr], ...COSTS });
  assertEquals(calls, 0);

  const b = fakePorts({ llm: { complete: () => Promise.reject(new BudgetExceeded()) } });
  const stats = await runReverseJob(b.ports, { natives: [EN], targets: [LANGUAGES.fr], ...COSTS });
  assertEquals(stats.budgetStop, true);
  assertEquals(b.subtitles.filter((s) => s.status === "failed").length, 0, "a budget stop is not the video's failure");
});

Deno.test("reverse job: store mode (or an unreadable remote config) pauses the subtitle stage; ingest still runs", async () => {
  for (const storeMode of [() => Promise.resolve(true), () => Promise.reject(new Error("db down"))]) {
    const h = fakePorts({ storeMode });
    const stats = await runReverseJob(h.ports, { natives: [EN], targets: [LANGUAGES.fr, XX], ...COSTS });
    assertEquals(stats.transcripts, 0, "no caption text is fetched in store mode");
    assertEquals(h.subtitles.length, 0);
    assertEquals(h.counters.get("supadata_credits") ?? 0, 0);
    assertEquals(stats.note, "store mode: subtitles paused");
    assert(h.stored.length > 0, "the reverse pool still fills");
  }
  const off = fakePorts({ storeMode: () => Promise.resolve(false) });
  const stats = await runReverseJob(off.ports, { natives: [EN], targets: [LANGUAGES.fr], ...COSTS });
  assertEquals(stats.transcripts, 2);
});

Deno.test("reverse native configs: songs excluded, natives distinct from every target, names are English UI copy", () => {
  for (const native of Object.values(REVERSE_CONFIG.natives)) {
    assert(reverseNative(native.code) !== null);
    assert(!Object.hasOwn(CONFIG.languages, native.code), "a reverse native is never a configured target here");
    assert(native.songTitleMarkers.length > 0);
    assert(native.regionCodes.every((r) => /^[A-Z]{2}$/.test(r)));
  }
  assertEquals(variantForLevel("A2"), "simple");
  assertEquals(variantForLevel("B1"), "natural");
});
