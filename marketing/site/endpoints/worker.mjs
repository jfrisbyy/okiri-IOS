// The site's three provider-agnostic endpoints, as one fetch handler (Web Request/Response), so
// it runs unchanged as a Cloudflare Pages Function, a Vercel edge function or under the local
// dev server (lib/serve.mjs):
//
//   POST /api/search-log   {q, lang, matched, score}  "How do you say…?" queries → the questions loop
//   POST /api/click        {campaign|href, from, page} tracked app links
//   POST /api/subscribe    {email, lang, source}     email capture → the newsletter provider adapter
//   GET  /go/<campaign>    server-side variant of the static /go/ page: log, then 302 to the App Store
//
// Events go to a sink with append(stream, record): MemorySink (tests), FileSink (local JSONL, lib/serve.mjs),
// ConsoleSink (edge logs, the default on Cloudflare until a Supabase sink replaces it). The
// subscribe call goes to an adapter with subscribe(email, meta) (newsletter/lib/provider.mjs),
// dry-run unless the deployment sets it live. No secret is in this file, and no Node built-in,
// so it bundles for the edge as is.
export class MemorySink {
  constructor() { this.records = []; }
  async append(stream, rec) { this.records.push({ stream, ...rec }); }
}

export class ConsoleSink {
  async append(stream, rec) { console.log(JSON.stringify({ okiri_event: stream, ...rec })); }
}

const EMAIL = /^[^\s@<>()[\],;:"]{1,64}@[^\s@<>()[\],;:"]{1,190}\.[a-z]{2,24}$/i;
const LOOKS_PERSONAL = /@|\+?\d[\d\s().-]{7,}\d/;

async function readBody(request) {
  const type = request.headers.get("content-type") ?? "";
  const text = await request.text();
  if (text.length > 4000) throw new Error("too large");
  if (type.includes("application/x-www-form-urlencoded")) return Object.fromEntries(new URLSearchParams(text));
  try { return JSON.parse(text || "{}"); } catch { return {}; }
}

const json = (obj, status = 200) => new Response(JSON.stringify(obj), { status, headers: { "content-type": "application/json", "cache-control": "no-store" } });

/**
 * createHandler({sink, subscriber, goTarget, now, limits}) → async (Request) → Response
 *   goTarget(campaign) → App Store URL or null (unknown campaign)
 */
export function createHandler({ sink, subscriber = null, goTarget = () => null, now = () => new Date(), limits = { min: 2, max: 120 } }) {
  return async function handle(request) {
    const url = new URL(request.url);
    const at = now().toISOString();
    try {
      if (request.method === "POST" && url.pathname === "/api/search-log") {
        const b = await readBody(request);
        const q = String(b.q ?? "").trim().slice(0, limits.max);
        if (q.length < limits.min) return json({ ok: false, error: "query too short" }, 400);
        if (LOOKS_PERSONAL.test(q)) return new Response(null, { status: 204 }); // never store emails or phone numbers
        await sink.append("search", { at, q, lang: String(b.lang ?? "").slice(0, 12), matched: b.matched ? String(b.matched).slice(0, 300) : null, score: Number(b.score) || 0 });
        return new Response(null, { status: 204 });
      }
      if (request.method === "POST" && url.pathname === "/api/click") {
        const b = await readBody(request);
        await sink.append("click", { at, campaign: b.campaign ? String(b.campaign).slice(0, 60) : null, href: b.href ? String(b.href).slice(0, 300) : null, from: b.from ? String(b.from).slice(0, 120) : (b.page ? String(b.page).slice(0, 120) : null), ref: b.ref ? String(b.ref).slice(0, 300) : null });
        return new Response(null, { status: 204 });
      }
      if (request.method === "POST" && url.pathname === "/api/subscribe") {
        const b = await readBody(request);
        const form = (request.headers.get("content-type") ?? "").includes("form-urlencoded");
        if (b.website) return form ? Response.redirect(new URL("/subscribed/", url), 303) : json({ ok: true }); // honeypot: pretend success
        const email = String(b.email ?? "").trim().toLowerCase();
        if (!EMAIL.test(email)) return json({ ok: false, error: "invalid email" }, 400);
        const meta = { lang: String(b.lang ?? "").slice(0, 12), source: String(b.source ?? "site").slice(0, 120) };
        const res = subscriber ? await subscriber.subscribe(email, meta) : { dry_run: true };
        await sink.append("subscribe", { at, lang: meta.lang, source: meta.source, provider: res.provider ?? null, dry_run: Boolean(res.dry_run), ok: res.ok !== false });
        if (res.ok === false) return json({ ok: false, error: "provider error" }, 502);
        return form ? Response.redirect(new URL("/subscribed/", url), 303) : json({ ok: true, confirm: true });
      }
      const go = /^\/go\/([a-z0-9-]{1,40})\/?$/.exec(url.pathname);
      if (request.method === "GET" && go) {
        const target = goTarget(go[1]);
        if (!target) return new Response("Not found", { status: 404 });
        await sink.append("click", { at, campaign: go[1], from: url.searchParams.get("from"), ref: request.headers.get("referer") });
        return Response.redirect(target, 302);
      }
      return new Response("Not found", { status: 404 });
    } catch (e) {
      return json({ ok: false, error: "bad request" }, 400);
    }
  };
}

/** Cloudflare Pages Functions / Workers entry: console sink, dry-run subscriber, static fallthrough. */
export default {
  async fetch(request, env, ctx) {
    const handle = createHandler({ sink: new ConsoleSink(), subscriber: { subscribe: async () => ({ ok: true, dry_run: true }) } });
    const url = new URL(request.url);
    if (url.pathname.startsWith("/api/")) return handle(request);
    return env?.ASSETS ? env.ASSETS.fetch(request) : new Response("Not found", { status: 404 });
  },
};
