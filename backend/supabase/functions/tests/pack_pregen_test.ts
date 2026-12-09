// Wave 5, first open: the first core word packs written before anyone asks (pack_pregen.ts). A guest
// only reuses saved packs (H3/H4), so after a run the guest path must find them; re-running is
// cheap; no lexicon means nothing to do. Deterministic stubs; placeholder lemmas; French and "xx".

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG, PACK_PREGEN_CONFIG } from "../_shared/config.ts";
import { corePackId, MemoryCorePacks } from "../_shared/core_packs.ts";
import type { GetRequest } from "../_shared/lesson_contract.ts";
import { getItem } from "../_shared/lesson_library.ts";
import { levelForBand, parsePregenPlan, runPackPregen } from "../_shared/pack_pregen.ts";
import { harness } from "./support/lesson_stub.ts";
import { configWithXx } from "./support/synthetic_language.ts";

const LANGS = ["fr", "xx"];

/** Band 1 holds exactly the fixture pack's words (tgt-a … tgt-d); band 2 one pack the fixture cannot teach. */
function lexicon(language: string): MemoryCorePacks {
  return new MemoryCorePacks({
    [language]: [
      ...["tgt-a", "tgt-b", "tgt-c", "tgt-d"].map((w, i) => ({ id: 101 + i, lemma: w, band: 1 })),
      ...["tgt-x", "tgt-y", "tgt-z"].map((w, i) => ({ id: 201 + i, lemma: w, band: 2 })),
    ],
  });
}

function guest(language: string, packId: string): GetRequest {
  return {
    op: "get", requestId: "0c0c0c0c-0000-4000-8000-000000000039", entitlement: null,
    need: { type: "word_pack", language, nativeLanguage: "en", level: "A1", conceptId: null, targets: [], theme: null, source: null, packId },
    learner: { coverageByBand: [], recurringErrors: [], interests: [], seenItemIds: [] },
  };
}

Deno.test("pack pregen: the first packs are generated once for everyone, then a guest finds them; a re-run only checks", async () => {
  for (const language of LANGS) {
    const h = harness();
    h.deps.corePacks = lexicon(language);
    const packId = corePackId(language, [101, 102, 103, 104]);
    assertEquals(await getItem(h.deps, guest(language, packId), { tier: "guest", userId: null }), { ok: false, error: "no_shared_item" });
    const stats = await runPackPregen(h.deps, { language, bands: [1, 2] }, () => 100_000);
    assertEquals(stats, { packs: 2, present: 0, generated: 1, failed: 1, failedByReason: { rules: 1 }, stopped: "done" }, language);
    const got = await getItem(h.deps, guest(language, packId), { tier: "guest", userId: null });
    assert(got.ok && got.reused && got.item.packId === packId && !got.item.personal, `${language}: the guest path finds the pack`);
    const calls = h.stub.calls.length;
    const again = await runPackPregen(h.deps, { language, bands: [1] }, () => 100_000);
    assertEquals([again.present, again.generated], [1, 0]);
    assertEquals(h.stub.calls.length, calls, "present packs cost nothing");
  }
});

Deno.test("pack pregen: no lexicon, the run cap, the time budget and the daily generation cap stop it", async () => {
  for (const language of LANGS) {
    const none = harness();
    assertEquals((await runPackPregen(none.deps, { language }, () => 100_000)).stopped, "no_lexicon");
    none.deps.corePacks = new MemoryCorePacks();
    assertEquals((await runPackPregen(none.deps, { language }, () => 100_000)).stopped, "no_lexicon");

    const capped = harness();
    capped.deps.corePacks = lexicon(language);
    const cfg = { ...PACK_PREGEN_CONFIG, maxPerRun: 0 };
    assertEquals((await runPackPregen(capped.deps, { language, bands: [1] }, () => 100_000, cfg)).stopped, "max_per_run");
    assertEquals((await runPackPregen(capped.deps, { language, bands: [1] }, () => 0)).stopped, "time");
    const day = harness();
    day.deps.corePacks = lexicon(language);
    day.deps.cfg = { ...structuredClone(CONFIG.lessonLibrary), generation: { ...CONFIG.lessonLibrary.generation, dailyCap: 0 } } as unknown as typeof CONFIG.lessonLibrary;
    assertEquals((await runPackPregen(day.deps, { language, bands: [1] }, () => 100_000)).stopped, "global_cap");
  }
});

Deno.test("pack pregen: the request names a configured language and sane bands; levels follow the band", () => {
  const xx = configWithXx().languages;
  for (const language of LANGS) {
    assert(parsePregenPlan({ language, bands: [1, 2], packsPerBand: 12, natives: ["en"] }, xx).ok);
  }
  assert(parsePregenPlan({ language: "fr" }).ok);
  assert(!parsePregenPlan({ language: "xx" }).ok, "xx is test data, never shipped in CONFIG");
  for (const bad of [null, [], { language: "zz" }, { language: "fr", bands: [0] }, { language: "fr", bands: [] }, { language: "fr", packsPerBand: 999 },
    { language: "fr", natives: ["zz"] }]) {
    assert(!parsePregenPlan(bad).ok, JSON.stringify(bad));
  }
  assertEquals(levelForBand(1), "A1");
  assertEquals(levelForBand(3), "A2");
  assertEquals(levelForBand(99), "A1");
});
