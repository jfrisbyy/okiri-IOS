// Owner-pasted links: the way TikTok posts reach the digest besides the Scout (TikTok has no API
// for this, and we do not scrape it). One file per language, state/engage/links/<lang>.txt:
//
//   https://www.tiktok.com/@someone/video/123 | complains the owl guilt-tripped them | added=2026-12-08
//   # lines starting with # are ignored; extra fields: added=YYYY-MM-DD, category=complaint|meme|viral_clip|learner_win
//
// The note (English) is all the drafter reads: the code never opens the link. Lines that are not a
// TikTok or Instagram link are reported, not used. A link is used once (the seen list remembers it).

import fs from "node:fs";
import { resolvePath } from "../../ideas/config.mjs";
import { platformOf } from "./common.mjs";

const CATEGORIES = ["complaint", "meme", "viral_clip", "learner_win"];

export function parseLinks(text) {
  const rows = [];
  const errors = [];
  String(text ?? "").split("\n").forEach((raw, i) => {
    const line = raw.trim();
    if (!line || line.startsWith("#")) return;
    const parts = line.split("|").map((p) => p.trim());
    const url = parts[0];
    const extra = {};
    const notes = [];
    for (const p of parts.slice(1)) {
      const m = /^(added|category)=(.+)$/.exec(p);
      if (m) extra[m[1]] = m[2].trim();
      else if (p) notes.push(p);
    }
    const platform = platformOf(url);
    if (!platform) { errors.push({ line: i + 1, url, why: "not a TikTok or Instagram link" }); return; }
    if (extra.category && !CATEGORIES.includes(extra.category)) { errors.push({ line: i + 1, url, why: `unknown category ${extra.category}` }); delete extra.category; }
    rows.push({ url, platform, note: notes.join(" | ") || null, added: extra.added ?? null, category: extra.category ?? null });
  });
  return { rows, errors };
}

export function formatLink({ url, note = null, added = null, category = null }) {
  return [url, note, added ? `added=${added}` : null, category ? `category=${category}` : null].filter(Boolean).join(" | ");
}

export default {
  name: "pasted",
  async find(ctx, { lang }) {
    const c = ctx.cfg.sources.pasted;
    const file = resolvePath(c.file, lang, ctx.marketingDir);
    if (!fs.existsSync(file)) {
      if (ctx.mode === "live") return { posts: [], note: `no ${c.file.replace("{lang}", lang)} yet` };
      return { posts: mockLinks(ctx, lang), note: "dry-run: mock pasted links" };
    }
    const { rows, errors } = parseLinks(fs.readFileSync(file, "utf8"));
    const minDay = new Date(ctx.now - c.max_age_days * 86_400_000).toISOString().slice(0, 10);
    const posts = rows
      .filter((r) => !r.added || r.added >= minDay)
      .map((r) => ({
        source: "pasted", lang, platform: r.platform, url: r.url, open_url: r.url, link_kind: "post",
        thumbnail: null, title: null, text: r.note, published_at: r.added ? `${r.added}T00:00:00Z` : null,
        signal: c.signal, category_hint: r.category, owner_pasted: true,
      }));
    return { posts, errors, note: `${posts.length} pasted link(s)` };
  },
};

function mockLinks(ctx, lang) {
  const notes = [
    ["complaint", "[mock] someone says the streak owl guilt-tripped them into tears"],
    ["learner_win", "[mock] learner celebrating day 100 and their first real conversation"],
  ];
  return notes.map(([cat, note], i) => ({
    source: "pasted", lang, platform: "tiktok", url: `https://example.invalid/tiktok/@mock/video/${lang}-${ctx.today}-${i}`,
    open_url: `https://example.invalid/tiktok/@mock/video/${lang}-${ctx.today}-${i}`, link_kind: "post",
    thumbnail: null, title: null, text: note, published_at: new Date(ctx.now - 3_600_000).toISOString(),
    signal: ctx.cfg.sources.pasted.signal, category_hint: cat, owner_pasted: true, mock: true,
  }));
}
