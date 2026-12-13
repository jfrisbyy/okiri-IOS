#!/usr/bin/env node
// okiri.app: the legal and support site. No dependencies: plain Node (18+).
//
//   node web/build.mjs                 production build into web/dist/ (fails if any {{PLACEHOLDER}} is unfilled)
//   node web/build.mjs --draft         preview build: unfilled placeholders are highlighted, pages are noindex
//   options: --out <dir>  --company <file>  --include <dir> (merge a prebuilt site, e.g. marketing/out/site)  --quiet
//
// Sources: docs/legal/privacy-policy.md, docs/legal/terms.md, docs/legal/kids-privacy-policy.md, web/content/*.md, web/company.json, web/static/*.
// Output: clean URLs (/privacy/index.html …), 404.html, robots.txt, sitemap.xml, _headers and _redirects for
// Cloudflare Pages. See web/README.md.

import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const WEB_DIR = path.dirname(fileURLToPath(import.meta.url));
const REPO_DIR = path.resolve(WEB_DIR, "..");

/** Values the owner must fill in before a production build. */
export const REQUIRED_KEYS = [
  "legal_name", "entity_description", "mailing_address", "contact_phone", "support_email", "privacy_email", "governing_law",
  "effective_date", "newsletter_provider",
];

/** The pages rendered from Markdown: route, source, nav title, description. `kids` pages use the Okiri Kids header
 *  and footer (no YouTube line: Okiri Kids uses no YouTube). The Kids app links to /kids/privacy
 *  (ios/OkiriKids/Views/Parent/ParentAreaView.swift); web/test.mjs checks it. */
export const DOC_PAGES = [
  { route: "/privacy/", src: "docs/legal/privacy-policy.md", nav: "Privacy", toc: true,
    description: "What the Okiri app and website collect, why, who we share it with, and your choices." },
  { route: "/terms/", src: "docs/legal/terms.md", nav: "Terms", toc: true,
    description: "The terms for using the Okiri app and website, including AI features and YouTube." },
  { route: "/support/", src: "web/content/support.md", nav: "Support",
    description: "Get help with Okiri: contact, common questions and deleting your account." },
  { route: "/delete-account/", src: "web/content/delete-account.md",
    description: "How to delete your Okiri account and data, in the app or by email." },
  { route: "/kids/", src: "web/content/kids.md", nav: "Okiri Kids", kids: true,
    description: "Okiri Kids: first words, songs and stories in a new language for children aged 4 to 12. No ads, no chat, no tracking." },
  { route: "/kids/privacy/", src: "docs/legal/kids-privacy-policy.md", nav: "Kids privacy", toc: true, kids: true,
    description: "The Okiri Kids privacy policy and notice to parents: what the app keeps, what we store if a parent connects an account, and parents' rights." },
];

export const ROUTES = ["/", ...DOC_PAGES.map((p) => p.route)];

/** Okiri HQ, the owner dashboard (web/hq/): copied as-is to /hq/, never in the sitemap, disallowed in robots.txt,
 *  and served with its own strict CSP (web/hq/README.md). Its tests, fixtures and READMEs are not published. */
export const HQ_DIR = path.join(WEB_DIR, "hq");
const HQ_UNPUBLISHED = (entry) => (entry.isDirectory() && entry.name === "test") || (entry.isFile() && entry.name === "README.md");
/** The language acceptance report (ios/tools/languages/acceptance.py --write). When present it is published as
 *  /hq/data/acceptance-report.json for HQ's Languages tab (docs/okiri-hq-v11.md §5); the repository is public, so
 *  this publishes nothing new. When absent the tab says so. */
export const ACCEPTANCE_REPORT = path.join(REPO_DIR, "docs", "languages", "acceptance-report.json");

/** The /hq/* CSP: scripts and styles from the site only, and connections only to the Supabase project in
 *  web/hq/config.js (read from that file, so the URL lives in one place) and to the site itself (the acceptance
 *  report). The push service worker (sw.js) and the web app manifest come from the site only. */
