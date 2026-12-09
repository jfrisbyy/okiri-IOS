import { deepStrictEqual, equal, ok } from "node:assert/strict";
import { type PackCueEvidence, type PackMediaEvidence, projectPackMedia } from "../_shared/captions.ts";
import { handleReviewedScriptLesson, materializeReviewedScript } from "../_shared/lesson_reviewed_script.ts";
import { type ReviewedCueAnalysis, reviewedSourceAnalysis, type ReviewedSourceReference } from "../_shared/script_source_analysis.ts";
import { projectStarterMediaExcerpt, readActiveStarterMediaExcerpt } from "../_shared/starter_transforms.ts";
import type { ActiveTargetPack } from "../_shared/target_pack.ts";

// Synthetic pre-segmented text. The injected active-pack lookup models a
// reviewed authority for the positive cases, with no product pack activation.
const ko: ReviewedCueAnalysis = {
  version: 1,
  analyzerId: "ko-reviewed-fixture-v1",
  words: [
    {
      start: 3,
      end: 6,
      surface: "한글을",
      lemma: "한글",
      reading: "hangeureul",
      morphemes: [{ start: 3, end: 5, surface: "한글", lemma: "한글" }, { start: 5, end: 6, surface: "을" }],
      senseId: "fixture-ko-sense",
      exampleProbeIds: ["fixture-ko-example"],
    },
    { start: 7, end: 9, surface: "봐요", lemma: "보다" },
  ],
  answers: { canonical: "한글을 봐요", accepted: ["한글을 봅니다"] },
};
const ru: ReviewedCueAnalysis = {
  version: 1,
  analyzerId: "ru-reviewed-fixture-v1",
  words: [
    { start: 0, end: 5, surface: "ёлка", lemma: "ёлка", reading: "yolka" },
    { start: 6, end: 11, surface: "стоит", lemma: "стоять" },
  ],
  reading: "yolka stoit",
  answers: { canonical: "ёлка стоит", accepted: ["Ёлка стоит"] },
};
const scope = { audience: "all", storefront: null, playbackCountry: null, nowMs: 100 };
const text = { ko: "🙂 한글을 봐요.", ru: "ёлка стоит." };
function fixture(language: "ko" | "ru") {
  const row = language === "ko" ? ko : ru;
  const reference: ReviewedSourceReference = {
    targetLanguage: language,
    sourceLanguage: language,
    itemId: `fixture-${language}-item`,
    cueId: `fixture-${language}-cue`,
    sourceEdition: `fixture-${language}-edition-2`,
    textRevision: "3",
    packVersion: "2",
    variety: "standard",
  };
  const media: PackMediaEvidence = {
    itemId: reference.itemId,
    revision: 2,
    editionId: reference.sourceEdition,
    targetLanguage: language,
    sourceLanguage: language,
    source: { kind: "story", id: `fixture-${language}-source`, canonicalUrl: "https://example.invalid/source", seriesId: null },
    creator: { id: "fixture-creator", displayName: "Synthetic author", role: "creator" },
    publisher: { id: "fixture-publisher", displayName: "Synthetic publisher", role: "publisher" },
    attribution: "Synthetic fixture",
    review: { status: "approved", evidence: "fixture:review/2" },
    rights: {
      status: "cleared",
      licence: "Synthetic fixture",
      evidence: "fixture:licence/2",
      uses: ["embed", "excerpt", "caption_overlay", "annotation", "return"],
      storefrontBlocks: [],
      audiences: ["all"],
      audienceGrants: { all: 200 },
    },
    asset: {
      id: "fixture-asset",
      provider: "fixture",
      providerId: "fixture-provider",
      canonicalUrl: "https://example.invalid/asset",
      sha256: "a".repeat(64),
      window: { startMs: 25, endMs: 500 },
    },
    playback: {
      assetId: "fixture-asset",
      providerId: "fixture-provider",
      status: "verified",
      evidence: "fixture:playback",
      durationMs: 1000,
      region_allowed: null,
      region_blocked: null,
    },
  };
  const cue: PackCueEvidence = {
    id: reference.cueId,
    itemId: reference.itemId,
    itemRevision: 2,
    revision: 3,
    editionId: reference.sourceEdition,
    assetId: media.asset.id,
    language,
    text: text[language],
    startMs: 30,
    endMs: 400,
    evidence: "fixture:cue/3",
    scriptAnalysis: row,
    annotations: language === "ko" ? [{ start: 3, end: 6, senseId: "fixture-ko-sense", exampleProbeIds: ["fixture-ko-example"] }] : [],
  };
  const pack: ActiveTargetPack = {
    schemaVersion: 1,
    contentVersion: 2,
    synthetic: false,
    target: {
      code: language,
      variety: reference.variety,
      capabilities: { feed: false, lessonStarter: true },
      registration: {
        displayName: language,
        regionCode: "US",
        relevanceLanguage: language,
        chartCategoryIds: [null],
        textSearchConfig: "simple",
        tokenizerId: "neutral-whitespace-v1",
        bandEdges: [1, 2, 3, 4, 5, 6, 7],
        lexiconVersion: null,
      },
      admission: { analyzerID: row.analyzerId },
      refs: {
        starterItemIds: [reference.itemId],
        sourceIds: [media.source.id],
        cueIds: [cue.id],
        senseIds: ["fixture-ko-sense"],
        probeIds: ["fixture-ko-example"],
        conceptIds: [],
      },
    },
    sources: [{ id: media.source.id, rights: { status: "cleared" } }],
    items: [{
      id: reference.itemId,
      revision: 2,
      sourceId: media.source.id,
      readiness: "playable",
      media: { evidence: media, cues: [cue] },
    }],
    concepts: [],
  };
  return { media, cue, reference, pack };
}

