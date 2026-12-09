// Okiri HQ: the `hq-logs` function (_shared/hq_logs.ts) — the admin gate (asked of the database as the caller), the
// not-connected replies, the Management API queries and their aggregation per function, hours clamping, redaction of
// user data in error messages, and CORS.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { HQ_LOGS_CONFIG } from "../_shared/config.ts";
import {
  aggregate,
  clampHours,
  corsHeaders,
  functionNameFromUrl,
  handleHqLogs,
  parseTimestamp,
  projectRef,
  redact,
  windows,
} from "../_shared/hq_logs.ts";
import type { HqLogsDeps } from "../_shared/hq_logs.ts";

const NOW = new Date("2026-12-09T12:00:00Z");
const TOKEN = ["sbp", "test".repeat(10)].join("_"); // built at runtime so secret scanners do not flag a fake token
const REF = "abcdefghijklmnopqrst";
const JWT = "eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiIxMjM0NSIsImVtYWlsIjoiYUBiLmNvIn0.c2lnbmF0dXJlLXNpZ25hdHVyZQ";
const US = (iso: string) => Date.parse(iso) * 1000; // the log store's microseconds

const COUNT_ROWS = [
  { function_id: "fid-llm", status: 200, n: 90, url: "https://x.supabase.co/functions/v1/llm-proxy", last_at: US("2026-12-09T11:00:00Z") },
  { function_id: "fid-llm", status: 500, n: 7, url: "https://x.supabase.co/functions/v1/llm-proxy?x=1", last_at: US("2026-12-09T10:00:00Z") },
  { function_id: "fid-llm", status: 429, n: 3, url: "https://x.supabase.co/functions/v1/llm-proxy", last_at: US("2026-12-09T11:30:00Z") },
  { function_id: "fid-feed", status: 200, n: 400, url: "https://x.supabase.co/functions/v1/feed/v2", last_at: US("2026-12-09T11:59:00Z") },
  { function_id: "fid-feed", status: 502, n: 1, url: null, last_at: US("2026-12-09T09:00:00Z") },
  { function_id: "fid-events", status: 204, n: 50, url: "https://x.supabase.co/functions/v1/events", last_at: US("2026-12-09T08:00:00Z") },
];
const SAMPLE_ROWS = [
  { timestamp: US("2026-12-09T10:00:00Z"), event_message: "boom for jane.doe@example.com", function_id: "fid-llm" },
  { timestamp: US("2026-12-09T10:05:00Z"), event_message: `upstream said Bearer ${JWT}`, function_id: "fid-llm" },
  { timestamp: US("2026-12-09T09:00:00Z"), event_message: "boom for jane.doe@example.com", function_id: "fid-llm" },
  { timestamp: US("2026-12-09T08:00:00Z"), event_message: "third", function_id: "fid-llm" },
  { timestamp: US("2026-12-09T07:00:00Z"), event_message: "fourth (over the cap)", function_id: "fid-llm" },
  { timestamp: US("2026-12-09T09:00:00Z"), event_message: "gateway", function_id: "fid-feed" },
];

interface Calls {
  admin: string[];
  urls: string[];
  auth: string[];
}

function deps(opts: {
  admin?: boolean | "throw";
  env?: Record<string, string>;
  upstream?: (url: string) => Response | Promise<Response>;
} = {}, calls: Calls = { admin: [], urls: [], auth: [] }): HqLogsDeps {
  const env: Record<string, string> = opts.env ?? { HQ_MANAGEMENT_TOKEN: TOKEN, SUPABASE_URL: `https://${REF}.supabase.co` };
  const upstream = opts.upstream ?? ((url: string) => {
    const sql = new URL(url).searchParams.get("sql") ?? "";
    const result = sql.includes("function_edge_logs") ? COUNT_ROWS : SAMPLE_ROWS;
    return new Response(JSON.stringify({ result, error: null }), { status: 200 });
  });
  return {
    env: (name) => env[name],
    now: () => NOW,
    isAdmin: (jwt) => {
      calls.admin.push(jwt);
      if (opts.admin === "throw") return Promise.reject(new Error("rpc failed"));
      return Promise.resolve(opts.admin ?? true);
    },
    fetch: async (input, init) => {
      calls.urls.push(input);
      calls.auth.push(new Headers(init?.headers).get("authorization") ?? "");
      return await upstream(input);
    },
  };
}

function get(query = "", headers: Record<string, string> = { authorization: `Bearer ${JWT}` }, method = "GET"): Request {
  return new Request(`https://x.supabase.co/functions/v1/hq-logs${query}`, { method, headers });
}

