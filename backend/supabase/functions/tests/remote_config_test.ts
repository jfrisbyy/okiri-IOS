// Wave 5, FE-19 (owner, 8 December 2026: "YouTube compliance stance"): the remote config reply (`remote_config.ts`):
// defaults, tolerant reading of the rows, store mode forcing the honest player identity, feature flags, the 503 when
// the rows cannot be read; and the store-mode guard in `captions` and `transcript-proxy` (no caption text of a YouTube
// video that is not Okiri's own; nothing fetched or spent). French and the synthetic "xx".

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG, REMOTE_CONFIG } from "../_shared/config.ts";
import { handleCaptions } from "../_shared/captions.ts";
import type { CaptionsDeps } from "../_shared/captions.ts";
import { handleTranscript } from "../_shared/proxy.ts";
import type { ProxyDeps } from "../_shared/proxy.ts";
import { buildRemoteConfig, handleRemoteConfig, snapshotOf, storeModeOn, storeModeRefusal } from "../_shared/remote_config.ts";
import type { RemoteConfigSnapshot } from "../_shared/remote_config.ts";
import { budgetStub } from "./support/budget_stub.ts";
import { configWithXx } from "./support/synthetic_language.ts";

const VID = "dQw4w9WgXcQ";
const ORIGINAL = "orig0000001";

function snapshot(values: Record<string, unknown>, version = 1_765_000_000): RemoteConfigSnapshot {
  return { version, values };
}

// ---------------------------------------------------------------------------
// The reply

Deno.test("remote config: no rows gives every default (kill switches on, store mode off, honest identity)", () => {
  const wire = buildRemoteConfig(snapshot({}, 0));
  assertEquals(wire.v, REMOTE_CONFIG.version);
  assertEquals(wire.version, 0);
  for (const name of ["kiri_chat", "speech", "smart_search", "news", "reverse_videos", "captions_overlay"]) {
    assertEquals(wire.switches[name], true, name);
  }
  assertEquals(wire.storeMode, false);
  assertEquals(wire.playerIdentity, "honest");
  assertEquals(wire.features, {});
  assertEquals(wire.maxAgeSeconds, REMOTE_CONFIG.maxAgeSeconds);
});

Deno.test("remote config: well-typed rows override, wrong types and unknown keys are ignored", () => {
  const wire = buildRemoteConfig(snapshot({
    kiri_chat: false, speech: "false", news: 0, smart_search: null, reverse_videos: false, unknown_switch: false,
    store_mode: "true", player_identity: "spoofed",
  }));
  assertEquals(wire.switches.kiri_chat, false);
  assertEquals(wire.switches.speech, true, "a string is not a boolean");
  assertEquals(wire.switches.news, true);
  assertEquals(wire.switches.smart_search, true);
  assertEquals(wire.switches.reverse_videos, false);
  assert(!("unknown_switch" in wire.switches));
  assertEquals(wire.storeMode, false, "a string never turns store mode on");
  assertEquals(wire.playerIdentity, "honest", "an unknown identity is the default");
});

Deno.test("remote config: the legacy origin is a rollback for the full experience only, never in store mode", () => {
  assertEquals(buildRemoteConfig(snapshot({ player_identity: "legacy_origin" })).playerIdentity, "legacy_origin");
  const store = buildRemoteConfig(snapshot({ player_identity: "legacy_origin", store_mode: true }));
  assertEquals(store.storeMode, true);
  assertEquals(store.playerIdentity, "honest");
});

Deno.test("remote config: feature flags keep only booleans with good names, at most the cap", () => {
  const many: Record<string, unknown> = {};
  for (let i = 0; i < REMOTE_CONFIG.maxFeatures + 10; i++) many[`flag_${i}`] = i % 2 === 0;
  const wire = buildRemoteConfig(snapshot({ features: { ok_flag: true, "Bad-Name": true, half: "yes", ...many } }));
  assertEquals(wire.features.ok_flag, true);
  assert(!("Bad-Name" in wire.features));
  assert(!("half" in wire.features));
  assertEquals(Object.keys(wire.features).length, REMOTE_CONFIG.maxFeatures);
  assertEquals(buildRemoteConfig(snapshot({ features: [true] })).features, {});
});

Deno.test("remote config: rows become a snapshot; store mode reads it with the default as fallback", () => {
  const snap = snapshotOf([{ key: "store_mode", value: true }, { key: "news", value: false }], 7);
  assertEquals(snap.version, 7);
  assertEquals(storeModeOn(snap), true);
  assertEquals(storeModeOn(snapshotOf([{ key: "store_mode", value: "yes" }], 1)), REMOTE_CONFIG.storeMode);
  assertEquals(storeModeOn(null), REMOTE_CONFIG.storeMode);
  assertEquals(buildRemoteConfig(snapshot({}, -5)).version, 0);
  assertEquals(buildRemoteConfig(snapshot({}, 12.9)).version, 12);
});