Deno.test("ordinary lesson materializer preserves reviewed Korean and Russian source bytes and capabilities", () => {
  for (const language of ["ko", "ru"] as const) {
    const { reference, pack, cue } = fixture(language);
    const response = handleReviewedScriptLesson({ v: 1, op: "reviewedScript", reference }, scope.nowMs, () => pack);
    equal(response?.status, 200);
    const decision = materializeReviewedScript(reference, scope, () => pack);
    if (decision.status !== "available") throw new Error(JSON.stringify(decision));
    const { analysis } = decision;
    equal(analysis.schemaVersion, 1);
    equal(analysis.provenance, "reviewed");
    deepStrictEqual(analysis.reference, reference);
    deepStrictEqual(new TextEncoder().encode(analysis.sourceText), new TextEncoder().encode(text[language]));
    deepStrictEqual(JSON.parse(JSON.stringify(response?.body)), JSON.parse(JSON.stringify({ v: 1, status: "available", analysis })));
    equal(analysis.words[0].surface, cue.scriptAnalysis?.words[0].surface);
    equal(analysis.words[0].morphemes?.length, language === "ko" ? 2 : undefined);
    equal(analysis.answers?.canonical, cue.scriptAnalysis?.answers?.canonical);
  }
});

Deno.test("reviewed runtime abstains on automatic-only, mismatched, malformed or retired inputs", () => {
  const { reference, pack, cue } = fixture("ru");
  deepStrictEqual(materializeReviewedScript(reference, scope), { status: "unavailable", reason: "inactive_pack" });
  deepStrictEqual(materializeReviewedScript(reference, scope, () => ({ ...pack, synthetic: true })), {
    status: "unavailable",
    reason: "inactive_pack",
  });
  for (
    const change of [
      { sourceEdition: "old" },
      { textRevision: "2" },
      { packVersion: "1" },
      { variety: "other" },
    ]
  ) {
    deepStrictEqual(materializeReviewedScript({ ...reference, ...change }, scope, () => pack), {
      status: "unavailable",
      reason: "identity_mismatch",
    });
  }
  deepStrictEqual(reviewedSourceAnalysis({ reference, text: cue.text }, undefined), {
    status: "unavailable",
    reason: "automatic_unavailable",
  });
  deepStrictEqual(reviewedSourceAnalysis({ reference, text: cue.text }, { ...ru, words: [{ start: 1, end: 2, surface: "̈" }] }), {
    status: "unavailable",
    reason: "invalid_analysis",
  });
  deepStrictEqual(reviewedSourceAnalysis({ reference, text: cue.text.normalize("NFC") }, ru), {
    status: "unavailable",
    reason: "invalid_analysis",
  });
  equal(handleReviewedScriptLesson({ v: 1, op: "reviewedScript", reference: { ...reference, cueId: "" } }, scope.nowMs)?.status, 400);
  equal(handleReviewedScriptLesson({ v: 1, op: "get" }, scope.nowMs), null);
});

