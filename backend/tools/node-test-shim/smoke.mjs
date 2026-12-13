import { register } from "node:module";
import { pathToFileURL } from "node:url";
register("./hooks.mjs", import.meta.url);
const F = new URL("../../supabase/functions", import.meta.url).pathname;
const fake = await import("./fake_supabase.mjs");
const env = { SUPABASE_URL: "https://x.supabase.co", SUPABASE_SERVICE_ROLE_KEY: "svc", YOUTUBE_API_KEY: "yt-key", SUPADATA_API_KEY: "sd-key", CLIP_POOL_CRON_SECRET: "cron-secret" };
let handler;
globalThis.Deno = { serve: (h) => { handler = h; }, env: { get: (n) => env[n] } };
const handlers = {};
for (const fn of ["events", "feed", "search", "ingest", "enrich", "refresh", "lexicon"]) {
  await import(pathToFileURL(`${F}/${fn}/index.ts`).href);
  handlers[fn] = handler;
}
let failures = 0;
const check = (cond, msg) => { console.log(`${cond ? "ok  " : "FAIL"} ${msg}`); if (!cond) failures++; };
const fetches = [];
const setFetch = (f) => { globalThis.fetch = (u, init) => { fetches.push(String(u)); return f(new URL(String(u)), init); }; };
const J = (b, s = 200) => Promise.resolve(new Response(JSON.stringify(b), { status: s }));
const vid = (id, over = {}) => ({ id, snippet: { title: "t" + id, channelId: "UC" + "b".repeat(22), channelTitle: "c", categoryId: "27", defaultAudioLanguage: "fr", publishedAt: "2026-12-01T00:00:00Z", liveBroadcastContent: "none" }, contentDetails: { duration: "PT10M" }, statistics: { viewCount: "5" }, status: { embeddable: true, privacyStatus: "public" }, ...over });
const has = (calls, m) => calls.includes(m);

// ---- events
fake.setUsers({ "user-token": "11111111-1111-1111-1111-111111111111" });
fake.setResolver(() => ({ data: null, error: null }));
let inserted = null;
fake.setResolver((table, calls) => { if (table === "events") inserted = calls.find((c) => c[0] === "upsert")[1][0]; return { data: (inserted ?? []).map((r) => ({ event_id: r.event_id })), error: null }; });
const ev = { name: "app_open", installId: "3f2b8c1e-9d4a-4b7e-8f1a-2c3d4e5f6a7b", sessionId: "session-1234", clientTs: new Date().toISOString() };
let res = await handlers.events(new Request("https://f/events", { method: "POST", body: JSON.stringify({ events: [ev, { ...ev, name: "nope" }] }) }));
let body = await res.json();
check(res.status === 200 && body.accepted === 1 && body.rejected[0].reason === "unknown_event", "events: partial batch accepted");
check(inserted.length === 1 && inserted[0].user_id === null, "events: anonymous rows have no user id");
res = await handlers.events(new Request("https://f/events", { method: "POST", headers: { authorization: "Bearer user-token" }, body: JSON.stringify({ events: [{ ...ev, user_id: "spoofed" }] }) }));
check(res.status === 200 && inserted[0].user_id === "11111111-1111-1111-1111-111111111111", "events: user id from the session, never the body");
// v2 (FE-3): idempotent rows keyed by eventId; a signed-in caller's impressions and exits update user_seen.
const v2 = (n, name, properties) => ({ eventId: `c0000000-0000-4000-8000-00000000000${n}`, name, installId: ev.installId, sessionId: "session-1234", clientTs: new Date().toISOString(), properties: { targetLanguage: "fr", ...properties } });
let seenArgs = null;
fake.setRpcResolver((name, args) => { if (name === "record_user_seen") seenArgs = args; return { data: null, error: null }; });
res = await handlers.events(new Request("https://f/events", { method: "POST", headers: { authorization: "Bearer user-token" }, body: JSON.stringify({ events: [
  v2(1, "feed_card_view", { kind: "clip", itemId: "yt:abcdefghijk", position: 1 }),
  v2(2, "feed_card_exit", { itemId: "yt:abcdefghijk", dwellMs: 30000, watchedMs: 29000, completion: 0.95 }),
  v2(3, "search_submit", { intent: "video", resultCount: 3, query: "never stored" }),
] }) }));
body = await res.json();
check(res.status === 200 && body.accepted === 2 && body.rejected[0].reason === "forbidden_property", "events v2: search text refused, the rest stored");
check(inserted[0].event_id === "c0000000-0000-4000-8000-000000000001", "events v2: rows keep the event id (idempotent retries)");
check(seenArgs?.p_user_id === "11111111-1111-1111-1111-111111111111" && seenArgs.p_items[0].views === 1 && seenArgs.p_items[0].completed === true, "events v2: user_seen from the inserted impressions and exits");
res = await handlers.events(new Request("https://f/events", { method: "POST", body: "x".repeat(300 * 1024) }));
check(res.status === 413, "events: oversized body refused");
res = await handlers.events(new Request("https://f/events", { method: "GET" }));
check(res.status === 405, "events: GET refused");