// ── The gate ─────────────────────────────────────────────────────────────────────────────────────────────────

Deno.test("hq-logs: no bearer token is 401 and the database is not asked", async () => {
  const calls: Calls = { admin: [], urls: [], auth: [] };
  for (const headers of [{}, { authorization: "Basic abc" }, { authorization: "Bearer " }] as Record<string, string>[]) {
    const res = await handleHqLogs(get("", headers), deps({}, calls));
    assertEquals(res.status, 401);
    assertEquals(await res.json(), { error: "unauthorized" });
  }
  assertEquals(calls.admin.length, 0);
  assertEquals(calls.urls.length, 0);
});

Deno.test("hq-logs: hq_is_admin false, an error or a non-true answer is 403; logs are never fetched", async () => {
  for (const admin of [false, "throw"] as const) {
    const calls: Calls = { admin: [], urls: [], auth: [] };
    const res = await handleHqLogs(get(), deps({ admin }, calls));
    assertEquals(res.status, 403);
    assertEquals(await res.json(), { error: "forbidden" });
    assertEquals(calls.admin, [JWT]);
    assertEquals(calls.urls.length, 0);
  }
  const weird: HqLogsDeps = { ...deps(), isAdmin: () => Promise.resolve("true" as unknown as boolean) };
  assertEquals((await handleHqLogs(get(), weird)).status, 403);
});

// ── Not connected ────────────────────────────────────────────────────────────────────────────────────────────

Deno.test("hq-logs: without HQ_MANAGEMENT_TOKEN the reply is 200 connected:false and nothing is fetched", async () => {
  const calls: Calls = { admin: [], urls: [], auth: [] };
  const res = await handleHqLogs(get(), deps({ env: { SUPABASE_URL: `https://${REF}.supabase.co` } }, calls));
  assertEquals(res.status, 200);
  const body = await res.json();
  assertEquals(body.connected, false);
  assertEquals(body.reason, "HQ_MANAGEMENT_TOKEN secret not set");
  assertEquals(body.functions, []);
  assertEquals(calls.urls.length, 0);
});

Deno.test("hq-logs: a Management API failure is connected:false with its status, never the token", async () => {
  const res = await handleHqLogs(get(), deps({
    upstream: () => new Response(`denied for ${TOKEN} ` + "x".repeat(1_000), { status: 401 }),
  }));
  assertEquals(res.status, 200);
  const text = await res.text();
  assert(!text.includes(TOKEN));
  const body = JSON.parse(text);
  assertEquals(body.connected, false);
  assertEquals(body.reason, "management api 401");
  assertEquals(body.functions, []);
  assert(body.detail.length <= HQ_LOGS_CONFIG.upstreamDetailChars);

  const queryError = await handleHqLogs(get(), deps({
    upstream: () => new Response(JSON.stringify({ result: [], error: { message: "bad sql" } }), { status: 200 }),
  }));
  assertEquals((await queryError.json()).reason, "management api query error");

  const down = await handleHqLogs(get(), deps({ upstream: () => Promise.reject(new TypeError("network down")) }));
  assertEquals((await down.json()).reason, "management api unreachable");
});

Deno.test("hq-logs: the project ref comes from HQ_PROJECT_REF or the SUPABASE_URL host", () => {
  assertEquals(projectRef((n) => ({ SUPABASE_URL: `https://${REF}.supabase.co` } as Record<string, string>)[n]), REF);
  assertEquals(projectRef((n) => ({ HQ_PROJECT_REF: "zyxwvutsrqponmlkjihg", SUPABASE_URL: `https://${REF}.supabase.co` } as Record<string, string>)[n]), "zyxwvutsrqponmlkjihg");
  assertEquals(projectRef((n) => ({ SUPABASE_URL: "http://kong:8000" } as Record<string, string>)[n]), null);
  assertEquals(projectRef(() => undefined), null);
});

// ── Connected ────────────────────────────────────────────────────────────────────────────────────────────────

