// Famous sports moments: footage with target-language commentary, plus English calls to adapt
// (source_language "en": a famous English commentary moment, then how the target language's
// commentators would say it). The catalogue holds English descriptions only.
import fs from "node:fs";
import { resolvePath } from "../config.mjs";
import { capFinds, dailymotionSearch, mockFinds, signalFromViews } from "./common.mjs";
import { rotate } from "./dubs.mjs";

const DEFAULTS = { type: "sports", rights_tier: "clip_commentary", audio: { third_party: "speech", music: "none" } };

export default {
  name: "sports",
  network: true,
  async find(ctx) {
    const c = ctx.cfg.scouts.sports;
    if (ctx.mode !== "live") return mockFinds(ctx, "sports", DEFAULTS, (i) => ({ source_language: i % 2 === 1 ? "en" : ctx.lang }));
    const catalog = JSON.parse(fs.readFileSync(resolvePath(c.catalog, ctx.lang, ctx.marketingDir), "utf8"));
    const finds = [];
    for (const m of rotate(catalog.moments.filter((m) => !m.langs || m.langs.includes(ctx.lang)), ctx.day)) {
      if (finds.length >= ctx.cfg.scouts.per_scout_max) break;
      const modes = m.english_call ? [ctx.lang, "en"] : [ctx.lang];
      for (const srcLang of modes) {
        const hits = await dailymotionSearch(ctx.http, c.api, { search: m.search_en, language: srcLang, limit: 1 });
        for (const h of hits) {
          finds.push({
            scout: "sports", lang: ctx.lang, type: "sports", source_language: srcLang, key: `sports:${m.id}:${srcLang}`,
            source: { url: h.url, thumbnail: h.thumbnail, title: h.title, outlet: "Dailymotion", published_at: h.published_at, credit: null },
            signal: signalFromViews(h.views), rights_tier: DEFAULTS.rights_tier, audio: DEFAULTS.audio, summary_en: m.moment,
          });
        }
      }
    }
    return capFinds(finds, ctx);
  },
};