// ---- feed
const cand = (id, over = {}) => ({ id, kind: "clip", topic: "music", title: "t", channel_id: "ch" + id, channel_title: "c", duration_seconds: 600, thumbnail_url: null, published_at: "2026-12-01T00:00:00Z", audio_match: "target", requires_target_transcript: false, clip_start: 10, clip_end: 50, clip_method: "sentences", estimated_band: "A2", band_rank: 2, difficulty_score: 0.3, words_per_second: 2, ...over });
let rpcArgs = {};
fake.setRpcResolver((name, args) => { rpcArgs[name] = args; return name === "feed_candidates" ? { data: [cand("aaaaaaaaaaa"), cand("bbbbbbbbbbb", { kind: "short" })], error: null } : { data: null, error: null }; });
res = await handlers.feed(new Request("https://f/feed?level=A2&kinds=clip&topics=sports:-1"));
body = await res.json();
check(res.status === 200 && body.items.length === 1 && body.items[0].id === "yt:aaaaaaaaaaa", "feed: GET returns FeedItem JSON, kinds filtered");
check(rpcArgs.feed_candidates.p_band_lo === 1 && rpcArgs.feed_candidates.p_band_hi === 3 && rpcArgs.feed_candidates.p_muted_topics[0] === "sports", "feed: band window and muted topics reach SQL");
res = await handlers.feed(new Request("https://f/feed", { method: "POST", body: JSON.stringify({ level: "B1", exclude: ["yt:aaaaaaaaaaa"] }) }));
body = await res.json();
check(res.status === 200 && rpcArgs.feed_candidates.p_exclude[0] === "aaaaaaaaaaa", "feed: POST with exclusions");
res = await handlers.feed(new Request("https://f/feed?level=Z1"));
check(res.status === 400, "feed: bad level refused");

