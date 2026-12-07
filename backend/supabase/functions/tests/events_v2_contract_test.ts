// FE-0: the v2 event contract. The catalogue is well formed, keeps every v1
// event the dashboards read, every example event conforms, and every event
// names its target language (FE-21).

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { catalogProblems, EVENTS_CONTRACT_VERSION, eventV2Problems, matchesType } from "../_shared/events_v2_contract.ts";
import { fixtureJson } from "./support/fixtures.ts";

const contract = fixtureJson("events_v2.json");

Deno.test("the catalogue is well formed and at the contract version", () => {
  assertEquals(contract.v, EVENTS_CONTRACT_VERSION);
  assertEquals(catalogProblems(contract), []);
});

Deno.test("every v1 event name stays in the catalogue (the four existing views keep working)", () => {
  for (const name of CONFIG.events.catalog) assert(name in contract.catalog, name);
  assertEquals(contract.catalog.feed_card_view.status, undefined, "feed_card_view stays the live impression event");
});

Deno.test("every §4.1 event is specified", () => {
  for (const name of [
    "feed_request", "feed_card_view", "feed_card_exit", "feed_card_action", "feed_difficulty", "subtitle_toggle",
    "word_tap", "say_it_attempt", "learning_card_view", "learning_card_answer", "learning_card_skip", "pack_answer",
    "news_open", "follow", "unfollow", "profile_ask_shown", "profile_ask_answered", "profile_ask_skipped",
    "search_submit", "vocab_estimate", "feed_reset", "first_session_start", "first_session_complete", "level_up",
  ]) {
    assert(name in contract.catalog, name);
    assert(!contract.catalog[name].open, `${name} has closed properties`);
  }
});

Deno.test("every example event conforms and names its target language", () => {
  const events = contract.batch.events;
  events.forEach((e: unknown, i: number) => assertEquals(eventV2Problems(e, contract), [], `event ${i}`));
  const languages = new Set(events.map((e: { properties: { targetLanguage: string } }) => e.properties.targetLanguage));
  assert(languages.has("fr") && languages.has("xx"), "French and the synthetic language");
  const ids = events.map((e: { eventId: string }) => e.eventId);
  assertEquals(new Set(ids).size, ids.length, "event ids are unique (idempotent retries)");
  const specified = Object.entries(contract.catalog).filter(([, s]) => !(s as { open?: boolean }).open).map(([n]) => n);
  const covered = new Set(events.map((e: { name: string }) => e.name));
  for (const name of specified) assert(covered.has(name), `an example of ${name}`);
});

Deno.test("search text, a missing language and unknown properties are refused", () => {
  const search = contract.batch.events.find((e: { name: string }) => e.name === "search_submit");
  for (const k of ["query", "q", "text"]) {
    const bad = { ...search, properties: { ...search.properties, [k]: "anything" } };
    assert(eventV2Problems(bad, contract).some((p) => p.includes("forbidden")), k);
  }
  const { targetLanguage: _t, ...rest } = search.properties;
  assert(eventV2Problems({ ...search, properties: rest }, contract).some((p) => p.includes("targetLanguage")));
  assert(eventV2Problems({ ...search, properties: { ...search.properties, surprise: 1 } }, contract).length > 0);
  assert(eventV2Problems({ ...search, name: "made_up_event" }, contract).length > 0);
});

Deno.test("names inherited from Object.prototype are neither events nor properties", () => {
  const search = contract.batch.events.find((e: { name: string }) => e.name === "search_submit");
  assert(eventV2Problems({ ...search, name: "toString" }, contract).some((p) => p.includes("not in the catalogue")));
  for (const k of ["toString", "constructor", "hasOwnProperty"]) {
    const bad = { ...search, properties: { ...search.properties, [k]: 1 } };
    assert(eventV2Problems(bad, contract).some((p) => p.includes(`properties.${k}`)), k);
  }
});

Deno.test("the type grammar", () => {
  assert(matchesType("map<number>", { taste: 0.5 }) && !matchesType("map<number>", { taste: "x" }));
  assert(matchesType("map<scalar>", { holdout: false, arm: "b" }) && !matchesType("map<scalar>", { nested: {} }));
  assert(matchesType("enum:a|b", "a") && !matchesType("enum:a|b", "c"));
  assert(matchesType("language", "xx") && !matchesType("language", "French"));
  assert(matchesType("band", "C2") && !matchesType("band", "D1"));
  assert(matchesType("integer[]", [1, 2]) && !matchesType("integer[]", [1.5]));
});
