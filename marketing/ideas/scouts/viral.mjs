// Viral clips in the target language, plus the English-source mode: famous English clips whose
// key line is adapted (source_language "en"; see .claude/skills/social-viral).
import { capFinds, dailymotionSearch, mockFinds, signalFromViews } from "./common.mjs";

const DEFAULTS = { type: "viral", rights_tier: "clip_commentary", audio: { third_party: "speech", music: "none" } };

export default {
  name: "viral",
  network: true,
  async find(ctx) {
    const c = ctx.cfg.scouts.viral;
    if (ctx.mode !== "live") {
      return mockFinds(ctx, "viral", DEFAULTS, (i) => ({
        source_language: i % 4 === 3 ? "en" : ctx.lang,
        published_at: i % 2 === 0 ? new Date(ctx.now - 86_400_000).toISOString() : "2013-03-06T00:00:00Z",
      }));
    }
    const finds = [];
    const enCount = Math.round(ctx.cfg.scouts.per_scout_max * c.en_source_share);
    const target = await dailymotionSearch(ctx.http, c.api, { language: ctx.lang, sort: "trending", limit: ctx.cfg.scouts.per_scout_max - enCount });
    for (const h of target) finds.push(hitToFind(ctx, h, ctx.lang));
    for (const q of c.en_queries) {
      if (finds.filter((f) => f.source_language === "en").length >= enCount) break;
      const hits = await dailymotionSearch(ctx.http, c.api, { search: q, language: "en", sort: "visited", limit: 3 });
      for (const h of hits) finds.push(hitToFind(ctx, h, "en"));
    }
    return capFinds(finds, ctx);
  },
};

function hitToFind(ctx, h, srcLang) {
  return {
    scout: "viral", lang: ctx.lang, type: "viral", source_language: srcLang,
    source: { url: h.url, thumbnail: h.thumbnail, title: h.title, outlet: "Dailymotion", published_at: h.published_at, credit: null },
    signal: signalFromViews(h.views), rights_tier: DEFAULTS.rights_tier, audio: DEFAULTS.audio,
    summary_en: srcLang === "en" ? h.title : null,
  };
}
