// Shared captions (captions.ts): pool-only, cache hits, the on-demand fetch inside the global daily
// cap and the per-IP limits, stale fallbacks, and a reply the app's transcript model decodes.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { bodyOf, handleCaptions, IP_COUNTER_PREFIX, ON_DEMAND_COUNTER, rowFor, SHARED_SUPADATA_COUNTER, toStored } from "../_shared/captions.ts";
import type { CaptionRow, CaptionsDeps, PoolVideo } from "../_shared/captions.ts";
import { CONFIG, loadConfig } from "../_shared/config.ts";
import { capFrom } from "../_shared/proxy.ts";
import type { Config } from "../_shared/config.ts";
import type { TranscriptOutcome } from "../_shared/supadata.ts";

const NOW = new Date("2026-12-08T10:20:30Z");
const VID = "dQw4w9WgXcQ";
const SEGMENTS = [
  { text: "Bonjour à tous", start: 0.5, duration: 1.25 },
  { text: "  ", start: 2, duration: 1 },
  { text: "on y va", start: 3.0004, duration: 2 },
];

type Opts = {
  video?: PoolVideo | null;
  row?: CaptionRow | null;
  outcome?: TranscriptOutcome;
  noKey?: boolean;
  caps?: Record<string, number>; // counter kind prefix → cap override (taken units before refusal)
  counterThrows?: boolean;
  readThrows?: boolean;
  cfg?: Config;
  supadataDailyCredits?: number;
};

function harness(opts: Opts = {}) {
  const stored: CaptionRow[] = [];
  const fetched: string[] = [];
  const spend: { credits: number; calls: number }[] = [];
  const counters = new Map<string, number>();
  const consumed: { kind: string; cap: number }[] = [];
  const deps: CaptionsDeps = {
    cfg: opts.cfg ?? CONFIG,
    pool: () => {
      if (opts.readThrows) return Promise.reject(new Error("db down"));
      return Promise.resolve(opts.video === undefined ? { id: VID, language: "fr", pool_status: "ready", transcript_status: "native" } : opts.video);
    },
    cached: () => Promise.resolve(opts.row ?? null),
    store: (row) => {
      stored.push(row);
      return Promise.resolve();
    },
    consume: (kind, _day, cap) => {
      if (opts.counterThrows) return Promise.reject(new Error("counter down"));
      consumed.push({ kind, cap });
      const used = (counters.get(kind) ?? 0) + 1;
      const override = Object.entries(opts.caps ?? {}).find(([prefix]) => kind.startsWith(prefix));
      const limit = override ? override[1] : cap;
      if (used > limit) return Promise.resolve(false);
      counters.set(kind, used);
      return Promise.resolve(true);
    },
    fetchTranscript: opts.noKey ? null : (videoId, lang) => {
      fetched.push(`${videoId}/${lang}`);
      return Promise.resolve(opts.outcome ?? { kind: "segments", segments: SEGMENTS, lang: "fr", credits: 1 });
    },
    supadataDailyCredits: opts.supadataDailyCredits ?? CONFIG.proxy.transcript.globalDailyCredits,
    recordSpend: (_day, credits, calls) => {
      spend.push({ credits, calls });
      return Promise.resolve();
    },
    trusted: (req) => req.headers.get("x-okiri-cron-secret") === "cron",
    now: () => NOW,
  };
  return { deps, stored, fetched, spend, consumed, counters };
}

const get = (qs: string, ip = "203.0.113.7") => new Request(`https://x/captions?${qs}`, { headers: { "x-forwarded-for": `${ip}, 10.0.0.1` } });

function nativeRow(overrides: Partial<CaptionRow> = {}): CaptionRow {
  return {
    video_id: VID, lang: "fr", segments: [{ start: 1, dur: 2, text: "Salut" }], source: "native", track_lang: "fr",
    fetched_at: "2026-12-01T00:00:00.000Z", expires_at: "2026-12-31T00:00:00.000Z", ...overrides,
  };
}

// ---------------------------------------------------------------------------
// Pool only

Deno.test("captions: a video that is not in the pool is refused without any fetch", async () => {
  const h = harness({ video: null });
  const res = await handleCaptions(get(`videoId=${VID}&lang=fr`), h.deps);
  assertEquals(res.status, 404);
  assertEquals((await res.json()).status, "not_in_pool");
  assertEquals(h.fetched, []);
  assert(!h.consumed.some((c) => c.kind === ON_DEMAND_COUNTER), "no cap is taken for a refused id");
});