export function hqCsp(configFile = path.join(HQ_DIR, "config.js")) {
  const m = fs.readFileSync(configFile, "utf8").match(/SUPABASE_URL:\s*"(https:\/\/[a-z0-9.-]+)\/?"/i);
  if (!m) throw new Error(`${path.relative(REPO_DIR, configFile)}: SUPABASE_URL: "https://<ref>.supabase.co" not found`);
  const origin = new URL(m[1]).origin;
  return `default-src 'none'; script-src 'self'; style-src 'self'; img-src 'self' data:; connect-src ${origin} 'self'; worker-src 'self'; manifest-src 'self'; base-uri 'none'; form-action 'none'; frame-ancestors 'none'`;
}

/** Cloudflare Pages rules for /hq/*: detach the site-wide values ("! Name") and set HQ's own. */
export function hqHeaderBlock() {
  return [
    "/hq/*",
    "  ! Content-Security-Policy",
    "  ! X-Frame-Options",
    "  ! Referrer-Policy",
    "  ! Cache-Control",
    "  ! X-Robots-Tag",
    `  Content-Security-Policy: ${hqCsp()}`,
    "  X-Frame-Options: DENY",
    "  Referrer-Policy: no-referrer",
    "  Cache-Control: no-store",
    "  X-Robots-Tag: noindex, nofollow",
  ];
}

const PLACEHOLDER = /\{\{([A-Z0-9_]+)\}\}/g;

// ---------------------------------------------------------------------------------------------------------------
// Small helpers

export function esc(s) {
  return String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");
}

function slugify(text) {
  return text.toLowerCase().replace(/<[^>]+>/g, "").replace(/&[a-z]+;/g, "").replace(/[^a-z0-9]+/g, "-").replace(/^-+|-+$/g, "") || "section";
}

function isUnfilled(v) {
  return typeof v !== "string" || !v.trim() || /^(?:tbd|todo|n\/a|none|pending)$/i.test(v.trim()) || /\{\{|\}\}/.test(v);
}

function writeFile(file, content) {
  fs.mkdirSync(path.dirname(file), { recursive: true });
  fs.writeFileSync(file, content);
}

function copyDir(from, to, skip = () => false) {
  for (const entry of fs.readdirSync(from, { withFileTypes: true })) {
    const a = path.join(from, entry.name);
    const b = path.join(to, entry.name);
    if (skip(entry)) continue;
    if (entry.isDirectory()) copyDir(a, b, skip);
    else { fs.mkdirSync(to, { recursive: true }); fs.copyFileSync(a, b); }
  }
}

// ---------------------------------------------------------------------------------------------------------------
// Markdown (the subset the policies use): # headings with optional {#id}, paragraphs, a trailing "\" line break,
// - and 1. lists (nested by indentation), | tables |, > quotes, ---, **bold**, `code`, [links](url), bare https URLs.

