// Offline guard for the dry-run day. Nothing in a dry run may reach the network, so instead of
// trusting every adapter's default, the day installs three nets and counts what they catch:
//   1. in this process: fetch and every TCP connect to a non-local host are refused and listed;
//   2. child processes (python checks and variants, Remotion, the language bridge): HTTP(S)_PROXY
//      points at a local trap proxy that refuses and lists every request;
//   3. headless Chromium in the site package: OKIRI_OFFLINE=1 aborts remote requests (site/lib/raster.mjs).
// Secrets named in config are removed from the environment for the run, so no adapter can go live.

import fs from "node:fs";
import http from "node:http";
import net from "node:net";
import os from "node:os";
import path from "node:path";
import { spawn } from "node:child_process";
import { fileURLToPath } from "node:url";

const LOCAL = new Set(["127.0.0.1", "localhost", "::1", "::ffff:127.0.0.1", ""]);

export function isLocalHost(host) {
  return LOCAL.has(String(host ?? "").replace(/^\[|\]$/g, "").toLowerCase());
}

function connectTarget(args) {
  const a = args[0];
  if (Array.isArray(a)) return connectTarget(a); // internal normalized form
  if (a && typeof a === "object") return a.path ? { path: a.path } : { host: a.host ?? "localhost", port: a.port };
  if (typeof a === "string" && Number.isNaN(Number(a))) return { path: a };
  return { host: typeof args[1] === "string" ? args[1] : "localhost", port: a };
}

/** Patches fetch and net.Socket#connect in this process. Returns {blocked, restore()}. */
export function installOfflineGuard() {
  const blocked = [];
  const origFetch = globalThis.fetch;
  const origConnect = net.Socket.prototype.connect;
  globalThis.fetch = async (input, init) => {
    const url = new URL(typeof input === "string" || input instanceof URL ? String(input) : input.url);
    if (isLocalHost(url.hostname)) return origFetch(input, init);
    blocked.push({ via: "fetch", target: `${url.protocol}//${url.host}${url.pathname}` });
    throw new Error(`offline dry run: refused fetch to ${url.host}`);
  };
  net.Socket.prototype.connect = function (...args) {
    const t = connectTarget(args);
    if (t.path || isLocalHost(t.host)) return origConnect.apply(this, args);
    blocked.push({ via: "socket", target: `${t.host}:${t.port}` });
    process.nextTick(() => this.destroy(new Error(`offline dry run: refused connection to ${t.host}:${t.port}`)));
    return this;
  };
  return {
    blocked,
    restore() {
      globalThis.fetch = origFetch;
      net.Socket.prototype.connect = origConnect;
    },
  };
}

/**
 * A local proxy that refuses everything and lists it; children get it as HTTP(S)_PROXY. It runs in
 * its own process, because the day calls child processes synchronously: an in-process proxy could
 * not answer while this process waits, and a child's request would hang instead of failing fast.
 */
export async function startTrapProxy() {
  const logFile = path.join(fs.mkdtempSync(path.join(os.tmpdir(), "okiri-trap-")), "blocked.jsonl");
  const child = spawn(process.execPath, [fileURLToPath(import.meta.url), "--trap", logFile], { stdio: ["ignore", "pipe", "inherit"] });
  const port = await new Promise((resolve, reject) => {
    let buf = "";
    child.stdout.on("data", (d) => {
      buf += d;
      const m = /PORT (\d+)/.exec(buf);
      if (m) resolve(Number(m[1]));
    });
    child.on("error", reject);
    child.on("exit", (code) => reject(new Error(`trap proxy exited (${code})`)));
  });
  const read = () => (fs.existsSync(logFile) ? fs.readFileSync(logFile, "utf8").split("\n").filter(Boolean).map((l) => JSON.parse(l)) : []);
  return {
    url: `http://127.0.0.1:${port}`,
    get blocked() { return read(); },
    close: () => new Promise((r) => {
      if (child.exitCode !== null) return r();
      child.removeAllListeners("exit");
      child.on("exit", () => r());
      child.kill();
    }),
  };
}

function runTrap(logFile) {
  const note = (via, target) => fs.appendFileSync(logFile, JSON.stringify({ via, target }) + "\n");
  const server = http.createServer((req, res) => {
    note("child-http", req.url);
    res.writeHead(403, { "content-type": "text/plain" });
    res.end("offline dry run");
  });
  server.on("connect", (req, socket) => {
    note("child-connect", req.url);
    socket.end("HTTP/1.1 403 Forbidden\r\n\r\n");
  });
  server.listen(0, "127.0.0.1", () => process.stdout.write(`PORT ${server.address().port}\n`));
}

if (process.argv[2] === "--trap" && process.argv[1] === fileURLToPath(import.meta.url)) runTrap(process.argv[3]);

const PROXY_VARS = ["HTTP_PROXY", "HTTPS_PROXY", "ALL_PROXY", "http_proxy", "https_proxy", "all_proxy"];

/** Every env var name a package reads a secret or a live switch from (config `*_env` keys + known names). */
export function secretEnvNames(config) {
  const names = new Set(["ANTHROPIC_API_KEY", "UPLOAD_POST_API_KEY", "ELEVENLABS_API_KEY", "OKIRI_JUDGE_MODE"]);
  const walk = (v, k = "") => {
    if (Array.isArray(v) && /_envs$/.test(k)) for (const x of v) walk(x, `${k.slice(0, -1)}`);
    else if (v && typeof v === "object") for (const [kk, vv] of Object.entries(v)) walk(vv, kk);
    else if (typeof v === "string" && /_env$/.test(k) && /^[A-Z][A-Z0-9_]+$/.test(v)) names.add(v);
  };
  walk(config);
  return [...names];
}

/**
 * Points this process's env (inherited by every child) at the trap proxy, sets OKIRI_OFFLINE and
 * the given extras, and removes secrets. Returns restore().
 */
export function offlineEnv({ proxyUrl, secrets = [], extra = {} }) {
  const saved = {};
  const set = (k, v) => {
    if (!(k in saved)) saved[k] = process.env[k];
    if (v === undefined) delete process.env[k];
    else process.env[k] = v;
  };
  for (const k of PROXY_VARS) set(k, proxyUrl);
  set("NO_PROXY", "localhost,127.0.0.1,::1");
  set("no_proxy", "localhost,127.0.0.1,::1");
  set("OKIRI_OFFLINE", "1");
  for (const k of secrets) set(k, undefined);
  for (const [k, v] of Object.entries(extra)) set(k, v);
  return () => {
    for (const [k, v] of Object.entries(saved)) {
      if (v === undefined) delete process.env[k];
      else process.env[k] = v;
    }
  };
}
