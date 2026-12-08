// The review endpoint, picks-style (same model as ideas/server.mjs):
//   GET  /review/<day>                 the review page for that batch
//   GET  /media/<day>/<entry>/<n>      a preview file listed in the batch (video with Range support,
//                                      slide JPEGs); nothing else on disk is reachable
//   POST /approvals                    body: contracts/approvals.schema.json
//                                      -> {applied, ignored, approved, rejected, requests}
//   GET  /engage/<day>                 the engagement digest on its own page (when `engage` is given)
//   POST /engage                       body: contracts/engage-decisions.schema.json -> engage's applyDecisions
//   GET  /health
// With `engage` ({loadDigest(day), apply(payload)}), /review/<day> also shows that day's comments to
// post by hand. Nothing here posts a comment: the owner does, in the app.
// Binds 127.0.0.1 by default. If a token is set (config review.token_env), POST needs
// "Authorization: Bearer <token>" and media needs ?token=<token> (a <video> element cannot send
// headers); the page reads the token from its URL fragment, so it is never written into the HTML.
// Every POST rewrites the day's publish requests file through onRequests (approved entries only).

import crypto from "node:crypto";
import fs from "node:fs";
import http from "node:http";
import path from "node:path";
import { allEntries, entryMedia } from "./batch.mjs";
import { renderReviewPage } from "./page.mjs";
import { renderDigestPage } from "../engage/page.mjs";
import { applyApprovals, requestsFromDecisions, summarize } from "./approvals.mjs";

const MAX_BODY = 512 * 1024;
const TYPES = { ".mp4": "video/mp4", ".jpg": "image/jpeg", ".jpeg": "image/jpeg", ".png": "image/png", ".webp": "image/webp" };

function send(res, status, obj, extra = {}) {
  res.writeHead(status, { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", ...extra });
  res.end(JSON.stringify(obj));
}

function same(a, b) {
  const x = Buffer.from(a ?? "");
  const y = Buffer.from(b ?? "");
  return x.length === y.length && crypto.timingSafeEqual(x, y);
}

function bearerOk(header, token) {
  if (!token) return true;
  const m = /^Bearer (.+)$/.exec(header ?? "");
  return !!m && same(m[1], token);
}

function serveFile(req, res, file) {
  const type = TYPES[path.extname(file).toLowerCase()];
  if (!type || !fs.existsSync(file)) return send(res, 404, { error: "not found" });
  const size = fs.statSync(file).size;
  const range = /^bytes=(\d*)-(\d*)$/.exec(req.headers.range ?? "");
  if (range && (range[1] || range[2])) {
    let start = range[1] ? Number(range[1]) : size - Number(range[2]);
    let end = range[1] && range[2] ? Number(range[2]) : size - 1;
    start = Math.max(0, start);
    end = Math.min(size - 1, end);
    if (start > end) { res.writeHead(416, { "content-range": `bytes */${size}` }); return res.end(); }
    res.writeHead(206, { "content-type": type, "content-length": end - start + 1, "content-range": `bytes ${start}-${end}/${size}`, "accept-ranges": "bytes", "cache-control": "private, max-age=600" });
    return fs.createReadStream(file, { start, end }).pipe(res);
  }
  res.writeHead(200, { "content-type": type, "content-length": size, "accept-ranges": "bytes", "cache-control": "private, max-age=600" });
  return fs.createReadStream(file).pipe(res);
}

/**
 * loadBatch(id) -> batch or null; makeStore() -> a store (decisions); onRequests(batch, result)
 * is called after each POST with {requests, skipped} (write the file for publish/run.mjs enqueue).
 */
export function createReviewServer({ loadBatch, makeStore, token = null, onRequests = () => {}, now = () => Date.now(), engage = null }) {
  const cors = { "access-control-allow-origin": "*", "access-control-allow-headers": "content-type, authorization", "access-control-allow-methods": "POST, GET, OPTIONS" };
  let queue = Promise.resolve();
  return http.createServer((req, res) => {
    const url = new URL(req.url, "http://localhost");
    if (req.method === "OPTIONS") { res.writeHead(204, cors); return res.end(); }
    if (req.method === "GET" && url.pathname === "/health") return send(res, 200, { ok: true }, cors);
    if (req.method === "GET" && url.pathname.startsWith("/review/")) {
      const id = url.pathname.slice(8);
      const batch = loadBatch(id);
      if (!batch) return send(res, 404, { error: "not found" });
      const digest = engage?.loadDigest(id) ?? null;
      res.writeHead(200, { "content-type": "text/html; charset=utf-8", "cache-control": "no-store" });
      return res.end(renderReviewPage(batch, { endpoint: "/approvals", engage: digest, engageEndpoint: "/engage" }));
    }
    if (engage && req.method === "GET" && url.pathname.startsWith("/engage/")) {
      const digest = engage.loadDigest(url.pathname.slice(8));
      if (!digest) return send(res, 404, { error: "not found" });
      res.writeHead(200, { "content-type": "text/html; charset=utf-8", "cache-control": "no-store" });
      return res.end(renderDigestPage(digest, { endpoint: "/engage" }));
    }
    if (engage && req.method === "POST" && url.pathname === "/engage") {
      if (!bearerOk(req.headers.authorization, token)) return send(res, 401, { error: "unauthorized" }, cors);
      return readBody(req, res, cors, (payload) => {
        queue = queue.then(async () => {
          try {
            send(res, 200, await engage.apply(payload), cors);
          } catch (err) {
            send(res, 400, { error: err.message }, cors);
          }
        });
      });
    }
    if (req.method === "GET" && url.pathname.startsWith("/media/")) {
      if (token && !same(url.searchParams.get("token"), token)) return send(res, 401, { error: "unauthorized" });
      const m = /^\/media\/([0-9-]+)\/(\d+)\/(\d+)$/.exec(url.pathname);
      const batch = m && loadBatch(m[1]);
      const entry = batch && allEntries(batch)[Number(m[2])];
      const file = entry && entryMedia(entry)[Number(m[3])];
      if (!file) return send(res, 404, { error: "not found" });
      return serveFile(req, res, file);
    }
    if (req.method !== "POST" || url.pathname !== "/approvals") return send(res, 404, { error: "not found" }, cors);
    if (!bearerOk(req.headers.authorization, token)) return send(res, 401, { error: "unauthorized" }, cors);
    return readBody(req, res, cors, (payload) => {
      queue = queue.then(async () => {
        try {
          const batch = loadBatch(String(payload?.batch_id ?? ""));
          if (!batch) return send(res, 404, { error: "unknown batch" }, cors);
          const store = makeStore();
          const r = await applyApprovals(store, batch, payload, { now: now() });
          const out = requestsFromDecisions(batch, r.decisions, { now: now() });
          await onRequests(batch, out);
          const s = summarize(batch, r.decisions);
          send(res, 200, { applied: r.applied, ignored: r.ignored, approved: s.approved, rejected: s.rejected, requests: out.requests.length, skipped: out.skipped }, cors);
        } catch (err) {
          send(res, 400, { error: err.message }, cors);
        }
      });
    });
  });
}

function readBody(req, res, cors, onJson) {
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
    onJson(payload);
  });
}