Deno.test("hq-logs: aggregates errors per function from the log payload, sorted by errors", async () => {
  const calls: Calls = { admin: [], urls: [], auth: [] };
  const res = await handleHqLogs(get("?hours=24"), deps({}, calls));
  assertEquals(res.status, 200);
  assertEquals(res.headers.get("cache-control"), "no-store");
  const text = await res.text();
  assert(!text.includes(TOKEN));
  assert(!text.includes("jane.doe@example.com"));
  assert(!text.includes(JWT));
  const body = JSON.parse(text);
  assertEquals(body.connected, true);
  assertEquals(body.hours, 24);
  assertEquals(body.generated_at, NOW.toISOString());
  assertEquals(body.functions.map((f: { name: string }) => f.name), ["llm-proxy", "feed", "events"]);
  const [llm, feed, events] = body.functions;
  assertEquals(llm.total, 100);
  assertEquals(llm.errors, 10);
  assertEquals(llm.by_status, { "500": 7, "429": 3 });
  assertEquals(llm.last_error_at, "2026-12-09T11:30:00.000Z");
  assertEquals(llm.samples, [
    { at: "2026-12-09T10:05:00.000Z", status: null, message: "upstream said Bearer [redacted]" },
    { at: "2026-12-09T10:00:00.000Z", status: null, message: "boom for [email]" },
    { at: "2026-12-09T08:00:00.000Z", status: null, message: "third" },
  ]);
  assertEquals(feed.total, 401);
  assertEquals(feed.errors, 1);
  assertEquals(feed.by_status, { "502": 1 });
  assertEquals(feed.samples.length, 1);
  assertEquals(events, { name: "events", total: 50, errors: 0, by_status: {}, last_error_at: null, samples: [] });

  // One window of 24 h, two queries (counts, samples), the token sent only to the Management API.
  assertEquals(calls.urls.length, 2);
  for (const url of calls.urls) {
    const u = new URL(url);
    assertEquals(u.origin + u.pathname, `https://api.supabase.com/v1/projects/${REF}/analytics/endpoints/logs.all`);
    assertEquals(u.searchParams.get("iso_timestamp_end"), NOW.toISOString());
    assertEquals(u.searchParams.get("iso_timestamp_start"), "2026-12-08T12:00:00.000Z");
  }
  assertEquals(calls.auth, [`Bearer ${TOKEN}`, `Bearer ${TOKEN}`]);
});

Deno.test("hq-logs: hours are clamped to 1..168 and long ranges are asked in 24-hour windows", async () => {
  assertEquals(clampHours(null), 24);
  assertEquals(clampHours(""), 24);
  assertEquals(clampHours("abc"), 24);
  assertEquals(clampHours("0"), 1);
  assertEquals(clampHours("-5"), 1);
  assertEquals(clampHours("6.9"), 6);
  assertEquals(clampHours("1000"), 168);
  assertEquals(windows(NOW, 168, 24).length, 7);
  assertEquals(windows(NOW, 30, 24).map((w) => [w.start.toISOString(), w.end.toISOString()]), [
    ["2026-12-08T06:00:00.000Z", "2026-12-09T06:00:00.000Z"],
    ["2026-12-09T06:00:00.000Z", "2026-12-09T12:00:00.000Z"],
  ]);
  const calls: Calls = { admin: [], urls: [], auth: [] };
  const body = await (await handleHqLogs(get("?hours=9999"), deps({}, calls))).json();
  assertEquals(body.hours, 168);
  assertEquals(calls.urls.length, 14);
  // Counts add up across windows (each window returned the same rows in the fake).
  assertEquals(body.functions[0].errors, 70);
  assertEquals(body.functions[0].samples.length, 3);
});

Deno.test("hq-logs: a failed samples query keeps the counts and says so", async () => {
  const res = await handleHqLogs(get(), deps({
    upstream: (url) => {
      const sql = new URL(url).searchParams.get("sql") ?? "";
      return sql.includes("function_edge_logs")
        ? new Response(JSON.stringify({ result: COUNT_ROWS }), { status: 200 })
        : new Response("nope", { status: 500 });
    },
  }));
  const body = await res.json();
  assertEquals(body.connected, true);
  assertEquals(body.functions[0].errors, 10);
  assertEquals(body.functions[0].samples, []);
  assertEquals(body.warnings, ["samples unavailable: management api 500"]);
});

Deno.test("hq-logs: function names, timestamps and the function_id fallback", () => {
  assertEquals(functionNameFromUrl("https://x.supabase.co/functions/v1/remote-config?x=1"), "remote-config");
  assertEquals(functionNameFromUrl("http://localhost:54321/functions/v1/news_ingest/run"), "news_ingest");
  assertEquals(functionNameFromUrl("https://x.supabase.co/rest/v1/thing"), null);
  assertEquals(functionNameFromUrl(undefined), null);
  assertEquals(parseTimestamp(US("2026-12-09T10:00:00Z")), "2026-12-09T10:00:00.000Z");
  assertEquals(parseTimestamp(Date.parse("2026-12-09T10:00:00Z")), "2026-12-09T10:00:00.000Z");
  assertEquals(parseTimestamp(String(US("2026-12-09T10:00:00Z"))), "2026-12-09T10:00:00.000Z");
  assertEquals(parseTimestamp("2026-12-09T10:00:00Z"), "2026-12-09T10:00:00.000Z");
  assertEquals(parseTimestamp("nope"), null);
  assertEquals(parseTimestamp(null), null);
  const out = aggregate([{ function_id: "fid-x", status: 500, n: 2, url: null, last_at: null }], [
    { timestamp: US("2026-12-09T10:00:00Z"), event_message: "orphan", function_id: "fid-y" },
  ]);
  assertEquals(out.map((f) => [f.name, f.errors, f.samples.length]), [["fid-x", 2, 0], ["fid-y", 0, 1]]);
  assertEquals(out[1].last_error_at, "2026-12-09T10:00:00.000Z");
});

