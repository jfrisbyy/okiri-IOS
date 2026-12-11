// feed_replay.ts — off-policy replay from the decision log (engine v3 item 1; design §6.1 rule 3, §6.5). Pure.
//
// An ordinary slot is a draw from the best rule-passing candidates with p ∝ exp(V / T); the decision
// record logs the chosen card's probability, and, on sampled slots, the values and probabilities of the
// candidates not chosen. That is enough to ask "what would the completion rate have been under another
// policy?" without showing that policy to anyone: weight each logged outcome by
// (probability the other policy picks the logged card) / (probability the logging policy did).
//
// This module is the arithmetic of that estimate and of the slot policy itself, so the server's tests
// can show the logged fields suffice. It ranks nothing in production.

const finite = (x: unknown): x is number => typeof x === "number" && Number.isFinite(x);

/** p ∝ exp(v / temperature) over the `k` highest values (ties keep the given order); 0 for the rest. */
export function softmaxTopK(values: readonly number[], k: number, temperature: number): number[] {
  const order = values.map((v, i) => ({ v, i })).sort((a, b) => b.v - a.v || a.i - b.i).slice(0, Math.max(1, k));
  const t = Math.max(1e-9, temperature);
  const top = order[0].v;
  const weights = order.map((o) => Math.exp((o.v - top) / t));
  const sum = weights.reduce((s, w) => s + w, 0);
  const out = values.map(() => 0);
  order.forEach((o, j) => { out[o.i] = weights[j] / sum; });
  return out;
}

/** What a replay reads of one logged decision (a sampled slot: the alternatives are listed). */
export interface ReplayRow {
  /** The chosen card's value and the logged probability of choosing it. */
  value: number;
  propensity: number;
  /** The candidates not chosen: values and logged probabilities, parallel. */
  altValues: readonly number[];
  altPropensities: readonly number[];
  /** What happened (1 = completed, 0 = not), or any bounded outcome. */
  outcome: number;
}

/** A logged row a replay can use: a positive propensity, listed alternatives, probabilities that sum to at most 1. */
export function usableForReplay(r: ReplayRow, slack = 1e-6): boolean {
  if (!finite(r.value) || !finite(r.propensity) || r.propensity <= 0 || r.propensity > 1 + slack || !finite(r.outcome)) return false;
  if (r.altValues.length !== r.altPropensities.length || !r.altValues.every(finite) || !r.altPropensities.every((p) => finite(p) && p >= 0)) return false;
  return r.propensity + r.altPropensities.reduce((s, p) => s + p, 0) <= 1 + slack;
}

/** The probability a softmax policy at `temperature` over the logged slot's candidates picks the logged card. */
export function targetProbability(r: ReplayRow, temperature: number): number {
  const values = [r.value, ...r.altValues];
  return softmaxTopK(values, values.length, temperature)[0];
}

export interface ReplayEstimate {
  /** Rows used. */
  n: number;
  /** Inverse-propensity estimate of the target policy's mean outcome, and its self-normalised form. */
  ips: number;
  snips: number;
  /** Standard error of the self-normalised estimate, and the effective sample size of the weights. */
  se: number;
  ess: number;
  /** The plain mean of the logged outcomes (the logging policy's own rate). */
  logged: number;
}

/** The target policy's mean outcome estimated from logged rows; `target(row)` is its probability of the logged card. */
export function replayEstimate(rows: readonly ReplayRow[], target: (row: ReplayRow) => number): ReplayEstimate {
  let n = 0, sw = 0, swy = 0, sw2 = 0, sy = 0;
  const kept: Array<{ w: number; y: number }> = [];
  for (const r of rows) {
    if (!usableForReplay(r)) continue;
    const w = Math.max(0, target(r)) / r.propensity;
    n++;
    sw += w;
    swy += w * r.outcome;
    sw2 += w * w;
    sy += r.outcome;
    kept.push({ w, y: r.outcome });
  }
  if (n === 0 || sw === 0) return { n, ips: NaN, snips: NaN, se: NaN, ess: 0, logged: n === 0 ? NaN : sy / n };
  const snips = swy / sw;
  const varTerm = kept.reduce((s, k) => s + k.w * k.w * (k.y - snips) ** 2, 0);
  return { n, ips: swy / n, snips, se: Math.sqrt(varTerm) / sw, ess: (sw * sw) / sw2, logged: sy / n };
}