Deno.test("captions: a pool video in another language or a removed state is refused", async () => {
  for (const video of [
    { id: VID, language: "es", pool_status: "ready", transcript_status: "native" },
    { id: VID, language: "fr", pool_status: "removed", transcript_status: "native" },
  ]) {
    const h = harness({ video });
    const res = await handleCaptions(get(`videoId=${VID}&lang=fr`), h.deps);
    assertEquals(res.status, 404);
    assertEquals(h.fetched, []);
  }
});

Deno.test("captions: candidates are served (served pool states come from config)", async () => {
  assertEquals(CONFIG.captions.servedPoolStatuses, ["ready", "candidate"]);
  const h = harness({ video: { id: VID, language: "fr", pool_status: "candidate", transcript_status: "pending" } });
  const res = await handleCaptions(get(`videoId=${VID}&lang=fr`), h.deps);
  assertEquals(res.status, 200);
  assertEquals(h.fetched, [`${VID}/fr`]);
});

Deno.test("captions: malformed ids, unconfigured languages and other methods are refused", async () => {
  const h = harness();
  assertEquals((await handleCaptions(get("videoId=../etc/passwd&lang=fr"), h.deps)).status, 400);
  assertEquals((await handleCaptions(get("lang=fr"), h.deps)).status, 400);
  assertEquals((await handleCaptions(get(`videoId=${VID}&lang=xx`), h.deps)).status, 400);
  assertEquals((await handleCaptions(new Request(`https://x/captions?videoId=${VID}`, { method: "POST" }), h.deps)).status, 405);
  assertEquals((await handleCaptions(new Request("https://x/captions", { method: "OPTIONS" }), h.deps)).status, 204);
  assertEquals(h.fetched, []);
});

Deno.test("captions: no lang means the default language", async () => {
  const h = harness({ row: nativeRow() });
  const res = await handleCaptions(get(`videoId=${VID}`), h.deps);
  assertEquals(res.status, 200);
  assertEquals((await res.json()).lang, CONFIG.defaultLanguage);
});

// ---------------------------------------------------------------------------
// Cache hits

Deno.test("captions: a fresh stored row is served with no fetch and no cap", async () => {
  const h = harness({ row: nativeRow() });
  const res = await handleCaptions(get(`videoId=${VID}&lang=fr`), h.deps);
  assertEquals(res.status, 200);
  const body = await res.json();
  assertEquals(body.status, "ok");
  assertEquals(body.segments, [{ id: `captions-${VID}-0`, text: "Salut", start: 1, duration: 2 }]);
  assertEquals(h.fetched, []);
  assertEquals(h.spend, []);
  assert(!h.consumed.some((c) => c.kind === ON_DEMAND_COUNTER));
  assert(res.headers.get("cache-control")?.startsWith("public"), "a served transcript may be cached by the client");
});

Deno.test("captions: a remembered 'no native captions' answer is served as none, with no fetch", async () => {
  const h = harness({ row: nativeRow({ source: "none", segments: [], track_lang: null }) });
  const res = await handleCaptions(get(`videoId=${VID}&lang=fr`), h.deps);
  assertEquals(res.status, 200);
  const body = await res.json();
  assertEquals(body.status, "none");
  assertEquals(body.segments, []);
  assertEquals(h.fetched, []);
});

Deno.test("captions: enrich's 'none' transcript status spends nothing", async () => {
  const h = harness({ video: { id: VID, language: "fr", pool_status: "ready", transcript_status: "none" } });
  const res = await handleCaptions(get(`videoId=${VID}&lang=fr`), h.deps);
  assertEquals(res.status, 200);
  assertEquals((await res.json()).status, "none");
  assertEquals(h.fetched, []);
});

// ---------------------------------------------------------------------------
// On-demand fetch, cap, rate limits

Deno.test("captions: a pool video without a row is fetched once, stored, ledgered and served", async () => {
  const h = harness();
  const res = await handleCaptions(get(`videoId=${VID}&lang=fr`), h.deps);
  assertEquals(res.status, 200);
  const body = await res.json();
  assertEquals(body.status, "ok");
  assertEquals(body.segments.map((s: { text: string }) => s.text), ["Bonjour à tous", "on y va"], "empty lines dropped");
  assertEquals(body.segments[1].start, 3, "seconds, rounded to the millisecond");
  assertEquals(h.fetched, [`${VID}/fr`]);
  assertEquals(h.stored.length, 1);
  assertEquals(h.stored[0].source, "native");
  assertEquals(h.stored[0].segments[0], { start: 0.5, dur: 1.25, text: "Bonjour à tous" });
  assertEquals(h.stored[0].expires_at, new Date(NOW.getTime() + CONFIG.captions.cacheTtlDays * 86_400_000).toISOString());
  assertEquals(h.spend, [{ credits: 1, calls: 1 }]);
  assert(h.consumed.some((c) => c.kind === ON_DEMAND_COUNTER && c.cap === CONFIG.captions.onDemandDailyCap));
});

