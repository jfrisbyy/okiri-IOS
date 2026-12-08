// FE-15 (wave 4): a first-session request (`starter: true`) asks the starter set (since wave 5 as
// part of the first-open mix, `first_open_test.ts`), and until the owner has curated a starter set
// its unfilled slots flow to the fallback sources, so a first session never opens on an empty page.
// French and the synthetic "xx" (FE-21).

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG, FIRST_SESSION_CONFIG } from "../_shared/config.ts";
import type { CandidateSource, FeedV2Request } from "../_shared/feed_v2_contract.ts";
import { allocateQuotas, assemble, parseFeedRequestV2, planRequest } from "../_shared/feed_v2_select.ts";
import { TOPIC_TREE } from "../_shared/topics.ts";
import { fixtureJson } from "./support/fixtures.ts";
import { configWithXx, languageRuns } from "./support/synthetic_language.ts";

const LANGUAGES = configWithXx().languages;

function request(code: string, over: Partial<FeedV2Request> = {}): FeedV2Request {
  const name = code === "fr" ? "feed_v2_request.json" : "feed_v2_request_xx.json";
  const parsed = parseFeedRequestV2({ ...fixtureJson(name), ...over }, LANGUAGES);
  if (!parsed.ok) throw new Error(parsed.error);
  return parsed.value;
}

type Row = { id: string; source_score: number; channel: string | null };
const rows = (prefix: string, n: number): Row[] =>
  Array.from({ length: n }, (_, i) => ({ id: `${prefix}${i}`, source_score: 1 - i / 100, channel: `${prefix}-ch${i}` }));

Deno.test("first session: the fallback sources are pool sources in the fill order, never the starter itself", () => {
  const fill = CONFIG.feedV2.fillOrder as string[];
  assert(FIRST_SESSION_CONFIG.starterFallbackSources.length > 0);
  for (const s of FIRST_SESSION_CONFIG.starterFallbackSources) {
    assert(s !== "starter");
    assert(fill.includes(s), `${s} is not in feedV2.fillOrder`);
  }
});

Deno.test("first session: a starter request over-fetches the fallback sources for the whole page", () => {
  for (const { code } of languageRuns()) {
    const r = request(code, { starter: true });
    assert((allocateQuotas(r).starter ?? 0) > 0, "the starter set holds slots");
    const plan = planRequest(TOPIC_TREE, r, LANGUAGES[code], null);
    assertEquals(plan.params.starter, true);
    assertEquals(plan.params.limits.starter, (allocateQuotas(r).starter ?? 0) * CONFIG.feedV2.overFetchFactor);
    for (const s of FIRST_SESSION_CONFIG.starterFallbackSources) {
      assertEquals((plan.params.limits as Record<string, number>)[s], r.limit * CONFIG.feedV2.overFetchFactor, `${code}: ${s}`);
    }
  }
});

Deno.test("first session: an ordinary request's limits are unchanged by the fallback", () => {
  for (const { code } of languageRuns()) {
    const r = request(code, { starter: false });
    const plan = planRequest(TOPIC_TREE, r, LANGUAGES[code], null);
    const q = allocateQuotas(r) as Record<string, number>;
    for (const s of FIRST_SESSION_CONFIG.starterFallbackSources) {
      const want = (q[s] ?? 0) > 0 ? q[s] * CONFIG.feedV2.overFetchFactor : undefined;
      assertEquals((plan.params.limits as Record<string, number>)[s], want, `${code}: ${s}`);
    }
  }
});

Deno.test("first session: an uncurated starter set still fills the page from the fallback sources", () => {
  for (const { code } of languageRuns()) {
    const r = request(code, { starter: true });
    const quotas = allocateQuotas(r);
    // No starter rows yet (nothing curated); trending and fresh have stock.
    const bySource = new Map<CandidateSource, Row[]>([
      ["starter", []], ["trending", rows(`${code}t`, r.limit)], ["fresh", rows(`${code}f`, r.limit)],
    ]);
    const asm = assemble(bySource, quotas, (row) => row.channel);
    // Every slot fills (discover pieces join after assembly; `buildResponse` hands their slots on too).
    const poolSlots = r.limit - (quotas.discover ?? 0);
    assertEquals(asm.chosen.length, poolSlots);
    assert(asm.chosen.every((c) => c.source === "trending" || c.source === "fresh"));
  }
});

Deno.test("first session: a curated starter set keeps every slot", () => {
  for (const { code } of languageRuns()) {
    const r = request(code, { starter: true });
    const bySource = new Map<CandidateSource, Row[]>([
      ["starter", rows(`${code}s`, r.limit)], ["trending", rows(`${code}t`, r.limit)],
    ]);
    const quotas = allocateQuotas(r);
    const asm = assemble(bySource, quotas, (row) => row.channel);
    assertEquals(asm.counts.starter, quotas.starter, "the curated set keeps all its slots");
  }
});
