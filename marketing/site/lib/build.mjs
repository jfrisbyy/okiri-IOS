// Builds the static site into one folder (default marketing/out/site) that deploys as is to
// Cloudflare Pages or Vercel: one folder per language (/french/…), every page type, hubs,
// search index, sitemap, RSS, robots, /go/ redirects, OG images and worksheet PDFs.
//
// mode "preview"     every page that is not retired; unpublished pages get noindex and a banner,
//                    robots.txt disallows everything (a preview deploy is never indexed)
// mode "production"  only published pages; robots.txt allows crawling and names the sitemap
import fs from "node:fs";
import path from "node:path";
import { MARKETING_DIR, SITE_DIR, baseUrl as resolveBase, langSlug, resolvePath } from "./config.mjs";
import { loadPages, pageUrl, sectionPath } from "./model.mjs";
import { esc, writeFile } from "./util.mjs";
import { layout, campaign } from "./render/layout.mjs";
import { glossaryScript, setPlaceholderMarker } from "./render/components.mjs";
import { graph, rss, robots, sitemap } from "./seo.mjs";
import { appStoreUrl, goPage, langHub, notFound, rootPage, searchPage, sectionHub, subscribedPage } from "./render/hubs.mjs";
import { cardHtml, headlinePhrase } from "./cards.mjs";
import { Raster } from "./raster.mjs";
import { startServer } from "./serve.mjs";
import * as discover from "./render/types/discover.mjs";
import * as ways from "./render/types/ways.mjs";
import * as word from "./render/types/word.mjs";
import * as scenario from "./render/types/scenario.mjs";
import * as clip from "./render/types/clip.mjs";
import * as grammar from "./render/types/grammar.mjs";
import * as culture from "./render/types/culture.mjs";
import * as game from "./render/types/game.mjs";
import * as quiz from "./render/types/quiz.mjs";
import * as teacher from "./render/types/teacher.mjs";
import * as data from "./render/types/data.mjs";

export const RENDERERS = { discover, ways, word, scenario, clip, grammar, culture, game, quiz, teacher, data };

function hasPlaceholder(page, marker) {
  return JSON.stringify([page.title, page.description, page.body, page.glossary ?? {}]).includes(JSON.stringify(marker).slice(1, -1));
}

function baseCtx(cfg, base, lang, extra = {}) {
  const ls = lang ? langSlug(lang) : null;
  return {
    cfg, lang, langSlug: ls, formId: 0,
    abs: (u) => `${base}${u}`,
    sectionUrl: (t) => `/${ls}/${sectionPath(cfg, t)}/`,
    footerLinks: lang ? [{ name: `${lang.name} home`, url: `/${ls}/` }, ...Object.entries(cfg.page_types).filter(([t]) => t !== "game").map(([t, v]) => ({ name: v.label, url: `/${ls}/${v.path}/` })), { name: "RSS", url: `/${ls}/rss.xml` }] : [],
    ...extra,
  };
}

/**
 * build({cfg, langs, out, mode, base, pagesDir, raster, log}) → manifest
 *   cfg      loadConfig() result ({site, sensitivity, ...})
 *   langs    {code: languages/<code>.json}
 *   pagesDir (code) → folder of page JSON (default site.pages_dir)
 *   raster   true: render OG PNGs, icons and worksheet PDFs with Playwright when available
 */
