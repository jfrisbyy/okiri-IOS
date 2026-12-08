// FE-13: the core-words track and core word packs. Pack ids name their lemma ids; the track lists a
// band's packs in the lexicon's teaching order (ordinals, ids and bands only, never a rank or a
// word); a core pack is one shared library item for every learner and tier, generated once per pack
// and native language and reused, and it must teach every lemma of the pack. Deterministic stubs
// only. Every language-keyed test runs for French and the synthetic "xx". Lemma text is placeholder.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import {
  chunkTrack, corePackId, corePackProblems, isItemForPack, MemoryCorePacks, parseCorePackId, resolveCorePack, trackPage,
} from "../_shared/core_packs.ts";
import type { CoreLemma } from "../_shared/core_packs.ts";
import { parseRequest } from "../_shared/lesson_contract.ts";
import type { GetRequest, LessonNeed } from "../_shared/lesson_contract.ts";
import { getItem } from "../_shared/lesson_library.ts";
import { harness } from "./support/lesson_stub.ts";

const LANGS = ["fr", "xx"];
const PAID = { tier: "paid" as const, userId: "11111111-1111-4111-8111-111111111111" };
const FREE = { tier: "free" as const, userId: "22222222-2222-4222-8222-222222222222" };
const GUEST = { tier: "guest" as const, userId: null };
const isTarget = (c: string) => LANGS.includes(c);
const isNative = (c: string) => c === "en";

/** A placeholder word for index i (letters only: a pack entry has no digits). */
function letters(i: number): string {
  let s = "";
  let n = i;
  do {
    s = String.fromCharCode(97 + (n % 26)) + s;
    n = Math.floor(n / 26) - 1;
  } while (n >= 0);
  return s;
}

/** A band's teaching order: placeholder lemmas, ids from `first`. */
function band(n: number, count: number, first: number, word = (i: number) => `tgt-w${letters(first + i)}`): CoreLemma[] {
  return Array.from({ length: count }, (_, i) => ({ id: first + i, lemma: word(i), band: n }));
}

/** The fixture word pack's entries are tgt-a … tgt-d: a lexicon whose first band-1 pack is exactly those. */
function fixtureLexicon(language: string): MemoryCorePacks {
  const words = ["tgt-a", "tgt-b", "tgt-c", "tgt-d", "tgt-e"];
  return new MemoryCorePacks({
    [language]: [
      ...words.map((w, i) => ({ id: 101 + i, lemma: w, band: 1 })),
      ...band(1, 20, 200),
      ...band(2, 12, 900),
    ],
  });
}

function need(language: string, packId: string, over: Partial<LessonNeed> = {}): LessonNeed {
  return { type: "word_pack", language, nativeLanguage: "en", level: "A1", conceptId: null, targets: [], theme: null, source: null, packId, ...over };
}

function req(n: LessonNeed, seen: string[] = []): GetRequest {
  return {
    op: "get", requestId: "0c0c0c0c-0000-4000-8000-000000000013", entitlement: null, need: n,
    learner: { coverageByBand: [0.9, 0.5, 0.2, 0.1, 0, 0, 0, 0], recurringErrors: ["negation"], interests: ["football"], seenItemIds: seen },
  };
}

// ---------------------------------------------------------------------------
// Pack ids and the track (pure)

Deno.test("core packs: a pack id names its language and lemma ids; anything else is refused", () => {
  for (const language of LANGS) {
    const id = corePackId(language, [12, 7, 400]);
    assertEquals(id, `core:${language}:12.7.400`);
    assertEquals(parseCorePackId(id), { language, lemmaIds: [12, 7, 400] });
    for (const bad of [`core:${language}:12.12.7`, `core:${language}:1.2`, `core:${language}:1.2.3.4.5.6.7`, `core:${language}:0.1.2`,
      `pack:${language}:1.2.3`, `core:${language}:1.2.x`, `core:${language.toUpperCase()}:1.2.3`, 42, null]) {
      assertEquals(parseCorePackId(bad), null, `${language}: ${String(bad)}`);
    }
  }
});

