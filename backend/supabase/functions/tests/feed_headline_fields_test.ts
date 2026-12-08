// Wave 5, the card overhaul: the headline sandwich's optional v2 item fields.
// `nativeHeadline` (the headline in the request's native language) and `targetLine`
// (one short A1 target-language line) are optional and need no version bump: each is
// a non-empty string within its length, null, or absent. The French fixture's news
// item carries both (placeholder text only); the iOS decoder reads them from the same
// bytes (FeedCardDesignTests). French and the synthetic "xx" language.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import {
  feedV2ItemProblems, feedV2ResponseProblems, MAX_NATIVE_HEADLINE_CHARS, MAX_TARGET_LINE_CHARS,
} from "../_shared/feed_v2_contract.ts";
import { fixtureJson } from "./support/fixtures.ts";

// deno-lint-ignore no-explicit-any
type Json = any;

function newsItem(): Json {
  const response: Json = fixtureJson("feed_v2_response.json");
  const item = response.items.find((it: Json) => it.kind === "news");
  assert(item, "the French fixture has a news item");
  return structuredClone(item);
}

Deno.test("the French fixture's news item carries both sandwich fields and conforms", () => {
  const item = newsItem();
  assertEquals(typeof item.nativeHeadline, "string");
  assertEquals(typeof item.targetLine, "string");
  assertEquals(feedV2ItemProblems(item), []);
  assertEquals(feedV2ResponseProblems(fixtureJson("feed_v2_response.json")), []);
});

Deno.test("the synthetic language's fixture has none and still conforms (the fields are optional)", () => {
  const response: Json = fixtureJson("feed_v2_response_xx.json");
  assertEquals(response.language, "xx");
  for (const it of response.items) {
    assert(!("nativeHeadline" in it) && !("targetLine" in it), it.id);
  }
  assertEquals(feedV2ResponseProblems(response), []);
});

Deno.test("absent, null and well-formed values pass; empty, blank, too long and non-strings fail", () => {
  for (const key of ["nativeHeadline", "targetLine"]) {
    const max = key === "nativeHeadline" ? MAX_NATIVE_HEADLINE_CHARS : MAX_TARGET_LINE_CHARS;
    const absent = newsItem();
    delete absent[key];
    assertEquals(feedV2ItemProblems(absent), [], `${key} absent`);
    for (const ok of [null, "x", "a".repeat(max)]) {
      const item = newsItem();
      item[key] = ok;
      assertEquals(feedV2ItemProblems(item), [], `${key} = ${JSON.stringify(ok)}`);
    }
    for (const bad of ["", "   ", "a".repeat(max + 1), 7, ["x"], { t: "x" }]) {
      const item = newsItem();
      item[key] = bad;
      const problems = feedV2ItemProblems(item);
      assertEquals(problems.length, 1, `${key} = ${JSON.stringify(bad).slice(0, 20)}`);
      assert(problems[0].includes(key));
    }
  }
});

Deno.test("video items may carry them too (any content kind), and a future kind is not checked", () => {
  const response: Json = fixtureJson("feed_v2_response.json");
  const video = structuredClone(response.items.find((it: Json) => it.kind === "short"));
  video.nativeHeadline = "x";
  video.targetLine = "y";
  assertEquals(feedV2ItemProblems(video), []);
  video.targetLine = "";
  assertEquals(feedV2ItemProblems(video).length, 1);
  const future = structuredClone(response.items.find((it: Json) => it.kind === "podcast"));
  future.targetLine = "";
  assertEquals(feedV2ItemProblems(future), [], "unknown kinds are skipped by clients, not checked");
});