// ---- search
let cacheRow = null;
const dbForSearch = (table, calls) => {
  if (table === "search_cache" && has(calls.map((c) => c[0]), "maybeSingle")) return { data: cacheRow, error: null };
  if (table === "search_cache" && has(calls.map((c) => c[0]), "upsert")) { cacheRow = { video_ids: calls.find((c) => c[0] === "upsert")[1][0].video_ids }; return { data: null, error: null }; }
  if (table === "videos" && has(calls.map((c) => c[0]), "in")) { const ids = calls.find((c) => c[0] === "in")[1][1]; return { data: ids.map((id) => cand(id)), error: null }; }
  return { data: [], error: null };
};
fake.setResolver(dbForSearch);
let capOk = true;
fake.setRpcResolver((name, args) => { rpcArgs[name] = args; if (name === "search_pool") return { data: [], error: null }; if (name === "consume_search_allowance") return { data: capOk, error: null }; if (name === "try_reserve_youtube_units") return { data: true, error: null }; if (name === "upsert_pool_videos") return { data: args.p_rows.length, error: null }; return { data: null, error: null }; });
setFetch((u) => {
  if (u.pathname.endsWith("/search")) return J({ items: [{ id: { videoId: "ccccccccccc" } }, { id: { videoId: "ddddddddddd" } }] });
  if (u.pathname.endsWith("/videos")) return J({ items: [vid("ccccccccccc"), vid("ddddddddddd", { status: { embeddable: false } })] });
  return J({}, 404);
});
res = await handlers.search(new Request("https://f/search", { method: "POST", body: JSON.stringify({ q: "  Abc DÉF " }) }));
body = await res.json();
check(body.query === "abc déf" && body.live.status === "sign_in_required" && fetches.length === 0, "search: anonymous callers never reach YouTube");
res = await handlers.search(new Request("https://f/search", { method: "POST", headers: { authorization: "Bearer user-token" }, body: JSON.stringify({ q: "abc déf" }) }));
body = await res.json();
check(body.live.status === "live" && body.items.length === 1 && body.items[0].origin === "live", "search: live hit admitted, unembeddable one dropped");
const searchUrl = new URL(fetches.find((f) => f.includes("/search")));
check(searchUrl.searchParams.get("safeSearch") === "strict" && searchUrl.searchParams.get("relevanceLanguage") === "fr" && !fetches.join().includes("yt-key"), "search: strict, French, key not in URL");
check(rpcArgs.upsert_pool_videos.p_rows[0].source === "user_search" && rpcArgs.upsert_pool_videos.p_rows[0].source_ref === null, "search: results join the pool without the query text");
check(rpcArgs.try_reserve_youtube_units.p_units === 101 && rpcArgs.try_reserve_youtube_units.p_kind_cap === 2500, "search: 101 units reserved from the user reserve");
const before = fetches.length;
res = await handlers.search(new Request("https://f/search?q=ABC%20def", { headers: { authorization: "Bearer user-token" } }));
body = await res.json();
check(body.live.status === "cache" && fetches.length === before, "search: folded query hits the shared cache, no YouTube call");
cacheRow = null; capOk = false;
res = await handlers.search(new Request("https://f/search", { method: "POST", headers: { authorization: "Bearer user-token" }, body: JSON.stringify({ q: "other" }) }));
body = await res.json();
check(body.live.status === "daily_cap" && fetches.length === before, "search: per-user cap stops live search");
res = await handlers.search(new Request("https://f/search", { method: "POST", body: JSON.stringify({ q: " " }) }));
check(res.status === 400, "search: empty query refused");

