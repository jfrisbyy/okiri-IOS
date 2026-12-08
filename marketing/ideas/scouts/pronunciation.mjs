// Pronunciation traps (silent letters, liaison, look-alike words...). The traps themselves are
// target-language text, so they are proposed by the LLM adapter from prompts/pronunciation-traps.md
// and then go through the same pitch + two-review language check as every other idea.
import { mockFinds } from "./common.mjs";

const DEFAULTS = { type: "pronunciation", rights_tier: "original", audio: { third_party: "none", music: "none" } };

export default {
  name: "pronunciation",
  network: true,
  async find(ctx) {
    const n = ctx.cfg.scouts.pronunciation.per_run;
    if (ctx.mode !== "live") return mockFinds(ctx, "pronunciation", DEFAULTS).slice(0, n);
    const traps = await ctx.llm.proposeTraps({ lang: ctx.lang, langCfg: ctx.langCfg, count: n, avoid: ctx.recentKeys ?? [] });
    return (traps ?? []).slice(0, n).map((t) => ({
      scout: "pronunciation", lang: ctx.lang, type: "pronunciation", source_language: ctx.lang, key: `pron:${t.key}`,
      source: { url: null, thumbnail: null, title: t.title_en ?? null, outlet: null, published_at: null, credit: null },
      signal: 0.5, rights_tier: DEFAULTS.rights_tier, audio: DEFAULTS.audio, summary_en: t.summary_en ?? null,
    }));
  },
};