Deno.test("captions: the global daily cap stops on-demand fetches", async () => {
  const h = harness({ caps: { [ON_DEMAND_COUNTER]: 2 } });
  const statuses: number[] = [];
  for (let i = 0; i < 4; i++) statuses.push((await handleCaptions(get(`videoId=${VID}&lang=fr`, `198.51.100.${i}`), h.deps)).status);
  assertEquals(statuses, [200, 200, 503, 503]);
  assertEquals(h.fetched.length, 2, "never more fetches than the cap");
  const capped = await handleCaptions(get(`videoId=${VID}&lang=fr`, "198.51.100.9"), h.deps);
  assertEquals((await capped.json()).status, "cap_reached");
});

Deno.test("captions: on-demand fetches draw from the shared Supadata day (with transcript-proxy and lessons)", async () => {
  // Another on-demand caller (transcript-proxy, a lesson's clip check) already spent the shared day: the counter is
  // the same daily_counters row, so the captions function is refused there too and fetches nothing.
  const h = harness({ supadataDailyCredits: 2 });
  h.counters.set(SHARED_SUPADATA_COUNTER, 1);
  const statuses: number[] = [];
  for (let i = 0; i < 3; i++) statuses.push((await handleCaptions(get(`videoId=${VID}&lang=fr`, `198.51.100.${i}`), h.deps)).status);
  assertEquals(statuses, [200, 503, 503]);
  assertEquals(h.fetched.length, 1, "one credit left, one fetch");
  assertEquals(h.counters.get(SHARED_SUPADATA_COUNTER), 2);
  assert(h.consumed.some((c) => c.kind === SHARED_SUPADATA_COUNTER && c.cap === 2), "the shared cap the deps carry");
  assertEquals(h.spend, [{ credits: 1, calls: 1 }], "only the fetch that ran is booked in the ledger");
  const capped = await handleCaptions(get(`videoId=${VID}&lang=fr`, "198.51.100.9"), h.deps);
  assertEquals((await capped.json()).status, "cap_reached");
  // The owner's backfill skips the per-IP limits, never the shared day.
  const backfill = new Request(`https://x/captions?videoId=${VID}&lang=fr`, { headers: { "x-okiri-cron-secret": "cron" } });
  assertEquals((await handleCaptions(backfill, h.deps)).status, 503);
  // A cache hit spends nothing, so it is served whatever the shared day says.
  const hit = harness({ row: nativeRow(), supadataDailyCredits: 0 });
  assertEquals((await handleCaptions(get(`videoId=${VID}&lang=fr`), hit.deps)).status, 200);
  assert(!hit.consumed.some((c) => c.kind === SHARED_SUPADATA_COUNTER));
});

Deno.test("captions: the shared Supadata cap is transcript-proxy's own (config and secret override)", () => {
  const secret = CONFIG.security.proxyCapSecrets.supadataCredits;
  assertEquals(secret, "SUPADATA_PROXY_DAILY_CREDITS");
  assertEquals(capFrom({ secret: () => undefined }, secret, CONFIG.proxy.transcript.globalDailyCredits), CONFIG.proxy.transcript.globalDailyCredits);
  assertEquals(capFrom({ secret: (n) => (n === secret ? "15" : undefined) }, secret, CONFIG.proxy.transcript.globalDailyCredits), 15);
  const store = Deno.readTextFileSync(new URL("../_shared/captions_store.ts", import.meta.url));
  assert(/supadataDailyCredits: capFrom\(\{ secret: \(name\) => Deno\.env\.get\(name\) \}, cfg\.security\.proxyCapSecrets\.supadataCredits,\s+cfg\.proxy\.transcript\.globalDailyCredits\)/
    .test(store), "the runtime wires the proxy's cap and secret");
});

Deno.test("captions: the cap is read from config and its secret override", () => {
  assertEquals(CONFIG.captions.onDemandDailyCap, 300);
  assertEquals(loadConfig((n) => (n === "CAPTIONS_ON_DEMAND_DAILY_CAP" ? "25" : undefined)).captions.onDemandDailyCap, 25);
  assertEquals(loadConfig((n) => (n === "CAPTIONS_ON_DEMAND_DAILY_CAP" ? "-1" : undefined)).captions.onDemandDailyCap, 300);
});

