import test from "node:test";
import assert from "node:assert/strict";
import http from "node:http";
import net from "node:net";
import { spawnSync } from "node:child_process";
import { installOfflineGuard, isLocalHost, offlineEnv, secretEnvNames, startTrapProxy } from "../offline.mjs";

test("local hosts are recognised", () => {
  for (const h of ["127.0.0.1", "localhost", "::1", "[::1]"]) assert.ok(isLocalHost(h), h);
  for (const h of ["example.com", "10.0.0.1", "api.upload-post.com"]) assert.ok(!isLocalHost(h), h);
});

test("the guard refuses remote fetch and sockets, lists them, and lets localhost through", async () => {
  const server = http.createServer((_, res) => res.end("ok"));
  await new Promise((r) => server.listen(0, "127.0.0.1", r));
  const g = installOfflineGuard();
  try {
    await assert.rejects(fetch("https://api.upload-post.com/api/upload"), /offline dry run/);
    const err = await new Promise((resolve) => {
      const s = net.connect({ host: "203.0.113.7", port: 443 });
      s.on("error", resolve);
    });
    assert.match(err.message, /refused connection to 203.0.113.7:443/);
    const res = await fetch(`http://127.0.0.1:${server.address().port}/`);
    assert.equal(await res.text(), "ok");
    assert.deepEqual(g.blocked.map((b) => b.via), ["fetch", "socket"]);
  } finally {
    g.restore();
    server.close();
  }
});

test("the trap proxy lists and refuses what child processes try", async () => {
  const trap = await startTrapProxy();
  try {
    // synchronous, like the day's python calls: the trap runs in its own process, so it still answers
    const r = spawnSync("python3", ["-I", "-c", "import urllib.request\ntry:\n urllib.request.urlopen('http://example.com/x', timeout=5)\nexcept Exception as e:\n print(type(e).__name__)"], {
      encoding: "utf8", env: { ...process.env, HTTP_PROXY: trap.url, http_proxy: trap.url, NO_PROXY: "", no_proxy: "" },
    });
    const stdout = r.stdout;
    assert.match(stdout, /HTTPError|URLError/);
    assert.equal(trap.blocked.length, 1);
    assert.match(trap.blocked[0].target, /example\.com/);
  } finally {
    await trap.close();
  }
});

test("secret env names come from config *_env and *_envs keys; offlineEnv removes them and restores", () => {
  const cfg = { a: { key_env: "SOME_API_KEY", model: "x" }, b: { webhook_secret_envs: ["HOOK_SECRET", "HOOK_SECRET_PREVIOUS"] } };
  const names = secretEnvNames(cfg);
  for (const n of ["SOME_API_KEY", "HOOK_SECRET", "HOOK_SECRET_PREVIOUS", "ANTHROPIC_API_KEY", "UPLOAD_POST_API_KEY"]) assert.ok(names.includes(n), n);
  process.env.SOME_API_KEY = "x";
  const before = process.env.HTTPS_PROXY;
  const restore = offlineEnv({ proxyUrl: "http://127.0.0.1:9", secrets: names, extra: { OKIRI_STATE_DIR: "/tmp/s" } });
  assert.equal(process.env.SOME_API_KEY, undefined);
  assert.equal(process.env.HTTPS_PROXY, "http://127.0.0.1:9");
  assert.equal(process.env.OKIRI_OFFLINE, "1");
  assert.equal(process.env.OKIRI_STATE_DIR, "/tmp/s");
  restore();
  assert.equal(process.env.SOME_API_KEY, "x");
  assert.equal(process.env.HTTPS_PROXY, before);
  delete process.env.SOME_API_KEY;
});
