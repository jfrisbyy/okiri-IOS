// The Guard webhook as a small HTTP server (node:http, no dependencies), deployable later behind
// HTTPS (or ported to a Supabase edge function: handleWebhook takes {headers, rawBody} and returns
// {status, body}, so only this wrapper changes).
//   POST <publish.guard.server.path>   Upload-Post webhook deliveries (signed)
//   GET  /health                        {ok, kill}

import http from "node:http";
import { handleWebhook } from "./guard.mjs";
import { killState } from "./accounts.mjs";

export function makeServer(ctx) {
  const sc = ctx.pcfg.guard.server;
  return http.createServer(async (req, res) => {
    const send = (status, body) => {
      res.writeHead(status, { "Content-Type": "application/json" });
      res.end(JSON.stringify(body));
    };
    try {
      if (req.method === "GET" && req.url === "/health") return send(200, { ok: true, kill: (await killState(ctx)).on });
      if (req.method !== "POST" || req.url.split("?")[0] !== sc.path) return send(404, { ok: false });
      const chunks = [];
      let size = 0;
      for await (const c of req) {
        size += c.length;
        if (size > sc.max_body_bytes) return send(413, { ok: false, error: "too large" });
        chunks.push(c);
      }
      const out = await handleWebhook(ctx, { headers: req.headers, rawBody: Buffer.concat(chunks) });
      return send(out.status, out.body);
    } catch (e) {
      ctx.log(`webhook error: ${e.stack ?? e}`);
      return send(500, { ok: false, error: "internal" });
    }
  });
}

export function serve(ctx, { host, port } = {}) {
  const sc = ctx.pcfg.guard.server;
  const server = makeServer(ctx);
  return new Promise((resolve) => server.listen(port ?? sc.port, host ?? sc.host, () => resolve(server)));
}
