// The HTML shell every page shares: head (title, description, canonical, Open Graph, Twitter,
// JSON-LD, fonts), the header with the "How do you say…?" search, the email capture form and
// the "Learn <language> on Okiri" footer with its tracked /go/ link.
import { esc } from "../util.mjs";
import { ldScript } from "../seo.mjs";

export function campaign(lang, channel) {
  return `${lang.lang}-${channel}`;
}

export function emailForm(ctx, { compact = false } = {}) {
  const e = ctx.cfg.endpoints;
  return `<form class="subscribe${compact ? " compact" : ""}" action="${esc(e.subscribe)}" method="post" data-subscribe>
  <p class="sub-title"><strong>One ${esc(ctx.lang?.name ?? "")} phrase a day</strong>, the way people really say it. Free, in your inbox.</p>
  <div class="sub-row"><label class="sr" for="em-${ctx.formId}">Email address</label><input id="em-${ctx.formId}" type="email" name="email" autocomplete="email" placeholder="you@example.com" required>
  <button class="btn" type="submit">Subscribe</button></div>
  <input type="hidden" name="lang" value="${esc(ctx.lang?.lang ?? "")}"><input type="hidden" name="source" value="${esc(ctx.pageId ?? "site")}">
  <div class="hp" aria-hidden="true"><label>Leave empty <input name="website" tabindex="-1" autocomplete="off"></label></div>
  <p class="fine">You'll get a confirmation email first. Unsubscribe with one click, any time. We never share your address.</p>
  <p class="sub-msg" aria-live="polite"></p>
</form>`;
}

export function searchForm(ctx) {
  if (!ctx.lang) return "";
  return `<form class="search" role="search" action="/${esc(ctx.langSlug)}/search/" method="get"><label class="sr" for="q">How do you say…?</label><input id="q" name="q" type="search" placeholder="How do you say…?" autocomplete="off" maxlength="${ctx.cfg.search?.max_query_len ?? 120}"><button type="submit" aria-label="Search">→</button></form>`;
}

export function layout(ctx, { title, description, main, ld, robots, ogImage, ogType = "article", bodyClass = "", extraHead = "", preview = null }) {
  const canonical = ctx.abs(ctx.url);
  const lang = ctx.lang;
  const go = lang ? `/go/${campaign(lang, "site")}/?from=${encodeURIComponent(ctx.pageId ?? "home")}` : `/go/site/`;
  const crumbs = (ctx.crumbs ?? []).length > 1 ? `<nav class="crumbs" aria-label="Breadcrumb"><ol>${ctx.crumbs.map((c, i) => i === ctx.crumbs.length - 1 ? `<li aria-current="page">${esc(c.name)}</li>` : `<li><a href="${esc(c.url)}">${esc(c.name)}</a></li>`).join("")}</ol></nav>` : "";
  const banner = preview ? `<div class="preview-banner" role="note"><strong>Preview:</strong> ${esc(preview)}</div>` : "";
  return `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>${esc(title)}</title>
<meta name="description" content="${esc(description)}">
<link rel="canonical" href="${esc(canonical)}">
${robots ? `<meta name="robots" content="${esc(robots)}">` : ""}
<meta name="theme-color" content="${esc(ctx.cfg.accent)}">
<meta property="og:site_name" content="${esc(ctx.cfg.brand)}">
<meta property="og:type" content="${esc(ogType)}">
<meta property="og:title" content="${esc(title)}">
<meta property="og:description" content="${esc(description)}">
<meta property="og:url" content="${esc(canonical)}">
${ogImage ? `<meta property="og:image" content="${esc(ogImage)}"><meta property="og:image:width" content="${ctx.cfg.og.width}"><meta property="og:image:height" content="${ctx.cfg.og.height}"><meta name="twitter:image" content="${esc(ogImage)}">` : ""}
<meta name="twitter:card" content="summary_large_image">
<link rel="preload" href="/assets/fonts/inter-latin-400-normal.woff2" as="font" type="font/woff2" crossorigin>
<link rel="stylesheet" href="/assets/site.css">
<link rel="icon" href="/assets/favicon.svg" type="image/svg+xml">
${lang ? `<link rel="alternate" type="application/rss+xml" title="${esc(ctx.cfg.brand)} ${esc(lang.name)}" href="/${esc(ctx.langSlug)}/rss.xml">` : ""}
${ld ? ldScript(ld) : ""}
${extraHead}
<script type="module" src="/assets/site.js"></script>
</head>
<body class="${esc(bodyClass)}" data-endpoints="${esc(JSON.stringify(ctx.cfg.endpoints))}"${lang ? ` data-lang="${esc(lang.lang)}" data-langslug="${esc(ctx.langSlug)}"` : ""}${ctx.pageId ? ` data-page="${esc(ctx.pageId)}"` : ""}>
<a class="skip" href="#main">Skip to content</a>
${banner}
<header class="top"><div class="wrap top-row"><a class="logo" href="/"><span class="dot" aria-hidden="true"></span>${esc(ctx.cfg.brand)}</a>${lang ? `<a class="lang-link" href="/${esc(ctx.langSlug)}/">${esc(lang.name)}</a>` : ""}${searchForm(ctx)}</div></header>
<main id="main" class="wrap">
${crumbs}
${main}
</main>
<footer class="foot">
  <div class="wrap">
    ${lang ? `<section class="cta"><h2>Learn ${esc(lang.name)} on ${esc(ctx.cfg.brand)}</h2><p>Real clips, real speech, a feed that teaches you as you scroll.</p><a class="btn big" href="${esc(go)}" data-go>Get the app</a></section>` : `<section class="cta"><h2>Learn a language on ${esc(ctx.cfg.brand)}</h2><a class="btn big" href="${esc(go)}" data-go>Get the app</a></section>`}
    ${emailForm(ctx)}
    <nav class="foot-links" aria-label="Site">${(ctx.footerLinks ?? []).map((l) => `<a href="${esc(l.url)}">${esc(l.name)}</a>`).join("")}</nav>
    <p class="fine">© ${new Date().getUTCFullYear()} ${esc(ctx.cfg.brand)}. Clips and images belong to their owners and are credited on each page. Marketing pages are separate from the app's lessons.</p>
  </div>
</footer>
<div class="pop" role="dialog" aria-live="polite" hidden></div>
</body>
</html>
`;
}
