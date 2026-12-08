// Promotion proposals (plan section 3: the top 2-3 posts per account, with a suggested budget; the
// owner approves every spend; nothing here spends money).
//
// Only promotable posts (docs/social-verification-and-promotion.md):
//   - the check report said promotable, the rights tier is one of checks.rights.promotable_tiers and the
//     type is not in checks.rights.never_promotable_types (song, news, dub, sports: third-party audio);
//   - music: original voice-over, no music, TikTok Commercial Music Library or Meta Sound Collection only
//     ("Reels can't use licensed music" when boosted; TikTok Promote needs original or commercial sound);
//     unknown music is not promotable;
//   - Instagram Boost: a Reel of at most 90 s, never shared to Facebook ("Reels that have already been
//     shared to Facebook can't be boosted"); carousels are feed posts and can be boosted;
//   - TikTok Promote: public videos only (photo posts are not proposed);
//   - the post is live and its account is not paused.
// Minimums: Meta $1/day (impressions); TikTok Promote has no published floor (about $3/day in practice);
// TikTok Ads Manager / Spark needs more than $20/day in one ad group, so it is only suggested when the
// whole day's budget can go to TikTok (alternate weeks).

import { iso } from "../publish/config.mjs";
import { loadAccounts } from "../publish/accounts.mjs";

export function promotionRules(ctx) {
  const r = ctx.cfg.checks?.rights ?? {};
  return {
    tiers: r.promotable_tiers ?? ["original", "licensed"],
    never: r.never_promotable_types ?? ["song", "news", "dub", "sports"],
    music: ctx.acfg.promotion.music_ok,
  };
}

/** {ok, reasons[]} for one joined row (or post record). */
export function promotability(ctx, row, accounts = null) {
  const rules = promotionRules(ctx);
  const pp = ctx.acfg.promotion.platforms;
  const reasons = [];
  if (!row.promotable) reasons.push("check report: not promotable");
  if (!rules.tiers.includes(row.rights_tier)) reasons.push(`rights tier ${row.rights_tier ?? "unknown"}`);
  if (rules.never.includes(row.type)) reasons.push(`type ${row.type} is organic-only (third-party audio)`);
  if (!rules.music.includes(row.music)) reasons.push(`music ${row.music ?? "unknown"} (needs original, none, Commercial Music Library or Sound Collection)`);
  const plat = row.platform === "instagram_trial" ? "instagram" : row.platform;
  if (plat === "instagram") {
    if (row.format === "video" && row.duration_s != null && row.duration_s > pp.instagram.max_duration_s) reasons.push(`Reel ${row.duration_s}s > ${pp.instagram.max_duration_s}s`);
    if (row.format === "video" && row.duration_s == null) reasons.push("duration unknown");
    if (pp.instagram.not_if_shared_to_facebook && row.shared_to_facebook) reasons.push("shared to Facebook (cannot be boosted)");
    if (row.platform === "instagram_trial") reasons.push("trial Reel: promote its grid post instead");
  } else if (plat === "tiktok") {
    if (row.format !== "video") reasons.push("TikTok Promote: videos only");
  } else reasons.push(`no promotion on ${row.platform}`);
  if (row.status && row.status !== "published") reasons.push(`post is ${row.status}`);
  if (accounts?.[`${row.lang}/${row.platform}`]?.status === "paused") reasons.push("account paused");
  return { ok: reasons.length === 0, reasons };
}

/**
 * Proposals for one week from scored rows of the last 7 days. Writes store doc analytics/promotion/<week>.
 * funnel: optional {lang: {installs, views}} to estimate cost per install; null -> unknown.
 */
export async function proposePromotions(ctx, week, rows, funnel = null) {
  const pc = ctx.acfg.promotion;
  const accounts = (await loadAccounts(ctx)).accounts;
  const since = ctx.now - 7 * 86_400_000;
  const recent = rows.filter((r) => Date.parse(r.published_at) >= since && r.score != null && ["tiktok", "instagram"].includes(r.platform));
  const excluded = [];
  const byAccount = new Map();
  for (const r of recent) {
    const p = promotability(ctx, r, accounts);
    if (!p.ok) { excluded.push({ post: r.post, lang: r.lang, platform: r.platform, type: r.type, reasons: p.reasons }); continue; }
    if (r.score < 1) continue; // only posts beating their account's median
    const k = `${r.lang}/${r.platform}`;
    if (!byAccount.has(k)) byAccount.set(k, []);
    byAccount.get(k).push(r);
  }
  const accountsRanked = [...byAccount].map(([k, rs]) => [k, rs.sort((a, b) => b.score - a.score).slice(0, pc.per_account_top)])
    .sort((a, b) => b[1][0].score - a[1][0].score).slice(0, pc.max_accounts);
  let left = pc.daily_budget_usd;
  const proposals = [];
  // first pass: each chosen account's best post; then the runners-up while budget remains
  for (let rank = 0; rank < pc.per_account_top; rank++) {
    for (const [, rs] of accountsRanked) {
      const r = rs[rank];
      if (!r) continue;
      const plat = pc.platforms[r.platform];
      const daily = Math.max(plat.min_daily_usd, plat.suggested_daily_usd);
      if (daily > left) continue;
      left -= daily;
      const fun = funnel?.[r.lang];
      const perView = fun && fun.views > 0 && fun.installs != null ? fun.installs / fun.views : null;
      const [cpmLo, cpmHi] = plat.cpm_usd;
      const impressions = [Math.round((daily / cpmHi) * 1000), Math.round((daily / cpmLo) * 1000)];
      const installsLow = perView ? perView * impressions[0] : 0;
      proposals.push({
        id: `${week}:${r.post}`, post: r.post, item_id: r.item_id, lang: r.lang, platform: r.platform, type: r.type, url: r.url,
        method: plat.method, daily_usd: daily, days: plat.days, total_usd: daily * plat.days, score: r.score, views: r.m.views,
        expected: {
          impressions_per_day: impressions,
          cpi_usd: installsLow > 0 ? +(daily / installsLow).toFixed(2) : null,
          note: perView ? "from last week's installs per organic view (rough)" : "cost per install unknown until App Store data is connected",
        },
        status: "proposed",
      });
    }
  }
  const tiktokTotal = proposals.filter((p) => p.platform === "tiktok").length;
  const spark = pc.daily_budget_usd > pc.platforms.tiktok.spark_min_ad_group_daily_usd && tiktokTotal > 0
    ? `Alternative for a TikTok week: one Spark Ads ad group above $${pc.platforms.tiktok.spark_min_ad_group_daily_usd}/day with the TikTok picks (no campaign budget set).`
    : null;
  const doc = {
    week, generated_at: iso(ctx.now), daily_budget_usd: pc.daily_budget_usd, proposed_daily_usd: pc.daily_budget_usd - left,
    proposals, excluded: excluded.slice(0, 50), spark_note: spark,
    pay_note: "Pay on the web (instagram.com / tiktok.com/promote): in-app payment adds about 30% on TikTok and Apple's fee on Instagram iOS.",
  };
  await ctx.store.setDoc(`analytics/promotion/${week}`, doc);
  return doc;
}