// ── Redaction ────────────────────────────────────────────────────────────────────────────────────────────────

Deno.test("hq-logs: redaction removes emails, JWTs, bearer tokens, keys and secrets, and truncates", () => {
  assertEquals(redact("user Jane.Doe+x@mail.example.co.uk failed", 200), "user [email] failed");
  assertEquals(redact(`token ${JWT} rejected`, 200), "token [jwt] rejected");
  assertEquals(redact("Authorization: Bearer abc.def-123", 200), "Authorization: Bearer [redacted]");
  assertEquals(redact(`key sb_secret_AbC123 and ${TOKEN}`, 200), "key [key] and [key]");
  assertEquals(redact("my-own-secret-value leaked", 200, ["my-own-secret-value"]), "[secret] leaked");
  assertEquals(redact("multi\n  line\ttext", 200), "multi line text");
  const sk = ["sk", "or", "v1", "0123456789abcdef0123456789"].join("-");
  assertEquals(redact(`openrouter ${sk} 402`, 200), "openrouter [key] 402");
  assertEquals(redact("GET https://api.example.test/v1?key=abc123&lang=fr", 200), "GET https://api.example.test/v1?key=[redacted]&lang=fr");
  assertEquals(redact("from 203.0.113.7 user 3f2b1c9e-1234-4abc-8def-0123456789ab", 200), "from [ip] user [uuid]");
  const long = redact("a".repeat(500), 200);
  assertEquals(long.length, 200);
  assert(long.endsWith("…"));
  // Redaction happens before truncation, so a cut never leaves part of a token behind.
  const cut = redact("x".repeat(190) + " " + JWT, 200);
  assert(!cut.includes("eyJ"));
  assertEquals(redact(undefined, 200), "");
  assertEquals(redact(42, 200), "42");
});

// ── CORS ─────────────────────────────────────────────────────────────────────────────────────────────────────

Deno.test("hq-logs: CORS preflight allows okiri.app, localhost only with HQ_ALLOW_LOCALHOST=1", async () => {
  const pre = await handleHqLogs(get("", { origin: "https://okiri.app" }, "OPTIONS"), deps());
  assertEquals(pre.status, 204);
  assertEquals(pre.headers.get("access-control-allow-origin"), "https://okiri.app");
  assertEquals(pre.headers.get("access-control-allow-methods"), "GET, OPTIONS");
  assertEquals(pre.headers.get("access-control-allow-headers"), "authorization, apikey, content-type");
  assertEquals(pre.headers.get("vary"), "Origin");

  const local = await handleHqLogs(get("", { origin: "http://localhost:5173" }, "OPTIONS"), deps());
  assertEquals(local.headers.get("access-control-allow-origin"), "https://okiri.app");
  const localOn = await handleHqLogs(
    get("", { origin: "http://localhost:5173" }, "OPTIONS"),
    deps({ env: { HQ_ALLOW_LOCALHOST: "1", HQ_MANAGEMENT_TOKEN: TOKEN, SUPABASE_URL: `https://${REF}.supabase.co` } }),
  );
  assertEquals(localOn.headers.get("access-control-allow-origin"), "http://localhost:5173");

  assertEquals(corsHeaders("https://evil.example", true)["access-control-allow-origin"], "https://okiri.app");
  assertEquals(corsHeaders("http://localhost.evil.example", true)["access-control-allow-origin"], "https://okiri.app");
  assertEquals(corsHeaders(null, false)["access-control-allow-origin"], "https://okiri.app");

  // Errors carry the CORS headers too (the browser can read the 401/403), and other methods are refused.
  const denied = await handleHqLogs(get("", { origin: "https://okiri.app" }), deps());
  assertEquals(denied.status, 401);
  assertEquals(denied.headers.get("access-control-allow-origin"), "https://okiri.app");
  assertEquals((await handleHqLogs(get("", { authorization: `Bearer ${JWT}` }, "POST"), deps())).status, 405);
});
