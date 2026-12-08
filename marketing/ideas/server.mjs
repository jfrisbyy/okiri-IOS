// The tiny local JSON endpoint for board picks.
//   POST /picks        body: contracts/picks.schema.json  -> {applied, ignored}
//   GET  /board/<id>   the generated board page (so a phone on the same network can open it)
//   GET  /health
// Binds 127.0.0.1 by default. If the env var named in config (board.picks_token_env) is set, POST
// needs "Authorization: Bearer <token>"; the board page reads the token from its URL fragment
// (#token=...), so it is never written into the HTML.

import http from "node:http";
import fs from "node:fs";
import path from "node:path";
import crypto from "node:crypto";
import { applyPicks } from "./pipeline.mjs";

const MAX_BODY = 256 * 1024;

function send(res, status, obj, extra = {}) {
  res.writeHead(status, { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", ...extra });
  res.end(JSON.stringify(obj));
}

function tokenOk(header, token) {
  if (!token) return true;
  const m = /^Bearer (.+)$/.exec(header ?? "");
  if (!m) return false;
  const a = Buffer.from(m[1]);
  const b = Buffer.from(token);
  return a.length === b.length && crypto.timingSafeEqual(a, b);
}

/** makeCtx() is called per request so each request sees the latest stored state. */
export function createPicksServer({ makeCtx, token = null, outDir }) {
  const cors = { "access-control-allow-origin": "*", "access-control-allow-headers": "content-type, authorization", "access-control-allow-methods": "POST, GET, OPTIONS" };
  let queue = Promise.resolve();
  return http.createServer((req, res) => {
    const url = new URL(req.url, "http://localhost");
    if (req.method === "OPTIONS") { res.writeHead(204, cors); return res.end(); }
    if (req.method === "GET" && url.pathname === "/health") return send(res, 200, { ok: true }, cors);
    if (req.method === "GET" && url.pathname.startsWith("/board/")) {
      const id = url.pathname.slice(7);
      if (!/^[0-9]{4}-[0-9]{2}-[0-9]{2}(-fast)?$/.test(id)) return send(res, 404, { error: "not found" });
      const file = path.join(outDir, `board-${id}.html`);
      if (!fs.existsSync(file)) return send(res, 404, { error: "not found" });
      res.writeHead(200, { "content-type": "text/html; charset=utf-8", "cache-control": "no-store" });
      return res.end(fs.readFileSync(file));
    }
    if (req.method !== "POST" || url.pathname !== "/picks") return send(res, 404, { error: "not found" }, cors);
    if (!tokenOk(req.headers.authorization, token)) return send(res, 401, { error: "unauthorized" }, cors);
    let size = 0;
    const chunks = [];
    req.on("data", (c) => {
      size += c.length;
      if (size > MAX_BODY) { send(res, 413, { error: "too large" }, cors); req.destroy(); return; }
      chunks.push(c);
    });
    req.on("end", () => {
      if (res.writableEnded) return;
      let payload;
      try { payload = JSON.parse(Buffer.concat(chunks).toString("utf8")); } catch { return send(res, 400, { error: "body must be JSON" }, cors); }
      // serialise writes: the file store is not built for concurrent writers
      queue = queue.then(async () => {
        try {
          const out = await applyPicks(makeCtx(), payload);
          send(res, 200, out, cors);
        } catch (err) {
          send(res, 400, { error: err.message }, cors);
        }
      });
    });
  });
}
