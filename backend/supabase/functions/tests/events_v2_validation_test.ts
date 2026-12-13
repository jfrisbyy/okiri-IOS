// FE-3: the events function accepts the v2 contract. The runtime catalogue is
// the fixture's, every fixture event validates (French and "xx"), search text
// and owner-gated data are refused, unknown properties and languages are
// refused, retries are idempotent, and v1 events still pass as before.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { EVENTS_V2 } from "../_shared/events_v2_catalog.ts";
import { eventProblem, eventsV2Options, validateBatch } from "../_shared/events_validation.ts";
import { CANDIDATE_SOURCES } from "../_shared/feed_v2_contract.ts";
import type { EventsV2Options } from "../_shared/events_validation.ts";
import { fixtureJson } from "./support/fixtures.ts";
import { configWithXx, languageRuns } from "./support/synthetic_language.ts";

const contract = fixtureJson("events_v2.json");
/** The fixture's events are dated 7 December 2026 (A.4): validate at a fixed now. */
const NOW = new Date("2026-12-07T12:00:00Z");
const WITH_XX = eventsV2Options(configWithXx());
const ALL_GATES_OPEN: EventsV2Options = { ...WITH_XX, allowGated: ["word_tap.lemmaId", "vocab_estimate.*"] };

// deno-lint-ignore no-explicit-any
type Json = any;
const fixtureEvent = (name: string, language = "fr"): Json =>
  structuredClone(contract.batch.events.find((e: Json) => e.name === name && e.properties.targetLanguage === language));
const problem = (e: unknown, v2: EventsV2Options = WITH_XX) => eventProblem(e, NOW, CONFIG.events, v2);

/** A spec without prose: what the validator enforces. */
function enforced(spec: Json) {
  return {
    status: spec.status, replacedBy: spec.replacedBy, open: spec.open ?? false,
    required: spec.required ?? null, optional: spec.optional ?? null,
    forbidden: spec.forbidden ?? null, gated: Object.keys(spec.gated ?? {}).sort(),
  };
}

Deno.test("the runtime catalogue is the fixture's (the frozen contract)", () => {
  assertEquals(EVENTS_V2.common, contract.common);
  assertEquals(Object.keys(EVENTS_V2.catalog).sort(), Object.keys(contract.catalog).sort());
  for (const [name, spec] of Object.entries(contract.catalog)) {
    assertEquals(enforced(EVENTS_V2.catalog[name]), enforced(spec), name);
  }
});

Deno.test("every fixture event validates once the owner's gates are open (French and xx)", () => {
  const r = validateBatch(contract.batch, NOW, CONFIG.events, ALL_GATES_OPEN);
  assert(r.ok);
  if (!r.ok) return;
  assertEquals(r.rejected, []);
  assertEquals(r.rows.length, contract.batch.events.length);
  assert(r.rows.every((row) => row.event_id !== null), "v2 rows keep their event id");
  assertEquals(r.rows[0].event_id, contract.batch.events[0].eventId.toLowerCase());
});

Deno.test("with the shipped config, only owner-gated data is refused (decision 6 is open)", () => {
  const r = validateBatch(contract.batch, NOW, CONFIG.events, WITH_XX);
  assert(r.ok);
  if (!r.ok) return;
  const names = r.rejected.map((x) => contract.batch.events[x.index].name);
  assertEquals(names, ["vocab_estimate"]);
  assertEquals(r.rejected[0].reason, "gated_event");
  const tap = fixtureEvent("word_tap");
  assertEquals(problem(tap), null, "a word tap without the lemma id is fine");
  assertEquals(problem({ ...tap, properties: { ...tap.properties, lemmaId: 512 } }), "gated_property");
  assertEquals(problem({ ...tap, properties: { ...tap.properties, lemmaId: 512 } }, ALL_GATES_OPEN), null);
});

Deno.test("every language-keyed run: a configured language passes, an unconfigured one is refused", () => {
  for (const { code, cfg } of languageRuns()) {
    const e = fixtureEvent("feed_card_view");
    e.properties.targetLanguage = code;
    assertEquals(eventProblem(e, NOW, cfg.events, eventsV2Options(cfg)), null, code);
  }
  const xx = fixtureEvent("feed_card_view", "xx");
  assertEquals(problem(xx, eventsV2Options(CONFIG)), "unknown_language", "xx is test-only: not configured in CONFIG");
  const { targetLanguage: _t, ...rest } = xx.properties;
  assertEquals(problem({ ...xx, properties: rest }), "missing_target_language");
  assertEquals(problem({ ...xx, properties: { ...xx.properties, targetLanguage: "French" } }), "bad_target_language");
});

Deno.test("an impression from every source a feed page can carry is accepted (official, discover and reverse too)", () => {
  // `source_page` items are never in a feed page and the app sends no source for them.
  for (const source of CANDIDATE_SOURCES.filter((s) => s !== "source_page")) {
    const e = fixtureEvent("feed_card_view");
    e.properties.source = source;
    assertEquals(problem(e), null, source);
  }
  const unknown = fixtureEvent("feed_card_view");
  unknown.properties.source = "somewhere";
  assertEquals(problem(unknown), "bad_property_value");
});

