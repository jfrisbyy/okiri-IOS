// retired_function.ts — the answer of an Edge Function that has been retired.
//
// NewsAPI is retired (owner, 8 December 2026): `news-proxy` no longer holds or uses a key
// and answers every request 410 Gone, naming the replacement (news comes from the v2 feed
// pool). CORS preflight still answers, so a browser client sees the 410 rather than a CORS
// failure. Pure: no secrets, no database, no network.

import { NEWS_PROXY_RETIRED } from "./config.ts";

const CORS = {
  "access-control-allow-origin": "*",
  "access-control-allow-headers": "authorization, x-client-info, apikey, content-type",
  "access-control-allow-methods": "GET, POST, OPTIONS",
};

/** A retired function's answer: 204 to a preflight, else `status` with `{error, replacement}`. */
export function retiredResponse(req: Request, retired: { status: number; error: string; replacement: string } = NEWS_PROXY_RETIRED): Response {
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: CORS });
  return new Response(JSON.stringify({ error: retired.error, replacement: retired.replacement }), {
    status: retired.status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", ...CORS },
  });
}
