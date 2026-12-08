// Tuning from analytics, within limits:
//   trialCapacity  next days' trial Reels per Instagram account: start at 10, step up by 5 to at most
//                  35 while enough ideas produce clear winners and the account is healthy; step down
//                  when almost nothing wins. Store doc analytics/trial_capacity (the publisher's cap).
//   bestTimes      each account's best local posting hours from its own scores. Store doc
//                  analytics/best_times (the planner prefers them over the config defaults).

import { iso, localMinutes, fmtHhmm } from "../publish/config.mjs";
import { loadAccounts } from "../publish/accounts.mjs";
import { scoredRows, mean } from "./metrics.mjs";
import { WINNERS } from "./winners.mjs";

export const TRIAL_CAPACITY = "analytics/trial_capacity";
export const BEST_TIMES = "analytics/best_times";

export async function trialCapacity(ctx) {
  const t = ctx.acfg.trial_capacity;
  const since = ctx.now - t.window_days * 86_400_000;
  const prev = (await ctx.store.getDoc(TRIAL_CAPACITY)) ?? { languages: {} };
  const winners = (await ctx.store.getDoc(WINNERS))?.ideas ?? {};
  const posts = (await ctx.store.all("publisher/posts")).filter((p) => p.platform === "instagram_trial" && p.status === "published" && Date.parse(p.published_at) >= since);
  const accounts = (await loadAccounts(ctx)).accounts;
  const alerts = (await ctx.store.readLog("guard/alerts")).filter((a) => Date.parse(a.at) >= since);
  const out = { updated: iso(ctx.now), languages: {} };
  for (const code of Object.keys(ctx.langs)) {
    const cur = prev.languages[code]?.cap ?? t.start;
    const mine = posts.filter((p) => p.lang === code);
    const decided = Object.values(winners).filter((e) => e.lang === code && Date.parse(e.decided_at) >= since);
    const rate = decided.length ? decided.filter((e) => e.winner).length / decided.length : 0;
    const paused = ["instagram", "instagram_trial"].some((p) => accounts[`${code}/${p}`]?.status === "paused");
    const trouble = alerts.some((a) => a.lang === code && ["instagram", "instagram_trial"].includes(a.platform) && a.severity === "critical");
    let cap = cur;
    let reason;
    if (paused || trouble) reason = "hold: Instagram account paused or alerted this week";
    else if (mine.length < t.min_trials) reason = `hold: ${mine.length} trial Reels in ${t.window_days} days (< ${t.min_trials})`;
    else if (rate >= t.winner_rate_up) { cap = Math.min(t.max, cur + t.step); reason = `up: ${(rate * 100).toFixed(0)}% of tested ideas found a clear winner`; }
    else if (rate <= t.winner_rate_down) { cap = Math.max(t.min, cur - t.step); reason = `down: ${(rate * 100).toFixed(0)}% clear winners`; }
    else reason = `hold: ${(rate * 100).toFixed(0)}% clear winners`;
    out.languages[code] = { cap, prev: cur, trials: mine.length, ideas_decided: decided.length, winner_rate: +rate.toFixed(3), reason };
  }
  await ctx.store.setDoc(TRIAL_CAPACITY, out);
  return out;
}

export async function bestTimes(ctx, rows = null) {
  const b = ctx.acfg.best_times;
  rows ??= await scoredRows(ctx);
  const since = ctx.now - b.window_days * 86_400_000;
  const out = { updated: iso(ctx.now), languages: {} };
  const groups = new Map();
  for (const r of rows) {
    if (r.score == null || Date.parse(r.published_at) < since || r.platform === "instagram_trial" || r.platform === "pinterest") continue;
    const k = `${r.lang}|${r.platform}`;
    if (!groups.has(k)) groups.set(k, new Map());
    const hour = Math.floor(localMinutes(Date.parse(r.published_at), r.timezone) / 60);
    const g = groups.get(k);
    if (!g.has(hour)) g.set(hour, []);
    g.get(hour).push(r.score);
  }
  for (const [k, hours] of groups) {
    const [lang, platform] = k.split("|");
    const ranked = [...hours].filter(([, s]) => s.length >= b.min_posts_per_hour).map(([h, s]) => [h, mean(s)]).sort((a, c) => c[1] - a[1]).slice(0, b.top_n);
    if (!ranked.length) continue;
    out.languages[lang] ??= {};
    out.languages[lang][platform] = ranked.map(([h]) => fmtHhmm(h * 60));
  }
  await ctx.store.setDoc(BEST_TIMES, out);
  return out;
}