function inline(text) {
  const tokens = [];
  const keep = (html) => `\u0000${tokens.push(html) - 1}\u0000`;
  let s = esc(text);
  s = s.replace(/`([^`]+)`/g, (_, c) => keep(`<code>${c}</code>`));
  s = s.replace(/\[([^\]]+)\]\(([^)\s]+)\)/g, (_, label, url) => keep(`<a href="${url}">${label}</a>`));
  s = s.replace(/(^|[\s(])(https?:\/\/[^\s<)]+[^\s<).,;:!?])/g, (_, pre, url) => `${pre}${keep(`<a href="${url}">${url}</a>`)}`);
  s = s.replace(/\*\*([^*]+)\*\*/g, "<strong>$1</strong>");
  // Restore until stable (a link label may hold a token).
  while (/\u0000\d+\u0000/.test(s)) s = s.replace(/\u0000(\d+)\u0000/g, (_, i) => tokens[Number(i)]);
  return s;
}

const LIST_ITEM = /^(\s*)([-*]|\d+\.)\s+(.*)$/;

function parseList(lines, start) {
  const first = lines[start].match(LIST_ITEM);
  const indent = first[1].length;
  const ordered = /\d/.test(first[2]);
  const items = [];
  let i = start;
  while (i < lines.length) {
    const m = lines[i].match(LIST_ITEM);
    if (!m || m[1].length !== indent || /\d/.test(m[2]) !== ordered) break;
    let text = m[3];
    let children = "";
    i++;
    while (i < lines.length && lines[i].trim() !== "") {
      const lead = lines[i].match(/^\s*/)[0].length;
      if (lead <= indent) break;
      if (LIST_ITEM.test(lines[i])) {
        const sub = parseList(lines, i);
        children += sub.html;
        i = sub.next;
      } else {
        text += " " + lines[i].trim();
        i++;
      }
    }
    items.push(`<li>${inline(text)}${children}</li>`);
  }
  const tag = ordered ? "ol" : "ul";
  return { html: `<${tag}>${items.join("")}</${tag}>`, next: i };
}

function splitRow(line) {
  return line.trim().replace(/^\|/, "").replace(/\|$/, "").split("|").map((c) => c.trim());
}

export function markdown(src) {
  const lines = src.replace(/\r\n?/g, "\n").split("\n");
  const out = [];
  const headings = [];
  const usedIds = new Set();
  let title = null;
  let i = 0;
  while (i < lines.length) {
    const line = lines[i];
    if (line.trim() === "") { i++; continue; }
    const h = line.match(/^(#{1,6})\s+(.*?)(?:\s+\{#([a-z0-9-]+)\})?\s*$/);
    if (h) {
      const level = h[1].length;
      const html = inline(h[2]);
      if (level === 1 && title === null) { title = h[2]; out.push(`<h1>${html}</h1>`); i++; continue; }
      let id = h[3] ?? slugify(html);
      while (usedIds.has(id)) id += "-x";
      usedIds.add(id);
      if (level === 2) headings.push({ id, html });
      out.push(`<h${level} id="${id}">${html}</h${level}>`);
      i++;
      continue;
    }
    if (/^-{3,}\s*$/.test(line)) { out.push("<hr>"); i++; continue; }
    if (line.trim().startsWith("|") && i + 1 < lines.length && /^\s*\|?\s*:?-{2,}/.test(lines[i + 1])) {
      const head = splitRow(line);
      i += 2;
      const rows = [];
      while (i < lines.length && lines[i].trim().startsWith("|")) rows.push(splitRow(lines[i++]));
      out.push(`<div class="table-wrap"><table><thead><tr>${head.map((c) => `<th scope="col">${inline(c)}</th>`).join("")}</tr></thead><tbody>${
        rows.map((r) => `<tr>${r.map((c) => `<td>${inline(c)}</td>`).join("")}</tr>`).join("")}</tbody></table></div>`);
      continue;
    }
    if (/^>\s?/.test(line)) {
      const quoted = [];
      while (i < lines.length && /^>\s?/.test(lines[i])) quoted.push(lines[i++].replace(/^>\s?/, ""));
      out.push(`<blockquote>${markdown(quoted.join("\n")).html}</blockquote>`);
      continue;
    }
    if (LIST_ITEM.test(line)) {
      const list = parseList(lines, i);
      out.push(list.html);
      i = list.next;
      continue;
    }
    const para = [];
    while (i < lines.length && lines[i].trim() !== "" && !/^(#{1,6}\s|>|-{3,}\s*$)/.test(lines[i]) && !LIST_ITEM.test(lines[i]) && !lines[i].trim().startsWith("|")) {
      para.push(lines[i++]);
    }
    // Inline formatting may span lines; a trailing "\" is a hard line break.
    const joined = para.map((l) => l.trim().replace(/\\$/, "\u0001")).join("\n");
    out.push(`<p>${inline(joined).replace(/\u0001/g, "<br>")}</p>`);
  }
  return { html: out.join("\n"), title, headings };
}

// ---------------------------------------------------------------------------------------------------------------
// Company values and placeholders

export function loadCompany(file) {
  const raw = JSON.parse(fs.readFileSync(file, "utf8"));
  const values = {};
  for (const [k, v] of Object.entries(raw)) if (!k.startsWith("_") && typeof v === "string") values[k] = v;
  if (isUnfilled(values.last_updated)) values.last_updated = values.effective_date;
  values.site_url = (values.site_url || "https://okiri.app").replace(/\/+$/, "");
  return values;
}

/** Problems with filled values (only checked for a production build). */
export function validateCompany(values) {
  const problems = [];
  // These addresses go straight into mailto links, including the deletion request.
  const email = /^[a-z0-9_+-]+(?:\.[a-z0-9_+-]+)*@(?:[a-z0-9](?:[a-z0-9-]*[a-z0-9])?\.)+[a-z]{2,}$/i;
  for (const k of ["support_email", "privacy_email"]) {
    if (!isUnfilled(values[k]) && !email.test(values[k])) {
      problems.push(`${k} must be a single email address suitable for a mailto link`);
    }
  }
  if (!isUnfilled(values.contact_phone) && !/\d/.test(values.contact_phone)) problems.push("contact_phone must contain a phone number");
  if (!/^https:\/\/[a-z0-9.-]+$/i.test(values.site_url)) problems.push("site_url must be https://<domain> with no path");
  for (const k of ["app_store_url", "testflight_url"]) {
    if (values[k] && !/^https:\/\//.test(values[k])) problems.push(`${k} must be empty or start with https://`);
  }
  return problems;
}

