// Rhymes & tales backlog (skill social-rhyme): a language's own nursery rhymes, songs, fables, poems,
// proverbs and folk tales, one local file per language (ideas/data/rhymes/<lang>.json). A cursor in the
// store walks the list so each run pitches the next items. Only items whose public-domain source was
// verified by hand (source.verified) are pitched; their sensitivity flags (a violent or sexual origin)
// ride along so the card goes to the owner and is never auto-filled. Evergreen. Local file reads only.
import fs from "node:fs";
import { resolvePath } from "../config.mjs";
import { mockFinds } from "./common.mjs";

const DEFAULTS = { type: "rhyme", rights_tier: "licensed", audio: { third_party: "none", music: "none" } };

export function pitchable(items) {
  return (items ?? []).filter((it) => it.source?.verified === true && it.source?.url && it.status !== "needs_source" && it.status !== "done");
}

export default {
  name: "rhymes",
  network: false,
  async find(ctx) {
    const c = ctx.cfg.scouts.rhymes;
    const file = resolvePath(c.file, ctx.lang, ctx.marketingDir);
    if (!fs.existsSync(file)) return ctx.mode === "live" ? [] : mockFinds(ctx, "rhymes", DEFAULTS).slice(0, c.per_run);
    const data = JSON.parse(fs.readFileSync(file, "utf8"));
    const items = pitchable(data.items);
    if (!items.length) return [];
    // the cursor moves once per day: a second run the same day sees the same items (and adds nothing new)
    const cursorName = `rhymes-cursor-${ctx.lang}`;
    const doc = (await ctx.store.getDoc(cursorName)) ?? {};
    const cursor = ((doc.day === ctx.day ? doc.start : doc.next) ?? 0) % items.length;
    const picked = [];
    for (let i = 0; i < Math.min(c.per_run, items.length); i++) picked.push(items[(cursor + i) % items.length]);
    if (!ctx.readOnly && doc.day !== ctx.day) await ctx.store.setDoc(cursorName, { day: ctx.day, start: cursor, next: (cursor + picked.length) % items.length });
    return picked.map((it) => ({
      scout: "rhymes", lang: ctx.lang, type: "rhyme", source_language: ctx.lang, key: `rhyme:${it.id}`, freshness: "evergreen",
      // English only here: the work's own title stays in the data file until the pitch passes the language check
      source: { url: it.source.url, thumbnail: null, title: `${it.title_en} (${it.kind.replace("_", " ")})`, outlet: it.source.edition ?? null, published_at: null, credit: it.author ?? null },
      signal: it.status === "pilot" ? 0.8 : 0.5, rights_tier: DEFAULTS.rights_tier,
      audio: { third_party: "none", music: it.melody ? "cleared" : "none" },
      summary_en: [it.title_en, it.note_en].filter(Boolean).join(": "),
      flags: it.sensitivity ?? [],
      rhyme: { id: it.id, kind: it.kind, performance: it.performance, level: it.level, source: it.source, melody: it.melody ?? null },
    }));
  },
};