// ---- ingest
res = await handlers.ingest(new Request("https://f/ingest?wait=1", { method: "POST" }));
check(res.status === 403, "ingest: refuses callers without the cron secret");
fetches.length = 0;
const updates = [];
fake.setResolver((table, calls) => {
  const m = calls.map((c) => c[0]);
  if (table === "ingest_runs" && has(m, "insert")) return { data: { id: 1 }, error: null };
  if (table === "ingest_runs" && has(m, "update")) { updates.push(calls.find((c) => c[0] === "update")[1][0]); return { data: null, error: null }; }
  if (table === "quota_ledger") return { data: [{ kind: "chart", units: 10 }], error: null };
  if (table === "chart_state" && has(m, "select")) return { data: [], error: null };
  if (table === "channels" && has(m, "range")) return { data: [{ id: "UC" + "a".repeat(22), status: "approved", language: "fr" }], error: null };
  if (table === "channels" && has(m, "limit")) return { data: [{ id: "UC" + "a".repeat(22), uploads_playlist_id: null, last_polled_at: null }], error: null };
  if (table === "query_bank" && has(m, "select")) return { data: [{ id: 7, query: "q", topic: "music", level: null, language: "fr", priority: 0, last_run_at: null, refresh_days: null, status: "active", video_duration: "any", run_count: 0 }], error: null };
  if ((table === "videos" || table === "rejected_videos") && has(m, "in")) return { data: [], error: null };
  return { data: null, error: null };
});
const ledger = [];
fake.setRpcResolver((name, args) => { if (name === "record_quota_usage") ledger.push(args); if (name === "upsert_pool_videos") { rpcArgs.upsert = args.p_rows; return { data: args.p_rows.length, error: null }; } return { data: null, error: null }; });
setFetch((u) => {
  const p = u.pathname;
  if (p.endsWith("/videos") && u.searchParams.get("chart")) return J({ items: [vid("eeeeeeeeeee"), vid("fffffffffff", { contentDetails: { duration: "PT3M30S" } })] });
  if (p.endsWith("/playlistItems")) return J({ items: [{ contentDetails: { videoId: "ggggggggggg", videoPublishedAt: "2026-12-05T00:00:00Z" } }] });
  if (p.endsWith("/search")) return J({ items: [{ id: { videoId: "hhhhhhhhhhh" } }] });
  if (p.endsWith("/videos")) return J({ items: u.searchParams.get("id").split(",").map((id) => vid(id)) });
  if (p.endsWith("/channels")) return J({ items: [{ id: "UC" + "b".repeat(22), snippet: { title: "new" }, statistics: { subscriberCount: "10" }, contentDetails: { relatedPlaylists: { uploads: "UU" + "b".repeat(22) } } }] });
  return J({}, 404);
});
res = await handlers.ingest(new Request("https://f/ingest?wait=1", { method: "POST", headers: { "x-okiri-cron-secret": "cron-secret" } }));
body = await res.json();
const st = body.result;
check(res.status === 200 && st.charts === 9 && st.channelsPolled === 1 && st.searches === 1, `ingest: charts, channel, search ran (${JSON.stringify(st)})`);
check(st.admitted === 3 + 0 && st.rejected === 1, "ingest: between-band chart video rejected, others admitted");
// The expected allowance comes from config (quota.ts + the source pages' reserve), not a literal that goes stale.
const { allowance: ingestAllowance } = await import(pathToFileURL(`${F}/_shared/quota.ts`).href);
const { sourcePageReserveLeft } = await import(pathToFileURL(`${F}/_shared/source_page.ts`).href);
const ledgerToday = { chart: 10 }; // the quota_ledger rows the resolver above serves
const expectedAllowance = ingestAllowance("ingest", ledgerToday) - sourcePageReserveLeft(ledgerToday);
check(st.allowance === expectedAllowance && st.channelsDiscovered === 1, `ingest: allowance net of today's ledger (${st.allowance} vs ${expectedAllowance}); new channel proposed`);
const kinds = Object.fromEntries(ledger.map((l) => [l.p_kind, l.p_units]));
check(kinds.chart === 9 && kinds.channel_uploads === 1 && kinds.search_bank === 100 && kinds.video_details === 1 && kinds.channel_details === 1, `ingest: ledger ${JSON.stringify(kinds)}`);
check(updates.at(-1).status === "ok", "ingest: run logged");

// ---- enrich
const segs = Array.from({ length: 40 }, (_, i) => ({ text: "Alpha w1 w2 w3 w4 w5 w6 w7 w8 w9.", offset: i * 5000, duration: 5000, lang: "fr" }));
const videoUpdates = [];
const captionWrites = [];
let cachedCaptions = null;
fake.setResolver((table, calls) => {
  const m = calls.map((c) => c[0]);
  if ((table === "video_captions" || table === "transcript_cache") && has(m, "upsert")) {
    captionWrites.push(table);
    return { data: null, error: null };
  }
  if (table === "video_captions" && has(m, "select")) return { data: cachedCaptions, error: null };
  if (table === "ingest_runs" && has(m, "insert")) return { data: { id: 2 }, error: null };
  if (table === "quota_ledger") return { data: [], error: null };
  if (table === "word_frequency") return { data: [], error: null };
  if (table === "videos" && has(m, "update")) { videoUpdates.push(calls.find((c) => c[0] === "update")[1][0]); return { data: null, error: null, count: 0 }; }
  return { data: null, error: null };
});
fake.setRpcResolver((name) => name === "enrich_queue" ? { data: [{ id: "iiiiiiiiiii", kind: "clip", duration_seconds: 200, requires_target_transcript: false, transcript_attempts: 0 }], error: null } : { data: null, error: null });
setFetch(() => J({ lang: "fr", availableLangs: ["fr"], content: segs }));
res = await handlers.enrich(new Request("https://f/enrich?wait=1", { method: "POST", headers: { "x-okiri-cron-secret": "cron-secret" } }));
body = await res.json();
const u = videoUpdates.find((x) => x.pool_status === "ready" && x.transcript_status === "native");
check(body.result.ready === 1 && u && u.clip_start === 30 && u.clip_end === 70 && u.clip_method === "sentences", `enrich: window ${u && u.clip_start}-${u && u.clip_end}`);
check(u && u.estimated_band && u.band_rank >= 1 && u.words_per_second === 2, `enrich: difficulty ${u && u.estimated_band} @ ${u && u.words_per_second} w/s`);

