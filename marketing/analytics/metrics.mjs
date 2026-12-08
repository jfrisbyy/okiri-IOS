// Metrics: normalise Upload-Post per-post analytics, join them with the publisher's post records
// (idea, type, hook variant, language) and score each post against its account's median.

import { dayInZone, iso } from "../publish/config.mjs";

export const METRICS = "analytics/post_metrics";
export const POSTS = "publisher/posts";

const num = (v) => (Number.isFinite(Number(v)) && v !== null && v !== "" ? Number(v) : null);

/** Upload-Post fields (any platform) -> our metric names. An absent key stays null (not zero). */
export function normalize(raw = {}) {
  const r = raw.metrics ?? raw;
  let completion = num(r.full_video_watched_rate);
  if (completion == null && num(r.average_view_percentage) != null) completion = num(r.average_view_percentage) / 100;
  if (completion == null && num(r.completion_rate) != null) completion = num(r.completion_rate);
  return {
    views: num(r.views ?? r.impressions ?? r.plays),
    likes: num(r.likes),
    comments: num(r.comments),
    shares: num(r.shares),
    saves: num(r.saves),
    reach: num(r.reach),
    follows: num(r.new_followers ?? r.follows),
    profile_visits: num(r.profile_activity ?? r.profile_visits),
    completion_rate: completion == null ? null : Math.max(0, Math.min(1, completion)),
    avg_watch_s: num(r.average_time_watched ?? r.average_view_duration_seconds),
  };
}

export function rates(m) {
  const v = Math.max(m.views ?? 0, 1);
  return {
    completion_rate: m.completion_rate,
    share_rate: (m.shares ?? 0) / v,
    save_rate: (m.saves ?? 0) / v,
    follow_rate: (m.follows ?? 0) / v,
  };
}

function median(xs) {
  const s = xs.filter((x) => x != null).sort((a, b) => a - b);
  if (!s.length) return null;
  const m = Math.floor(s.length / 2);
  return s.length % 2 ? s[m] : (s[m - 1] + s[m]) / 2;
}

/** Posts joined with their latest metrics. */
export async function joined(ctx) {
  const posts = await ctx.store.all(POSTS);
  const metrics = new Map((await ctx.store.all(METRICS)).map((m) => [m.id, m]));
  return posts.filter((p) => metrics.has(p.id)).map((p) => {
    const m = metrics.get(p.id);
    return {
      post: p.id, item_id: p.item_id, lang: p.lang, platform: p.platform, kind: p.kind, format: p.format, type: p.type,
      idea_id: p.idea_id, variant_id: p.variant_id, dims: p.dims, order_day: p.order_day, url: p.url ?? null,
      published_at: p.published_at, timezone: p.timezone, status: p.status, promotable: p.promotable, rights_tier: p.rights_tier,
      music: p.music, duration_s: p.duration_s, shared_to_facebook: p.shared_to_facebook ?? false, parent: p.parent,
      measured_at: m.measured_at, m: m.m,
    };
  });
}

/**
 * Adds `score` to each row: the weighted ratio of its rates to the median rates of the same language and
 * platform over baseline_days (1.0 = median). Rows under min_views get score null (too early to judge).
 */
export function score(ctx, rows) {
  const sc = ctx.acfg.score;
  const since = ctx.now - sc.baseline_days * 86_400_000;
  const groups = new Map();
  for (const r of rows) {
    if (Date.parse(r.published_at) < since || (r.m.views ?? 0) < sc.min_views) continue;
    const k = `${r.lang}/${r.platform}`;
    if (!groups.has(k)) groups.set(k, []);
    groups.get(k).push(rates(r.m));
  }
  const med = new Map([...groups].map(([k, rs]) => [k, Object.fromEntries(Object.keys(sc.weights).map((w) => [w, median(rs.map((x) => x[w]))]))]));
  return rows.map((r) => {
    if ((r.m.views ?? 0) < sc.min_views) return { ...r, score: null };
    const base = med.get(`${r.lang}/${r.platform}`) ?? {};
    const x = rates(r.m);
    let s = 0;
    let wsum = 0;
    for (const [k, w] of Object.entries(sc.weights)) {
      if (x[k] == null) continue; // e.g. no completion rate on Instagram
      const b = base[k];
      s += w * (b ? x[k] / b : 1);
      wsum += w;
    }
    return { ...r, score: wsum ? +(s / wsum).toFixed(3) : null };
  });
}

export async function scoredRows(ctx) {
  return score(ctx, await joined(ctx));
}

export function localDay(r) {
  return dayInZone(Date.parse(r.published_at), r.timezone ?? "UTC");
}

export function sum(rows, k) {
  return rows.reduce((a, r) => a + (r.m[k] ?? 0), 0);
}

export function mean(xs) {
  const v = xs.filter((x) => x != null);
  return v.length ? v.reduce((a, b) => a + b, 0) / v.length : null;
}

export { median, iso };
