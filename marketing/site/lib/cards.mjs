// Image cards in the Okiri look (dark ink, white type, orange #FF6A1A accent, Inter), as HTML
// that raster.mjs screenshots to PNG: Open Graph images (1200×630) and Pinterest pins
// (1000×1500). Card text comes from the page (title, the reviewed target phrase, its English).
import path from "node:path";
import { esc, stripMarks } from "./util.mjs";
import { MARKETING_DIR } from "./config.mjs";

const FONTS = path.join(MARKETING_DIR, "node_modules", "@fontsource");
const clean = (s) => stripMarks(String(s ?? "")).replace(/^\[PLACEHOLDER\]\s*/, "");

function fontFaces() {
  const f = (w) => `@font-face{font-family:Inter;font-weight:${w};src:url("file://${FONTS}/inter/files/inter-latin-${w}-normal.woff2") format("woff2"),url("file://${FONTS}/inter/files/inter-latin-ext-${w}-normal.woff2") format("woff2")}`;
  return [400, 600, 800].map(f).join("") + `@font-face{font-family:Caveat;font-weight:700;src:url("file://${FONTS}/caveat/files/caveat-latin-700-normal.woff2") format("woff2")}`;
}

/** Shrinks the font size for long text so cards never overflow. */
function fit(text, base, perChar, min) {
  const n = clean(text).length;
  return Math.max(min, Math.round(base - Math.max(0, n - 18) * perChar));
}

export function cardHtml({ width, height, kicker, title, phrase, phraseLang, sub, footer, accent = "#FF6A1A", brand = "Okiri", tall = false }) {
  const pad = tall ? 84 : 72;
  const titleSize = tall ? fit(title, 76, 0.9, 44) : fit(title, 64, 0.7, 38);
  const phraseSize = tall ? fit(phrase, 96, 1.4, 54) : fit(phrase, 60, 0.9, 36);
  return `<!doctype html><html><head><meta charset="utf-8"><style>${fontFaces()}
*{box-sizing:border-box;margin:0}
html,body{width:${width}px;height:${height}px;overflow:hidden}
body{font-family:Inter,system-ui,sans-serif;color:#fff;background:#141416;position:relative}
.bg{position:absolute;inset:0;background:radial-gradient(120% 80% at 100% 0%,rgba(255,106,26,.32),rgba(255,106,26,0) 60%),radial-gradient(90% 70% at 0% 100%,rgba(255,106,26,.16),rgba(255,106,26,0) 70%),#141416}
.frame{position:absolute;inset:${pad}px;display:flex;flex-direction:column;gap:${tall ? 40 : 22}px}
.top{display:flex;align-items:center;gap:14px;font-weight:800;font-size:${tall ? 34 : 28}px;letter-spacing:-.01em}
.dot{width:${tall ? 26 : 22}px;height:${tall ? 26 : 22}px;border-radius:50%;background:${accent}}
.kicker{display:inline-block;align-self:flex-start;color:${accent};background:rgba(255,106,26,.12);border:2px solid rgba(255,106,26,.5);padding:8px 18px;border-radius:999px;font-weight:600;font-size:${tall ? 28 : 22}px;text-transform:uppercase;letter-spacing:.06em}
h1{font-weight:800;font-size:${titleSize}px;line-height:1.08;letter-spacing:-.02em}
.phrase{font-weight:800;font-size:${phraseSize}px;line-height:1.1;color:#fff;padding:${tall ? "34px 36px" : "18px 26px"};border-radius:28px;background:rgba(255,255,255,.07);border:2px solid rgba(255,255,255,.14);position:relative}
.phrase:after{content:"";position:absolute;left:${tall ? 36 : 26}px;right:${tall ? 36 : 26}px;bottom:${tall ? 20 : 10}px;height:6px;border-radius:3px;background:${accent};opacity:.9}
.sub{font-size:${tall ? 38 : 28}px;color:#C9C9D1;line-height:1.3}
.hand{font-family:Caveat,cursive;font-weight:700;color:${accent};font-size:${tall ? 54 : 40}px}
.spacer{flex:1}
.foot{display:flex;justify-content:space-between;align-items:flex-end;font-size:${tall ? 28 : 22}px;color:#C9C9D1}
.foot b{color:#fff}
</style></head><body><div class="bg"></div><div class="frame">
<div class="top"><span class="dot"></span>${esc(brand)}</div>
${kicker ? `<div class="kicker">${esc(clean(kicker))}</div>` : ""}
${title ? `<h1>${esc(clean(title))}</h1>` : ""}
${phrase ? `<div class="phrase" lang="${esc(phraseLang ?? "")}">${esc(clean(phrase))}</div>` : ""}
${sub ? `<p class="sub">${esc(clean(sub))}</p>` : ""}
<div class="spacer"></div>
${tall ? `<p class="hand">Save it for later</p>` : ""}
<div class="foot"><span>${esc(footer ?? "")}</span><b>${tall ? "okiri" : ""}</b></div>
</div></body></html>`;
}

/** The phrase a card shows for a page: its headline target-language line, if any. */
export function headlinePhrase(page) {
  const b = page.body ?? {};
  const first = (...xs) => xs.find((x) => x && typeof x.t === "string" && !x.t.startsWith("[PLACEHOLDER]"));
  switch (page.type) {
    case "ways": return first(...(b.ways ?? []));
    case "word": return b.term ? { t: b.term, en: b.gloss_en } : null;
    case "grammar": return b.pairs?.[0] ? { t: b.pairs[0].real, en: b.pairs[0].en } : null;
    case "clip": return first(...(b.lines ?? []).filter((l) => l.key), ...(b.lines ?? []));
    case "scenario": return first(...(b.phrases ?? []), ...(b.dialogue ?? []));
    case "discover": return first(...(b.words ?? []));
    case "culture": return first(...(b.sections ?? []).flatMap((s) => s.examples ?? []));
    default: return null;
  }
}
