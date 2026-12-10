// Engine v3 item 1, server half: the decision log's contract (docs/engine-v3-design.md §6.2, §6.5).
//   • contract: in a simulated week every feed_card_view has a feed_decision with all required fields, and
//     over each sampled slot the chosen card's probability plus the alternatives' sums to at most 1;
//   • the `events` function refuses a decision that breaks the rules the type grammar cannot express,
//     and refuses the whole decision log from an Okiri Kids build;
//   • replay: an inverse-propensity estimate made from the logged fields alone lands on the true
//     completion rate of another slot policy.

import { assert, assertAlmostEquals, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG, ENGINE_V3_CONFIG } from "../_shared/config.ts";
import { EVENTS_V2 } from "../_shared/events_v2_catalog.ts";
import { eventProblem, eventsV2Options, validateBatch } from "../_shared/events_validation.ts";
import { DECISION_MAP_KEYS, decisionProblems, levelBeliefProblems, namesKidsBuild, SCORED_SLOTS } from "../_shared/feed_decision.ts";
import { replayEstimate, softmaxTopK, targetProbability, usableForReplay } from "../_shared/feed_replay.ts";
import type { ReplayRow } from "../_shared/feed_replay.ts";
import { CANDIDATE_SOURCES } from "../_shared/feed_v2_contract.ts";
import { fixtureJson } from "./support/fixtures.ts";
import { configWithXx } from "./support/synthetic_language.ts";
import { simulateSlots, trueCompletionRate, wireEvents } from "./support/decision_sim.ts";

// deno-lint-ignore no-explicit-any
type Json = any;
/** In the simulated world, the temperature at which the best card wins about nine times in ten (design §6.1 rule 3). */
const LAUNCH_T = 0.04;
const contract = fixtureJson("events_v2.json");
const NOW = new Date("2026-12-07T12:00:00Z");
const V2 = eventsV2Options(configWithXx());
const fixtureEvent = (name: string): Json => structuredClone(contract.batch.events.find((e: Json) => e.name === name));
const problem = (e: unknown) => eventProblem(e, NOW, CONFIG.events, V2);
const withProps = (e: Json, over: Record<string, unknown>): Json => ({ ...e, properties: { ...e.properties, ...over } });
const without = (e: Json, ...keys: string[]): Json => {
  const properties = { ...e.properties };
  for (const k of keys) delete properties[k];
  return { ...e, properties };
};

Deno.test("the catalogue carries the decision log: the two events, the join key on every outcome, the three sources", () => {
  for (const name of ["feed_decision", "level_belief"]) assert(EVENTS_V2.catalog[name], name);
  for (const name of ["feed_card_view", "feed_card_exit", "feed_card_action", "word_tap", "feed_difficulty", "subtitle_toggle", "learning_card_answer"]) {
    assertEquals(EVENTS_V2.catalog[name].optional?.decisionId, "uuid", `${name} joins its decision`);
  }
  const exit = EVENTS_V2.catalog.feed_card_exit.optional!;
  assertEquals([exit.pauses, exit.deliberateReplay, exit.backgroundMs, exit.maxProgress, exit.loops], ["integer", "boolean", "integer", "number", "integer"]);
  const answer = EVENTS_V2.catalog.learning_card_answer.optional!;
  assertEquals([answer.predicted, answer.predictorVersion, answer.independence, answer.daysSinceLastPractice, answer.itemBand, answer.options, answer.firstTry],
    ["number", "integer", "enum:cold|spaced|just_taught|same_sitting", "number", "band", "integer", "boolean"]);
  // The three sources whose impressions were once dropped are accepted (official, discover, reverse), with every other source.
  const sources = EVENTS_V2.catalog.feed_card_view.optional!.source.slice(5).split("|");
  for (const s of ["official", "discover", "reverse", "follows", "starter", "interest", "adjacent", "trending", "fresh", "explore", "search", "vocab", "news"]) {
    assert(sources.includes(s) && (CANDIDATE_SOURCES as readonly string[]).includes(s), s);
  }
  assert(EVENTS_V2.catalog.feed_card_view.optional!.slotType.includes("script"), "the first-session script is a slot type");
  // Nothing that could carry raw knowledge or provider text has a place on a decision.
  const allowed = new Set([...Object.keys(EVENTS_V2.catalog.feed_decision.required!), ...Object.keys(EVENTS_V2.catalog.feed_decision.optional!),
    ...Object.values(DECISION_MAP_KEYS).flat()]);
  for (const k of ["title", "description", "transcript", "query", "text", "lemmaIds", "knownWords", "words", "installId", "userId", "email", "channelTitle", "viewCount"]) {
    assert(!allowed.has(k), `${k} has no key on a decision`);
  }
});

