// The target picker: from the day's raw posts (owner-pasted links, Instagram hashtag media, Scout
// finds), the 15-25 posts per account worth a comment, with the category mix from config.
//
// 1. de-duplicate (pasted > instagram > scout) and drop posts already targeted (seen list);
// 2. safety skips, never commented on: possible minors (when unsure, skip), sensitive or tragic
//    topics, politics, pile-ons on a person (keywords or a ratio'd post), no text to judge, too old;
// 3. category: complaint | meme | viral_clip | learner_win (English keywords, hashtags, source hints);
// 4. rank with the engage taste model (ideas/taste.mjs), blended with the post's own signal;
// 5. fill the mix quota (largest remainder), pasted links first, Scout leads capped; the rest of the
//    best posts become the reserve used when a primary target's drafts all fail the checker.
// Nothing here is language-specific; all keywords are English and live in config.

import { shortHash } from "../ideas/card.mjs";
import { postKey } from "./sources/common.mjs";
import { firstMatch, hits, removePhrases } from "./text.mjs";

export const CATEGORIES = ["complaint", "meme", "viral_clip", "learner_win"];
const HOUR = 3_600_000;

export function targetId(post) {
  return `${post.lang}-${post.source}-${shortHash(postKey(post))}`;
}

/** Union of the sensitivity keyword lists named in engage.safety.use_sensitivity_keywords. */
export function sensitivityKeywords(allCfg) {
  const out = {};
  for (const where of allCfg.engage.safety.use_sensitivity_keywords ?? []) {
    const kw = where.split(".").reduce((o, k) => o?.[k], allCfg)?.keywords ?? {};
    for (const [topic, words] of Object.entries(kw)) out[topic] = [...new Set([...(out[topic] ?? []), ...words])];
  }
  return out;
}

function textOf(post) {
  return [post.title, post.text].filter(Boolean).join(" \n ");
}

/** Why a post must not get a comment, or null. Returns {reason, detail}. */
export function safetySkip(post, { cfg, sensitive, now }) {
  const s = cfg.safety;
  const raw = textOf(post);
  if (!raw.trim()) return { reason: "no_text", detail: "nothing to judge the post by: when unsure, skip" };
  const ageRef = post.published_at ? Date.parse(post.published_at) : null;
  if (!post.owner_pasted && post.link_kind !== "search" && ageRef && now - ageRef > s.max_age_hours * HOUR) return { reason: "stale", detail: `older than ${s.max_age_hours} h` };
  if (post.author_hint?.minor === true || (post.sensitivity ?? []).includes("minors")) return { reason: "minor", detail: "flagged as possibly under 18" };
  const strong = firstMatch(raw, s.minor.strong);
  if (strong) return { reason: "minor", detail: `possible minor: "${strong.match}"` };
  const weak = firstMatch(raw, s.minor.weak);
  const present = firstMatch(raw, s.minor.present_cues);
  if (weak && present) return { reason: "minor", detail: `possible minor (school now): "${weak.match}" + "${present.match}"` };
  const flagged = (post.sensitivity ?? []).filter((f) => f !== "minors");
  if (flagged.length) return { reason: "sensitive", detail: `Scout flagged: ${flagged.join(", ")}` };
  const pol = hits(raw, s.political, { max: 1 });
  if (pol.length) return { reason: "political", detail: `political: ${pol[0]}` };
  const cleaned = removePhrases(raw, s.slang_exceptions);
  for (const [topic, words] of Object.entries(sensitive)) {
    const h = hits(cleaned, words, { max: 1 });
    if (h.length) return { reason: topic === "politics" ? "political" : topic === "minors" ? "minor" : "sensitive", detail: `${topic}: ${h[0]}` };
  }
  const pile = firstMatch(raw, s.pile_on.keywords, { prefix: true });
  if (pile) return { reason: "pile_on", detail: `would pile on a person: "${pile.match}"` };
  const m = post.metrics;
  if (m && m.comments >= s.pile_on.ratio_min_comments && m.comments >= s.pile_on.ratio_comments_per_like * Math.max(1, m.likes)) {
    return { reason: "pile_on", detail: `ratio'd post (${m.comments} comments, ${m.likes} likes)` };
  }
  return null;
}

/** {category, evidence[]} or null when the post is not relevant. */
export function classify(post, cfg) {
  if (post.category_hint && CATEGORIES.includes(post.category_hint)) return { category: post.category_hint, evidence: [post.lead ? "Scout clip in the target language" : post.owner_pasted ? "owner's category" : "source"] };
  const raw = textOf(post);
  let best = null;
  for (const c of CATEGORIES) {
    const def = cfg.categories[c];
    const kw = hits(raw, def.keywords, { prefix: true });
    const tag = post.hashtag && def.hashtags.includes(post.hashtag) ? [`#${post.hashtag}`] : [];
    const score = kw.length + tag.length * 0.5;
    if (score > 0 && (!best || score > best.score)) best = { category: c, score, evidence: [...tag, ...kw.map((k) => `"${k.trim()}"`)] };
  }
  if (!best && asksForAppRecs(post, cfg)) return { category: "complaint", evidence: ["asks for app recommendations"] };
  return best ? { category: best.category, evidence: best.evidence.slice(0, 3) } : null;
}

export function asksForAppRecs(post, cfg) {
  return hits(textOf(post), cfg.app_recs.keywords, { prefix: true, max: 1 }).length > 0;
}

function signalBin(x) {
  return x < 0.33 ? "low" : x < 0.66 ? "mid" : "high";
}