Deno.test("captions: one IP's on-demand fetches are limited per day; other IPs are not", async () => {
  const h = harness();
  const cfg = structuredClone(CONFIG) as Config;
  (cfg.captions as { perIpDailyOnDemand: number }).perIpDailyOnDemand = 2;
  h.deps.cfg = cfg;
  const statuses: number[] = [];
  for (let i = 0; i < 3; i++) statuses.push((await handleCaptions(get(`videoId=${VID}&lang=fr`, "203.0.113.7"), h.deps)).status);
  assertEquals(statuses, [200, 200, 429]);
  assertEquals((await handleCaptions(get(`videoId=${VID}&lang=fr`, "203.0.113.8"), h.deps)).status, 200);
  assertEquals(h.fetched.length, 3);
});

Deno.test("captions: one IP's requests are limited per hour, cache hits included", async () => {
  const cfg = structuredClone(CONFIG) as Config;
  (cfg.captions as { perIpHourlyRequests: number }).perIpHourlyRequests = 3;
  const h = harness({ row: nativeRow(), cfg });
  const statuses: number[] = [];
  for (let i = 0; i < 4; i++) statuses.push((await handleCaptions(get(`videoId=${VID}&lang=fr`), h.deps)).status);
  assertEquals(statuses, [200, 200, 200, 429]);
  const limited = await handleCaptions(get(`videoId=${VID}&lang=fr`), h.deps);
  assert(Number(limited.headers.get("retry-after")) > 0);
  const hourly = h.consumed.find((c) => c.kind.startsWith(IP_COUNTER_PREFIX));
  assert(hourly && !hourly.kind.includes("203.0.113.7"), "counters hold a hash, never the address");
});

Deno.test("captions: the owner's backfill skips the per-IP limits but not the global cap", async () => {
  const cfg = structuredClone(CONFIG) as Config;
  (cfg.captions as { perIpDailyOnDemand: number }).perIpDailyOnDemand = 1;
  const h = harness({ cfg, caps: { [ON_DEMAND_COUNTER]: 3 } });
  const backfill = () => new Request(`https://x/captions?videoId=${VID}&lang=fr`, { headers: { "x-okiri-cron-secret": "cron", "x-forwarded-for": "192.0.2.1" } });
  const statuses: number[] = [];
  for (let i = 0; i < 4; i++) statuses.push((await handleCaptions(backfill(), h.deps)).status);
  assertEquals(statuses, [200, 200, 200, 503]);
  assert(!h.consumed.some((c) => c.kind.startsWith(IP_COUNTER_PREFIX)), "no per-IP counter for the backfill");
});

Deno.test("captions: a counter outage keeps cache hits working but stops on-demand fetches", async () => {
  const hit = harness({ row: nativeRow(), counterThrows: true });
  assertEquals((await handleCaptions(get(`videoId=${VID}&lang=fr`), hit.deps)).status, 200);
  const miss = harness({ counterThrows: true });
  assertEquals((await handleCaptions(get(`videoId=${VID}&lang=fr`), miss.deps)).status, 503);
  assertEquals(miss.fetched, []);
});

Deno.test("captions: an expired row is refetched; when the refetch cannot run the stale row is served", async () => {
  const expired = nativeRow({ expires_at: "2026-12-01T00:00:00.000Z" });
  const refetch = harness({ row: expired });
  assertEquals((await handleCaptions(get(`videoId=${VID}&lang=fr`), refetch.deps)).status, 200);
  assertEquals(refetch.fetched.length, 1);

  const capped = harness({ row: expired, caps: { [ON_DEMAND_COUNTER]: 0 } });
  const res = await handleCaptions(get(`videoId=${VID}&lang=fr`), capped.deps);
  assertEquals(res.status, 200);
  const body = await res.json();
  assertEquals(body.status, "ok");
  assertEquals(body.stale, true);

  const failing = harness({ row: expired, outcome: { kind: "transient", reason: "http_503", credits: 0 } });
  assertEquals((await (await handleCaptions(get(`videoId=${VID}&lang=fr`), failing.deps)).json()).stale, true);
});

Deno.test("captions: no Supadata key serves stored rows only", async () => {
  const h = harness({ noKey: true });
  const res = await handleCaptions(get(`videoId=${VID}&lang=fr`), h.deps);
  assertEquals(res.status, 503);
  assertEquals((await res.json()).status, "unavailable");
});

