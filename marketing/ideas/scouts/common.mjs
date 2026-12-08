// Shared helpers for scouts: the deterministic mock, the Dailymotion search used by several
// live scouts (free, no key, read-only), and small utilities.
//
// A find is the raw thing a scout returns, before pitching:
//   { scout, lang, type, source_language, key?, source: {url, thumbnail, title, outlet, published_at, credit},
//     signal 0..1, rights_tier, audio: {third_party, music}, summary_en?, freshness?, expires_at?, pitch?, mock? }
// Mock finds carry English placeholders only: never target-language text.

import { shortHash, clamp01 } from "../card.mjs";

export function seeded(...parts) {
  return parseInt(shortHash(parts.join("|")).slice(0, 8), 16) / 0xffffffff;
}

export function signalFromViews(views) {
  return clamp01(Math.log10(1 + Math.max(0, Number(views) || 0)) / 7);
}

/**
 * Deterministic synthetic finds for dry-run. `shape(i)` returns per-find overrides.
 */
export function mockFinds(ctx, scoutName, defaults, shape = () => ({})) {
  const n = ctx.cfg.scouts.mock_per_scout;
  const out = [];
  for (let i = 0; i < n; i++) {
    const s = seeded(scoutName, ctx.lang, ctx.day, i);
    const { published_at = null, summary_en = null, ...extra } = shape(i, s);
    const srcLang = extra.source_language ?? ctx.lang;
    out.push({
      scout: scoutName,
      lang: ctx.lang,
      type: defaults.type,
      source_language: srcLang,
      source: {
        url: `https://example.invalid/mock/${scoutName}/${ctx.lang}/${ctx.day}/${i}`,
        thumbnail: null,
        title: `[mock] ${scoutName} find ${i + 1} (${ctx.lang}${srcLang !== ctx.lang ? ", English source" : ""})`,
        outlet: defaults.outlet ?? null,
        published_at,
        credit: defaults.credit ?? null,
      },
      signal: Math.round(s * 100) / 100,
      rights_tier: defaults.rights_tier,
      audio: defaults.audio,
      summary_en: summary_en ?? `[mock] ${scoutName} idea ${i + 1}`,
      mock: true,
      ...extra,
      source_language: srcLang,
    });
  }
  return out;
}

const DM_FIELDS = "id,title,url,thumbnail_360_url,created_time,views_total,duration";

/** Dailymotion public search (no key). Returns normalised hits. */
export async function dailymotionSearch(http, api, { search, language, sort = "relevance", limit = 10 }) {
  const data = await http.getJson(api, { params: { search, languages: language, sort, limit, fields: DM_FIELDS } });
  return (data?.list ?? []).map((v) => ({
    url: v.url ?? `https://www.dailymotion.com/video/${v.id}`,
    thumbnail: v.thumbnail_360_url ?? null,
    title: v.title ?? null,
    published_at: v.created_time ? new Date(v.created_time * 1000).toISOString() : null,
    views: v.views_total ?? 0,
    duration: v.duration ?? null,
  }));
}

export function capFinds(finds, ctx) {
  return finds.slice(0, ctx.cfg.scouts.per_scout_max);
}
