// pack_pregen.ts — wave 5, first open: the first core word packs written before anyone asks
// (docs/news-quality.md, "Packs"; pass 3 notes, "First open: a full, live, easy feed").
//
// A learner with no account is a guest, and a guest only ever REUSES saved library items (security
// audit H3/H4: no generation on a guest's request). So the first packs of the core-words track must
// already exist when the first learner opens the app. This runner walks the first
// `packsPerBand` packs of each band in `bands` (the server lexicon's teaching order, FE-13), and for
// each (pack, native language) asks the library exactly as a guest would (`getItem`); only when
// that finds nothing does it generate the shared pack, with the same rule checks, the pack's own
// check (every lemma taught) and the judge as `lessons` uses. Re-running is cheap: present packs
// are skipped. Without a loaded lexicon the track is empty and nothing happens (`no_lexicon`).

import { CONFIG, PACK_PREGEN_CONFIG } from "./config.ts";
import type { CefrBand } from "./config.ts";
import { corePackProblems, resolveCorePack, trackPage } from "./core_packs.ts";
import type { GetRequest, LessonNeed } from "./lesson_contract.ts";
import { countFailure, generateItem, getItem } from "./lesson_library.ts";
import type { LibraryDeps } from "./lesson_library.ts";
import { isNativeLanguage } from "./languages.ts";
import { utcDayOf } from "./text_utils.ts";

type Widened<T> = T extends number ? number : T extends string ? string : T extends boolean ? boolean
  : { readonly [K in keyof T]: Widened<T[K]> };
export type PackPregenConfig = Widened<typeof PACK_PREGEN_CONFIG>;

export interface PackPregenPlan {
  language: string;
  bands?: number[];
  packsPerBand?: number;
  natives?: string[];
}

export interface PackPregenStats {
  packs: number;
  present: number;
  generated: number;
  failed: number;
  /** R3: failed packs by reason (e.g. `{ "llm_error:402": 24 }`), so `ingest_runs.stats` says why. */
  failedByReason: Record<string, number>;
  stopped: "done" | "max_per_run" | "time" | "global_cap" | "budget" | "no_lexicon";
}

const BANDS: readonly CefrBand[] = ["A1", "A2", "B1", "B2", "C1", "C2"];

function guestRequest(need: LessonNeed): GetRequest {
  return {
    op: "get", requestId: crypto.randomUUID(), entitlement: "guest", need,
    learner: { coverageByBand: [], recurringErrors: [], interests: [], seenItemIds: [] },
  };
}

/** The level a band's packs are written at (`levelByBand`, A1 when unlisted). */
export function levelForBand(band: number, cfg: PackPregenConfig = PACK_PREGEN_CONFIG): CefrBand {
  const l = (cfg.levelByBand as Record<number, string>)[band];
  return (BANDS as readonly string[]).includes(l) ? l as CefrBand : "A1";
}

export async function runPackPregen(
  deps: LibraryDeps, plan: PackPregenPlan, timeLeft: () => number, cfg: PackPregenConfig = PACK_PREGEN_CONFIG,
): Promise<PackPregenStats> {
  const stats: PackPregenStats = { packs: 0, present: 0, generated: 0, failed: 0, failedByReason: {}, stopped: "done" };
  if (!deps.corePacks) return { ...stats, stopped: "no_lexicon" };
  const libCfg = deps.cfg;
  const natives = (plan.natives ?? [...cfg.natives]).filter((n) => n !== plan.language);
  for (const band of plan.bands ?? [...cfg.bands]) {
    const page = await trackPage(deps.corePacks, plan.language, band, 0, plan.packsPerBand ?? cfg.packsPerBand);
    const level = levelForBand(band, cfg);
    for (const ref of page.packs) {
      stats.packs++;
      for (const native of natives) {
        if (timeLeft() <= 0) return { ...stats, stopped: "time" };
        const need: LessonNeed = {
          type: "word_pack", language: plan.language, nativeLanguage: native, level, conceptId: null, targets: [], theme: null, source: null,
          packId: ref.packId,
        };
        const seen = await getItem(deps, guestRequest(need), { tier: "guest", userId: null });
        if (seen.ok) {
          stats.present++;
          continue;
        }
        if (seen.error !== "no_shared_item") {
          countFailure(stats, `lookup:${seen.error}`);
          continue;
        }
        if (stats.generated >= cfg.maxPerRun) return { ...stats, stopped: "max_per_run" };
        const pack = await resolveCorePack(deps.corePacks, plan.language, ref.packId);
        if (!pack) {
          countFailure(stats, "pack_not_found");
          continue;
        }
        const genCfg = libCfg?.generation ?? CONFIG.lessonLibrary.generation;
        if (!(await deps.caps.consumeGlobal("lesson_generate", utcDayOf(deps.now()), genCfg.dailyCap))) return { ...stats, stopped: "global_cap" };
        const made = await generateItem(deps, {
          need: { ...need, targets: pack.lemmas.map((l) => l.target) }, nativeLanguage: native, recurringErrors: [], sourceText: null, source: null,
          personal: false, packId: pack.packId, extraProblems: (item) => corePackProblems(item, pack),
        });
        if (made.ok) stats.generated++;
        else if (made.error === "budget") return { ...stats, stopped: "budget" };
        else countFailure(stats, made.reason);
      }
    }
  }
  if (stats.packs === 0) return { ...stats, stopped: "no_lexicon" };
  return stats;
}

/** The request body as a plan, or why not. Only configured feed languages (each has a lexicon to load). */
export function parsePregenPlan(
  body: unknown, languages: Readonly<Record<string, unknown>> = CONFIG.languages,
): { ok: true; value: PackPregenPlan } | { ok: false; error: string } {
  if (typeof body !== "object" || body === null || Array.isArray(body)) return { ok: false, error: "body must be an object" };
  const b = body as Record<string, unknown>;
  if (typeof b.language !== "string" || !Object.prototype.hasOwnProperty.call(languages, b.language)) {
    return { ok: false, error: "language must be a configured feed language" };
  }
  const plan: PackPregenPlan = { language: b.language };
  if (b.bands !== undefined) {
    if (!Array.isArray(b.bands) || b.bands.length === 0 || b.bands.length > 7 || !b.bands.every((x) => Number.isInteger(x) && x >= 1 && x <= 7)) {
      return { ok: false, error: "bands must be 1…7" };
    }
    plan.bands = b.bands as number[];
  }
  if (b.packsPerBand !== undefined) {
    if (!Number.isInteger(b.packsPerBand) || (b.packsPerBand as number) < 1 || (b.packsPerBand as number) > CONFIG.corePacks.maxPageSize) {
      return { ok: false, error: `packsPerBand must be 1…${CONFIG.corePacks.maxPageSize}` };
    }
    plan.packsPerBand = b.packsPerBand as number;
  }
  if (b.natives !== undefined) {
    if (!Array.isArray(b.natives) || b.natives.length === 0 || !b.natives.every((n) => isNativeLanguage(n))) {
      return { ok: false, error: "natives must be launch native languages" };
    }
    plan.natives = b.natives as string[];
  }
  return { ok: true, value: plan };
}
