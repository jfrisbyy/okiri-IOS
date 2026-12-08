// Slot planning: when each approved post goes out.
//   - each account's best times first (learned: store doc analytics/best_times; else config defaults),
//     then an even grid across the posting window; Pinterest pins and trial Reels use the even grid
//     ("spread out")
//   - a deterministic jitter of a few minutes so no account posts on the same minute every day
//   - a minimum gap between two posts of the same account (shorter between trial Reels)
//   - staggering: posts of different accounts on the same platform keep cross_account_gap_min apart
//     (relaxed to 1 minute only when the day is too full, so two accounts never post on the same minute)
//   - never sooner than now + lead_min

import { hash, hhmm, localToUtc, timezoneFor, kindFor, PLATFORMS } from "./config.mjs";

function apiPlatform(ctx, platform) {
  return ctx.pcfg.platforms[platform].api_platform;
}

export async function bestTimes(ctx, lang, platform) {
  const doc = await ctx.store.getDoc(ctx.pcfg.schedule.best_times_doc);
  const learned = doc?.languages?.[lang.lang]?.[platform];
  const list = learned?.length ? learned : ctx.pcfg.schedule.best_times[platform] ?? [];
  return list.map(hhmm);
}

/** Candidate local minutes for one account and kind, in preference order. */
export async function slotCandidates(ctx, lang, platform, kind, day, cap) {
  const s = ctx.pcfg.schedule;
  const [ws, we] = s.window.map(hhmm);
  const spread = ctx.pcfg.platforms[platform].spread || kind === "trial_reel";
  const best = spread ? [] : (await bestTimes(ctx, lang, platform)).filter((m) => m >= ws && m <= we);
  const n = Math.max(cap, 1);
  const grid = [];
  for (let i = 0; i < Math.max(n, spread ? n : 8); i++) grid.push(Math.round(ws + ((i + 0.5) * (we - ws)) / Math.max(n, spread ? n : 8)));
  const out = [];
  [...best, ...grid].forEach((m, i) => {
    const j = (parseInt(hash(`${day}|${lang.lang}|${platform}|${i}`), 16) % (2 * s.jitter_min + 1)) - s.jitter_min;
    out.push(Math.min(we, Math.max(ws, m + j)));
  });
  return [...new Set(out)];
}

function conflicts(ctx, occupied, cand, crossGap) {
  const s = ctx.pcfg.schedule;
  for (const o of occupied) {
    if (o.api !== cand.api) continue;
    const dt = Math.abs(o.t - cand.t) / 60_000;
    if (o.lang === cand.lang) {
      const trials = (o.kind === "trial_reel") + (cand.kind === "trial_reel");
      // trial Reels reach non-followers only: they keep their own (shorter) gap, and only avoid
      // the exact minute of a main-feed post
      const gap = trials === 2 ? s.trial_min_gap_min : trials === 1 ? 1 : s.min_gap_same_account_min;
      if (dt < gap) return true;
    } else if (dt < crossGap) return true;
  }
  return false;
}

/**
 * Picks a UTC time for one post, or null when the day has no room left.
 * occupied: [{t, lang, api, kind}] of everything already scheduled (all accounts); it is updated.
 */
export async function assignSlot(ctx, occupied, lang, platform, format, day, cap) {
  const s = ctx.pcfg.schedule;
  const tz = timezoneFor(ctx.pcfg, lang);
  const kind = kindFor(platform, format);
  const [, we] = s.window.map(hhmm);
  const earliest = ctx.now + s.lead_min * 60_000;
  const cands = await slotCandidates(ctx, lang, platform, kind, day, cap);
  // prefer each candidate slot (small shifts only), then wider shifts, then the relaxed cross-account gap
  for (const [crossGap, maxShift] of [[s.cross_account_gap_min, s.jitter_min + 3], [s.cross_account_gap_min, 90], [1, 90]]) {
    for (const m0 of cands) {
      for (let d = 0; d <= maxShift && m0 + d <= we; d++) {
        const t = localToUtc(day, m0 + d, tz);
        if (t < earliest) continue;
        const cand = { t, lang: lang.lang, api: apiPlatform(ctx, platform), kind };
        if (!conflicts(ctx, occupied, cand, crossGap)) {
          occupied.push(cand);
          return t;
        }
      }
    }
  }
  return null;
}

/** The occupied list from existing posts (scheduled or published) around a day. */
export function occupiedFrom(ctx, posts) {
  return posts.filter((p) => p.scheduled_at && !["failed", "cancelled", "blocked"].includes(p.status))
    .map((p) => ({ t: Date.parse(p.scheduled_at), lang: p.lang, api: ctx.pcfg.platforms[p.platform].api_platform, kind: p.kind }));
}

export function platformOrder(p) {
  return PLATFORMS.indexOf(p);
}