Deno.test("remote config: the function answers GET and POST, caches briefly, and 503s on a read failure", async () => {
  const deps = { snapshot: () => Promise.resolve(snapshot({ store_mode: true })) };
  for (const method of ["GET", "POST"]) {
    const res = await handleRemoteConfig(new Request("https://x/remote-config", { method }), deps);
    assertEquals(res.status, 200, method);
    assertEquals(res.headers.get("cache-control"), `public, max-age=${REMOTE_CONFIG.httpCacheSeconds}`);
    const body = await res.json();
    assertEquals(body.storeMode, true);
    assertEquals(body.v, 1);
  }
  assertEquals((await handleRemoteConfig(new Request("https://x/remote-config", { method: "DELETE" }), deps)).status, 405);
  assertEquals((await handleRemoteConfig(new Request("https://x/remote-config", { method: "OPTIONS" }), deps)).status, 204);
  const down = await handleRemoteConfig(new Request("https://x/remote-config"), { snapshot: () => Promise.reject(new Error("db down")) });
  assertEquals(down.status, 503);
  assertEquals(down.headers.get("cache-control"), "no-store");
});

// ---------------------------------------------------------------------------
// The store-mode guard

/** store_mode_allows_captions as the database answers it. */
function guard(storeMode: boolean, owned: string[] = [ORIGINAL]) {
  const asked: string[] = [];
  return {
    asked,
    allowsCaptions: (videoId: string) => {
      asked.push(videoId);
      return Promise.resolve(!storeMode || owned.includes(videoId));
    },
  };
}

Deno.test("store mode guard: refuses third-party videos only while on; withholds captions when the check fails", async () => {
  assertEquals(await storeModeRefusal(VID, guard(false)), false);
  assertEquals(await storeModeRefusal(VID, guard(true)), true);
  assertEquals(await storeModeRefusal(ORIGINAL, guard(true)), false);
  assertEquals(await storeModeRefusal(VID, { allowsCaptions: () => Promise.reject(new Error("db down")) }), true);
});

function captionsDeps(lang: string, allows: CaptionsDeps["allowsCaptions"]) {
  const fetched: string[] = [];
  const deps: CaptionsDeps = {
    cfg: configWithXx(),
    pool: (id) => Promise.resolve({ id, language: lang, pool_status: "ready", transcript_status: "native" }),
    cached: () => Promise.resolve(null),
    store: () => Promise.resolve(),
    consume: () => Promise.resolve(true),
    fetchTranscript: (videoId, l) => {
      fetched.push(`${videoId}/${l}`);
      return Promise.resolve({ kind: "segments", segments: [{ text: "TGT line", start: 0, duration: 1 }], lang: l, credits: 1 });
    },
    supadataDailyCredits: 100,
    recordSpend: () => Promise.resolve(),
    trusted: () => false,
    now: () => new Date("2026-12-08T10:00:00Z"),
    allowsCaptions: allows,
  };
  return { deps, fetched };
}

for (const lang of ["fr", "xx"]) {
  Deno.test(`store mode guard (${lang}): captions refuses a pool video and AI subtitles, fetches nothing`, async () => {
    const on = guard(true);
    const h = captionsDeps(lang, on.allowsCaptions);
    const res = await handleCaptions(new Request(`https://x/captions?videoId=${VID}&lang=${lang}`), h.deps);
    assertEquals(res.status, 404);
    assertEquals((await res.json()).status, "store_mode");
    assertEquals(h.fetched, []);
    const ai = await handleCaptions(new Request(`https://x/captions?videoId=${VID}&lang=${lang}&variant=simple`), h.deps);
    assertEquals((await ai.json()).status, "store_mode");
  });

  Deno.test(`store mode guard (${lang}): captions serves as before while store mode is off`, async () => {
    const h = captionsDeps(lang, guard(false).allowsCaptions);
    const res = await handleCaptions(new Request(`https://x/captions?videoId=${VID}&lang=${lang}`), h.deps);
    assertEquals(res.status, 200);
    assertEquals(h.fetched, [`${VID}/${lang}`]);
  });
}

function proxyDeps(allows: ProxyDeps["allowsCaptions"]) {
  const calls: string[] = [];
  const deps: ProxyDeps = {
    userId: () => Promise.resolve("user-1"),
    consume: () => Promise.resolve(true),
    secret: (n) => (n === "SUPADATA_API_KEY" ? "sd-SECRET" : undefined),
    fetch: ((url: string) => {
      calls.push(String(url));
      return Promise.resolve(new Response(JSON.stringify({ content: [], lang: "fr" }), { status: 200 }));
    }) as typeof fetch,
    now: () => new Date("2026-03-01T10:20:30Z"),
    ...budgetStub().deps,
    allowsCaptions: allows,
  };
  return { deps, calls };
}

