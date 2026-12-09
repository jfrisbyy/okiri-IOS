import assert from "node:assert/strict";
import { createLiveClassHandler } from "../live-class/handler.ts";

const classID = "f1000000-0000-4000-8000-000000000001";
const sessionID = "f1000000-0000-4000-8000-000000000002";
const otherSession = "f1000000-0000-4000-8000-000000000003";
const url = "https://example.test/functions/v1/live-class";
const displayToken = "synthetic-display-only-token-123456789";

function post(body: Record<string, unknown>, headers: Record<string, string> = {}, path = url) {
  return new Request(path, { method: "POST", headers, body: JSON.stringify(body) });
}

function snapshot(sequence: number, fields: Record<string, unknown> = {}) {
  return {
    classID,
    sessionID,
    sequence,
    phase: "open",
    role: "student",
    targetLanguage: "fr",
    serverTime: "2026-01-01T01:00:00Z",
    step: { id: "sample", kind: "quiz", prompt: "Synthetic question", options: [{ id: "a", text: "Synthetic choice" }] },
    ...fields,
  };
}

Deno.test("display credential has a dedicated header and never enters other operations", async () => {
  let displayOnly = false;
  const handler = createLiveClassHandler(async (_, display) => {
    displayOnly = display;
    return (operation, body) => {
      assert.equal(operation, "display");
      assert.deepEqual(body, { sessionID, displayToken });
      return Promise.resolve({ data: snapshot(1, { role: "display" }), error: null });
    };
  });
  assert.equal((await handler(post({ operation: "display", sessionID, displayToken }))).status, 400);
  assert.equal((await handler(post({ operation: "display", sessionID }, {}, `${url}?token=synthetic`))).status, 400);
  assert.equal((await handler(post({ operation: "display", sessionID }))).status, 401);
  const headers = { "X-Okiri-Display-Token": displayToken };
  const result = await handler(post({ operation: "display", sessionID: sessionID.toUpperCase() }, headers));
  assert.equal(result.status, 200);
  assert.equal(displayOnly, true);
  assert.equal(result.headers.get("cache-control"), "private, no-store");
  assert.equal((await result.json()).role, "display");
  const options = await handler(new Request(url, { method: "OPTIONS" }));
  assert.match(options.headers.get("access-control-allow-headers") ?? "", /x-okiri-display-token/);
});

Deno.test("failed authority and malformed RPC projections return only public errors", async () => {
  const request = () => post({ operation: "snapshot", classID, sessionID });
  const unsigned = await createLiveClassHandler(() => Promise.resolve(null))(request());
  assert.equal(unsigned.status, 401);
  const denied = await createLiveClassHandler(() =>
    Promise.resolve(() => Promise.resolve({ data: null, error: { code: "OK403", message: "synthetic SQL detail" } }))
  )(request());
  assert.equal(denied.status, 403);
  assert.deepEqual(await denied.json(), { error: "scope_denied" });
  const privateFields = [
    snapshot(1, { role: "student", result: { counts: {}, correctOptionID: "a" } }),
    snapshot(1, { sessionID: otherSession }),
    snapshot(1, { phase: "revealed", result: { counts: { a: 1 }, participants: [{ id: "synthetic" }] } }),
    snapshot(1, { step: { id: "sample", correctOptionID: "a" } }),
    snapshot(1, { role: "display", self: { answered: true, points: 3 } }),
  ];
  for (const data of privateFields) {
    const response = await createLiveClassHandler(() => Promise.resolve(() => Promise.resolve({ data, error: null })))(request());
    assert.equal(response.status, 503);
    assert.deepEqual(await response.json(), { error: "live_class_unavailable" });
  }
});

Deno.test("stream starts at a scoped snapshot, skips old sequences and stops at revoked access", async () => {
  const replies = [
    { data: snapshot(3), error: null },
    { data: snapshot(2), error: null },
    { data: snapshot(3), error: null },
    { data: snapshot(4, { step: { id: "sample", kind: "card", unavailable: true } }), error: null },
    { data: null, error: { code: "OK403" } },
  ];
  const handler = createLiveClassHandler(() =>
    Promise.resolve((op, body) => {
      assert.equal(op, "snapshot");
      assert.deepEqual(body, { classID, sessionID });
      return Promise.resolve(replies.shift()!);
    }), { interval: 1 });
  const response = await handler(post({ operation: "snapshot", classID, sessionID }, { Accept: "text/event-stream" }));
  assert.equal(response.status, 200);
  assert.equal(response.headers.get("cache-control"), "private, no-store");
  assert.match(response.headers.get("content-type") ?? "", /^text\/event-stream/);
  const events = (await response.text()).split("\n\n").filter(Boolean);
  assert.deepEqual(events.map((event) => event.split("\n").slice(0, -1)), [
    ["id: 3", "event: snapshot"],
    ["id: 4", "event: snapshot"],
    ["event: error"],
  ]);
  assert.match(events[1], /"unavailable":true/);
  assert.equal(events[2], 'event: error\ndata: {"error":"scope_denied"}');
  assert.equal(replies.length, 0);
});

Deno.test("private streams require the exact session and reads reject oversized bodies", async () => {
  const handler = createLiveClassHandler(() => {
    throw new Error("unexpected database access");
  });
  const missingSession = await handler(post({ operation: "snapshot", classID }, { Accept: "text/event-stream" }));
  assert.equal(missingSession.status, 400);
  const oversized = await handler(post({ operation: "start", classID, steps: ["x".repeat(65_536)] }));
  assert.equal(oversized.status, 413);
});

Deno.test("a changed board at the same sequence invalidates the preceding projection", async () => {
  const replies = [
    snapshot(4, { phase: "revealed", board: { mode: "individual", leaders: [{ name: "Synthetic", points: 100, rank: 1 }] } }),
    snapshot(4, { phase: "revealed", board: { mode: "individual", leaders: [] } }),
  ];
  const handler = createLiveClassHandler(() => Promise.resolve(() => Promise.resolve({ data: replies.shift(), error: null })), {
    interval: 1,
  });
  const response = await handler(post({ operation: "snapshot", classID, sessionID }, { Accept: "text/event-stream" }));
  const events = (await response.text()).split("\n\n").filter(Boolean);
  assert.equal(events.length, 2);
  assert.equal(events[1], 'event: error\ndata: {"error":"refresh_required"}');
});
