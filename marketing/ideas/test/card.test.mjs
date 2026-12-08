import { test } from "node:test";
import assert from "node:assert/strict";
import { autofillAllowed, buildCard, dedupeKey, isLowRisk, isPromotable, normaliseUrl, sensitivityFlags, validateCard } from "../card.mjs";
import { cfg, NOW } from "./helpers.mjs";

const C = cfg();
const H = 3_600_000;
const pitch = { teaching_moment: "[test] moment", hook_line: "[test] hook", summary_en: "a plain story", sensitivity: [] };
const check = { status: "passed", reviews: [{ reviewer: "a", verdict: "pass" }, { reviewer: "b", verdict: "pass" }] };

function find(over = {}) {
  return {
    scout: "discover", lang: "fr", type: "story", source_language: "fr",
    source: { url: "https://example.org/a?utm_source=x#top", thumbnail: null, title: "t", outlet: null, published_at: null, credit: null },
    signal: 0.5, rights_tier: "licensed", audio: { third_party: "none", music: "none" }, ...over,
  };
}

test("expiry: news 48 h from publish, trend about 3 days, evergreen never", () => {
  const published = new Date(NOW - 10 * H).toISOString();
  const news = buildCard(find({ scout: "news", type: "news", source: { ...find().source, published_at: published } }), pitch, check, C, NOW);
  assert.equal(news.freshness, "news");
  assert.equal(Date.parse(news.expires_at), Date.parse(published) + C.expiry_hours.news * H);
  const trend = buildCard(find({ scout: "viral", type: "viral", source: { ...find().source, published_at: new Date(NOW - 24 * H).toISOString() } }), pitch, check, C, NOW);
  assert.equal(trend.freshness, "trend");
  assert.equal(Date.parse(trend.expires_at), NOW + 72 * H);
  const old = buildCard(find({ scout: "viral", type: "viral", source: { ...find().source, published_at: "2013-03-06T00:00:00Z" } }), pitch, check, C, NOW);
  assert.equal(old.freshness, "evergreen");
  assert.equal(old.expires_at, null);
  const dated = buildCard(find({ scout: "calendar", type: "phrase", expires_at: "2026-12-13T00:00:00Z" }), pitch, check, C, NOW);
  assert.equal(dated.freshness, "trend");
  assert.equal(dated.expires_at, "2026-12-11T18:00:00.000Z", "the earlier of trend expiry and the event");
  for (const c of [news, trend, old, dated]) assert.deepEqual(validateCard(c, C), []);
});

test("promotable: original audio only; music or third-party audio blocks promotion", () => {
  assert.equal(isPromotable("original", { third_party: "none", music: "none" }, C), true);
  assert.equal(isPromotable("licensed", { third_party: "none", music: "cleared" }, C), true);
  assert.equal(isPromotable("original", { third_party: "none", music: "copyrighted" }, C), false);
  assert.equal(isPromotable("clip_commentary", { third_party: "speech", music: "none" }, C), false);
  assert.equal(isPromotable("copyrighted_music", { third_party: "music", music: "copyrighted" }, C), false);
});

test("sensitivity: English keywords as whole words, plus pitcher flags", () => {
  assert.deepEqual(sensitivityFlags("The election result", [], C), ["politics"]);
  assert.deepEqual(sensitivityFlags("a warm story about firefighters' warehouse", [], C), [], "no partial-word matches");
  assert.deepEqual(sensitivityFlags("", ["war", "not-a-flag"], C), ["war"]);
  const card = buildCard(find({ summary_en: "police arrested a man" }), pitch, check, C, NOW);
  assert.deepEqual(card.sensitivity, ["crime"]);
  assert.equal(autofillAllowed(card, C), false);
});

test("auto-fill rules: news and sensitive never; low risk = allowed rights tier and no flags", () => {
  const story = buildCard(find(), pitch, check, C, NOW);
  assert.equal(autofillAllowed(story, C), true);
  assert.equal(isLowRisk(story, C), true);
  const clip = buildCard(find({ rights_tier: "clip_commentary" }), pitch, check, C, NOW);
  assert.equal(isLowRisk(clip, C), false);
  const news = buildCard(find({ scout: "news", type: "news" }), pitch, check, C, NOW);
  assert.equal(autofillAllowed(news, C), false);
});

test("dedupe keys ignore tracking params and fragments; per language and direction", () => {
  assert.equal(normaliseUrl("https://WWW.Example.org/a/?utm_source=x&id=2#frag"), "https://example.org/a?id=2");
  assert.notEqual(dedupeKey(find()), dedupeKey(find({ lang: "es" })));
  assert.notEqual(dedupeKey(find()), dedupeKey(find({ source_language: "en" })));
});

test("validateCard rejects unchecked text and bad enums", () => {
  const card = buildCard(find(), pitch, { status: "pending", reviews: [] }, C, NOW);
  assert.ok(validateCard(card, C).some((e) => e.includes("language_check")));
  const bad = { ...buildCard(find(), pitch, check, C, NOW), type: "podcast" };
  assert.ok(validateCard(bad, C).some((e) => e.startsWith("type")));
});