Deno.test("the fixture's decision and level belief are accepted", () => {
  assertEquals(problem(fixtureEvent("feed_decision")), null);
  assertEquals(problem(fixtureEvent("level_belief")), null);
  assertEquals(decisionProblems(fixtureEvent("feed_decision").properties), []);
  const d = fixtureEvent("feed_decision").properties;
  assert(d.propensity + d.altPropensities.reduce((s: number, x: number) => s + x, 0) <= 1 + 1e-9);
  assertEquals(new TextEncoder().encode(JSON.stringify(d)).length < CONFIG.events.maxPropertiesBytes, true, "a full decision fits the property limit");
  assert(Object.keys(d).length <= CONFIG.events.maxPropertyKeys);
});

Deno.test("a decision's probabilities, alternatives and maps obey the rules", () => {
  const ok = fixtureEvent("feed_decision");
  const bad: Array<[string, Json]> = [
    ["a zero propensity", withProps(ok, { propensity: 0 })],
    ["a propensity above 1", withProps(ok, { propensity: 1.2 })],
    ["probabilities that sum above 1", withProps(ok, { altPropensities: [0.08, 0.2] })],
    ["lists of different lengths", withProps(ok, { altValues: [1.31] })],
    ["alternatives without their probabilities", without(ok, "altPropensities")],
    ["alternatives on a slot that is not sampled", withProps(ok, { alternativesSampled: false })],
    ["more than five alternatives", withProps(ok, {
      altItemIds: ["yt:a1", "yt:a2", "yt:a3", "yt:a4", "yt:a5", "yt:a6"], altValues: [1, 1, 1, 1, 1, 1], altPropensities: [0.01, 0.01, 0.01, 0.01, 0.01, 0.01],
    })],
    ["the chosen item among the alternatives", withProps(ok, { altItemIds: ["yt:AAAAAAAAB01", "yt:AAAAAAAAB03"] })],
    ["an alternative id with spaces", withProps(ok, { altItemIds: ["not an id", "yt:AAAAAAAAB03"] })],
    ["more alternatives than candidates", withProps(ok, { candidates: 2 })],
    ["a prediction that is not a probability", withProps(ok, { pred: { ...ok.properties.pred, complete: 1.4 } })],
    ["a key the item map does not have", withProps(ok, { item: { ...ok.properties.item, title: "x" } })],
    ["a key the learner map does not have", withProps(ok, { learner: { ...ok.properties.learner, knownWords: 3 } })],
    ["a level that is not a band", withProps(ok, { item: { ...ok.properties.item, level: "easy" } })],
    ["seven band shares", withProps(ok, { bandShares: [0.5, 0.2, 0.1, 0.1, 0.05, 0.03, 0.02] })],
    ["band shares that sum above 1", withProps(ok, { bandShares: [0.9, 0.9, 0, 0, 0, 0, 0, 0] })],
    ["topic nodes without weights", without(ok, "topicWeights")],
    ["four topic nodes", withProps(ok, { topicNodes: [1, 2, 3, 4], topicWeights: [0.25, 0.25, 0.25, 0.25] })],
    ["a content slot without its predictions", without(ok, "pred")],
    ["a content slot without its features", without(ok, "item")],
    ["a content slot without its value", without(ok, "value")],
  ];
  for (const [what, e] of bad) assertEquals(problem(e), "bad_decision", what);
  // The grammar already refuses these.
  assertEquals(problem(without(ok, "decisionId")), "missing_property");
  assertEquals(problem(without(ok, "propensity")), "missing_property");
  assertEquals(problem(withProps(ok, { transcript: "x" })), "unknown_property");
  assertEquals(problem(withProps(ok, { slotType: "banner" })), "bad_property_value");
  // A learning or script slot is not scored by the value model: it needs no features or predictions.
  for (const slotType of ["learning", "script"]) {
    assert(!SCORED_SLOTS.includes(slotType));
    assertEquals(problem(without(withProps(ok, { slotType }), "item", "value", "terms", "pred", "topicNodes", "topicWeights", "bandShares")), null, slotType);
  }
  // A slot with one candidate is a certain choice.
  assertEquals(problem(without(withProps(ok, { propensity: 1, candidates: 1, alternativesSampled: false }), "altItemIds", "altValues", "altPropensities")), null);
});