Deno.test("store mode guard: transcript-proxy refuses a third-party video before any cache read or credit", async () => {
  let cacheReads = 0;
  const on = proxyDeps(guard(true).allowsCaptions);
  on.deps.transcriptCacheGet = () => {
    cacheReads++;
    return Promise.resolve({ status: 200, body: "{}", fetchedAt: "2026-03-01T00:00:00Z" });
  };
  const refused = await handleTranscript(new Request(`https://x/fn?endpoint=transcript&videoId=${VID}&lang=fr`), on.deps);
  assertEquals(refused.status, 404);
  assertEquals(on.calls, []);
  assertEquals(cacheReads, 0);
  const own = await handleTranscript(new Request(`https://x/fn?endpoint=transcript&videoId=${ORIGINAL}&lang=fr`), proxyDeps(guard(true).allowsCaptions).deps);
  assertEquals(own.status, 200, "Okiri's own video keeps its captions");
  const off = proxyDeps(guard(false).allowsCaptions);
  assertEquals((await handleTranscript(new Request(`https://x/fn?endpoint=transcript&videoId=${VID}&lang=fr`), off.deps)).status, 200);
  assertEquals(off.calls.length, 1);
  assert(CONFIG.proxy.transcript.baseUrl.length > 0);
});

Deno.test("both caption endpoints withhold text before reading caches or calling providers when permission is unavailable", async () => {
  const unavailable = () => Promise.reject(new Error("permission unavailable"));
  const captions = captionsDeps("fr", unavailable);
  const proxy = proxyDeps(unavailable);
  let cacheReads = 0;
  captions.deps.cached = () => { cacheReads++; return Promise.resolve(null); };
  proxy.deps.transcriptCacheGet = () => { cacheReads++; return Promise.resolve(null); };

  const cachedCaptions = await handleCaptions(new Request(`https://x/captions?videoId=${VID}&lang=fr`), captions.deps);
  const transcript = await handleTranscript(new Request(`https://x/fn?endpoint=transcript&videoId=${VID}&lang=fr`), proxy.deps);
  assertEquals(cachedCaptions.status, 404);
  assertEquals(transcript.status, 404);
  assertEquals(cacheReads, 0);
  assertEquals(captions.fetched, []);
  assertEquals(proxy.calls, []);
});

// ---------------------------------------------------------------------------
// HQ v1.1 rollouts on the wire (docs/okiri-hq-v11.md §1): valid rules only, rule by rule, `v` stays 1

Deno.test("remote config: no rollouts row gives an empty rollouts object, and v stays 1", () => {
  const wire = buildRemoteConfig(snapshot({}));
  assertEquals(wire.rollouts, {});
  assertEquals(wire.v, 1);
});

Deno.test("remote config: rollouts carries the valid rules and drops the invalid and reserved ones", async () => {
  const values = {
    kiri_chat: true,
    features: { talk_v2: false },
    rollouts: {
      kiri_chat: { on: true, pct: 50, apps: { kids: { on: false } } },
      talk_v2: { on: true, pct: 10, langs: { fr: { pct: 100 }, "pt-BR": { on: false } } },
      store_mode: { on: true, pct: 100 },
      broken: { on: true, pct: 150 },
      also_broken: { on: true, pct: 5, apps: { web: { on: true } } },
    },
  };
  const wire = buildRemoteConfig(snapshot(values));
  assertEquals(wire.rollouts, {
    kiri_chat: { on: true, pct: 50, apps: { kids: { on: false } } },
    talk_v2: { on: true, pct: 10, langs: { fr: { pct: 100 }, "pt-BR": { on: false } } },
  });
  assertEquals(wire.v, 1);
  assertEquals(wire.storeMode, false, "a rollout named store_mode never touches store mode");
  assert(!("rollouts" in wire.features), "rollouts is not a feature flag");
  const res = await handleRemoteConfig(new Request("https://x/remote-config"), { snapshot: () => Promise.resolve(snapshot(values)) });
  const body = await res.json();
  assertEquals(Object.keys(body.rollouts).sort(), ["kiri_chat", "talk_v2"]);
});

Deno.test("remote config: a rollouts row that is not an object (v1's booleans, an array) gives {}", () => {
  for (const raw of [true, [1, 2], "x", null, { a: true, b: false }]) {
    assertEquals(buildRemoteConfig(snapshot({ rollouts: raw })).rollouts, {}, JSON.stringify(raw));
  }
});

Deno.test("remote config: at most 100 rollout rules reach the wire", () => {
  const rules: Record<string, unknown> = {};
  for (let i = 0; i < 120; i++) rules[`r${i}`] = { on: true, pct: 1 };
  assertEquals(Object.keys(buildRemoteConfig(snapshot({ rollouts: rules })).rollouts).length, 100);
});
