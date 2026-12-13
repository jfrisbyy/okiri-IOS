// Exercise the guest lookup against a disposable copy of the proposed inventory.
// Use the same request fields as MicroPackService and the saved teaching order.
import { deepStrictEqual, equal, ok } from "node:assert/strict";
import { type CefrBand, CONFIG, PACK_PREGEN_CONFIG } from "../../supabase/functions/_shared/config.ts";
import { MemoryCorePacks, trackPage } from "../../supabase/functions/_shared/core_packs.ts";
import { isNativeLanguage, isTargetLanguage } from "../../supabase/functions/_shared/languages.ts";
import { normalizeTarget, parseRequest } from "../../supabase/functions/_shared/lesson_contract.ts";
import { getItem, type LibraryDeps, MemoryLessonLibrary } from "../../supabase/functions/_shared/lesson_library.ts";
import { emptyStats } from "../../supabase/functions/_shared/lesson_quality.ts";
import { MemoryCaps } from "../../supabase/functions/_shared/originals_memory.ts";
import { type ImportFile, type PlanCase } from "../lesson_import/validate.ts";

function unexpected(): never {
  throw new Error("A guest lookup tried to generate, fetch or profile content.");
}

export function guestLookup(deps: LibraryDeps, c: PlanCase, level: CefrBand = c.need.level) {
  const parsed = parseRequest({
    v: CONFIG.lessonLibrary.contractVersion,
    op: "get",
    requestId: "01010101-0000-4000-8000-000000000001",
    entitlement: "guest",
    need: { ...c.need, nativeLanguage: c.nativeLanguage, targets: [], level },
  }, isTargetLanguage, isNativeLanguage);
  ok(parsed.ok && parsed.value.op === "get", "Invalid guest request for " + c.id);
  return getItem(deps, parsed.value, { tier: "guest", userId: null });
}

export function guestLibrary(rows: [number, string, number][]) {
  const corePacks = new MemoryCorePacks({ fr: rows.map(([id, lemma, band]) => ({ id, lemma, band })) });
  const store = new MemoryLessonLibrary();
  return {
    corePacks,
    store,
    caps: new MemoryCaps(),
    sources: { text: unexpected },
    llm: { complete: unexpected },
    now: unexpected,
    newId: unexpected,
    bandProfile: unexpected,
  };
}

export async function rehearse(cases: PlanCase[], accepted: Map<string, ImportFile>, rows: [number, string, number][]) {
  const deps = guestLibrary(rows);
  for (const { item, judge } of accepted.values()) {
    await deps.store.insert(item, emptyStats(judge.score));
  }
  equal(deps.store.items.size, accepted.size, "Duplicate library id");
  const firstPacks = [];
  const packCases = cases.filter((c) => c.need.packId);
  const byPack = new Map(packCases.map((c) => [c.need.packId, c]));
  for (const band of PACK_PREGEN_CONFIG.bands) {
    const page = await trackPage(deps.corePacks, "fr", band, 0, PACK_PREGEN_CONFIG.packsPerBand);
    const missing = [];
    for (const p of page.packs) {
      const c = byPack.get(p.packId);
      ok(c, "Track pack missing from plan " + p.packId);
      if (!accepted.has(c.id)) missing.push(c.id);
    }
    firstPacks.push({ band, requested: page.packs.length, missing });
  }

  const packsWithUnmappedTargets = [];
  for (const c of cases) {
    const result = await guestLookup(deps, c);
    const f = accepted.get(c.id);
    if (!f) {
      deepStrictEqual(result, { ok: false, error: "no_shared_item" }, c.id);
      continue;
    }
    ok(result.ok && result.reused && result.item.id === f.item.id, c.id);
    if (c.need.packId) {
      equal(result.pack?.packId, c.need.packId);
      const mapped = result.pack!.lemmas.map((l) => l.target);
      deepStrictEqual(mapped, c.need.targets.map(normalizeTarget), c.id);
      const extra = f.item.targets.filter((t) => !mapped.includes(t));
      if (extra.length) packsWithUnmappedTargets.push({
        id: c.id,
        extraEntries: extra.length,
        questions: f.item.questions.filter((q) => q.targets.some((t) => extra.includes(t))).map((q) => q.id),
      });
    }
  }
  // The iOS pack request carries the learner's level, which may differ from
  // levelForBand. Count only exact pack id hits through the normal fit path.
  const byLearnerLevel = [];
  for (const level of ["A1", "A2", "B1"] as const) {
    let reused = 0;
    for (const c of packCases) {
      const result = await guestLookup(deps, c, level);
      if (result.ok) {
        ok(result.reused && result.item.id === accepted.get(c.id)?.item.id && result.pack?.packId === c.need.packId, c.id);
        reused++;
      } else equal(result.error, "no_shared_item", c.id);
    }
    byLearnerLevel.push({ level, requested: packCases.length, reused });
  }
  return {
    source: "In memory with the 9 December 2026 teaching order and unprofiled candidate files",
    atPlannedLevel: { requested: cases.length, reused: accepted.size, noSharedItem: cases.length - accepted.size },
    firstPacks,
    packsWithUnmappedTargets,
    packLookupsByLearnerLevel: byLearnerLevel,
  };
}