/** Replaces {{KEY}} with the company value (HTML-escaped). Unfilled or unknown keys stay as {{KEY}} and are reported. */
export function fillPlaceholders(html, values, onMissing) {
  return html.replace(PLACEHOLDER, (whole, key) => {
    const v = values[key.toLowerCase()];
    if (isUnfilled(v)) { onMissing(key); return whole; }
    return esc(v);
  });
}

/** Wraps any {{KEY}} left in text (never inside a tag) in a highlight. */
function highlightPlaceholders(html) {
  return html.split(/(<[^>]+>)/).map((part) => (part.startsWith("<") ? part : part.replace(PLACEHOLDER,
    (whole, key) => `<mark class="ph" title="Fill in ${key.toLowerCase()} in web/company.json">${whole}</mark>`))).join("");
}

/** Absolute links to our own site become root-relative, and clean routes get their trailing slash. */
function localiseLinks(html, siteUrl) {
  const prefix = new RegExp(`<a href="${siteUrl.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")}(/[^"]*)?"`, "g");
  return html
    .replace(prefix, (_, p) => `<a href="${p || "/"}"`)
    .replace(/<a href="(\/[a-z0-9-]+(?:\/[a-z0-9-]+)*)(#[^"]*)?"/g, (_, p, hash) => `<a href="${p}/${hash ?? ""}"`);
}

// ---------------------------------------------------------------------------------------------------------------
// Layout

function layout({ route, title, description, body, draft, noindex = false, landing = false, kids = false }) {
  const nav = (landing ? [["mailto:{{SUPPORT_EMAIL}}", "Support"]]
    : kids ? [["/kids/", "Okiri Kids"], ["/kids/privacy/", "Privacy"], ["mailto:{{SUPPORT_EMAIL}}", "Contact"]]
    : [["/privacy/", "Privacy"], ["/terms/", "Terms"], ["/support/", "Support"]])
    .map(([href, label]) => `<a href="${href}"${href === route ? ' aria-current="page"' : ""}>${label}</a>`).join("");
  const robots = draft || noindex ? '\n<meta name="robots" content="noindex">' : "";
  const canonical = noindex ? "" : `\n<link rel="canonical" href="{{SITE_URL}}${route}">`;
  return `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>${esc(title)}</title>
<meta name="description" content="${esc(description)}">${canonical}${robots}
<meta name="color-scheme" content="light dark">
<meta name="theme-color" content="#fffbf7" media="(prefers-color-scheme: light)">
<meta name="theme-color" content="#0c0a09" media="(prefers-color-scheme: dark)">
<meta property="og:site_name" content="{{APP_NAME}}">
<meta property="og:title" content="${esc(title)}">
<meta property="og:description" content="${esc(description)}">
<meta property="og:type" content="website">
<meta property="og:url" content="{{SITE_URL}}${route}">
<link rel="icon" href="/static/favicon.svg" type="image/svg+xml">
<link rel="stylesheet" href="/static/site.css">
</head>
<body>
${draft ? '<div class="draft-banner">Draft preview: highlighted values still need filling in (web/company.json). Not for publishing.</div>\n' : ""}<header class="site-header"><div class="wrap">
<a class="brand" href="/"><img src="/static/favicon.svg" alt="" width="28" height="28">{{APP_NAME}}</a>
<nav aria-label="Main">${nav}</nav>
</div></header>
<main id="main"><div class="wrap">
${body}
</div></main>
<footer class="site-footer"><div class="wrap">
${landing ? "" : kids ? `<nav aria-label="Legal"><a href="/kids/">Okiri Kids</a><span aria-hidden="true">·</span><a href="/kids/privacy/">Okiri Kids Privacy Policy</a><span aria-hidden="true">·</span><a href="/">Okiri</a></nav>`
    : `<nav aria-label="Legal"><a href="/privacy/">Privacy Policy</a><span aria-hidden="true">·</span><a href="/terms/">Terms of Service</a><span aria-hidden="true">·</span><a href="/support/">Support</a><span aria-hidden="true">·</span><a href="/delete-account/">Delete account</a></nav>`}
${kids ? "" : `<p class="yt-attr">Developed with <a href="https://www.youtube.com">YouTube</a>. {{APP_NAME}} uses YouTube API Services. YouTube is a trademark of Google LLC.</p>`}
<p>© ${new Date().getUTCFullYear()} ${landing ? "{{APP_NAME}}" : "{{LEGAL_NAME}}"} · <a href="mailto:{{SUPPORT_EMAIL}}">{{SUPPORT_EMAIL}}</a></p>
</div></footer>
</body>
</html>
`;
}

