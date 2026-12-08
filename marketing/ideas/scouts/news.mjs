// News through the app backend's news search (read-only HTTP; NewsAPI-shaped answer
// {articles:[{source:{name}, title, description, url, urlToImage, publishedAt}]}).
// Target-language queries come only from languages/<code>.json ideas.news_queries (authored and
// reviewed per language); English queries from config give the English-source adaptation mode.
// News is never auto-filled and expires in 24-48 h.
import { capFinds, mockFinds } from "./common.mjs";

const DEFAULTS = { type: "news", rights_tier: "clip_commentary", audio: { third_party: "speech", music: "none" } };

export default {
  name: "news",
  network: true,
  async find(ctx) {
    const c = ctx.cfg.scouts.news;
    if (ctx.mode !== "live") {
      return mockFinds(ctx, "news", { ...DEFAULTS, outlet: "[mock outlet]" }, (i) => ({
        source_language: i === 1 ? "en" : ctx.lang,
        published_at: new Date(ctx.now - (i + 1) * 3 * 3_600_000).toISOString(),
        summary_en: i === 0 ? "[mock] election result explained simply" : `[mock] culture story ${i + 1}`,
      }));
    }
    const url = ctx.env[c.url_env];
    if (!url) throw new Error(`env ${c.url_env} is not set (news search URL)`);
    const runs = [
      ...(ctx.langCfg.ideas?.news_queries ?? []).map((q) => ({ q, language: ctx.lang })),
      ...c.en_queries.map((q) => ({ q, language: "en" })),
    ];
    const finds = [];
    for (const r of runs) {
      const data = await ctx.http.getJson(url, { params: { q: r.q, language: r.language, sortBy: "publishedAt", pageSize: c.page_size }, tokenEnv: c.token_env });
      for (const a of data?.articles ?? []) {
        if (!a?.url || !a?.title) continue;
        finds.push({
          scout: "news", lang: ctx.lang, type: "news", source_language: r.language,
          source: { url: a.url, thumbnail: a.urlToImage ?? null, title: a.title, outlet: a.source?.name ?? null, published_at: a.publishedAt ?? null, credit: a.source?.name ? `Image: ${a.source.name}` : null },
          signal: 0.6, rights_tier: DEFAULTS.rights_tier, audio: DEFAULTS.audio,
          summary_en: r.language === "en" ? [a.title, a.description].filter(Boolean).join(". ") : null,
        });
      }
    }
    return capFinds(finds, ctx);
  },
};
