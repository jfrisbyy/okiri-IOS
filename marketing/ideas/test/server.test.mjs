import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { createPicksServer } from "../server.mjs";
import { buildBoard, pitchFinds, runScouts } from "../pipeline.mjs";
import { MemoryStore } from "../store.mjs";
import { langs, testCtx, tmpDir } from "./helpers.mjs";

async function setup(token) {
  const store = new MemoryStore();
  const outDir = tmpDir("srv");
  const make = () => testCtx({ store, outDir, langs: { fr: langs().fr } });
  const ctx = make();
  await runScouts(ctx);
  await pitchFinds(ctx);
  const { board } = await buildBoard(ctx, { day: "2026-12-09" });
  fs.writeFileSync(path.join(outDir, "board-2026-12-09.html"), "<!doctype html><title>b</title>");
  const server = createPicksServer({ makeCtx: make, token, outDir });
  await new Promise((r) => server.listen(0, "127.0.0.1", r));
  const base = `http://127.0.0.1:${server.address().port}`;
  return { server, base, board, store };
}

test("local endpoint applies picks, serves boards, refuses junk", async () => {
  const { server, base, board, store } = await setup(null);
  try {
    const id = board.languages.fr.card_ids[0];
    const body = { schema: "okiri.picks/1", board_id: "2026-12-09", picks: [{ idea_id: id, action: "post", at: "2026-12-08T19:00:00Z" }] };
    const res = await fetch(`${base}/picks`, { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(body) });
    assert.equal(res.status, 200);
    assert.equal((await res.json()).applied, 1);
    assert.equal((await store.get("ideas", id)).status, "picked");
    const again = await fetch(`${base}/picks`, { method: "POST", body: JSON.stringify(body) });
    assert.equal((await again.json()).applied, 0, "resending is harmless");
    assert.equal((await fetch(`${base}/picks`, { method: "POST", body: "nope" })).status, 400);
    assert.equal((await fetch(`${base}/picks`, { method: "POST", body: JSON.stringify({ schema: "x" }) })).status, 400);
    assert.equal((await fetch(`${base}/board/2026-12-09`)).status, 200);
    assert.equal((await fetch(`${base}/board/..%2F..%2Fetc`)).status, 404);
    assert.equal((await fetch(`${base}/health`)).status, 200);
    assert.equal((await fetch(`${base}/picks`, { method: "OPTIONS" })).headers.get("access-control-allow-origin"), "*");
  } finally {
    server.close();
  }
});

test("with a token set, picks need the bearer token", async () => {
  const { server, base, board } = await setup("s3cret");
  try {
    const body = JSON.stringify({ schema: "okiri.picks/1", board_id: "2026-12-09", picks: [{ idea_id: board.languages.fr.card_ids[0], action: "skip" }] });
    assert.equal((await fetch(`${base}/picks`, { method: "POST", body })).status, 401);
    assert.equal((await fetch(`${base}/picks`, { method: "POST", body, headers: { authorization: "Bearer wrong!" } })).status, 401);
    assert.equal((await fetch(`${base}/picks`, { method: "POST", body, headers: { authorization: "Bearer s3cret" } })).status, 200);
  } finally {
    server.close();
  }
});
