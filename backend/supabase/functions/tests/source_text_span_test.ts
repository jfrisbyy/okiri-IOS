import assert, { deepStrictEqual as assertEquals, notStrictEqual as assertNotEquals } from "node:assert/strict";
import {
  languagePlugin,
  type SourceSegmentation,
  sourceSegmentation,
  sourceSegmentationCacheKey,
  sourceSpanText,
  type SourceTextCue,
  type SourceTextSpan,
  validateSourceSegmentation,
} from "../_shared/lang/index.ts";

// Swift and TypeScript read the same file, including its decomposed source text.
const fixture: {
  cue: SourceTextCue;
  span: SourceTextSpan;
  expectedText: string;
  nonBoundaryOffsets: number[];
} = JSON.parse(Deno.readTextFileSync(new URL("../../../../ios/OkiriTests/Fixtures/source-text-span-v1.json", import.meta.url)));
const { cue, span, expectedText } = fixture;

Deno.test("source span preserves the exact original UTF-16 text and revision", () => {
  assertEquals(span.reference.textRevision, "synthetic-r1");
  assertEquals(sourceSpanText(cue, span), expectedText);
  assertNotEquals(expectedText, expectedText.normalize());
  for (const offset of fixture.nonBoundaryOffsets) {
    assertEquals(sourceSpanText(cue, { ...span, start: offset }), undefined);
    assertEquals(sourceSpanText(cue, { ...span, start: 0, end: offset }), undefined);
  }
  for (const [start, end] of [[-1, 1], [5, 5], [9, 5], [5, Number.MAX_SAFE_INTEGER], [5, 8.5]]) {
    assertEquals(sourceSpanText(cue, { ...span, start, end }), undefined);
  }
  assertEquals(sourceSpanText({ ...cue, text: cue.text + "\uD800" }, span), undefined);
  const invalidReference = { ...cue.reference, cueId: "\uD800" };
  assertEquals(sourceSpanText({ ...cue, reference: invalidReference }, { ...span, reference: invalidReference }), undefined);
});

Deno.test("validation distinguishes grapheme boundaries from synthetic linguistic batches", () => {
  for (
    const { language, text, segments, granularity } of [
      { language: "ja", text: "私は食べました", segments: [{ start: 2, end: 7, surface: "食べました" }], granularity: "word" },
      { language: "zh", text: "我喜欢中文", segments: [{ start: 3, end: 5, surface: "中文" }], granularity: "word" },
      {
        language: "fr",
        text: "L’école",
        segments: [{ start: 0, end: 2, surface: "L’" }, { start: 2, end: 7, surface: "école" }],
        granularity: "morpheme",
      },
    ] as const
  ) {
    const reference = { ...cue.reference, targetLanguage: language, sourceLanguage: language };
    const batch = { reference, offsetUnit: "utf16", segmenterId: "synthetic-v1", granularity, segments } as const;
    assert(validateSourceSegmentation({ reference, text }, batch));
  }
  // The existing French lexical consumer still gets normalised elision tokens.
  assertEquals(languagePlugin("fr").tokenize("L’école"), ["l'", "école"]);
});

Deno.test("source analyser lookup and segmentation cache separate target, cue revision and analysis version", async () => {
  const alternate = { ...cue, reference: { ...cue.reference, targetLanguage: "fr" } };
  const adapter = {
    ...languagePlugin("ko"),
    segmentSource: (source: SourceTextCue): SourceSegmentation => ({
      reference: source.reference,
      offsetUnit: "utf16",
      segmenterId: "synthetic-v1",
      granularity: "word",
      segments: [{ start: span.start, end: span.end, surface: expectedText }],
    }),
  };
  const first = await sourceSegmentation(cue, { ko: adapter });
  const second = await sourceSegmentation(alternate, { ko: adapter });
  assert(first.status === "available" && second.status === "available");
  const a = first.segmentation;
  const b = second.segmentation;
  assertNotEquals(sourceSegmentationCacheKey(a), sourceSegmentationCacheKey(b));
  assertNotEquals(sourceSegmentationCacheKey(a), sourceSegmentationCacheKey({ ...a, segmenterId: "synthetic-v2" }));
  assertNotEquals(
    sourceSegmentationCacheKey(a),
    sourceSegmentationCacheKey({ ...a, reference: { ...a.reference, textRevision: "synthetic-r2" } }),
  );
  assertEquals(sourceSpanText(alternate, span), undefined);
  assertEquals(sourceSpanText(alternate, { ...span, reference: alternate.reference }), expectedText);
  assert(!validateSourceSegmentation(alternate, a));
  assert(!validateSourceSegmentation(cue, { ...a, segments: [{ ...a.segments[0], surface: expectedText.normalize() }] }));
  assert(!validateSourceSegmentation(cue, { ...a, segments: [{ start: 6, end: span.end, surface: cue.text.slice(6) }] }));
  assert(!validateSourceSegmentation(cue, { ...a, segments: [...a.segments, ...a.segments] }));
  assert(!validateSourceSegmentation(cue, { ...a, segments: [null] }));
  assert(!validateSourceSegmentation(cue, { ...a, segments: undefined }));
  assert(!validateSourceSegmentation({ ...cue, text: cue.text + "\uD800" }, a));
  assertEquals(cue.text, alternate.text);

  assertEquals(await sourceSegmentation(cue), { status: "unavailable", reason: "no_segmenter" });
  assertEquals(await sourceSegmentation(alternate, { ko: { ...adapter, segmentSource: () => a } }), {
    status: "unavailable",
    reason: "invalid_segments",
  });
  assertEquals(sourceSpanText(cue, span), expectedText, "grapheme selection is independent of the analyser");
});