Deno.test("core track: slices of the band's teaching order keep their ordinals; short or unteachable slices are skipped", () => {
  for (const language of LANGS) {
    const size = CONFIG.corePacks.packSize;
    const rows = band(1, size * 3, 1);
    // Slice 1: all but two lemmas are digits or out of band, so it is skipped but keeps its ordinal.
    rows[size].lemma = "123";
    rows[size + 1].band = 2;
    rows[size + 2].lemma = "a<b>";
    const packs = chunkTrack(language, 1, 10, rows, true);
    assertEquals(packs.map((p) => p.ordinal), [10, 12]);
    assert(packs.every((p) => p.kind === "word" && p.band === 1 && p.lemmaIds.length === size));
    assertEquals(packs[0].packId, corePackId(language, [1, 2, 3, 4, 5]));
    // A trailing partial slice waits for the rest of the band unless the band ends there.
    const partial = band(1, size + 3, 1);
    assertEquals(chunkTrack(language, 1, 0, partial, false).length, 1);
    assertEquals(chunkTrack(language, 1, 0, partial, true).length, 2);
    // No rank and no word in what the device receives.
    for (const p of packs) assertEquals(Object.keys(p).sort(), ["band", "kind", "lemmaIds", "ordinal", "packId"]);
  }
});

Deno.test("core track: pages follow the teaching order from the ordinal asked for, and say where to continue", async () => {
  for (const language of LANGS) {
    const size = CONFIG.corePacks.packSize;
    const source = new MemoryCorePacks({ [language]: [...band(1, size * 14, 1), ...band(2, size * 2, 5_000)] });
    const first = await trackPage(source, language, 1, 0, 6);
    assertEquals(first.packs.map((p) => p.ordinal), [0, 1, 2, 3, 4, 5]);
    assertEquals(first.next, 6);
    const second = await trackPage(source, language, 1, first.next!, 6);
    assertEquals(second.packs.map((p) => p.ordinal), [6, 7, 8, 9, 10, 11]);
    const last = await trackPage(source, language, 1, second.next!, 6);
    assertEquals(last.packs.map((p) => p.ordinal), [12, 13]);
    assertEquals(last.next, null);
    // Consecutive pages never overlap and keep the server's order.
    const ids = [...first.packs, ...second.packs, ...last.packs].flatMap((p) => p.lemmaIds);
    assertEquals(ids, Array.from({ length: size * 14 }, (_, i) => i + 1));
    // Another band, and a language with no lexicon.
    assertEquals((await trackPage(source, language, 2, 0, 6)).packs.length, 2);
    assertEquals(await trackPage(new MemoryCorePacks(), language, 1, 0, 6), { packs: [], next: null });
  }
});

Deno.test("core packs: a pack resolves to its lemmas' targets, and not once one of them is retired or another language's", async () => {
  for (const language of LANGS) {
    const lex = fixtureLexicon(language);
    const id = corePackId(language, [101, 102, 103, 104]);
    const pack = await resolveCorePack(lex, language, id);
    assertEquals(pack?.lemmas.map((l) => l.target), ["tgt-a", "tgt-b", "tgt-c", "tgt-d"]);
    assertEquals(pack?.lemmas.map((l) => l.band), [1, 1, 1, 1]);
    assertEquals(await resolveCorePack(lex, language === "fr" ? "xx" : "fr", id), null);
    lex.retired.add(103);
    assertEquals(await resolveCorePack(lex, language, id), null);
  }
});

// ---------------------------------------------------------------------------
// The contract

Deno.test("lessons contract: a track request and a core-pack need parse; malformed ones are refused", () => {
  for (const language of LANGS) {
    const t = parseRequest({ v: 1, op: "track", language, band: 2, after: 6, limit: 6 }, isTarget, isNative);
    assert(t.ok && t.value.op === "track" && t.value.band === 2 && t.value.after === 6);
    const d = parseRequest({ v: 1, op: "track", language, band: 1 }, isTarget, isNative);
    assert(d.ok && d.value.op === "track" && d.value.after === 0 && d.value.limit === CONFIG.corePacks.pageSize);
    for (const bad of [{ band: 0 }, { band: 8 }, { band: 1.5 }, { band: 1, after: -1 }, { band: 1, limit: 0 }, { band: 1, limit: 999 }]) {
      assert(!parseRequest({ v: 1, op: "track", language, ...bad }, isTarget, isNative).ok, JSON.stringify(bad));
    }
    assert(!parseRequest({ v: 1, op: "track", language: "zz", band: 1 }, isTarget, isNative).ok);

    const packId = corePackId(language, [101, 102, 103]);
    const body = (n: Record<string, unknown>) => ({
      v: 1, op: "get", requestId: "0c0c0c0c-0000-4000-8000-000000000013", need: { type: "word_pack", language, nativeLanguage: "en", level: "A1", ...n },
    });
    const ok = parseRequest(body({ packId, targets: ["ignored"] }), isTarget, isNative);
    assert(ok.ok && ok.value.op === "get" && ok.value.need.packId === packId && ok.value.need.targets.length === 0);
    const other = language === "fr" ? "xx" : "fr";
    assert(!parseRequest(body({ packId: corePackId(other, [1, 2, 3]) }), isTarget, isNative).ok, "another language's pack");
    assert(!parseRequest(body({ packId: "core:fr:1" }), isTarget, isNative).ok, "a malformed pack id");
    assert(!parseRequest(body({ packId, type: "phrase_pack" }), isTarget, isNative).ok, "only a word pack");
    assert(!parseRequest(body({ packId, conceptId: "negation" }), isTarget, isNative).ok, "no concept");
    assert(!parseRequest(body({ packId, theme: "football" }), isTarget, isNative).ok, "no theme");
    // A plain word pack still needs targets or a concept.
    assert(!parseRequest(body({}), isTarget, isNative).ok);
  }
});

