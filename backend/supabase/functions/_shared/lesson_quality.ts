// lesson_quality.ts — a library variant's quality and its promotion or retirement from
// outcomes (pass-3 notes: "Outcomes promote or retire variants: completion, accuracy and later
// retention"). Pure.
//
// quality = smoothed outcome value − report penalty, where
//   outcome value = completion·wc + accuracy·wa + retention·wr   (weights renormalised while
//                                                                no retention is measured)
//   smoothed      = (n · value + k · prior) / (n + k)           (prior: the judge's score)
//   penalty       = reportPenalty · reports / max(n, 1)
// A close-enough typed answer counts `closeEnoughCredit` of a correct one toward accuracy.

import { CONFIG } from "./config.ts";
import type { ItemOutcome, ItemStatus } from "./lesson_contract.ts";

type LibCfg = typeof CONFIG.lessonLibrary;

/** What the library keeps per item (no user ids: counts only). */
export interface ItemStats {
  /** The judge's score when the item was saved, 0…1 (the quality prior). */
  judgeScore: number;
  /** Outcomes recorded. */
  n: number;
  completed: number;
  answered: number;
  correct: number;
  closeEnough: number;
  retentionChecks: number;
  retained: number;
  reports: number;
  /** Times the item was served (reuse included). */
  served: number;
}

export function emptyStats(judgeScore: number): ItemStats {
  return { judgeScore, n: 0, completed: 0, answered: 0, correct: 0, closeEnough: 0, retentionChecks: 0, retained: 0, reports: 0, served: 0 };
}

/** The stats with one more outcome. */
export function addOutcome(s: ItemStats, o: ItemOutcome): ItemStats {
  return {
    ...s,
    n: s.n + 1,
    completed: s.completed + (o.completed ? 1 : 0),
    answered: s.answered + o.answered,
    correct: s.correct + o.correct,
    closeEnough: s.closeEnough + o.closeEnough,
    retentionChecks: s.retentionChecks + (o.retained === null ? 0 : 1),
    retained: s.retained + (o.retained === true ? 1 : 0),
    reports: s.reports + (o.report ? 1 : 0),
  };
}

export function qualityOf(s: ItemStats, cfg: LibCfg = CONFIG.lessonLibrary): number {
  const q = cfg.quality;
  const prior = Math.min(1, Math.max(0, s.judgeScore));
  let value = prior;
  if (s.n > 0) {
    const completion = s.completed / s.n;
    const accuracy = s.answered > 0 ? Math.min(1, (s.correct + q.closeEnoughCredit * s.closeEnough) / s.answered) : completion;
    let sum = q.completionWeight * completion + q.accuracyWeight * accuracy;
    let weights = q.completionWeight + q.accuracyWeight;
    if (s.retentionChecks > 0) {
      sum += q.retentionWeight * (s.retained / s.retentionChecks);
      weights += q.retentionWeight;
    }
    value = weights > 0 ? sum / weights : prior;
  }
  const smoothed = (s.n * value + q.priorWeight * prior) / (s.n + q.priorWeight);
  const penalty = q.reportPenalty * s.reports / Math.max(s.n, 1);
  return Math.min(1, Math.max(0, smoothed - penalty));
}

/** The status a variant moves to after its latest outcome. A retired variant stays retired. */
export function variantStatus(current: ItemStatus, s: ItemStats, cfg: LibCfg = CONFIG.lessonLibrary): ItemStatus {
  if (current === "retired") return "retired";
  const v = cfg.variants;
  if (s.reports >= v.retireReports) return "retired";
  if (s.n < v.minOutcomes) return current;
  const quality = qualityOf(s, cfg);
  if (quality < v.retireBelow) return "retired";
  if (quality >= v.promoteAt) return "promoted";
  return "active";
}
