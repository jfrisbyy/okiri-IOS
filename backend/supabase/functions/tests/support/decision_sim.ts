// support/decision_sim.ts — a seeded stand-in for the device's slot choice and its decision log (tests only).
//
// Each slot has a few rule-passing candidates with an engine value V. The slot policy is the design's
// (§6.1 rule 3): a draw from the five best with p ∝ exp(V / T). A viewer completes a card with a
// probability that rises with V plus noise the engine cannot see. `wireEvents` writes what the device
// would send: feed_card_view, feed_decision (alternatives on a sample of slots) and feed_card_exit.

import { seededRandom } from "../../_shared/feed_select.ts";
import { softmaxTopK } from "../../_shared/feed_replay.ts";

export interface SimSlot {
  index: number;
  /** Candidates' values, completion probabilities and item ids (parallel). */
  values: number[];
  truth: number[];
  ids: string[];
  /** The policy's probabilities per candidate, the chosen candidate and what happened. */
  probabilities: number[];
  chosen: number;
  completed: boolean;
  /** Whether this slot's alternatives are logged. */
  sampled: boolean;
}

export interface SimOptions {
  slots: number;
  seed: number;
  temperature: number;
  /** Candidates per slot (the policy draws from the best five). */
  candidates?: number;
  /** Share of slots whose alternatives are logged (design: 0.2). */
  sampleShare?: number;
}

const gauss = (random: () => number) => {
  const u1 = Math.max(1e-12, random()), u2 = random();
  return Math.sqrt(-2 * Math.log(u1)) * Math.cos(2 * Math.PI * u2);
};
const sigmoid = (x: number) => 1 / (1 + Math.exp(-x));

/** The slots of one simulated stretch of feed under a softmax-top-5 policy at `temperature`. */
export function simulateSlots(o: SimOptions): SimSlot[] {
  // The world (candidates, hidden appeal) depends on the seed only, so two policies can be run on the same slots.
  const world = seededRandom(o.seed);
  const draw = seededRandom(o.seed * 7919 + Math.round(o.temperature * 1e6));
  const sample = seededRandom(o.seed * 104729 + 1);
  const count = o.candidates ?? 8;
  const out: SimSlot[] = [];
  for (let index = 0; index < o.slots; index++) {
    const values: number[] = [], truth: number[] = [], ids: string[] = [];
    for (let c = 0; c < count; c++) {
      const v = 1 + 0.35 * gauss(world);
      values.push(Math.round(v * 1e4) / 1e4);
      truth.push(sigmoid(-0.4 + 1.8 * (v - 1) + 0.6 * gauss(world)));
      ids.push(`yt:S${String(index).padStart(6, "0")}${String(c).padStart(4, "0")}`);
    }
    const probabilities = softmaxTopK(values, 5, o.temperature);
    let u = draw(), chosen = 0;
    for (let c = 0; c < count; c++) {
      if (probabilities[c] <= 0) continue;
      chosen = c;
      u -= probabilities[c];
      if (u <= 0) break;
    }
    const completed = draw() < truth[chosen];
    out.push({ index, values, truth, ids, probabilities, chosen, completed, sampled: sample() < (o.sampleShare ?? 0.2) });
  }
  return out;
}

/** The true completion rate of a slot policy at `temperature` on the same slots (no sampling noise in the choice). */
export function trueCompletionRate(slots: readonly SimSlot[], temperature: number): number {
  let sum = 0;
  for (const s of slots) {
    const p = softmaxTopK(s.values, 5, temperature);
    for (let c = 0; c < p.length; c++) sum += p[c] * s.truth[c];
  }
  return sum / slots.length;
}

const round = (x: number, places = 6) => Math.round(x * 10 ** places) / 10 ** places;
const uuid = (prefix: string, n: number) => `${prefix}0000000-0000-4000-8000-${String(n).padStart(12, "0")}`;

// deno-lint-ignore no-explicit-any
type Json = any;

/** The three events of every slot, as the device would send them (v2 wire shape). */
export function wireEvents(slots: readonly SimSlot[], start: Date, language = "fr"): Json[] {
  const events: Json[] = [];
  const envelope = (n: number, name: string, at: Date) => ({
    eventId: uuid("e", n), name, installId: "11111111-2222-4333-8444-555555555555", sessionId: "sim-session-0001",
    clientTs: at.toISOString(), appVersion: "1.0 (1)", platform: "ios",
  });
  let n = 0;
  for (const s of slots) {
    const at = new Date(start.getTime() + s.index * 20_000);
    const decisionId = uuid("d", s.index + 1);
    const itemId = s.ids[s.chosen];
    const alternatives = s.values.map((v, c) => ({ id: s.ids[c], v, p: s.probabilities[c] }))
      .filter((_, c) => c !== s.chosen && s.probabilities[c] > 0).sort((a, b) => b.v - a.v);
    events.push({
      ...envelope(++n, "feed_card_view", at),
      properties: { targetLanguage: language, kind: "clip", itemId, position: s.index, slotType: "content", decisionId, sessionCardIndex: s.index },
    });
    events.push({
      ...envelope(++n, "feed_decision", at),
      properties: {
        targetLanguage: language, decisionId, itemId, kind: "clip", position: s.index, sessionCardIndex: s.index, slotType: "content",
        propensity: round(s.probabilities[s.chosen]), candidates: s.values.length,
        policy: { build: "1.0.1", rankerConfigVersion: 1, arm: "control" },
        item: { kind: "clip", level: "A2", levelIsEstimate: true, windowSec: 40, source: "interest", hasLex: false },
        value: s.values[s.chosen],
        terms: { engagement: round(s.values[s.chosen] * 0.6), learning: round(s.values[s.chosen] * 0.4) },
        pred: { complete: round(Math.min(1, Math.max(0, 0.4 + 0.3 * (s.values[s.chosen] - 1)))) },
        ...(s.sampled
          ? {
            alternativesSampled: true, altItemIds: alternatives.map((a) => a.id), altValues: alternatives.map((a) => a.v),
            // Rounded down, so the logged probabilities never sum above 1.
            altPropensities: alternatives.map((a) => Math.floor(a.p * 1e6) / 1e6),
          }
          : { alternativesSampled: false }),
      },
    });
    events.push({
      ...envelope(++n, "feed_card_exit", new Date(at.getTime() + 15_000)),
      properties: {
        targetLanguage: language, itemId, decisionId, dwellMs: 15_000, watchedMs: s.completed ? 14_000 : 3_000,
        completion: s.completed ? 1 : 0.2, fastSkip: false, pauses: 0, deliberateReplay: false, backgroundMs: 0,
      },
    });
  }
  return events;
}
