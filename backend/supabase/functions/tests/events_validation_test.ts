// Measurement events: per-event validation and batch limits.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { eventProblem, validateBatch } from "../_shared/events_validation.ts";

const NOW = new Date("2026-12-07T12:00:00Z");
const INSTALL = "3f2b8c1e-9d4a-4b7e-8f1a-2c3d4e5f6a7b";

function ev(over: Record<string, unknown> = {}) {
  return {
    name: "feed_card_view",
    installId: INSTALL,
    sessionId: "session-abc-123",
    clientTs: "2026-12-07T11:59:00Z",
    properties: { kind: "clip", position: 3, itemId: "yt:abcdefghijk" },
    appVersion: "1.4.0",
    platform: "ios",
    ...over,
  };
}

Deno.test("a well-formed event passes", () => {
  assertEquals(eventProblem(ev(), NOW), null);
  assertEquals(eventProblem(ev({ properties: undefined, appVersion: undefined, platform: undefined }), NOW), null);
});

Deno.test("names must be well-formed and in the catalogue", () => {
  assertEquals(eventProblem(ev({ name: "Feed View" }), NOW), "bad_name");
  assertEquals(eventProblem(ev({ name: "made_up_event" }), NOW), "unknown_event");
  for (const name of CONFIG.events.catalog) assertEquals(eventProblem(ev({ name }), NOW), null, name);
});

Deno.test("ids and timestamps", () => {
  assertEquals(eventProblem(ev({ installId: "not-a-uuid" }), NOW), "bad_install_id");
  assertEquals(eventProblem(ev({ sessionId: "short" }), NOW), "bad_session_id");
  assertEquals(eventProblem(ev({ clientTs: "yesterday" }), NOW), "bad_client_ts");
  assertEquals(eventProblem(ev({ clientTs: "2026-10-01T00:00:00Z" }), NOW), "client_ts_too_old");
  assertEquals(eventProblem(ev({ clientTs: "2026-12-09T00:00:00Z" }), NOW), "client_ts_in_future");
  assertEquals(eventProblem(ev({ clientTs: "2026-12-08T11:00:00Z" }), NOW), null, "a day of clock skew is tolerated");
});

Deno.test("properties: shape, keys, values and size", () => {
  assertEquals(eventProblem(ev({ properties: [1, 2] }), NOW), "bad_properties");
  assertEquals(eventProblem(ev({ properties: { "bad key": 1 } }), NOW), "bad_property_key");
  assertEquals(eventProblem(ev({ properties: { nested: { a: 1 } } }), NOW), "bad_property_value");
  assertEquals(eventProblem(ev({ properties: { n: Number.NaN } }), NOW), "bad_property_value");
  assertEquals(eventProblem(ev({ properties: { list: ["a", 1, true, null] } }), NOW), null);
  assertEquals(eventProblem(ev({ properties: { list: [["a"]] } }), NOW), "bad_property_value");
  const many = Object.fromEntries(Array.from({ length: 33 }, (_, i) => [`k${i}`, i]));
  assertEquals(eventProblem(ev({ properties: many }), NOW), "too_many_properties");
  const big = Object.fromEntries(Array.from({ length: 10 }, (_, i) => [`k${i}`, "x".repeat(500)]));
  assertEquals(eventProblem(ev({ properties: big }), NOW), "properties_too_large");
  assertEquals(eventProblem(ev({ properties: { s: "x".repeat(513) } }), NOW), "bad_property_value");
});

Deno.test("a batch keeps the good events and reports the bad ones", () => {
  const r = validateBatch({ events: [ev(), ev({ name: "nope" }), ev({ installId: INSTALL.toUpperCase() })] }, NOW);
  assert(r.ok);
  if (!r.ok) return;
  assertEquals(r.rows.length, 2);
  assertEquals(r.rejected, [{ index: 1, reason: "unknown_event" }]);
  assertEquals(r.rows[1].install_id, INSTALL, "install ids are stored lower-case");
  assertEquals(r.rows[0].client_ts, "2026-12-07T11:59:00.000Z");
  assert(!("user_id" in r.rows[0]), "the user id never comes from the body");
});

Deno.test("a body that is not a batch is refused", () => {
  assertEquals(validateBatch([], NOW), { ok: false, status: 400, error: "body must be { events: [...] }" });
  assertEquals(validateBatch({ events: [] }, NOW), { ok: false, status: 400, error: "no events" });
  const tooMany = { events: Array.from({ length: CONFIG.events.maxBatchEvents + 1 }, () => ev()) };
  const r = validateBatch(tooMany, NOW);
  assertEquals(r.ok, false);
  if (!r.ok) assertEquals(r.status, 413);
});
