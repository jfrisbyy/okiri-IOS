// Holiday and event calendar: dated entries per language (English names and notes, fixed
// "MM-DD" or full "YYYY-MM-DD" dates). Entries inside the look-ahead window become ideas that
// expire the day after the event. Local file reads only.
import fs from "node:fs";
import { addDays, daysBetween, resolvePath } from "../config.mjs";
import { mockFinds } from "./common.mjs";

const DEFAULTS = { type: "phrase", rights_tier: "original", audio: { third_party: "none", music: "none" } };

export function upcoming(entries, day, lookahead) {
  const year = Number(day.slice(0, 4));
  const out = [];
  for (const e of entries) {
    const candidates = /^\d{4}-/.test(e.date) ? [e.date] : [`${year}-${e.date}`, `${year + 1}-${e.date}`];
    for (const d of candidates) {
      const until = daysBetween(day, d);
      if (until >= 0 && until <= lookahead) out.push({ ...e, on: d, until });
    }
  }
  return out.sort((a, b) => a.until - b.until);
}

export default {
  name: "calendar",
  network: false,
  async find(ctx) {
    const c = ctx.cfg.scouts.calendar;
    const file = resolvePath(c.file, ctx.lang, ctx.marketingDir);
    if (!fs.existsSync(file)) {
      if (ctx.mode === "live") return [];
      return mockFinds(ctx, "calendar", DEFAULTS, (i) => ({ expires_at: `${addDays(ctx.day, 3 + i)}T00:00:00Z` })).slice(0, 2);
    }
    const data = JSON.parse(fs.readFileSync(file, "utf8"));
    return upcoming(data.entries ?? [], ctx.day, c.lookahead_days).map((e) => ({
      scout: "calendar", lang: ctx.lang, type: e.type ?? DEFAULTS.type, source_language: ctx.lang, key: `cal:${e.on}:${e.id}`,
      source: { url: e.url ?? null, thumbnail: null, title: `${e.name_en} (${e.on})`, outlet: null, published_at: null, credit: null },
      signal: Math.max(0.3, 1 - e.until / Math.max(c.lookahead_days, 1)), rights_tier: DEFAULTS.rights_tier, audio: DEFAULTS.audio,
      summary_en: [e.name_en, e.note_en].filter(Boolean).join(": "), expires_at: `${addDays(e.on, 1)}T00:00:00Z`,
    }));
  },
};
