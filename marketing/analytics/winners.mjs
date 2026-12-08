// Winners (plan section 11). Trial Reels are the format lab: each picked idea gets 2-3 variants as
// trial Reels (non-followers only). Per idea, the variant that clearly beats the others is the winner,
// and its score decides where it goes next:
//   instagram (the main grid) -> tiktok -> youtube_shorts (1-2 days later) -> promotion (if promotable)
// Main-feed posts (TikTok, Instagram Reels) that beat their account's median also feed Shorts and
// promotion. Output: store doc analytics/winners (contracts/winners.schema.json).

import { iso, daysBetween, dayInZone } from "../publish/config.mjs";
import { enqueue, QUEUE } from "../publish/publisher.mjs";
import { scoredRows, localDay } from "./metrics.mjs";
import { promotability } from "./promotion.mjs";

export const WINNERS = "analytics/winners";

const ROUTE_ORDER = ["instagram", "tiktok", "youtube_shorts", "promotion"];

export async function computeWinners(ctx, rows = null) {
  const w = ctx.acfg.winners;
  rows ??= await scoredRows(ctx);
  const prev = (await ctx.store.getDoc(WINNERS)) ?? { ideas: {} };
  const since = ctx.now - w.lookback_days * 86_400_000;
  const minAge = w.min_age_hours * 3_600_000;
  const postedOn = new Map(); // item_id -> set of platforms already used
  for (const r of rows) {
    if (!postedOn.has(r.item_id)) postedOn.set(r.item_id, new Set());
    postedOn.get(r.item_id).add(r.platform);
  }
  const posts = await ctx.store.all("publisher/posts");
  for (const p of posts) {
    if (!postedOn.has(p.item_id)) postedOn.set(p.item_id, new Set());
    if (!["failed", "cancelled"].includes(p.status)) postedOn.get(p.item_id).add(p.platform);
  }
  const ideas = { ...prev.ideas };
  const trials = rows.filter((r) => r.platform === "instagram_trial" && r.idea_id && Date.parse(r.published_at) >= since);
  const byIdea = new Map();
  for (const r of trials) {
    if (!byIdea.has(r.idea_id)) byIdea.set(r.idea_id, []);
    byIdea.get(r.idea_id).push(r);
  }
  let decided = 0;
  for (const [idea, rs] of byIdea) {
    if (ideas[idea]?.decided_at) continue;
    const ready = rs.filter((r) => ctx.now - Date.parse(r.published_at) >= minAge && (r.m.views ?? 0) >= w.min_views && r.score != null);
    if (ready.length < 2 || ready.length < rs.length) continue; // wait until every variant can be judged
    ready.sort((a, b) => b.score - a.score);
    const [best, second] = ready;
    const margin = second.score > 0 ? best.score / second.score : Infinity;
    const entry = {
      lang: best.lang, decided_at: iso(ctx.now), variants: ready.map((r) => ({ variant_id: r.variant_id, item_id: r.item_id, score: r.score, views: r.m.views, dims: r.dims })),
      winner: null, routes: [], margin: +Math.min(margin, 99).toFixed(3),
    };
    if (margin >= w.margin) {
      // a trial Reel itself is not boosted: judge the content as the grid Reel it becomes
      const prom = promotability(ctx, { ...best, platform: "instagram", status: "published" });
      entry.winner = { variant_id: best.variant_id, item_id: best.item_id, post: best.post, score: best.score, dims: best.dims, published_at: best.published_at, promotable: prom.ok };
      entry.routes = ROUTE_ORDER.filter((rt) => best.score >= w.routes[rt] && (rt !== "promotion" || prom.ok) && !postedOn.get(best.item_id)?.has(rt));
    }
    ideas[idea] = entry;
    decided++;
  }
  const doc = { updated: iso(ctx.now), ideas: pruneIdeas(ctx, ideas), shorts: shortsCandidates(ctx, rows, ideas, postedOn), routed: prev.routed ?? {} };
  await ctx.store.setDoc(WINNERS, doc);
  return { decided, shorts: Object.values(doc.shorts).reduce((a, l) => a + l.length, 0), doc };
}