check(captionWrites.sort().join(",") === "transcript_cache,video_captions", "enrich: fresh transcript populates both stores");
cachedCaptions = {
  video_id: "iiiiiiiiiii", lang: "fr", source: "native", track_lang: "fr",
  fetched_at: new Date(Date.now() - 10 * 86400000).toISOString(), expires_at: null,
  segments: segs.map(({ text, offset, duration }) => ({ text, start: offset / 1000, dur: duration / 1000 })),
};
let refetches = 0;
setFetch(() => { refetches++; return J({ lang: "fr", availableLangs: ["fr"], content: segs }); });
res = await handlers.enrich(new Request("https://f/enrich?wait=1", { method: "POST", headers: { "x-okiri-cron-secret": "cron-secret" } }));
body = await res.json();
check(body.result.ready === 1 && refetches === 0 && captionWrites.length === 2,
  "enrich: reuse the first-play transcript without another credit or extending either retention clock");

// ---- refresh
const deleted = [];
fake.setResolver((table, calls) => {
  const m = calls.map((c) => c[0]);
  if (table === "ingest_runs" && has(m, "insert")) return { data: { id: 3 }, error: null };
  if (table === "quota_ledger") return { data: [], error: null };
  if (table === "videos" && has(m, "select") && has(m, "lt")) return { data: [{ id: "jjjjjjjjjjj" }, { id: "kkkkkkkkkkk" }], error: null };
  if (table === "videos" && has(m, "delete")) { deleted.push(calls); return { data: null, error: null, count: 1 }; }
  return { data: [], error: null, count: 0 };
});
fake.setRpcResolver((name, args) => name === "apply_video_refresh" ? { data: args.p_rows.length, error: null } : { data: null, error: null });
setFetch(() => J({ items: [vid("jjjjjjjjjjj")] }));
res = await handlers.refresh(new Request("https://f/refresh?wait=1", { method: "POST", headers: { "x-okiri-cron-secret": "cron-secret" } }));
body = await res.json();
check(body.result.videosRefreshed === 1 && body.result.videosDeleted === 1, `refresh: one kept, one gone (${JSON.stringify(body.result)})`);

