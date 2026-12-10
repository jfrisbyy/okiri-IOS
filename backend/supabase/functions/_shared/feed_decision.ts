// feed_decision.ts — the decision record's rules the event type grammar cannot express (engine v3
// item 1; docs/engine-v3-design.md §6). Pure.
//
// `feed_decision` is one record per impression: what the engine knew, what it chose among, how
// likely that choice was. The v2 catalogue (events_v2.json) types its properties; this module adds:
//   • probabilities are probabilities: 0 < propensity ≤ 1, every prediction and alternative in 0…1,
//     and the chosen card's propensity plus the listed alternatives' sums to at most 1;
//   • the alternatives are three parallel lists of the same length (at most 5), sent only on sampled
//     slots, and never name the chosen item;
//   • a content, explore or follow slot carries the feature snapshot, the value, its terms and the
//     predictions (a decision without them teaches nothing);
//   • every map takes only its listed keys, so no free data rides in one. Titles, descriptions,
//     search text, words and lemma ids have no key anywhere: the record holds what the engine
//     believed, never the learner's raw knowledge and nothing copied from a video provider;
//   • Okiri Kids sends none of this: an event that names a Kids build is refused.
//
// The device half (ios `FeedDecisionLog.swift`) builds the record; this is the server's check of it.

import { CEFR_BANDS, ENGINE_V3_CONFIG } from "./config.ts";

type Props = Record<string, unknown>;
type Logging = { maxAlternatives: number; probabilitySlack: number; kidsMarker: string };

const finite = (x: unknown): x is number => typeof x === "number" && Number.isFinite(x);
const unit = (x: unknown) => finite(x) && x >= 0 && x <= 1;
const isObj = (v: unknown): v is Record<string, unknown> => typeof v === "object" && v !== null && !Array.isArray(v);
const ID = /^[A-Za-z0-9:._-]{1,128}$/;

/** The keys each map of a decision may carry (design §6.2). Anything else is refused. */
export const DECISION_MAP_KEYS: Readonly<Record<string, readonly string[]>> = {
  policy: ["build", "rankerConfigVersion", "arm", "embedModel", "taggerVersion", "lexiconVersion", "priorVersion"],
  item: [
    "kind", "level", "levelIsEstimate", "windowSec", "ageDays", "creatorKey", "source", "sourceScore", "sourcePropensity",
    "hasLex", "tokens", "difficultyScore", "wps",
  ],
  terms: ["engagement", "taste", "learning", "freshness", "load", "exploration"],
  pred: ["complete", "like", "save", "share", "fastSkip", "notInterested", "hard"],
  taste: ["combined", "longTerm", "session", "creator", "format", "evidence", "nearBlocked"],
  comprehension: ["coverage", "fit", "class", "zone", "unknownTypes", "newWords"],
  learner: ["band", "tolerance", "flowSuccess", "loadBudget", "easing", "daysSinceInstall", "tasteImpressions"],
};

/** Slots whose decision must carry the features, the value, its terms and the predictions. */
export const SCORED_SLOTS: readonly string[] = ["content", "explore", "follow"];

/** Events that exist only for the engine's decision log. */
export const DECISION_LOG_EVENTS: readonly string[] = ["feed_decision", "level_belief"];

/** Whether an event's envelope names an Okiri Kids build (`platform` or `appVersion` contains the marker). */
export function namesKidsBuild(e: { platform?: unknown; appVersion?: unknown }, cfg: Pick<Logging, "kidsMarker"> = ENGINE_V3_CONFIG.logging): boolean {
  const marker = cfg.kidsMarker.toLowerCase();
  return [e.platform, e.appVersion].some((v) => typeof v === "string" && v.toLowerCase().includes(marker));
}