/** One-hot features of a target for the engage target model. */
export function targetFeatures(t) {
  return [
    "bias", `category:${t.category}`, `source:${t.source}`, `platform:${t.platform}`, `link:${t.link_kind}`,
    `signal:${signalBin(t.signal ?? 0.5)}`, `recs:${t.asks_for_app_recs ? "yes" : "no"}`, `lang:${t.lang}`,
    ...(t.hashtag ? [`hashtag:${t.hashtag}`] : []),
  ];
}

/** {score 0-100, explain} like the idea board: alpha blends the model with the post's signal. */
export function scoreTarget(model, t) {
  const f = targetFeatures(t);
  const p = model.predictFeatures(f);
  const a = model.alpha();
  const explain = f.filter((x) => x !== "bias").map((x) => ({ feature: x, weight: Math.round((model.w[x] ?? 0) * 1000) / 1000 })).filter((e) => e.weight !== 0).sort((x, y) => Math.abs(y.weight) - Math.abs(x.weight)).slice(0, 3);
  return { score: Math.round(100 * (a * p + (1 - a) * (t.signal ?? 0.5))), explain, features: f };
}

function quotas(n, mix) {
  const raw = CATEGORIES.map((c) => ({ c, x: n * (mix[c] ?? 0) }));
  const q = Object.fromEntries(raw.map((r) => [r.c, Math.floor(r.x)]));
  let left = n - Object.values(q).reduce((a, b) => a + b, 0);
  for (const r of raw.sort((a, b) => (b.x - Math.floor(b.x)) - (a.x - Math.floor(a.x)))) {
    if (left <= 0) break;
    q[r.c] += 1;
    left -= 1;
  }
  return q;
}

function whyLines(t, cls) {
  const out = [];
  if (t.owner_pasted) out.push("you pasted this link");
  if (t.source === "instagram") out.push(`Instagram #${t.hashtag} (${t.edge === "recent_media" ? "recent" : "top"} post, ${t.metrics?.likes ?? 0} likes, ${t.metrics?.comments ?? 0} comments)`);
  if (t.source === "scout") out.push(t.link_kind === "search" ? `Scout ${t.scout} clip found off-platform: find the original post on TikTok first` : `Scout ${t.scout} find`);
  out.push(`${t.category.replace("_", " ")}: ${cls.evidence.join(", ")}`);
  if (t.asks_for_app_recs) out.push("asks for app recommendations (the only place a comment may name the app)");
  if (t.score_explain?.length) out.push(`taste: ${t.score_explain.map((e) => `${e.feature} ${e.weight > 0 ? "+" : ""}${e.weight}`).join(", ")}`);
  return out;
}

/**
 * posts: raw posts from every source for one language. Returns {primary, reserve, skipped,
 * skipped_counts, quota, candidates}.
 */
export function pickTargets(posts, { cfg, allCfg, lang, model, seen = new Set(), now }) {
  const sensitive = sensitivityKeywords(allCfg);
  const order = { pasted: 0, instagram: 1, scout: 2 };
  const byKey = new Map();
  for (const p of [...posts].sort((a, b) => (order[a.source] ?? 9) - (order[b.source] ?? 9))) {
    const k = postKey(p);
    if (!byKey.has(k)) byKey.set(k, p);
  }
  const skipped = [];
  const pool = [];
  for (const p of byKey.values()) {
    const id = targetId(p);
    if (seen.has(postKey(p))) { skipped.push({ id, url: p.url, reason: "seen", detail: "already targeted on an earlier day" }); continue; }
    const s = safetySkip(p, { cfg, sensitive, now });
    if (s) { skipped.push({ id, url: p.url, ...s }); continue; }
    const cls = classify(p, cfg);
    if (!cls) { skipped.push({ id, url: p.url, reason: "not_relevant", detail: "no category matched" }); continue; }
    const t = { ...p, id, lang, category: cls.category, asks_for_app_recs: asksForAppRecs(p, cfg) };
    const sc = scoreTarget(model, t);
    t.score = sc.score;
    t.score_explain = sc.explain;
    t.features = sc.features;
    t.why = whyLines(t, cls);
    pool.push(t);
  }
  const per = cfg.per_day;
  const n = Math.min(per.target, pool.length);
  const q = quotas(n, cfg.mix);
  const leadCap = Math.floor(n * cfg.sources.scout.max_lead_share);
  const byScore = (a, b) => b.score - a.score || a.id.localeCompare(b.id);
  const taken = new Set();
  const primary = [];
  let leads = 0;
  const take = (t) => { taken.add(t.id); primary.push(t); if (t.link_kind === "search") leads += 1; };
  const ok = (t) => !taken.has(t.id) && (t.link_kind !== "search" || leads < leadCap);
  for (const t of pool.filter((x) => x.owner_pasted).sort(byScore)) if (primary.length < n) take(t);
  const filled = Object.fromEntries(CATEGORIES.map((c) => [c, primary.filter((t) => t.category === c).length]));
  for (const c of CATEGORIES) {
    for (const t of pool.filter((x) => x.category === c).sort(byScore)) {
      if (filled[c] >= q[c] || primary.length >= n) break;
      if (!ok(t)) continue;
      take(t);
      filled[c] += 1;
    }
  }
  for (const t of [...pool].sort(byScore)) if (primary.length < n && ok(t)) take(t);
  const reserve = pool.filter((t) => !taken.has(t.id) && t.link_kind !== "search").sort(byScore).slice(0, per.reserve);
  primary.forEach((t, i) => { t.rank = i + 1; });
  reserve.forEach((t, i) => { t.rank = n + i + 1; t.reserve = true; });
  const counts = {};
  for (const s of skipped) counts[s.reason] = (counts[s.reason] ?? 0) + 1;
  return { primary, reserve, skipped, skipped_counts: counts, quota: q, candidates: byKey.size, pool: pool.length };
}

