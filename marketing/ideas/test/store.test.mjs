import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { FileStore, MemoryStore } from "../store.mjs";
import { tmpDir } from "./helpers.mjs";

for (const [name, make] of [["FileStore", () => new FileStore(tmpDir("store"))], ["MemoryStore", () => new MemoryStore()]]) {
  test(`${name}: collections, docs and logs`, async () => {
    const s = make();
    await s.putMany("ideas", [{ id: "b", v: 2 }, { id: "a", v: 1 }]);
    assert.deepEqual((await s.all("ideas")).map((d) => d.id).sort(), ["a", "b"]);
    await s.put("ideas", { id: "a", v: 3 });
    assert.equal((await s.get("ideas", "a")).v, 3);
    await s.remove("ideas", ["a"]);
    assert.equal(await s.get("ideas", "a"), null);
    await s.setDoc("orders/2026-12-09", { day: "2026-12-09" });
    assert.deepEqual(await s.listDocs("orders"), ["orders/2026-12-09"]);
    assert.equal((await s.getDoc("orders/2026-12-09")).day, "2026-12-09");
    await s.removeDoc("orders/2026-12-09");
    assert.equal(await s.getDoc("orders/2026-12-09"), null);
    await s.append("picks", [{ n: 1 }, { n: 2 }]);
    await s.append("picks", { n: 3 });
    assert.deepEqual((await s.readLog("picks")).map((r) => r.n), [1, 2, 3]);
    await s.rewriteLog("picks", [{ n: 3 }]);
    assert.deepEqual(await s.readLog("picks"), [{ n: 3 }]);
  });
}

test("FileStore writes sorted JSONL and rejects unsafe names", async () => {
  const dir = tmpDir("store2");
  const s = new FileStore(dir);
  await s.putMany("ideas", [{ id: "z" }, { id: "a" }]);
  const lines = fs.readFileSync(path.join(dir, "ideas.jsonl"), "utf8").trim().split("\n");
  assert.deepEqual(lines.map((l) => JSON.parse(l).id), ["a", "z"]);
  await assert.rejects(() => s.getDoc("../escape"));
  await s.remove("ideas", ["a", "z"]);
  assert.equal(fs.existsSync(path.join(dir, "ideas.jsonl")), false, "empty collections leave no file");
});
