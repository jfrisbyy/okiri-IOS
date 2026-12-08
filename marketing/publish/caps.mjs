// Daily caps per platform per account (plan section 10; config publish.platforms.<p>.kinds).
//   TikTok      6 videos (new accounts ramp 3 -> 6 over 14 days from accounts.tiktok.started_on) + 2 photo carousels;
//               platform hard limit about 15 posts a day
//   Instagram   3 Reels + 1 carousel to followers; plus trial Reels: 10 a day to start, scaled 10 -> 35 by
//               analytics (store doc analytics/trial_capacity); all Instagram posts <= 50 per rolling 24 h
//   Shorts      1-2 a day, only winners whose first post was 1-2 days earlier
//   Pinterest   10 pins, spread through the day
// A post counts on the local day (account time zone) it is scheduled for, unless it failed or was cancelled.

import { daysBetween, dayInZone, startedOn, timezoneFor, kindFor } from "./config.mjs";

export const NOT_COUNTED = new Set(["failed", "cancelled", "blocked"]);

/** The cap for one kind on one account on one day. */
export async function capFor(ctx, lang, platform, kind, day) {
  const k = ctx.pcfg.platforms[platform]?.kinds?.[kind];
  if (!k) return 0;
  let cap = k.cap;
  if (k.cap_doc) {
    const doc = await ctx.store.getDoc(k.cap_doc);
    const v = doc?.languages?.[lang.lang]?.cap;
    if (Number.isFinite(v)) cap = v;
    if (k.cap_max != null) cap = Math.min(cap, k.cap_max);
  }
  const started = startedOn(lang, platform);
  if (k.ramp && started) {
    const age = daysBetween(started, day);
    if (age < k.ramp.days) {
      const start = Math.min(k.ramp.start, cap);
      cap = age <= 0 ? start : Math.round(start + ((cap - start) * age) / k.ramp.days);
    }
  }
  return Math.max(0, cap);
}

function postTime(p) {
  return Date.parse(p.scheduled_at ?? p.published_at ?? p.created_at);
}

/** Posts of one account counted on a local day, optionally of one kind. */
export function usedOn(ctx, posts, lang, platform, day, kind = null) {
  const tz = timezoneFor(ctx.pcfg, lang);
  return posts.filter((p) => p.lang === lang.lang && p.platform === platform && !NOT_COUNTED.has(p.status)
    && (kind == null || p.kind === kind) && dayInZone(postTime(p), tz) === day).length;
}

/** Posts of a rolling group (e.g. all Instagram posts of one language) within 24 h either side of t. */
export function rollingCount(ctx, posts, lang, group, t) {
  const plats = Object.entries(ctx.pcfg.platforms).filter(([name, p]) => name === group || p.rolling_group === group).map(([name]) => name);
  return posts.filter((p) => p.lang === lang.lang && plats.includes(p.platform) && !NOT_COUNTED.has(p.status)
    && Math.abs(postTime(p) - t) < 86_400_000).length;
}

/**
 * Can one more post of this kind go on this account on this day (and at time t, for rolling limits)?
 * Returns null when it can, else the reason.
 */
export async function capCheck(ctx, posts, lang, platform, format, day, t = null) {
  const pc = ctx.pcfg.platforms[platform];
  const kind = kindFor(platform, format);
  const cap = await capFor(ctx, lang, platform, kind, day);
  const used = usedOn(ctx, posts, lang, platform, day, kind);
  if (used >= cap) return `cap: ${platform} ${kind} ${used}/${cap} on ${day}`;
  if (pc.hard_daily != null) {
    const all = usedOn(ctx, posts, lang, platform, day);
    if (all >= pc.hard_daily) return `cap: ${platform} hard limit ${all}/${pc.hard_daily} on ${day}`;
  }
  const group = pc.rolling_group ?? (pc.rolling_24h_max != null ? platform : null);
  if (group && t != null) {
    const max = ctx.pcfg.platforms[group].rolling_24h_max;
    const n = rollingCount(ctx, posts, lang, group, t);
    if (n >= max) return `cap: ${group} rolling 24 h ${n}/${max}`;
  }
  return null;
}

/** Remaining capacity per kind for one account and day (for the plan summary and the report). */
export async function capacity(ctx, posts, lang, platform, day) {
  const out = {};
  for (const kind of Object.keys(ctx.pcfg.platforms[platform].kinds)) {
    const cap = await capFor(ctx, lang, platform, kind, day);
    out[kind] = { cap, used: usedOn(ctx, posts, lang, platform, day, kind) };
  }
  return out;
}
