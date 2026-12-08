// Pulls per-post metrics from the Upload-Post analytics API (mocked in dry-run and tests).
// The cached bulk endpoint first (no rate limit, 200 per page); then live per-post reads by
// request id for posts the cache does not have yet, at most collect.max_live_reads_per_run
// (the live endpoint allows 100 requests per 5 minutes). A live read that says the post was removed
// becomes a takedown incident for the guard.

import { iso } from "../publish/config.mjs";
import { classifyError, incident } from "../publish/guard.mjs";
import { normalize, METRICS, POSTS } from "./metrics.mjs";

export async function collectMetrics(ctx) {
  const c = ctx.acfg.collect;
  const since = ctx.now - c.lookback_days * 86_400_000;
  const posts = (await ctx.store.all(POSTS)).filter((p) => p.status === "published" && Date.parse(p.published_at) >= since);
  const got = new Map();
  const byAccount = new Map();
  for (const p of posts) {
    const api = ctx.pcfg.platforms[p.platform].api_platform;
    const k = `${p.profile}|${api}`;
    if (!byAccount.has(k)) byAccount.set(k, []);
    byAccount.get(k).push(p);
  }
  let pages = 0;
  if (c.prefer_cached) {
    for (const [k, list] of byAccount) {
      const [user, platform] = k.split("|");
      let cursor;
      do {
        const r = await ctx.client.postAnalyticsCached({ user, platform, cursor, since: iso(since), limit: c.page_limit });
        pages++;
        if (r.status !== 200) break;
        for (const row of r.json.posts ?? []) {
          const p = list.find((x) => (row.request_id && (x.request_id === row.request_id || x.job_id === row.request_id))
            || (row.platform_post_id && x.platform_post_id === row.platform_post_id));
          if (p) got.set(p.id, { raw: row, at: row.captured_at ?? iso(ctx.now) });
        }
        cursor = r.json.has_more ? r.json.next_cursor : null;
      } while (cursor);
    }
  }
  let live = 0;
  const removed = [];
  for (const p of posts) {
    if (got.has(p.id)) continue;
    if (live >= c.max_live_reads_per_run) break;
    const id = p.request_id ?? p.job_id;
    if (!id) continue;
    const api = ctx.pcfg.platforms[p.platform].api_platform;
    const r = await ctx.client.postAnalytics(id, api);
    live++;
    if (r.status === 200 && r.json.platforms?.[api]) got.set(p.id, { raw: r.json.platforms[api], at: iso(ctx.now) });
    else if (r.status === 404 || r.status === 410) {
      const msg = r.json?.message ?? r.json?.error ?? "";
      if (classifyError(ctx.pcfg, msg) === "takedown" || classifyError(ctx.pcfg, msg) === "copyright") {
        removed.push(p.id);
        p.status = "removed";
        await ctx.store.put(POSTS, p);
        await incident(ctx, { kind: classifyError(ctx.pcfg, msg), lang: p.lang, platform: p.platform, post_id: p.id, message: `analytics: ${msg}` });
      }
    }
  }
  const docs = [...got].map(([id, g]) => ({ id, measured_at: g.at, m: normalize(g.raw) }));
  if (docs.length) await ctx.store.putMany(METRICS, docs);
  return { posts: posts.length, measured: docs.length, cached_pages: pages, live_reads: live, removed };
}

export async function pruneMetrics(ctx) {
  const posts = new Set((await ctx.store.all(POSTS)).map((p) => p.id));
  const stale = (await ctx.store.all(METRICS)).filter((m) => !posts.has(m.id)).map((m) => m.id);
  if (stale.length) await ctx.store.remove(METRICS, stale);
  return stale.length;
}
