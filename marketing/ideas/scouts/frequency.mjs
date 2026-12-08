// The frequency-list phrase backlog: walks languages' frequency lists (a local file per language,
// [{rank, item}] most frequent first) with a cursor kept in the store, so each run pitches the
// next few high-frequency items. Local file reads only; no network.
import fs from "node:fs";
import { resolvePath } from "../config.mjs";
import { mockFinds } from "./common.mjs";

const DEFAULTS = { type: "phrase", rights_tier: "original", audio: { third_party: "none", music: "none" } };

export default {
  name: "frequency",
  network: false,
  async find(ctx) {
    const c = ctx.cfg.scouts.frequency;
    const file = resolvePath(c.file, ctx.lang, ctx.marketingDir);
    if (!fs.existsSync(file)) return ctx.mode === "live" ? [] : mockFinds(ctx, "frequency", DEFAULTS).slice(0, c.per_run);
    const list = JSON.parse(fs.readFileSync(file, "utf8"));
    const items = (Array.isArray(list) ? list : list.items ?? []).slice().sort((a, b) => a.rank - b.rank);
    const cursorName = `frequency-cursor-${ctx.lang}`;
    const cursor = (await ctx.store.getDoc(cursorName))?.next ?? 0;
    const picked = items.slice(cursor, cursor + c.per_run);
    if (!ctx.readOnly) await ctx.store.setDoc(cursorName, { next: cursor + picked.length >= items.length ? 0 : cursor + picked.length });
    return picked.map((it) => ({
      scout: "frequency", lang: ctx.lang, type: "phrase", source_language: ctx.lang, key: `freq:${it.item}`,
      source: { url: null, thumbnail: null, title: `Frequency rank ${it.rank}`, outlet: null, published_at: null, credit: null },
      signal: Math.max(0.2, 1 - it.rank / Math.max(items.length, 1)), rights_tier: DEFAULTS.rights_tier, audio: DEFAULTS.audio,
      frequency_item: it.item, frequency_rank: it.rank,
      ...(it.reviewed ? { pitch: it.reviewed.pitch, check: { status: "reviewed", reviews: [], ref: it.reviewed.ref } } : {}),
    }));
  },
};