function homeBody(values, landing) {
  const store = values.app_store_url
    ? `<a class="button primary" href="{{APP_STORE_URL}}">Download on the App Store</a>`
    : `<span class="button disabled" aria-disabled="true">Coming soon to the App Store</span>`;
  const beta = values.testflight_url ? `<a class="button secondary" href="{{TESTFLIGHT_URL}}">Join the beta on TestFlight</a>` : "";
  return `<section class="hero">
<img class="logo" src="/static/favicon.svg" alt="" width="72" height="72">
<h1>{{APP_NAME}}</h1>
<p class="tagline">{{TAGLINE}}</p>
<p class="pitch">{{PITCH}}</p>
<div class="cta">${store}${beta}</div>
</section>
<ul class="cards">
<li><strong>Real videos</strong><span>Short clips from native speakers, played in YouTube's own player.</span></li>
<li><strong>Build your vocabulary</strong><span>Look up words in articles and save them for review.</span></li>
<li><strong>Speak with Kiri</strong><span>Practise out loud with an AI tutor. AI can make mistakes.</span></li>
</ul>
<p class="doc-meta home-contact">Questions? <a href="mailto:{{SUPPORT_EMAIL}}">{{SUPPORT_EMAIL}}</a>${landing ? "" : ` · <a href="/privacy/">Privacy Policy</a>`}</p>`;
}

function tocHtml(headings) {
  if (headings.length < 4) return "";
  return `<details class="toc"><summary>Contents</summary><ul>${headings.map((h) => `<li><a href="#${h.id}">${h.html}</a></li>`).join("")}</ul></details>`;
}

// ---------------------------------------------------------------------------------------------------------------
// Build

export function parseArgs(argv) {
  const args = { draft: false, landing: false, quiet: false, out: path.join(WEB_DIR, "dist"), company: path.join(WEB_DIR, "company.json"), include: null };
  for (let i = 0; i < argv.length; i++) {
    const a = argv[i];
    if (a === "--draft") args.draft = true;
    else if (a === "--quiet") args.quiet = true;
    else if (a === "--landing") args.landing = true;
    else if (a === "--out") args.out = path.resolve(argv[++i]);
    else if (a === "--company") args.company = path.resolve(argv[++i]);
    else if (a === "--include") args.include = path.resolve(argv[++i]);
    else throw new Error(`unknown option ${a} (see the top of web/build.mjs)`);
  }
  return args;
}