// ---- lexicon and enrich with a loaded lexicon (FE-5). Synthetic forms only.
{
  const { CONFIG } = await import(pathToFileURL(`${F}/_shared/config.ts`).href);
  const lexRows = [{ form: "alpha", lemma_id: 1, share: 1, pos: "NOUN", band: 1, syllables: 2 },
    ...Array.from({ length: 9 }, (_, i) => ({ form: `w${i + 1}`, lemma_id: 11 + i, share: 1, pos: "VERB", band: i < 3 ? 1 : i < 6 ? 4 : 8, syllables: 1 }))];
  const lookups = [];
  const lexRpc = (name, args) => {
    if (name === "lexicon_loaded_version") return { data: 1, error: null };
    if (name === "lexicon_lookup") { lookups.push(args); return { data: lexRows.filter((r) => args.p_forms.includes(r.form)), error: null }; }
    return null;
  };
  // Not loaded (CONFIG names no version): every form answers null.
  const configuredFr = CONFIG.languages.fr.lexiconVersion;
  CONFIG.languages.fr.lexiconVersion = null;
  fake.setRpcResolver((name, args) => lexRpc(name, args) ?? { data: null, error: null });
  res = await handlers.lexicon(new Request("https://f/lexicon", { method: "POST", body: JSON.stringify({ forms: ["alpha"] }) }));
  body = await res.json();
  check(res.status === 200 && body.lexiconVersion === null && body.items[0].lemmaId === null && lookups.length === 0, "lexicon: no configured lexicon → nulls, no lookup");
  res = await handlers.lexicon(new Request("https://f/lexicon", { method: "POST", body: JSON.stringify({ language: "zz", forms: ["alpha"] }) }));
  check(res.status === 400, "lexicon: an unconfigured language is refused");
  res = await handlers.lexicon(new Request("https://f/lexicon", { method: "POST", body: JSON.stringify({ forms: [] }) }));
  check(res.status === 400, "lexicon: no forms refused");
  res = await handlers.lexicon(new Request("https://f/lexicon", { method: "GET" }));
  check(res.status === 405, "lexicon: GET refused");
  CONFIG.languages.fr.lexiconVersion = 1;
  try {
    res = await handlers.lexicon(new Request("https://f/lexicon", { method: "POST", body: JSON.stringify({ language: "fr", forms: ["W4", "nope"] }) }));
    body = await res.json();
    check(res.status === 200 && body.lexiconVersion === 1 && body.items[0].lemmaId === 14 && body.items[0].band === 4 && body.items[1].lemmaId === null
      && !JSON.stringify(body).includes("rank"), `lexicon: ids and bands, never ranks (${JSON.stringify(body.items)})`);
    const lexUpdates = [];
    fake.setResolver((table, calls) => {
      const m = calls.map((c) => c[0]);
      if (table === "ingest_runs" && has(m, "insert")) return { data: { id: 4 }, error: null };
      if (table === "quota_ledger") return { data: [], error: null };
      if (table === "videos" && has(m, "update")) { lexUpdates.push(calls.find((c) => c[0] === "update")[1][0]); return { data: null, error: null, count: 0 }; }
      return { data: null, error: null };
    });
    fake.setRpcResolver((name, args) => lexRpc(name, args) ?? (
      name === "enrich_queue" ? { data: [{ id: "lllllllllll", kind: "clip", duration_seconds: 200, requires_target_transcript: false, transcript_attempts: 0 }], error: null }
      : name === "lexicon_backfill_queue" ? { data: [{ id: "mmmmmmmmmmm", kind: "clip", duration_seconds: 200, clip_start: 30, clip_end: 70, clip_method: "sentences" }], error: null }
      : { data: null, error: null }));
    setFetch(() => J({ lang: "fr", availableLangs: ["fr"], content: segs }));
    res = await handlers.enrich(new Request("https://f/enrich?wait=1", { method: "POST", headers: { "x-okiri-cron-secret": "cron-secret" } }));
    body = await res.json();
    const fresh = lexUpdates.find((x) => x.pool_status === "ready" && x.transcript_status === "native");
    check(fresh && fresh.lemma_ids.length === 10 && fresh.lemma_bands.includes(8) && fresh.lexicon_version === 1 && fresh.rarity_proxy === "lexicon_bands"
      && fresh.form_map.w4 === 14 && fresh.lex_stats.wps === 2, `enrich: lexical profile of the played window (${fresh && JSON.stringify(fresh.lemma_ids)})`);
    const backfilled = lexUpdates.find((x) => x.lexicon_backfill_at && x.lemma_ids);
    check(body.result.lexBackfilled === 1 && backfilled && backfilled.lexicon_version === 1 && !("clip_start" in backfilled),
      `enrich: backfill re-profiles a ready item without re-cutting it (${JSON.stringify(body.result)})`);
  } finally {
    CONFIG.languages.fr.lexiconVersion = configuredFr;
  }
}

console.log(failures ? `\n${failures} FAILED` : "\nall smoke checks passed");
process.exit(failures ? 1 : 0);
