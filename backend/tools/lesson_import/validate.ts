// validate.ts — the checks every import file must pass, offline and again at import time (pure; no database).
// An import file is one item an offline writer produced for one need of the plan, already past the production
// reader, the rule checks and the judge(s) in eval.ts. Nothing here trusts that: every rule runs again.

import { createHash } from "node:crypto";
import { isDeepStrictEqual } from "node:util";
import { CONFIG } from "../../supabase/functions/_shared/config.ts";
import { corePackProblems, parseCorePackId } from "../../supabase/functions/_shared/core_packs.ts";
import type { ResolvedCorePack } from "../../supabase/functions/_shared/core_packs.ts";
import { itemProblems, readGenerated } from "../../supabase/functions/_shared/lesson_checks.ts";
import { isUuid, normalizeTarget } from "../../supabase/functions/_shared/lesson_contract.ts";
import type { LessonNeed, LibraryItem } from "../../supabase/functions/_shared/lesson_contract.ts";
import { conceptKnown, parseJudge } from "../../supabase/functions/_shared/lesson_library.ts";
import type { JudgeOutcome } from "../../supabase/functions/_shared/lesson_library.ts";

export interface PlanCase { id: string; need: LessonNeed & { packId?: string }; nativeLanguage: string }

export interface ImportFile {
  case: string;
  /** The model that wrote the item, with the "offline:" prefix (stored in `writer_model`, so one query finds every imported row). */
  writerModel: string;
  /** The combined verdict (lowest score, every issue) and each judge's own. */
  judge: JudgeOutcome;
  judges: JudgeOutcome[];
  /** Attempt that passed (1 or 2). */
  attempt: number;
  item: LibraryItem;
}

/** A stable id per (plan case, language, native language): importing twice never makes a second row. */
export function importId(c: PlanCase): string {
  const h = createHash("sha256").update(`okiri-lesson-import|${c.need.language}|${c.nativeLanguage}|${c.id}`).digest("hex");
  return `${h.slice(0, 8)}-${h.slice(8, 12)}-4${h.slice(13, 16)}-8${h.slice(17, 20)}-${h.slice(20, 32)}`;
}

/** The pack a plan case names, as `resolveCorePack` would return it from the lexicon the plan was cut from. */
export function planPack(c: PlanCase): ResolvedCorePack | null {
  if (!c.need.packId) return null;
  const parsed = parseCorePackId(c.need.packId);
  if (!parsed || parsed.lemmaIds.length !== c.need.targets.length) return null;
  return { packId: c.need.packId, language: c.need.language, lemmas: parsed.lemmaIds.map((lemmaId, i) => ({ lemmaId, band: 0, target: normalizeTarget(c.need.targets[i]) })) };
}

// Mirror eval.ts. A shared import has two passes. Only the aggregate goes into
// the store, so check it against the individual records before trusting it.
function validVerdict(j: JudgeOutcome): boolean {
  return typeof j?.model === "string" && !!j.model.trim() && j.model !== "unrecorded" && j.ok === true &&
    isDeepStrictEqual(j, parseJudge(JSON.stringify(j), j.model).judge);
}

/** Why this file must not be imported; empty when it may. */
export function fileProblems(f: ImportFile, c: PlanCase | undefined): string[] {
  const out: string[] = [];
  if (!c || c.id !== f.case) return ["not_in_plan"];
  const cfg = CONFIG.lessonLibrary;
  const i = f.item, n = c.need;
  if (!i || !Array.isArray(i.targets) || !Number.isFinite(Date.parse(i.createdAt))) return ["malformed_item"];
  if (!isUuid(i.id) || i.id !== importId(c)) out.push("id");
  if (i.type !== n.type || i.language !== n.language || i.level !== n.level || i.conceptId !== n.conceptId || i.nativeLanguage !== c.nativeLanguage) out.push("need_mismatch");
  if (i.personal || i.status !== "active" || i.source !== null || i.theme !== null) out.push("not_a_plain_shared_item");
  if (i.promptVersion !== cfg.promptVersion || i.v !== cfg.contractVersion) out.push("version");
  if (!conceptKnown(i.language, i.conceptId)) out.push("unknown_concept");
  if (JSON.stringify(i).length > 60_000 || i.targets.length > cfg.maxTargets) out.push("too_large");
  if (typeof f.writerModel !== "string" || !/^offline:\S/.test(f.writerModel) || f.writerModel === "offline:unrecorded") out.push("writer_model");
  if (!Number.isInteger(f.attempt) || f.attempt < 1 || f.attempt > cfg.generation.maxAttempts) out.push("attempt");
  // Rebuild the exact wire item. A changed question kind, evidence field or
  // lookup target can otherwise pass the shape checks on a prebuilt object.
  const read = readGenerated({ ...i }, {
    id: i.id, need: { ...n, nativeLanguage: c.nativeLanguage }, nativeLanguage: c.nativeLanguage,
    source: null, personal: false, now: new Date(i.createdAt),
  });
  if (!read || !isDeepStrictEqual(i, n.packId ? { ...read, packId: n.packId } : read)) return [...out, "reader_mismatch"];
  out.push(...itemProblems(i));
  const pack = planPack(c);
  if (n.packId) {
    if (!pack || i.packId !== n.packId) out.push("pack_id");
    else out.push(...corePackProblems(i, pack));
  } else if (i.packId) out.push("pack_id");
  const judges = Array.isArray(f.judges) ? f.judges : [];
  if (judges.length < 2) out.push("missing_judges");
  if (!judges.every(validVerdict) || !validVerdict(f.judge)) {
    out.push("judge");
  } else {
    if (!judges.some((j) => j.model === f.judge.model)) out.push("judge_model");
    if (f.judge.score !== Math.min(...judges.map((j) => j.score))) out.push("judge_score");
    if (!isDeepStrictEqual(f.judge.issues, judges.flatMap((j) => j.issues))) out.push("judge_issues");
  }
  return [...new Set(out)];
}