// ---------------------------------------------------------------------------
// The library path

Deno.test("core packs: one shared item per pack for every tier, generated once and then reused, with the pack's lemma map", async () => {
  for (const language of LANGS) {
    const h = harness();
    h.deps.corePacks = fixtureLexicon(language);
    const packId = corePackId(language, [101, 102, 103, 104]);
    // H3: a guest reuses only; the first item is made for a signed-in learner (or lesson_starter).
    assertEquals(await getItem(h.deps, req(need(language, packId)), GUEST), { ok: false, error: "no_shared_item" });
    const first = await getItem(h.deps, req(need(language, packId)), FREE);
    assert(first.ok, `${language}: ${JSON.stringify(first)}`);
    assert(!first.reused && first.item.packId === packId && !first.item.personal && first.item.type === "word_pack");
    assertEquals(first.pack?.lemmas.map((l) => [l.lemmaId, l.target]), [[101, "tgt-a"], [102, "tgt-b"], [103, "tgt-c"], [104, "tgt-d"]]);
    // Nothing personal reached the prompt: no recurring errors, no interests, no theme.
    assert(!h.stub.calls.some((c) => c.system.includes("negation") || c.system.includes("football")));
    const calls = h.stub.calls.length;
    for (const caller of [FREE, PAID, GUEST]) {
      const again = await getItem(h.deps, req(need(language, packId), [first.item.id]), caller);
      assert(again.ok && again.reused && again.item.id === first.item.id, `${language} ${caller.tier}: the pack is shared, seen or not`);
      assertEquals(again.pack?.packId, packId);
    }
    assertEquals(h.stub.calls.length, calls, "reuse is free");
    // Another pack with words the saved item does not teach is never answered with it.
    const elsewhere = await getItem(h.deps, req(need(language, corePackId(language, [101, 102, 105]))), GUEST);
    assert(!elsewhere.ok || elsewhere.item.id !== first.item.id);
  }
});

Deno.test("core packs: an item that leaves out a lemma of the pack is rejected; an unknown or retired pack is not found", async () => {
  for (const language of LANGS) {
    const h = harness();
    const lex = fixtureLexicon(language);
    h.deps.corePacks = lex;
    // The fixture writer's pack teaches tgt-a … tgt-d, never tgt-e.
    const out = await getItem(h.deps, req(need(language, corePackId(language, [101, 102, 105]))), PAID);
    assertEquals(out, { ok: false, error: "generation_failed" });
    assert(h.store.rejections.length > 0 && h.store.rejections.every((r) => r.stage === "rules" && r.problems.includes("pack:missing_lemma:105")));
    lex.retired.add(102);
    assertEquals(await getItem(h.deps, req(need(language, corePackId(language, [101, 102, 103]))), PAID), { ok: false, error: "pack_not_found" });
    const without = harness();
    assertEquals(await getItem(without.deps, req(need(language, corePackId(language, [101, 102, 103]))), PAID), { ok: false, error: "pack_not_found" });
  }
});

Deno.test("core packs: the rule check and the pack match read the item's entries", async () => {
  for (const language of LANGS) {
    const h = harness();
    h.deps.corePacks = fixtureLexicon(language);
    const packId = corePackId(language, [101, 102, 103, 104]);
    const got = await getItem(h.deps, req(need(language, packId)), FREE);
    assert(got.ok);
    const pack = (await resolveCorePack(h.deps.corePacks, language, packId))!;
    assertEquals(corePackProblems(got.item, pack), []);
    assert(isItemForPack(got.item, pack));
    assert(!isItemForPack({ ...got.item, packId: null }, pack), "an item saved for another need");
    assert(!isItemForPack({ ...got.item, personal: true }, pack), "never a personal item");
    assertEquals(corePackProblems({ ...got.item, entries: got.item.entries.slice(1) }, pack), ["pack:missing_lemma:101"]);
  }
});