/** Every way a `feed_decision`'s properties break the rules above; [] when they hold. Types are checked by the catalogue first. */
export function decisionProblems(props: Props, cfg: Logging = ENGINE_V3_CONFIG.logging): string[] {
  const out: string[] = [];
  const slack = cfg.probabilitySlack;

  const p = props.propensity;
  if (!finite(p) || p <= 0 || p > 1 + slack) out.push("propensity: not in (0, 1]");

  if (!Number.isInteger(props.candidates) || (props.candidates as number) < 1) out.push("candidates: not a positive integer");
  if (!Number.isInteger(props.position) || (props.position as number) < 0) out.push("position: negative");

  // The alternatives: three parallel lists, on sampled slots only.
  const ids = props.altItemIds, values = props.altValues, ps = props.altPropensities;
  const lists = [ids, values, ps].filter((x) => x !== undefined);
  if (lists.length > 0) {
    if (lists.length !== 3 || !Array.isArray(ids) || !Array.isArray(values) || !Array.isArray(ps)) out.push("alternatives: altItemIds, altValues and altPropensities go together");
    else if (ids.length !== values.length || ids.length !== ps.length) out.push("alternatives: lists differ in length");
    else {
      if (ids.length > cfg.maxAlternatives) out.push(`alternatives: more than ${cfg.maxAlternatives}`);
      if (props.alternativesSampled !== true) out.push("alternatives: listed on a slot that is not sampled");
      if (!ids.every((id) => typeof id === "string" && ID.test(id))) out.push("alternatives: an item id is malformed");
      if (new Set(ids).size !== ids.length || ids.includes(props.itemId)) out.push("alternatives: repeat an item or name the chosen one");
      if (!ps.every(unit)) out.push("alternatives: a probability outside 0…1");
      else if (finite(p) && p + (ps as number[]).reduce((s, x) => s + x, 0) > 1 + slack) out.push("alternatives: probabilities sum above 1");
      if ((props.candidates as number) < ids.length + 1) out.push("alternatives: more than the candidates counted");
    }
  }

  // Maps: listed keys only; probabilities where the key is one.
  for (const [name, allowed] of Object.entries(DECISION_MAP_KEYS)) {
    const m = props[name];
    if (m === undefined) continue;
    if (!isObj(m)) { out.push(`${name}: not a map`); continue; }
    for (const k of Object.keys(m)) if (!allowed.includes(k)) out.push(`${name}.${k}: not a decision key`);
  }
  if (isObj(props.pred)) for (const [k, v] of Object.entries(props.pred)) if (!unit(v)) out.push(`pred.${k}: not a probability`);
  if (isObj(props.item)) {
    const it = props.item;
    if (it.level !== undefined && !(CEFR_BANDS as readonly unknown[]).includes(it.level)) out.push("item.level: not a band");
    if (it.sourcePropensity !== undefined && !unit(it.sourcePropensity)) out.push("item.sourcePropensity: not a probability");
    for (const k of ["windowSec", "ageDays", "tokens", "wps"]) if (it[k] !== undefined && (!finite(it[k]) || (it[k] as number) < 0)) out.push(`item.${k}: negative`);
  }
  if (isObj(props.comprehension)) {
    for (const k of ["coverage", "fit"]) if (props.comprehension[k] !== undefined && !unit(props.comprehension[k])) out.push(`comprehension.${k}: not in 0…1`);
  }
  if (isObj(props.learner) && props.learner.band !== undefined && !(CEFR_BANDS as readonly unknown[]).includes(props.learner.band)) out.push("learner.band: not a band");

  // Topics and the lexical profile's summary.
  const nodes = props.topicNodes, weights = props.topicWeights;
  if ((nodes === undefined) !== (weights === undefined)) out.push("topics: topicNodes and topicWeights go together");
  else if (Array.isArray(nodes) && Array.isArray(weights)) {
    if (nodes.length !== weights.length || nodes.length > 3) out.push("topics: at most 3 nodes, one weight each");
    if (!weights.every(unit)) out.push("topics: a weight outside 0…1");
  }
  const shares = props.bandShares;
  if (shares !== undefined) {
    if (!Array.isArray(shares) || shares.length !== 8 || !shares.every(unit)) out.push("bandShares: 8 shares in 0…1");
    else if (shares.reduce((s: number, x) => s + (x as number), 0) > 1 + 1e-3) out.push("bandShares: sum above 1");
  }

  // A scored slot carries what it was scored on.
  if (typeof props.slotType === "string" && SCORED_SLOTS.includes(props.slotType)) {
    for (const k of ["item", "value", "terms", "pred"]) if (props[k] === undefined) out.push(`${k}: missing on a ${props.slotType} slot`);
  }
  return out;
}

/** Problems with a `level_belief`: bands as keys, probabilities that sum to about 1. */
export function levelBeliefProblems(props: Props): string[] {
  const out: string[] = [];
  const b = props.belief;
  if (!isObj(b) || Object.keys(b).length === 0) return ["belief: not a map of bands"];
  for (const [k, v] of Object.entries(b)) {
    if (!(CEFR_BANDS as readonly string[]).includes(k)) out.push(`belief.${k}: not a band`);
    if (!unit(v)) out.push(`belief.${k}: not a probability`);
  }
  const sum = Object.values(b).reduce((s: number, x) => s + (finite(x) ? x : 0), 0);
  if (Math.abs(sum - 1) > 0.02) out.push("belief: does not sum to 1");
  if (!Number.isInteger(props.probesAsked) || (props.probesAsked as number) < 0 || (props.probesAsked as number) > 100) out.push("probesAsked: out of range");
  return out;
}