Deno.test("a level belief is a distribution over bands", () => {
  const ok = fixtureEvent("level_belief");
  assertEquals(levelBeliefProblems(ok.properties), []);
  assertEquals(problem(withProps(ok, { belief: { A1: 0.5, A2: 0.2 } })), "bad_level_belief", "does not sum to 1");
  assertEquals(problem(withProps(ok, { belief: { easy: 1 } })), "bad_level_belief", "keys are bands");
  assertEquals(problem(withProps(ok, { belief: { A1: 1.5, A2: -0.5 } })), "bad_level_belief");
  assertEquals(problem(withProps(ok, { probesAsked: -1 })), "bad_level_belief");
  assertEquals(problem(withProps(ok, { levelRead: "A7" })), "bad_property_value");
});

Deno.test("never Kids: a Kids build's decision log is refused, whatever it carries", () => {
  const marker = ENGINE_V3_CONFIG.logging.kidsMarker;
  assertEquals(marker, "kids");
  for (const name of ["feed_decision", "level_belief"]) {
    assertEquals(problem({ ...fixtureEvent(name), platform: "ios-kids" }), "kids_not_logged", name);
    assertEquals(problem({ ...fixtureEvent(name), appVersion: "Okiri Kids 1.0" }), "kids_not_logged", name);
  }
  // Any event that carries a decision id is part of the log.
  const exit = withProps(fixtureEvent("feed_card_exit"), { decisionId: "d0000000-0000-4000-8000-000000000001" });
  assertEquals(problem(exit), null);
  assertEquals(problem({ ...exit, platform: "iOS-Kids" }), "kids_not_logged");
  assert(namesKidsBuild({ platform: "ios-kids" }) && !namesKidsBuild({ platform: "ios", appVersion: "1.0 (1)" }) && !namesKidsBuild({}));
  // The Kids backend never touches the log's tables or the events table.
  const dir = new URL("../", import.meta.url);
  const kidsSources = [...Deno.readDirSync(new URL("_shared/", dir))].filter((f) => f.name.startsWith("kids_")).map((f) => `_shared/${f.name}`)
    .concat([...Deno.readDirSync(new URL("kids/", dir))].filter((f) => f.name.endsWith(".ts")).map((f) => `kids/${f.name}`));
  assert(kidsSources.length >= 5, "the Kids modules were found");
  for (const file of kidsSources) {
    const text = Deno.readTextFileSync(new URL(file, dir));
    for (const table of ["feed_serve_log", "feed_training_rows", "feed_training_keys", "item_feature_snapshot", "feed_decision", 'from("events")']) {
      assert(!text.includes(table), `${file} never names ${table}`);
    }
  }
});