export async function build({ cfg, langs, out, mode = "preview", base, pagesDir, raster = true, log = () => {} }) {
  const site = cfg.site;
  const marker = site.quality.placeholder_marker;
  setPlaceholderMarker(marker);
  const production = mode === "production";
  base = base ?? resolveBase(site);
  out = out ?? resolvePath(site.out_dir);
  pagesDir = pagesDir ?? ((code) => resolvePath(site.pages_dir, code));
  fs.rmSync(out, { recursive: true, force: true });
  fs.mkdirSync(out, { recursive: true });
  const warnings = [];
  const r = raster ? await Raster.open() : null;
  if (raster && !r) warnings.push("Playwright/Chromium not found: OG images, icons and worksheet PDFs were skipped");

  // ---- collect pages
  const all = [];
  for (const [code, lang] of Object.entries(langs)) {
    for (const page of loadPages(pagesDir(code))) {
      if (page.lang !== code) throw new Error(`${page._file}: lang ${page.lang} in the ${code} folder`);
      if (page.status === "retired") continue;
      if (production && page.status !== "published") continue;
      const indexable = page.status === "published" && !hasPlaceholder(page, marker);
      all.push({ page, lang, url: pageUrl(site, lang, page), indexable });
    }
  }
  const seen = new Map();
  for (const p of all) {
    if (seen.has(p.url)) throw new Error(`two pages at ${p.url}: ${seen.get(p.url)} and ${p.page.id}`);
    seen.set(p.url, p.page.id);
  }

  // ---- pages
  const ogJobs = [];
  const pdfJobs = [];
  for (const p of all) {
    const { page, lang } = p;
    const ls = langSlug(lang);
    const label = site.page_types[page.type].label;
    const ogPath = `/og/${ls}/${page.id}.png`;
    const ctx = baseCtx(site, base, lang, {
      page, pageId: page.id, url: p.url, formId: 1,
      crumbs: [{ name: site.brand, url: "/" }, { name: lang.name, url: `/${ls}/` }, { name: label, url: `/${ls}/${sectionPath(site, page.type)}/` }, { name: page.title.replace(/^\[PLACEHOLDER\]\s*/, ""), url: p.url }],
      ogImage: r ? `${base}${ogPath}` : undefined,
      assets: page.type === "teacher" && r ? { pdf: `${p.url}worksheet.pdf` } : {},
    });
    const { main, ld } = RENDERERS[page.type].render(page, ctx);
    const related = (page.related ?? []).map((id) => all.find((x) => x.page.id === id)).filter(Boolean);
    const relatedHtml = related.length ? `<section class="related"><h2>Keep going</h2><div class="hub-grid">${related.map((x) => `<a class="tile" href="${esc(x.url)}"><span class="tag">${esc(site.page_types[x.page.type].label)}</span><h3>${esc(x.page.title)}</h3></a>`).join("")}</div></section>` : "";
    const preview = p.indexable ? null : `${page.status} page${hasPlaceholder(page, marker) ? " with placeholder text" : ""}. Not indexed, not in the sitemap.`;
    const html = layout(ctx, {
      title: `${page.title.replace(/^\[PLACEHOLDER\]\s*/, "")} | ${site.brand} ${lang.name}`,
      description: page.description.replace(/^\[PLACEHOLDER\]\s*/, ""),
      main: main + relatedHtml + glossaryScript(page),
      ld: graph(ld, page, ctx),
      robots: p.indexable ? null : "noindex,nofollow",
      ogImage: ctx.ogImage,
      bodyClass: `t-${page.type}`,
      preview,
    });
    writeFile(path.join(out, p.url, "index.html"), html);
    if (r) {
      const phrase = headlinePhrase(page);
      ogJobs.push({ out: path.join(out, ogPath), html: cardHtml({ width: site.og.width, height: site.og.height, kicker: `${lang.name} · ${label}`, title: page.title, phrase: phrase?.t, phraseLang: lang.lang, footer: `${base.replace(/^https?:\/\//, "")}${p.url}`, accent: site.accent, brand: site.brand }) });
      if (page.type === "teacher") pdfJobs.push({ url: p.url, out: path.join(out, p.url, "worksheet.pdf") });
    }
  }

  // ---- hubs, search, feeds per language
  // A hub is indexable only when it lists enough indexable pages (site.quality.min_hub_pages): an
  // index of one or two pages is a thin page. The root follows its language hubs.
  const minHub = site.quality.min_hub_pages ?? 3;
  const sitemapEntries = [];
  let anyHubIndexed = false;
  const langList = [];
  for (const [code, lang] of Object.entries(langs)) {
    const ls = langSlug(lang);
    const items = all.filter((p) => p.lang.lang === code);
    const indexed = items.filter((p) => p.indexable);
    langList.push({ lang, slug: ls, count: items.length });
    const hubIndexed = indexed.length >= minHub;
    anyHubIndexed ||= hubIndexed;
    const robotsFor = () => (hubIndexed ? null : "noindex");
    const games = items.filter((p) => p.page.type === "game").sort((a, b) => b.page.body.day.localeCompare(a.page.body.day));
    writeFile(path.join(out, ls, "index.html"), langHub(baseCtx(site, base, lang, { url: `/${ls}/`, pageId: `${code}-home`, crumbs: [], robots: robotsFor() }), items, games[0]));
    if (hubIndexed) sitemapEntries.push({ loc: `${base}/${ls}/` });
    for (const type of Object.keys(site.page_types)) {
      const xs = items.filter((p) => p.page.type === type);
      const u = `/${ls}/${sectionPath(site, type)}/`;
      if (type === "game") {
        if (games[0]) writeFile(path.join(out, u, "index.html"), `<!doctype html><meta charset="utf-8"><title>Today's game</title><meta name="robots" content="noindex"><link rel="canonical" href="${esc(base + games[0].url)}"><meta http-equiv="refresh" content="0;url=${esc(games[0].url)}"><a href="${esc(games[0].url)}">Today's game</a>`);
        continue;
      }
      writeFile(path.join(out, u, "index.html"), sectionHub(baseCtx(site, base, lang, { url: u, pageId: `${code}-${type}`, crumbs: [{ name: site.brand, url: "/" }, { name: lang.name, url: `/${ls}/` }, { name: site.page_types[type].label, url: u }], robots: xs.filter((x) => x.indexable).length >= minHub ? null : "noindex" }), type, xs));
      if (xs.filter((x) => x.indexable).length >= minHub) sitemapEntries.push({ loc: `${base}${u}` });
    }
    writeFile(path.join(out, ls, "search", "index.html"), searchPage(baseCtx(site, base, lang, { url: `/${ls}/search/`, pageId: `${code}-search`, crumbs: [] }), items.filter((p) => p.page.type !== "game")));
    writeFile(path.join(out, ls, "search-index.json"), JSON.stringify({
      lang: code, stop: [lang.name, ls],
      entries: items.filter((p) => p.page.type !== "game").map((p) => ({ url: p.url, title: p.page.title, type: p.page.type, keys: [...(p.page.questions ?? []), p.page.description, ...(headlinePhrase(p.page)?.en ? [headlinePhrase(p.page).en] : [])] })),
    }));
    for (const p of indexed) sitemapEntries.push({ loc: `${base}${p.url}`, lastmod: p.page.updated ?? p.page.published_on });
    const feedItems = [...indexed].sort((a, b) => String(b.page.published_on).localeCompare(String(a.page.published_on))).slice(0, 50)
      .map((p) => ({ title: p.page.title, link: `${base}${p.url}`, description: p.page.description, date: p.page.published_on, category: site.page_types[p.page.type].label }));
    writeFile(path.join(out, ls, "rss.xml"), rss({ title: `${site.brand} ${lang.name}`, link: `${base}/${ls}/`, description: `New ${lang.name} pages from ${site.brand}`, self: `${base}/${ls}/rss.xml`, items: feedItems }));
    for (const ch of site.channels) {
      const c = campaign(lang, ch);
      writeFile(path.join(out, "go", c, "index.html"), goPage({ campaign: c, target: appStoreUrl(site.app_store, c), clickEndpoint: site.endpoints.click_log, brand: site.brand }));
    }
  }
  const rootCtx = baseCtx(site, base, null, { url: "/", pageId: "home", crumbs: [], robots: production && anyHubIndexed ? null : "noindex" });
  if (production && anyHubIndexed) sitemapEntries.unshift({ loc: `${base}/` });
  writeFile(path.join(out, "index.html"), rootPage(rootCtx, langList));
  writeFile(path.join(out, "go", "site", "index.html"), goPage({ campaign: "site", target: appStoreUrl(site.app_store, "site"), clickEndpoint: site.endpoints.click_log, brand: site.brand }));
  writeFile(path.join(out, "subscribed", "index.html"), subscribedPage(baseCtx(site, base, null, { url: "/subscribed/", crumbs: [] })));
  writeFile(path.join(out, "404.html"), notFound(baseCtx(site, base, null, { url: "/404.html", crumbs: [] })));
  writeFile(path.join(out, "sitemap.xml"), sitemap(sitemapEntries));
  writeFile(path.join(out, "robots.txt"), robots({ production, sitemapUrl: `${base}/sitemap.xml` }));
  writeFile(path.join(out, "_headers"), `/assets/*\n  Cache-Control: public, max-age=31536000, immutable\n/*\n  X-Content-Type-Options: nosniff\n  Referrer-Policy: strict-origin-when-cross-origin\n  Permissions-Policy: camera=(), microphone=(), geolocation=()\n/go/*\n  X-Robots-Tag: noindex\n`);

  // ---- static assets
  const assets = path.join(out, "assets");
  fs.mkdirSync(assets, { recursive: true });
  for (const f of fs.readdirSync(path.join(SITE_DIR, "static"))) fs.copyFileSync(path.join(SITE_DIR, "static", f), path.join(assets, f));
  const fontDir = path.join(MARKETING_DIR, "node_modules", "@fontsource", "inter", "files");
  if (fs.existsSync(fontDir)) {
    fs.mkdirSync(path.join(assets, "fonts"), { recursive: true });
    for (const w of [400, 600, 800]) for (const sub of ["latin", "latin-ext"]) {
      const f = `inter-${sub}-${w}-normal.woff2`;
      if (fs.existsSync(path.join(fontDir, f))) fs.copyFileSync(path.join(fontDir, f), path.join(assets, "fonts", f));
    }
  } else warnings.push("node_modules/@fontsource/inter missing (run npm install in marketing/): the site falls back to system fonts");

  // ---- rasterised assets
  if (r) {
    try {
      for (const j of ogJobs) await r.png(j.html, j.out, site.og.width, site.og.height);
      await r.png(`<!doctype html><body style="margin:0;background:#141416;display:grid;place-items:center;width:512px;height:512px"><div style="width:240px;height:240px;border-radius:50%;background:${site.accent}"></div></body>`, path.join(assets, "icon-512.png"), 512, 512);
      if (pdfJobs.length) {
        const srv = await startServer(out, { sink: { append: async () => {} } });
        try { for (const j of pdfJobs) await r.pdf(`${srv.url}${j.url}`, j.out); } finally { await srv.close(); }
      }
    } finally {
      await r.close();
    }
  }

  const manifest = {
    built_at: new Date().toISOString(), mode, base,
    pages: all.map((p) => ({ id: p.page.id, lang: p.page.lang, type: p.page.type, url: p.url, abs: `${base}${p.url}`, status: p.page.status, indexable: p.indexable, group: p.page.group ?? null, og: r ? `${base}/og/${langSlug(p.lang)}/${p.page.id}.png` : null })),
    campaigns: Object.values(langs).flatMap((l) => site.channels.map((ch) => campaign(l, ch))),
    og_images: ogJobs.length, pdfs: pdfJobs.length, warnings,
  };
  writeFile(path.join(out, "manifest.json"), JSON.stringify(manifest, null, 1));
  for (const w of warnings) log(`warning: ${w}`);
  return manifest;
}