export function build({ draft = false, landing = false, out, company, include = null, quiet = false, acceptanceReport = ACCEPTANCE_REPORT }) {
  const log = quiet ? () => {} : (m) => console.log(m);
  const values = loadCompany(company);
  if (landing && include) throw new Error("--landing cannot be combined with --include.");
  if (landing && isUnfilled(values.support_email)) values.support_email = "support@okiri.app";
  const missing = new Map(); // KEY -> Set(route)
  const pages = new Map(); // route -> html

  const finish = (route, html) => {
    let page = fillPlaceholders(html, values, (key) => {
      if (!missing.has(key)) missing.set(key, new Set());
      missing.get(key).add(route);
    });
    page = localiseLinks(page, values.site_url);
    if (draft) page = highlightPlaceholders(page);
    pages.set(route, page);
  };

  finish("/", layout({ route: "/", title: `${values.app_name}: ${values.tagline.replace(/\.$/, "")}`, description: values.pitch, body: homeBody(values, landing), draft, landing }));

  for (const p of (landing ? [] : DOC_PAGES)) {
    const md = markdown(fs.readFileSync(path.join(REPO_DIR, p.src), "utf8"));
    let body = md.html;
    if (p.toc) {
      const toc = tocHtml(md.headings);
      const at = body.indexOf("<h2");
      body = at >= 0 ? body.slice(0, at) + toc + "\n" + body.slice(at) : body + toc;
    }
    const title = p.kids ? (md.title ?? p.nav) : `${(md.title ?? p.nav).replace(/^Okiri\s+/, "")} · ${values.app_name}`;
    finish(p.route, layout({ route: p.route, title, description: p.description, body, draft, kids: Boolean(p.kids) }));
  }

  finish("/404.html", layout({ route: "/404.html", title: `Page not found · ${values.app_name}`, description: "This page doesn't exist.", noindex: true, draft, landing,
    body: landing ? `<h1>Page not found</h1><p><a href="/">Back to Okiri</a></p>` : `<h1>That page doesn't exist</h1><p>Try the <a href="/">home page</a>, <a href="/support/">Support</a>, the <a href="/privacy/">Privacy Policy</a> or the <a href="/terms/">Terms of Service</a>.</p>` }));

  // Fail before writing anything when a production build has gaps.
  const problems = draft || landing ? [] : validateCompany(values);
  if (!draft && (missing.size > 0 || problems.length > 0)) {
    if (missing.has("EFFECTIVE_DATE") && missing.has("LAST_UPDATED") && isUnfilled(values.last_updated)) missing.delete("LAST_UPDATED");
    const lines = [...missing].map(([key, routes]) => `  {{${key}}}  → set "${key.toLowerCase()}" in web/company.json   (used on ${[...routes].join(", ")})`);
    const msg = [
      "web/build.mjs: refusing to build: values are missing or wrong.",
      ...lines,
      ...problems.map((p) => `  ${p}`),
      "Fill them in (docs/launch-kit/owner-setup.md, step 1), or run with --draft to preview.",
    ].join("\n");
    const err = new Error(msg);
    err.missing = [...missing.keys()];
    throw err;
  }

  // Write.
  fs.rmSync(out, { recursive: true, force: true });
  fs.mkdirSync(out, { recursive: true });
  let extraSitemap = null;
  let includedHeaders = "";
  if (include) {
    if (!fs.existsSync(include)) throw new Error(`--include folder not found: ${include}`);
    copyDir(include, out);
    for (const f of ["index.html", "404.html", "robots.txt", "_redirects"]) fs.rmSync(path.join(out, f), { force: true });
    const sm = path.join(out, "sitemap.xml");
    if (fs.existsSync(sm)) { fs.renameSync(sm, path.join(out, "sitemap-learn.xml")); extraSitemap = "sitemap-learn.xml"; }
    const hp = path.join(out, "_headers");
    if (fs.existsSync(hp)) { includedHeaders = fs.readFileSync(hp, "utf8"); fs.rmSync(hp); }
    log(`merged ${path.relative(REPO_DIR, include) || include}`);
  }

  for (const [route, html] of pages) {
    const file = route.endsWith(".html") ? path.join(out, route) : path.join(out, route, "index.html");
    writeFile(file, html);
  }
  for (const f of fs.readdirSync(path.join(WEB_DIR, "static"))) {
    fs.mkdirSync(path.join(out, "static"), { recursive: true });
    fs.copyFileSync(path.join(WEB_DIR, "static", f), path.join(out, "static", f));
  }
  if (fs.existsSync(HQ_DIR)) {
    fs.rmSync(path.join(out, "hq"), { recursive: true, force: true });
    copyDir(HQ_DIR, path.join(out, "hq"), HQ_UNPUBLISHED);
    if (acceptanceReport && fs.existsSync(acceptanceReport)) {
      const report = JSON.parse(fs.readFileSync(acceptanceReport, "utf8")); // fail the build on a broken file
      if (!Array.isArray(report)) throw new Error(`${path.relative(REPO_DIR, acceptanceReport)}: expected a JSON array`);
      writeFile(path.join(out, "hq", "data", "acceptance-report.json"), JSON.stringify(report));
      log(`hq: acceptance report (${report.length} languages)`);
    }
  }

  const site = values.site_url;
  writeFile(path.join(out, "robots.txt"), draft
    ? "User-agent: *\nDisallow: /\nDisallow: /hq/\n"
    : `User-agent: *\nAllow: /\nDisallow: /hq/\n\nSitemap: ${site}/sitemap.xml\n${extraSitemap ? `Sitemap: ${site}/${extraSitemap}\n` : ""}`);
  writeFile(path.join(out, "sitemap.xml"), `<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n${
    (landing ? ["/"] : ROUTES).map((r) => `  <url><loc>${esc(site + r)}</loc></url>`).join("\n")}\n</urlset>\n`);

  // Cloudflare Pages headers. The strict CSP covers our pages; with --include it is scoped to them, so the merged
  // site's own scripts and embeds keep working.
  const csp = "default-src 'none'; style-src 'self'; img-src 'self'; base-uri 'none'; form-action 'none'; frame-ancestors 'none'";
  const ours = ["/", "/index.html", "/404.html", ...DOC_PAGES.flatMap((p) => [p.route.replace(/\/$/, ""), `${p.route}*`])];
  const headers = [
    "/*",
    "  Strict-Transport-Security: max-age=63072000; includeSubDomains; preload",
    "  X-Content-Type-Options: nosniff",
    "  Cache-Control: no-transform",
    "  Referrer-Policy: strict-origin-when-cross-origin",
    "  Permissions-Policy: camera=(), microphone=(), geolocation=()",
    "  Cross-Origin-Opener-Policy: same-origin",
    ...(include ? [] : ["  X-Frame-Options: DENY", `  Content-Security-Policy: ${csp}`]),
    ...(draft ? ["  X-Robots-Tag: noindex"] : []),
    "/static/*",
    "  Cache-Control: public, max-age=86400",
    ...(include ? ours.flatMap((r) => [r, "  X-Frame-Options: DENY", `  Content-Security-Policy: ${csp}`]) : []),
    ...hqHeaderBlock(),
  ].join("\n") + "\n";
  // Keep the merged site's own rules except its catch-all (ours replaces it).
  const keptIncluded = includedHeaders.split(/\n(?=\S)/).filter((block) => block.trim() && !block.startsWith("/*\n") && block.trim() !== "/*").join("\n");
  writeFile(path.join(out, "_headers"), headers + (keptIncluded ? `\n# From the merged site\n${keptIncluded.trim()}\n` : ""));

  if (!landing) writeFile(path.join(out, "_redirects"), [
    "/privacy-policy /privacy/ 301",
    "/privacy.html /privacy/ 301",
    "/tos /terms/ 301",
    "/terms-of-service /terms/ 301",
    "/terms.html /terms/ 301",
    "/help /support/ 301",
    "/contact /support/ 301",
    "/delete /delete-account/ 301",
    "/account-deletion /delete-account/ 301",
    "/kids/privacy-policy /kids/privacy/ 301",
    "/kids-privacy /kids/privacy/ 301",
  ].join("\n") + "\n");

  log(`${draft ? "draft" : "production"} build: ${pages.size} pages → ${path.relative(process.cwd(), out) || out}`);
  if (draft && missing.size) log(`unfilled (highlighted): ${[...missing.keys()].map((k) => `{{${k}}}`).join(" ")}`);
  return { out, pages: [...pages.keys()], missing: [...missing.keys()] };
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  try {
    build(parseArgs(process.argv.slice(2)));
  } catch (e) {
    console.error(e.message);
    process.exit(1);
  }
}