Deno.test("search text never reaches the database, in v2 or v1", () => {
  const search = fixtureEvent("search_submit");
  for (const k of ["query", "q", "text"]) {
    assertEquals(problem({ ...search, properties: { ...search.properties, [k]: "anything" } }), "forbidden_property", k);
    const v1 = { name: "search_submit", installId: search.installId, sessionId: search.sessionId, clientTs: search.clientTs,
      properties: { [k]: "anything" } };
    assertEquals(problem(v1), "forbidden_property", `v1 ${k}`);
  }
  assertEquals(problem(search), null);
});

Deno.test("closed events: missing, mistyped, unknown and prototype-named properties are refused", () => {
  const view = fixtureEvent("feed_card_view");
  const { itemId: _i, ...noItem } = view.properties;
  assertEquals(problem({ ...view, properties: noItem }), "missing_property");
  assertEquals(problem({ ...view, properties: { ...view.properties, position: 1.5 } }), "bad_property_value");
  assertEquals(problem({ ...view, properties: { ...view.properties, coverageClass: "hard" } }), "bad_property_value");
  assertEquals(problem({ ...view, properties: { ...view.properties, knownWords: ["a"] } }), "unknown_property",
    "known words never leave the device: no property can carry them");
  assertEquals(problem({ ...view, properties: { ...view.properties, toString: "x" } }), "unknown_property");
  assertEquals(problem({ ...view, properties: { ...view.properties, valueTerms: { taste: "high" } } }), "bad_property_value");
  assertEquals(problem({ ...view, properties: { ...view.properties, slotPropensity: 0.5 } }), null);
  assertEquals(problem({ ...view, properties: { ...view.properties, slotPropensity: "0.5" } }), "bad_property_value");
  assertEquals(problem({ ...view, properties: { ...view.properties, slotPropensity: Infinity } }), "bad_property_value");
  assertEquals(problem({ ...view, properties: { ...view.properties, learnerBand: "B1" } }), null, "the learner's band rides on any event");
  assertEquals(problem({ ...view, name: "constructor" }), "unknown_event");
  assertEquals(problem({ ...view, name: "made_up_event" }), "unknown_event");
  // v1 names stay open in v2: any flat value, still typed and sized.
  const open = { ...view, name: "app_open", properties: { targetLanguage: "fr", anything: 1 } };
  assertEquals(problem(open), null);
  assertEquals(problem({ ...open, properties: { targetLanguage: "fr", nested: { a: 1 } } }), "bad_property_value");
});

Deno.test("v2 envelope: event id, fields, ids and timestamps", () => {
  const e = fixtureEvent("feed_reset");
  assertEquals(problem({ ...e, eventId: "not-a-uuid" }), "bad_event_id");
  const { installId: _i, ...noInstall } = e;
  assertEquals(problem(noInstall), "missing_install_id");
  const { properties: _p, ...noProps } = e;
  assertEquals(problem(noProps), "bad_properties");
  assertEquals(problem({ ...e, user_id: "spoofed" }), "unknown_field", "a user id can never ride in the body");
  assertEquals(problem({ ...e, clientTs: "2026-10-01T00:00:00Z" }), "client_ts_too_old");
  assertEquals(problem({ ...e, sessionId: "short" }), "bad_session_id");
});

Deno.test("a retried event is stored once: repeats in one batch are rejected, ids are lower-cased", () => {
  const a = fixtureEvent("feed_reset");
  const upper = { ...a, eventId: a.eventId.toUpperCase() };
  const r = validateBatch({ events: [a, upper, fixtureEvent("level_up")] }, NOW, CONFIG.events, WITH_XX);
  assert(r.ok);
  if (!r.ok) return;
  assertEquals(r.rows.length, 2);
  assertEquals(r.rejected, [{ index: 1, reason: "duplicate_event_id" }]);
});

Deno.test("v1 events keep passing (older builds, the four existing views)", () => {
  const v1 = {
    name: "feed_card_view", installId: "3f2b8c1e-9d4a-4b7e-8f1a-2c3d4e5f6a7b", sessionId: "session-abc-123",
    clientTs: "2026-12-07T11:59:00Z", properties: { kind: "clip", position: 3, itemId: "yt:abcdefghijk" },
  };
  assertEquals(problem(v1), null);
  const r = validateBatch({ events: [v1] }, NOW);
  assert(r.ok);
  if (r.ok) assertEquals(r.rows[0].event_id, null);
});

Deno.test("a displayed lookup records no word, text, lemma or card", () => {
  const event = fixtureEvent("lookup_shown");
  assertEquals(problem(event), null);
  for (const key of ["word", "text", "lemmaId", "itemId"]) {
    assert(problem({ ...event, properties: { ...event.properties, [key]: "sensitive" } }) !== null);
  }
});