Deno.test("caption display permission alone never leaks script metadata, nor does withdrawn or expired authority", () => {
  const { reference, pack, media, cue } = fixture("ko");
  const displayOnly: PackMediaEvidence = { ...media, rights: { ...media.rights, uses: ["caption_overlay"] } };
  const display = projectPackMedia(displayOnly, { ...scope, targetLanguage: "ko", use: "caption_overlay" }, cue);
  ok(display.ok);
  equal(display.cue?.text, cue.text);
  equal(Object.hasOwn(display.cue ?? {}, "scriptAnalysis"), false);
  for (
    const changed of [
      { ...media, rights: { ...media.rights, status: "withdrawn" as const } },
      displayOnly,
      { ...media, rights: { ...media.rights, audienceGrants: { all: 100 } } },
      { ...media, rights: { ...media.rights, storefrontBlocks: ["US"] } },
    ]
  ) {
    const current = { ...pack, items: [{ ...pack.items[0], media: { evidence: changed, cues: [cue] } }] };
    const result = materializeReviewedScript(reference, scope, () => current);
    deepStrictEqual(result, { status: "unavailable", reason: "annotation_denied" });
  }
});

Deno.test("lesson route ignores client audience and geography overrides", () => {
  const { reference, pack, media, cue } = fixture("ko");
  const spoofed = {
    v: 1,
    op: "reviewedScript",
    reference,
    audience: "adult",
    storefront: "US",
    country: "US",
    playbackCountry: "US",
  };
  const guarded = [
    { ...media, rights: { ...media.rights, audiences: ["adult"], audienceGrants: { adult: null } } },
    { ...media, playback: { ...media.playback, region_allowed: ["US"] } },
    { ...media, rights: { ...media.rights, storefrontBlocks: ["CA"] } },
  ];
  for (const evidence of guarded) {
    const current = { ...pack, items: [{ ...pack.items[0], media: { evidence, cues: [cue] } }] };
    deepStrictEqual(handleReviewedScriptLesson(spoofed, scope.nowMs, () => current), {
      status: 200,
      body: { v: 1, status: "unavailable", reason: "annotation_denied" },
    });
  }
});

Deno.test("the current S06 starter excerpt exposes only an authorized locator to normal media consumers", () => {
  const { reference, pack, cue, media } = fixture("ko");
  const location = { ...scope, targetLanguage: "ko" };
  const excerpt = projectStarterMediaExcerpt({ evidence: media, cues: [cue] }, cue.id, location);
  if (!excerpt) throw new Error("Missing synthetic excerpt");
  const current = readActiveStarterMediaExcerpt(excerpt.reference, location, () => pack);
  deepStrictEqual(current?.reviewedScriptLocator, {
    assetId: media.asset.id,
    cues: [{ reference, analyzerId: ko.analyzerId }],
  });
  equal(Object.hasOwn(current?.displayCue ?? {}, "scriptAnalysis"), false);
  const displayOnly: PackMediaEvidence = { ...media, rights: { ...media.rights, uses: ["excerpt", "caption_overlay"] } };
  const displayPack = { ...pack, items: [{ ...pack.items[0], media: { evidence: displayOnly, cues: [cue] } }] };
  const display = readActiveStarterMediaExcerpt(excerpt.reference, location, () => displayPack);
  equal(display?.displayCue?.text, cue.text);
  equal(display?.reviewedScriptLocator, undefined);
});
