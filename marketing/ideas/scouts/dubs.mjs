// Film dubs: a famous film scene in the target language's dub. Titles come from the
// language-neutral catalogue (English titles); the search filters by the target language.
import fs from "node:fs";
import { resolvePath } from "../config.mjs";
import { capFinds, dailymotionSearch, mockFinds, signalFromViews } from "./common.mjs";

const DEFAULTS = { type: "dub", rights_tier: "clip_commentary", audio: { third_party: "speech", music: "none" } };

export default {
  name: "dubs",
  network: true,
  async find(ctx) {
    const c = ctx.cfg.scouts.dubs;
    if (ctx.mode !== "live") return mockFinds(ctx, "dubs", DEFAULTS);
    const catalog = JSON.parse(fs.readFileSync(resolvePath(c.catalog, ctx.lang, ctx.marketingDir), "utf8"));
    const finds = [];
    for (const film of rotate(catalog.films, ctx.day)) {
      if (finds.length >= ctx.cfg.scouts.per_scout_max) break;
      const hits = await dailymotionSearch(ctx.http, c.api, { search: `${film.title} ${ctx.langCfg.name ?? ""}`.trim(), language: ctx.lang, limit: 2 });
      for (const h of hits.slice(0, 1)) {
        finds.push({
          scout: "dubs", lang: ctx.lang, type: "dub", source_language: ctx.lang,
          source: { url: h.url, thumbnail: h.thumbnail, title: h.title, outlet: "Dailymotion", published_at: h.published_at, credit: `Film: ${film.title} (${film.year})` },
          signal: signalFromViews(h.views), rights_tier: DEFAULTS.rights_tier, audio: DEFAULTS.audio,
          summary_en: `${film.title} (${film.year}), dubbed scene`,
        });
      }
    }
    return capFinds(finds, ctx);
  },
};

/** Start the catalogue at a different film each day so runs do not repeat the same searches. */
export function rotate(list, day) {
  if (!list?.length) return [];
  const k = Number(day.replaceAll("-", "")) % list.length;
  return [...list.slice(k), ...list.slice(0, k)];
}