Deno.test("contract (§6.5): in a simulated week every impression has a decision, and no sampled slot's probabilities sum above 1", () => {
  // Seven days of 100 cards, in batches the size the function accepts.
  const slots = simulateSlots({ slots: 700, seed: 11, temperature: LAUNCH_T });
  const events = wireEvents(slots, new Date(NOW.getTime() - 6 * 3_600_000));
  const rows: Json[] = [];
  for (let i = 0; i < events.length; i += CONFIG.events.maxBatchEvents) {
    const r = validateBatch({ events: events.slice(i, i + CONFIG.events.maxBatchEvents) }, NOW, CONFIG.events, V2);
    assert(r.ok);
    if (!r.ok) return;
    assertEquals(r.rejected, [], "every simulated event is accepted");
    rows.push(...r.rows);
  }
  const views = rows.filter((r) => r.event_name === "feed_card_view");
  const decisions = new Map<string, Json>(rows.filter((r) => r.event_name === "feed_decision").map((r) => [r.properties.decisionId, r.properties]));
  const exits = new Map<string, Json>(rows.filter((r) => r.event_name === "feed_card_exit").map((r) => [r.properties.decisionId, r.properties]));
  assertEquals(views.length, 700);
  const required = Object.keys(EVENTS_V2.catalog.feed_decision.required!);
  let sampled = 0;
  for (const v of views) {
    const d = decisions.get(v.properties.decisionId);
    assert(d, `impression ${v.properties.position} has a decision`);
    for (const k of required) assert(d[k] !== undefined, `${k} on decision ${v.properties.position}`);
    assertEquals([d.itemId, d.position], [v.properties.itemId, v.properties.position], "the decision is this impression's");
    for (const k of ["item", "value", "terms", "pred"]) assert(d[k] !== undefined, `${k} on a content slot`);
    assert(d.propensity > 0 && d.propensity <= 1);
    assert(exits.get(v.properties.decisionId), "the outcome joins on the decision id");
    if (d.alternativesSampled) {
      sampled++;
      const sum = d.propensity + d.altPropensities.reduce((s: number, x: number) => s + x, 0);
      assert(sum <= 1 + ENGINE_V3_CONFIG.logging.probabilitySlack, `Σp = ${sum}`);
      assert(sum > 0.999, "the five best are all listed, so their probabilities sum to 1");
      assert(d.altItemIds.length <= ENGINE_V3_CONFIG.logging.maxAlternatives);
    } else assertEquals(d.altItemIds, undefined);
  }
  assert(sampled > 100 && sampled < 180, `about a fifth of slots list their alternatives: ${sampled}`);
  // The slot policy itself: the best card wins about nine times in ten (design §6.1 rule 3).
  const bestShare = slots.filter((s) => s.values[s.chosen] === Math.max(...s.values)).length / slots.length;
  assert(bestShare > 0.8 && bestShare < 0.97, `best card chosen ${bestShare}`);
});

Deno.test("the slot policy: a softmax over the five best", () => {
  const p = softmaxTopK([1.0, 1.3, 0.2, 1.1, 0.9, 0.5, 1.2], 5, 0.1);
  assertAlmostEquals(p.reduce((s, x) => s + x, 0), 1, 1e-12);
  assertEquals([p[2], p[5]], [0, 0], "the two lowest are outside the five");
  assert(p[1] > p[6] && p[6] > p[3] && p[3] > p[0] && p[0] > p[4]);
  assertAlmostEquals(softmaxTopK([2, 1], 5, 1e-9)[0], 1, 1e-9, "a cold temperature is best-first");
  assertAlmostEquals(softmaxTopK([2, 1], 5, 1e9)[0], 0.5, 1e-6, "a hot one is uniform");
  assertEquals(softmaxTopK([3], 5, 0.1), [1]);
});

/** The replay rows the log gives: sampled slots only (their alternatives are listed). */
function replayRows(events: Json[]): ReplayRow[] {
  const outcome = new Map<string, number>(events.filter((e) => e.name === "feed_card_exit").map((e) => [e.properties.decisionId, e.properties.completion >= 0.8 ? 1 : 0]));
  return events.filter((e) => e.name === "feed_decision" && e.properties.alternativesSampled === true).map((e) => ({
    value: e.properties.value, propensity: e.properties.propensity, altValues: e.properties.altValues, altPropensities: e.properties.altPropensities,
    outcome: outcome.get(e.properties.decisionId) ?? 0,
  }));
}