function pruneIdeas(ctx, ideas) {
  const keep = ctx.now - 30 * 86_400_000;
  return Object.fromEntries(Object.entries(ideas).filter(([, e]) => Date.parse(e.decided_at) >= keep));
}

/**
 * Shorts go 1-2 days behind Instagram and TikTok, only from the best performers: trial winners routed
 * to youtube_shorts, and main-feed posts scoring at least routes.youtube_shorts. Per language, at most
 * shorts.per_account_per_day, best first. The Shorts package renders and checks them; the publisher
 * posts them (it re-checks the parent age).
 */
export function shortsCandidates(ctx, rows, ideas, postedOn) {
  const s = ctx.acfg.shorts;
  const th = ctx.acfg.winners.routes.youtube_shorts;
  const out = {};
  const seen = new Set();
  const cands = [];
  for (const e of Object.values(ideas)) {
    if (e.winner && e.routes.includes("youtube_shorts")) cands.push({ lang: e.lang, item_id: e.winner.item_id, idea_id: null, variant_id: e.winner.variant_id, score: e.winner.score, parent_published_at: e.winner.published_at, from: "instagram_trial" });
  }
  for (const r of rows) {
    if ((r.platform === "tiktok" || r.platform === "instagram") && r.format === "video" && r.score != null && r.score >= th) {
      cands.push({ lang: r.lang, item_id: r.item_id, idea_id: r.idea_id, variant_id: r.variant_id, score: r.score, parent_published_at: r.published_at, from: r.platform });
    }
  }
  for (const [idea, e] of Object.entries(ideas)) for (const c of cands) if (e.winner?.item_id === c.item_id) c.idea_id = idea;
  cands.sort((a, b) => b.score - a.score);
  for (const c of cands) {
    if (seen.has(c.item_id) || postedOn.get(c.item_id)?.has("youtube_shorts")) continue;
    const lang = ctx.langs[c.lang];
    if (!lang) continue;
    const tz = lang.publish?.timezone ?? ctx.pcfg.schedule.timezone;
    const age = daysBetween(dayInZone(Date.parse(c.parent_published_at), tz), dayInZone(ctx.now, tz));
    if (age < s.min_age_days - 1 || age > s.max_age_days) continue; // decided today, posted tomorrow at the latest
    out[c.lang] ??= [];
    if (out[c.lang].length >= s.per_account_per_day) continue;
    out[c.lang].push(c);
    seen.add(c.item_id);
  }
  return out;
}

/**
 * Sends trial winners to the main grid and TikTok: copies the winning trial Reel's publish request
 * (same checked item, same owner approval) for each route not yet used, at high priority.
 */
export async function routeWinners(ctx) {
  const doc = await ctx.store.getDoc(WINNERS);
  if (!doc) return { enqueued: [] };
  const queue = await ctx.store.all(QUEUE);
  const reqs = [];
  const missing = [];
  doc.routed ??= {};
  for (const [idea, e] of Object.entries(doc.ideas)) {
    if (!e.winner) continue;
    for (const rt of e.routes.filter((x) => x === "instagram" || x === "tiktok")) {
      const key = `${idea}>${rt}`;
      if (doc.routed[key]) continue;
      const src = queue.find((q) => q.item_id === e.winner.item_id && q.platform === "instagram_trial");
      if (!src) { missing.push(key); continue; }
      reqs.push({ ...src, id: `${src.id}>${rt}`, platform: rt, priority: 10, routed_from: src.id, status: undefined, post: undefined, day: undefined });
      doc.routed[key] = iso(ctx.now);
    }
  }
  const res = reqs.length ? await enqueue(ctx, reqs) : { added: [], rejected: [] };
  await ctx.store.setDoc(WINNERS, doc);
  return { enqueued: res.added, rejected: res.rejected, missing_source: missing };
}

export { localDay };
