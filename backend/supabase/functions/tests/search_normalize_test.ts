// Learner query normalisation: what is sent, and the shared-cache key.
// Synthetic strings (with accented letters), not learner-facing French.

import { assertEquals } from "jsr:@std/assert@1.0.13";
import { foldDiacritics, normaliseQuery } from "../_shared/search_normalize.ts";

const norm = (q: string) => normaliseQuery(q, 2, 100);

Deno.test("whitespace, case and punctuation are normalised; accents kept in the query", () => {
  const r = norm("  Àbc   DÉF!!  ghi?  ");
  assertEquals(r, { ok: true, value: { query: "àbc déf ghi", cacheKey: "abc def ghi" } });
});

Deno.test("typographic apostrophes and dashes are unified", () => {
  const r = norm("l’abc — d‐ef");
  assertEquals(r.ok && r.value.query, "l'abc d-ef");
});

Deno.test("decomposed and composed accents give one key", () => {
  const composed = norm("été");          // é t é
  const decomposed = norm("été");       // e + combining acute
  assertEquals(composed.ok && composed.value.query, decomposed.ok && decomposed.value.query);
  assertEquals(composed.ok && composed.value.cacheKey, "ete");
});

Deno.test("control characters, emoji and lone marks go", () => {
  const r = norm("abc\u0000 ​ def 😀 ' - ghi");
  assertEquals(r.ok && r.value.query, "abc def ghi");
});

Deno.test("useful query characters stay", () => {
  const r = norm("c++ & c# 2026");
  assertEquals(r.ok && r.value.query, "c++ & c# 2026");
});

Deno.test("length limits", () => {
  assertEquals(norm("   "), { ok: false, reason: "empty" });
  assertEquals(norm("?!"), { ok: false, reason: "empty" });
  assertEquals(norm("a"), { ok: false, reason: "too_short" });
  assertEquals(norm("a".repeat(101)), { ok: false, reason: "too_long" });
  assertEquals(norm("a".repeat(100)).ok, true);
});

Deno.test("folding keeps ligature letters", () => {
  assertEquals(foldDiacritics("œ æ ç ñ"), "œ æ c n");
});