/** One replay: the log of a policy at `logged`, asked about a policy at `target`. */
function replay(seed: number, logged: number, target: number) {
  const slots = simulateSlots({ slots: 30_000, seed, temperature: logged });
  const rows = replayRows(wireEvents(slots, NOW));
  assert(rows.length > 5_000 && rows.every((r) => usableForReplay(r)), `${rows.length} sampled slots, all usable`);
  return {
    est: replayEstimate(rows, (r) => targetProbability(r, target)),
    self: replayEstimate(rows, (r) => targetProbability(r, logged)),
    // The truth, which the estimate never sees: each policy run on the same slots.
    truthTarget: trueCompletionRate(slots, target),
    truthLogged: trueCompletionRate(slots, logged),
  };
}

Deno.test("replay (§6.5): the logged fields alone recover another policy's completion rate", () => {
  for (const seed of [5, 6, 8]) {
    // A log from a wider policy (the best card wins about six times in ten), asked about a much flatter one.
    const { est, self, truthTarget, truthLogged } = replay(seed, 0.15, 0.4);
    assert(truthLogged - truthTarget > 0.03, `the policies really differ: ${truthLogged} against ${truthTarget}`);
    assert(est.se > 0 && est.se < 0.015, `standard error ${est.se}`);
    assert(Math.abs(est.snips - truthTarget) < 3 * est.se, `seed ${seed}: replay ${est.snips} ± ${est.se} against the truth ${truthTarget}`);
    // The naive answer (the logged completion rate) is wrong by more than the replay's error bar.
    assert(Math.abs(est.logged - truthTarget) > 3 * est.se, `seed ${seed}: logged rate ${est.logged}`);
    // Replaying the logging policy itself returns the logged rate (weights of 1).
    assertAlmostEquals(self.snips, self.logged, 2e-3);
    assert(Math.abs(self.snips - truthLogged) < 3 * self.se + 2e-3);
  }
});

Deno.test("replay at the launch policy: a nearby policy is recovered; a far one has too little support", () => {
  for (const seed of [5, 6, 8]) {
    // The launch policy (the best card wins about nine times in ten), asked about a slightly wider one.
    const near = replay(seed, LAUNCH_T, 0.07);
    assert(Math.abs(near.est.snips - near.truthTarget) < 3 * near.est.se, `seed ${seed}: ${near.est.snips} ± ${near.est.se} against ${near.truthTarget}`);
    assert(near.est.ess > 0.5 * near.est.n, `most of the log counts: ${near.est.ess} of ${near.est.n}`);
    // Asked about a much flatter policy, the same log is worth a small fraction of its rows: the cards that
    // policy would pick were almost never shown. A log this sharp answers questions about policies near it.
    const far = replay(seed, LAUNCH_T, 0.2);
    assert(far.est.ess < 0.15 * far.est.n, `seed ${seed}: effective sample ${far.est.ess} of ${far.est.n}`);
  }
});

Deno.test("replay: rows that cannot carry a weight are left out", () => {
  const good: ReplayRow = { value: 1.2, propensity: 0.9, altValues: [1.0], altPropensities: [0.1], outcome: 1 };
  assert(usableForReplay(good));
  assert(!usableForReplay({ ...good, propensity: 0 }));
  assert(!usableForReplay({ ...good, altPropensities: [0.3] }), "probabilities above 1");
  assert(!usableForReplay({ ...good, altValues: [] }), "lists of different lengths");
  const est = replayEstimate([good, { ...good, propensity: 0 }], () => 0.5);
  assertEquals(est.n, 1);
  assertEquals(replayEstimate([], () => 1).n, 0);
});