Deno.test("captions: 'no captions' and 'gone' outcomes are remembered; transient ones are not", async () => {
  const none = harness({ outcome: { kind: "none", availableLangs: ["en"], credits: 1 } });
  const r1 = await handleCaptions(get(`videoId=${VID}&lang=fr`), none.deps);
  assertEquals((await r1.json()).status, "none");
  assertEquals(none.stored[0].source, "none");
  assertEquals(none.spend, [{ credits: 1, calls: 1 }]);

  const gone = harness({ outcome: { kind: "gone", credits: 1 } });
  await handleCaptions(get(`videoId=${VID}&lang=fr`), gone.deps);
  assertEquals(gone.stored[0].source, "unavailable");

  const transient = harness({ outcome: { kind: "transient", reason: "rate_limited", credits: 0 } });
  assertEquals((await handleCaptions(get(`videoId=${VID}&lang=fr`), transient.deps)).status, 503);
  assertEquals(transient.stored, []);
});

Deno.test("captions: a read failure is a 503, never a fetch", async () => {
  const h = harness({ readThrows: true });
  assertEquals((await handleCaptions(get(`videoId=${VID}&lang=fr`), h.deps)).status, 503);
  assertEquals(h.fetched, []);
});

// ---------------------------------------------------------------------------
// Response shape (decoded by ios/Okiri/Services/TranscriptService.swift, CaptionsResponse)

Deno.test("captions: the reply carries what the app's transcript model decodes", () => {
  const row = rowFor(VID, "fr", { kind: "segments", segments: SEGMENTS, lang: "fr-CA", credits: 1 }, NOW)!;
  const body = bodyOf(row);
  assertEquals(body.status, "ok");
  assertEquals(body.lang, "fr");
  assertEquals(body.trackLang, "fr-CA");
  assertEquals(body.source, "native");
  const segments = body.segments as Array<Record<string, unknown>>;
  for (const s of segments) {
    assertEquals(Object.keys(s).sort(), ["duration", "id", "start", "text"]);
    assertEquals(typeof s.id, "string");
    assertEquals(typeof s.text, "string");
    assertEquals(typeof s.start, "number");
    assertEquals(typeof s.duration, "number");
  }
  assertEquals(toStored([{ text: "x", start: -1, duration: -2 }]), [{ start: 0, dur: 0, text: "x" }]);
  assertEquals(rowFor(VID, "fr", { kind: "fatal", reason: "http_401", credits: 0 }, NOW), null);
});

Deno.test("captions: the app asks the function this file tests, and waits long enough for an on-demand fetch", () => {
  const tuning = Deno.readTextFileSync(new URL("../../../../ios/Okiri/Services/Tuning.swift", import.meta.url));
  assert(/static let captionsFunction: String = "captions"/.test(tuning), "Tuning.captionsFunction names the `captions` function");
  const timeout = /static let captionsRequestTimeout: TimeInterval = ([0-9.]+)/.exec(tuning);
  assert(timeout, "Tuning.captionsRequestTimeout");
  // Supadata may be asked twice (the French variant), each bounded by requestTimeoutMs.
  assert(Number(timeout[1]) * 1000 > 2 * CONFIG.captions.requestTimeoutMs, "the app outwaits the server's on-demand fetch");
});

Deno.test("captions: an expired, undated or future fetch cannot bypass the hard age limit during an outage", async () => {
  for (const fetched_at of [new Date(NOW.getTime() - 30 * 86_400_000).toISOString(), "invalid", "2099-12-01T00:00:00Z"]) {
    const h = harness({ row: nativeRow({ fetched_at, expires_at: null }), noKey: true });
    const res = await handleCaptions(get(`videoId=${VID}&lang=fr`), h.deps);
    assertEquals(res.status, 503);
    assertEquals(res.headers.get("cache-control"), "no-store");
    assertEquals((await res.json()).segments, undefined);
  }
});

Deno.test("captions: a client cannot cache the last minute of a track for an hour", async () => {
  const fetched_at = new Date(NOW.getTime() - 30 * 86_400_000 + 60_000).toISOString();
  const h = harness({ row: nativeRow({ fetched_at, expires_at: null }) });
  const res = await handleCaptions(get(`videoId=${VID}&lang=fr`), h.deps);
  assertEquals(res.status, 200);
  assertEquals(res.headers.get("cache-control"), "public, max-age=60");
});
