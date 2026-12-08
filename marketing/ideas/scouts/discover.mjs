// Discover stories (true stories: a football legend, a place, an invention) from the app backend's
// discover pipeline, read-only. Expected answer: {items:[{id, title, url, image, outlet, published_at, summary_en}]}.
// Stories use real, credited images and original narration, so they are usually promotable.
import { capFinds, mockFinds } from "./common.mjs";

const DEFAULTS = { type: "story", rights_tier: "licensed", audio: { third_party: "none", music: "none" } };

export default {
  name: "discover",
  network: true,
  async find(ctx) {
    const c = ctx.cfg.scouts.discover;
    if (ctx.mode !== "live") return mockFinds(ctx, "discover", { ...DEFAULTS, credit: "[mock] Wikimedia Commons" });
    const url = ctx.env[c.url_env];
    if (!url) throw new Error(`env ${c.url_env} is not set (discover URL)`);
    const data = await ctx.http.getJson(url, { params: { language: ctx.lang, kind: "discover", limit: ctx.cfg.scouts.per_scout_max }, tokenEnv: c.token_env });
    return capFinds((data?.items ?? []).filter((s) => s?.url && s?.title).map((s) => ({
      scout: "discover", lang: ctx.lang, type: "story", source_language: ctx.lang, key: s.id ? `discover:${s.id}` : undefined,
      source: { url: s.url, thumbnail: s.image ?? null, title: s.title, outlet: s.outlet ?? null, published_at: s.published_at ?? null, credit: s.image_credit ?? null },
      signal: 0.55, rights_tier: s.rights_tier ?? DEFAULTS.rights_tier, audio: DEFAULTS.audio, summary_en: s.summary_en ?? null,
    })), ctx);
  },
};
