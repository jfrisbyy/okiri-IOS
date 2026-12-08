// Pinterest pins (1000×1500, 2:3) from site pages and from carousel decks
// (contracts/carousel-deck.schema.json). Each pin is a PNG plus a check item
// (contracts/check-item.schema.json, format "pin") that marketing/checks gates and the
// publisher posts (publish.platforms.pinterest). pin.image is an absolute path (checks reads it
// as given; pins live in out/, never in git). Pin text comes from the page or the deck,
// which already passed their language gate: nothing new is written here.
import fs from "node:fs";
import path from "node:path";
import { MARKETING_DIR, langSlug } from "./config.mjs";
import { cardHtml, headlinePhrase } from "./cards.mjs";
import { pageUrl } from "./model.mjs";
import { stripMarks } from "./util.mjs";

const clean = (s) => stripMarks(String(s ?? "")).replace(/^\[PLACEHOLDER\]\s*/, "").trim();
const cut = (s, n) => (s.length <= n ? s : `${s.slice(0, n - 1).trimEnd()}…`);

/** Pin spec from a page. Returns null for pages with nothing to show. */
export function pinFromPage(page, { cfg, lang, base }) {
  const site = cfg.site;
  if (page.title.startsWith(site.quality.placeholder_marker)) return null;
  const phrase = headlinePhrase(page);
  const label = site.page_types[page.type].label;
  const link = `${base}${pageUrl(site, lang, page)}?utm_source=pinterest&utm_medium=pin&utm_campaign=${encodeURIComponent(`${lang.lang}-pinterest`)}`;
  const title = cut(clean(page.title), 100);
  const description = cut(`${clean(page.description)}${phrase?.en ? ` ${clean(phrase.t)} = ${clean(phrase.en)}.` : ""} Learn ${lang.name} from real speech.`, 500);
  return {
    id: `${page.id}~pin`, lang: lang.lang, type: "pin", format: "pin", group: page.group ?? page.id, parent: page.id,
    title, description, link, alt: cut(`${label}: ${clean(page.title)}${phrase ? `. ${clean(phrase.t)}${phrase.en ? ` means ${clean(phrase.en)}` : ""}` : ""}`, 500),
    phrase_key: phrase ? clean(phrase.t).toLowerCase() : null,
    card: { kicker: `${lang.name} · ${label}`, title: page.title, phrase: phrase?.t, sub: phrase?.en, footer: `${base.replace(/^https?:\/\//, "")}/${langSlug(lang)}/` },
    review: page.review ?? [],
    texts: [phrase ? { text: clean(phrase.t), lang: "target", where: "pin.phrase" } : null, { text: title, lang: "en", where: "pin.title" }].filter(Boolean),
  };
}

/** Pin spec from a carousel deck: the hook title, the key phrase and its meaning. */
export function pinFromDeck(deck, { cfg, lang, base, pageForGroup = null }) {
  const site = cfg.site;
  const els = deck.slides.flatMap((s) => s.elements.map((e) => ({ ...e, slide: s.role })));
  const hook = els.find((e) => e.slide === "hook" && e.kind === "title") ?? els.find((e) => e.kind === "title");
  const phrase = els.find((e) => e.kind === "phrase" && e.lang === deck.lang) ?? els.find((e) => e.kind === "phrase");
  const meaning = els.find((e) => e.kind === "body" && e.lang === "en" && ["reveal", "explain", "moment"].includes(e.slide));
  const link = `${base}${pageForGroup ? pageUrl(site, lang, pageForGroup) : `/${langSlug(lang)}/`}?utm_source=pinterest&utm_medium=pin&utm_campaign=${encodeURIComponent(`${lang.lang}-pinterest`)}`;
  const title = cut(clean(hook?.text ?? deck.teaching_moment ?? deck.id), 100);
  return {
    id: `${deck.id}~pin`, lang: lang.lang, type: "pin", format: "pin", group: deck.group, parent: deck.id,
    title, description: cut(`${clean(deck.teaching_moment ?? title)}. Learn ${lang.name} from real speech with ${site.brand}.`, 500), link,
    alt: cut(`${title}${phrase ? `: ${clean(phrase.text)}` : ""}${meaning ? ` (${clean(meaning.text)})` : ""}`, 500),
    phrase_key: phrase ? clean(phrase.text).toLowerCase() : null,
    card: { kicker: `${lang.name} · ${deck.parent_type ?? "carousel"}`, title: hook?.text, phrase: phrase?.text, sub: meaning?.text, footer: `${base.replace(/^https?:\/\//, "")}/${langSlug(lang)}/` },
    review: deck.review ? [deck.review] : [],
    texts: [phrase ? { text: clean(phrase.text), lang: "target", where: "pin.phrase" } : null, { text: title, lang: "en", where: "pin.title" }].filter(Boolean),
  };
}

/** Renders pins to <outDir>/<id>.png and writes <id>.item.json (check item). raster: Raster or null. */
export async function writePins(specs, { cfg, lang, outDir, raster }) {
  const p = cfg.site.pins;
  fs.mkdirSync(outDir, { recursive: true });
  const items = [];
  for (const s of specs.slice(0, p.per_language_per_day)) {
    const png = path.join(outDir, `${s.id.replace(/[^a-z0-9~_-]/gi, "_")}.png`);
    const html = cardHtml({ width: p.width, height: p.height, tall: true, ...s.card, phraseLang: lang.lang, accent: cfg.site.accent, brand: cfg.site.brand });
    if (raster) await raster.png(html, png, p.width, p.height);
    else fs.writeFileSync(png.replace(/\.png$/, ".html"), html);
    const item = {
      id: s.id, lang: s.lang, type: "pin", format: "pin", group: s.group, parent: s.parent,
      review: s.review.length ? path.relative(outDir, path.resolve(MARKETING_DIR, s.review.find((r) => r.endsWith(".md")) ?? s.review[0])) : undefined,
      pin: { image: png, title: s.title, description: s.description, link: s.link, alt: s.alt, ...(s.phrase_key ? { phrase_key: s.phrase_key } : {}) },
      texts: s.texts,
      sources: [{ id: "card", own: true, credit: `${cfg.site.brand} text card`, what: "our own text card: no third-party image, footage or music" }],
    };
    if (!item.review) delete item.review;
    const file = path.join(outDir, `${path.basename(png, ".png")}.item.json`);
    fs.writeFileSync(file, JSON.stringify(item, null, 1));
    items.push({ ...item, file, rendered: Boolean(raster) });
  }
  return items;
}
