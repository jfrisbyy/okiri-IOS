// Headless Chromium in the site package honours OKIRI_OFFLINE=1: remote requests are aborted and
// listed, local files and the build's own localhost server still load.
import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import http from "node:http";
import os from "node:os";
import path from "node:path";
import { Raster } from "../../site/lib/raster.mjs";

test("offline raster blocks remote requests and allows localhost", { timeout: 120_000 }, async (t) => {
  const r = await Raster.open();
  if (!r) return t.skip("Playwright/Chromium not available");
  const server = http.createServer((_, res) => { res.writeHead(200, { "content-type": "text/html" }); res.end("<p>local</p>"); });
  await new Promise((ok) => server.listen(0, "127.0.0.1", ok));
  const prev = process.env.OKIRI_OFFLINE;
  process.env.OKIRI_OFFLINE = "1";
  Raster.blocked.length = 0;
  try {
    const dir = fs.mkdtempSync(path.join(os.tmpdir(), "okiri-raster-"));
    await r.png('<img src="https://upload.wikimedia.org/x.png"><p>card</p>', path.join(dir, "a.png"), 200, 100);
    assert.ok(fs.existsSync(path.join(dir, "a.png")));
    assert.deepEqual(Raster.blocked, ["https://upload.wikimedia.org/x.png"]);
    await r.pdf(`http://127.0.0.1:${server.address().port}/`, path.join(dir, "b.pdf"));
    assert.ok(fs.existsSync(path.join(dir, "b.pdf")));
    assert.equal(Raster.blocked.length, 1);
  } finally {
    if (prev === undefined) delete process.env.OKIRI_OFFLINE; else process.env.OKIRI_OFFLINE = prev;
    Raster.blocked.length = 0;
    server.close();
    await r.close();
  }
});
