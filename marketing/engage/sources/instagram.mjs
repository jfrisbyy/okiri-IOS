// Instagram posts by other accounts, through the official Instagram Graph API hashtag search only:
//   GET {graph_base}/ig_hashtag_search?user_id=<ig-user-id>&q=<hashtag>         -> hashtag id
//   GET {graph_base}/<hashtag-id>/top_media|recent_media?user_id=...&fields=...  -> media
// Read-only. The API cannot comment on other accounts' media, and nothing here tries: the owner
// comments by hand. Every hashtag query goes through the 30-unique-hashtags-per-7-days budget
// (engage/budget.mjs), in dry runs too. Hashtag ids are cached (store doc engage/hashtag-ids).
//
// Modes: dry-run reads engage/fixtures/instagram.json (English captions, example.invalid links) and
// never touches the network (ideas/http.mjs refuses). Live calls happen only when the token env var
// (engage.sources.instagram.token_env) and the account's ig_user_id (languages/<code>.json
// accounts.instagram.ig_user_id) are both set; otherwise the source reports "not configured".
// Hashtag media carry no author, so a caption is the only signal for the minor check.

import fs from "node:fs";
import path from "node:path";
import { loadBudget, saveBudget, normTag } from "../budget.mjs";
import { clamp01, httpsOrNull } from "./common.mjs";

const HOUR = 3_600_000;

export function hashtagsFor(c, lang, langCfg) {
  const name = String(langCfg?.name ?? lang).toLowerCase().replace(/[^a-z0-9]/g, "");
  const list = c.hashtags[lang] ?? c.hashtags._default;
  return list.map((t) => normTag(t.replaceAll("{name}", name)));
}

function getPath(obj, dotted) {
  return dotted.split(".").reduce((o, k) => (o == null ? o : o[k]), obj);
}

export function signalOf(media, now) {
  const likes = Number(media.like_count) || 0;
  const comments = Number(media.comments_count) || 0;
  const pop = clamp01(Math.log10(1 + likes + 2 * comments) / 5);
  const age = media.timestamp ? (now - Date.parse(media.timestamp)) / HOUR : 48;
  const fresh = age <= 24 ? 1 : age <= 72 ? 0.8 : 0.5;
  return Math.round(pop * fresh * 100) / 100;
}

export function mediaToPost(m, { lang, hashtag, edge, now, mock = false }) {
  const thumb = m.media_type === "VIDEO" ? null : httpsOrNull(m.media_url);
  return {
    source: "instagram", lang, platform: "instagram", url: m.permalink, open_url: m.permalink, link_kind: "post",
    thumbnail: thumb, title: null, text: m.caption ?? null, published_at: m.timestamp ?? null,
    signal: signalOf(m, now), hashtag, edge, media_id: m.id, media_type: m.media_type ?? null,
    metrics: { likes: Number(m.like_count) || 0, comments: Number(m.comments_count) || 0 }, mock,
  };
}

/** Dry-run media for one hashtag: fixture posts spread over the planned hashtags, deterministic. */
export function fixtureMedia(fixture, { lang, langCfg, hashtags, hashtag, edge, now }) {
  const idx = hashtags.indexOf(hashtag);
  const name = langCfg?.name ?? lang;
  return fixture.posts
    .map((p, i) => ({ p, i }))
    .filter(({ i }) => i % hashtags.length === idx)
    .filter(({ p }) => edge !== "recent_media" || p.age_hours <= 24)
    .map(({ p, i }) => ({
      id: `${lang}-fx${i + 1}`,
      caption: p.caption == null ? null : p.caption.replaceAll("{name}", name),
      media_type: p.media_type ?? "VIDEO", media_url: null,
      permalink: `https://example.invalid/instagram/p/${lang}-fx${i + 1}/`,
      timestamp: new Date(now - p.age_hours * HOUR).toISOString(),
      like_count: p.likes ?? 0, comments_count: p.comments ?? 0,
    }));
}

export default {
  name: "instagram",
  async find(ctx, { lang, langCfg }) {
    const c = ctx.cfg.sources.instagram;
    const budget = await loadBudget(ctx.store, lang, c.budget, ctx.now);
    const live = ctx.mode === "live";
    const userId = getPath(langCfg ?? {}, c.user_id_key);
    if (live && (!ctx.env[c.token_env] || !userId)) {
      return { posts: [], note: `not configured: needs ${c.token_env} and languages/${lang}.json ${c.user_id_key}; no call made`, budget: budget.summary() };
    }
    const all = hashtagsFor(c, lang, langCfg);
    const plan = budget.plan(all, c.hashtags_per_run);
    const fixture = live ? null : JSON.parse(fs.readFileSync(path.resolve(ctx.marketingDir, c.fixture), "utf8"));
    const ids = (await ctx.store.getDoc("engage/hashtag-ids")) ?? {};
    const byId = new Map();
    const errors = [];
    try {
      for (const tag of plan.hashtags) {
        try {
          let id = ids[tag] ?? null;
          if (!id) {
            budget.record(tag, "search");
            if (live) {
              const r = await ctx.http.getJson(`${c.graph_base}/ig_hashtag_search`, { params: { user_id: userId, q: tag }, tokenEnv: c.token_env });
              id = r?.data?.[0]?.id ?? null;
            } else id = `fixture-${tag}`;
            if (!id) { errors.push({ hashtag: tag, error: "no such hashtag" }); continue; }
            if (live) ids[tag] = id;
          }
          for (const edge of c.edges) {
            budget.record(tag, edge);
            const media = live
              ? (await ctx.http.getJson(`${c.graph_base}/${id}/${edge}`, { params: { user_id: userId, fields: c.fields, limit: c.per_edge_limit }, tokenEnv: c.token_env }))?.data ?? []
              : fixtureMedia(fixture, { lang, langCfg, hashtags: plan.hashtags, hashtag: tag, edge, now: ctx.now });
            for (const m of media) {
              if (!m?.permalink || byId.has(m.id)) continue;
              byId.set(m.id, mediaToPost(m, { lang, hashtag: tag, edge, now: ctx.now, mock: !live }));
            }
          }
        } catch (err) {
          errors.push({ hashtag: tag, error: err.message });
        }
      }
    } finally {
      await saveBudget(ctx.store, budget);
      if (live) await ctx.store.setDoc("engage/hashtag-ids", ids);
    }
    return {
      posts: [...byId.values()], errors,
      hashtags: plan.hashtags, refused_by_budget: plan.refused, budget: budget.summary(),
      note: `${byId.size} post(s) from ${plan.hashtags.length} hashtag(s)${live ? "" : " (dry-run fixture)"}`,
    };
  },
};
