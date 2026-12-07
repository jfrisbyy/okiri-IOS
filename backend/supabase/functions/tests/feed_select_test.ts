// The feed function's v1 heuristic and its FeedItem JSON.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { bandWindow, freshness, levelFit, mutedTopics, parseFeedRequest, selectCandidates, toFeedItem } from "../_shared/feed_select.ts";
import type { CandidateRow, FeedRequest } from "../_shared/feed_select.ts";

const NOW = new Date("2026-12-07T12:00:00Z");

function row(id: string, over: Partial<CandidateRow> = {}): CandidateRow {
  return {
    id: id.padEnd(11, "_"), kind: "clip", topic: "music", title: `t-${id}`, channel_id: `ch-${id}`, channel_title: `c-${id}`,
    duration_seconds: 600, thumbnail_url: null, published_at: "2026-12-06T12:00:00Z", audio_match: "target",
    requires_target_transcript: false, clip_start: 100, clip_end: 140, clip_method: "sentences",
    estimated_band: "A2", band_rank: 2, difficulty_score: 0.3, words_per_second: 2.1, ...over,
  };
}

function req(over: Partial<FeedRequest> = {}): FeedRequest {
  return { level: "A2", stretch: false, kinds: ["short", "clip"], topicWeights: {}, exclude: [], limit: 10, seed: 7, ...over };
}

Deno.test("the band window: two below, one above, stretch lifts the target", () => {
  assertEquals(bandWindow("A2", false), { lo: 1, hi: 3, target: 2 });
  assertEquals(bandWindow("B2", false), { lo: 2, hi: 5, target: 4 });
  assertEquals(bandWindow("B2", true), { lo: 2, hi: 6, target: 5 });
  assertEquals(bandWindow("C2", true), { lo: 4, hi: 6, target: 6 });
});

Deno.test("level fit falls off harder upward", () => {
  assertEquals(levelFit(2, 2), 1);
  assertEquals(levelFit(1, 2), 0.5);
  assertEquals(levelFit(3, 2), 0.25);
  assertEquals(levelFit(null, 2), 0.5);
  assert(levelFit(3, 2) < levelFit(1, 2));
});

Deno.test("freshness fades over the horizon; evergreen stays at zero, not out", () => {
  assertEquals(freshness("2026-12-07T12:00:00Z", NOW), 1);
  assertEquals(freshness("2026-11-30T12:00:00Z", NOW), 0.5);
  assertEquals(freshness("2025-01-01T00:00:00Z", NOW), 0);
  assertEquals(freshness(null, NOW), 0.25);
});

Deno.test("excluded, muted and other kinds are dropped; affinity ranks", () => {
  const rows = [
    row("a", { topic: "music" }),
    row("b", { topic: "sports" }),
    row("c", { topic: "comedy" }),
    row("d", { kind: "short" }),
  ];
  const picked = selectCandidates(rows, req({ topicWeights: { music: 1, sports: -1, comedy: 0 }, exclude: [row("c").id], kinds: ["clip"] }), NOW);
  assertEquals(picked.map((r) => r.id), [row("a").id]);
  assertEquals(mutedTopics({ sports: -1, music: 0.5, comedy: -0.9 }).sort(), ["comedy", "sports"]);
});

Deno.test("at most three per channel per page", () => {
  const rows = Array.from({ length: 6 }, (_, i) => row(`x${i}`, { channel_id: "same" }));
  assertEquals(selectCandidates(rows, req(), NOW).length, 3);
});

Deno.test("the same seed gives the same page", () => {
  const rows = Array.from({ length: 20 }, (_, i) => row(`r${i}`));
  assertEquals(selectCandidates(rows, req({ seed: 3 }), NOW), selectCandidates(rows, req({ seed: 3 }), NOW));
});

Deno.test("FeedItem JSON matches the app's field names", () => {
  const clip = toFeedItem(row("a"));
  assertEquals(clip.id, "yt:a__________");
  assertEquals(clip.video.clipStart, 100);
  assertEquals(clip.video.isShort, false);
  assertEquals(clip.source.platform, "youtube");
  assertEquals(clip.levelIsEstimate, true);
  const short = toFeedItem(row("s", { kind: "short", clip_start: null, clip_end: null, estimated_band: null }));
  assertEquals(short.video.isShort, true);
  assertEquals(short.video.clipStart, null);
  assertEquals(short.level, null);
  assertEquals(short.levelIsEstimate, false);
});

Deno.test("request parsing clamps and validates", () => {
  const ok = parseFeedRequest({ level: "b1", kinds: "clip,bogus", topics: "music:0.8,sports:-1,bad:x", exclude: "yt:abcdefghijk,nope", limit: "999", seed: "5" });
  assert(ok.ok);
  if (ok.ok) {
    assertEquals(ok.value.level, "B1");
    assertEquals(ok.value.kinds, ["clip"]);
    assertEquals(ok.value.topicWeights, { music: 0.8, sports: -1 });
    assertEquals(ok.value.exclude, ["abcdefghijk"]);
    assertEquals(ok.value.limit, 60);
    assertEquals(ok.value.seed, 5);
  }
  assertEquals(parseFeedRequest({ level: "Z9" }).ok, false);
  assertEquals(parseFeedRequest({ level: "A1", kinds: "news" }).ok, false);
  const body = parseFeedRequest({ level: "A1", stretch: true, kinds: ["short"], topics: { music: 1 }, exclude: Array(1000).fill("abcdefghijk") });
  assert(body.ok && body.value.stretch && body.value.exclude.length === 400);
});
