// Reuses what the Scout already found (marketing/ideas state: idea cards and pending finds). No new
// network calls. A find whose link is a TikTok or Instagram post is a direct target. A target-language
// clip the Scout found elsewhere (the viral scout searches Dailymotion) becomes a lead: the owner taps
// a TikTok search link and finds the original post by hand, then comments there (or skips it).

import { platformOf } from "./common.mjs";
import { normaliseUrl } from "../../ideas/card.mjs";

export default {
  name: "scout",
  async find(ctx, { lang }) {
    const c = ctx.cfg.sources.scout;
    if (!ctx.ideasStore) return { posts: [], note: "no ideas state to read" };
    const rows = [...(await ctx.ideasStore.all("ideas")), ...(await ctx.ideasStore.all("finds"))];
    const seen = new Set();
    const posts = [];
    let leads = 0;
    for (const r of rows) {
      if (r.lang !== lang || !c.scouts.includes(r.scout) || !r.source?.url) continue;
      const key = normaliseUrl(r.source.url);
      if (seen.has(key)) continue;
      seen.add(key);
      const platform = platformOf(r.source.url);
      const sameLang = (r.source_language ?? lang) === lang;
      const text = r.summary_en ?? null;
      const base = {
        source: "scout", lang, thumbnail: r.source.thumbnail ?? null, title: r.source.title ?? null, text,
        published_at: r.source.published_at ?? null, signal: r.predicted_score != null ? r.predicted_score / 100 : r.signal ?? 0.5,
        sensitivity: r.sensitivity ?? [], source_language: r.source_language ?? lang, scout: r.scout, idea_id: r.id, mock: !!r.mock,
      };
      if (platform) {
        posts.push({ ...base, platform, url: r.source.url, open_url: r.source.url, link_kind: "post", category_hint: sameLang && r.scout === "viral" ? "viral_clip" : null });
      } else if (c.offplatform_leads && sameLang) {
        const q = encodeURIComponent((r.source.title ?? "").replace(/\[mock\]\s*/g, "").slice(0, 80));
        posts.push({ ...base, platform: c.lead_platform, url: r.source.url, open_url: r.mock ? r.source.url : c.lead_search_url.replace("{query}", q), link_kind: "search", category_hint: "viral_clip", lead: true });
        leads += 1;
      }
    }
    return { posts, note: `${posts.length} from the Scout (${leads} off-platform lead(s))` };
  },
};
