#!/usr/bin/env node
// Tests for the okiri.app build. No dependencies:  node web/test.mjs   (or node --test web/)
// Builds into temporary folders; never touches web/dist.

import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { spawnSync } from "node:child_process";
import { fileURLToPath } from "node:url";
import { build, markdown, ROUTES, REQUIRED_KEYS } from "./build.mjs";

const WEB_DIR = path.dirname(fileURLToPath(import.meta.url));
const REPO_DIR = path.resolve(WEB_DIR, "..");
const COMPANY = path.join(WEB_DIR, "company.json");
const tmp = (name) => fs.mkdtempSync(path.join(os.tmpdir(), `okiri-web-${name}-`));

const PAGE_FILES = [...ROUTES.map((route) => `${route.slice(1)}index.html`), "404.html"];

function filledCompany() {
  const raw = JSON.parse(fs.readFileSync(COMPANY, "utf8"));
  Object.assign(raw, {
    legal_name: "Test Person",
    entity_description: "an individual developer based in Texas, USA",
    mailing_address: "PO Box 1, Austin, TX 78701, USA",
    support_email: "support@okiri.app",
    privacy_email: "privacy@okiri.app",
    governing_law: "the State of Texas, USA",
    effective_date: "1 January 2027",
    testflight_url: "https://testflight.apple.com/join/TESTTEST",
  });
  const file = path.join(tmp("company"), "company.json");
  fs.writeFileSync(file, JSON.stringify(raw, null, 2));
  return file;
}

/** Every root-relative href/src in the built pages resolves to a file, and every #fragment to an id. */
function checkLinks(out, pageFiles = PAGE_FILES) {
  const problems = [];
  const htmlFiles = pageFiles.map((f) => path.join(out, f));
  const idsOf = (file) => new Set([...fs.readFileSync(file, "utf8").matchAll(/\sid="([^"]+)"/g)].map((m) => m[1]));
  const fileFor = (urlPath) => {
    const clean = decodeURIComponent(urlPath);
    const candidate = clean.endsWith("/") ? path.join(out, clean, "index.html") : path.join(out, clean);
    return fs.existsSync(candidate) && fs.statSync(candidate).isFile() ? candidate : null;
  };
  let count = 0;
  for (const file of htmlFiles) {
    const html = fs.readFileSync(file, "utf8");
    for (const m of html.matchAll(/\s(?:href|src)="([^"]+)"/g)) {
      const url = m[1];
      if (/^(https?:|mailto:)/.test(url)) continue;
      count++;
      const [p, frag] = url.split("#");
      const target = p === "" ? file : fileFor(p);
      if (!target) { problems.push(`${path.relative(out, file)}: ${url} → no such file`); continue; }
      if (frag && !idsOf(target).has(frag)) problems.push(`${path.relative(out, file)}: ${url} → no id "${frag}"`);
    }
  }
  return { problems, count };
}

test("landing builds publish product pages without legal drafts", () => {
  const out = tmp("landing");
  const { pages } = build({ landing: true, out, company: COMPANY, quiet: true });
  const pageFiles = pages.map((route) => route.endsWith(".html") ? route.slice(1) : `${route.slice(1)}index.html`);
  assert.deepEqual(checkLinks(out, pageFiles).problems, []);
  assert.ok(pages.includes("/demo/"));
  for (const route of ["/privacy/", "/terms/", "/support/", "/delete-account/"]) {
    assert.ok(!pages.includes(route));
    assert.ok(!fs.existsSync(path.join(out, route, "index.html")));
  }
  const demo = fs.readFileSync(path.join(out, "demo", "index.html"), "utf8");
  assert.match(demo, /id="spanish-market"/);
  assert.match(demo, /id="french-cafe"/);
  assert.doesNotMatch(demo, /<script|\{\{[A-Z_]+\}\}/);
});

test("draft build: every page exists and every internal link resolves", () => {
  const out = tmp("draft");
  const result = build({ draft: true, out, company: COMPANY, quiet: true });
  for (const f of [...PAGE_FILES, "robots.txt", "sitemap.xml", "_headers", "_redirects", "static/site.css", "static/favicon.svg"]) {
    assert.ok(fs.existsSync(path.join(out, f)), `missing ${f}`);
  }
  assert.deepEqual(result.pages.filter((r) => r !== "/404.html").sort(), [...ROUTES].sort());
  const { problems, count } = checkLinks(out);
  assert.deepEqual(problems, []);
  assert.ok(count > 40, `expected many internal links, saw ${count}`);
  // Placeholders are visible, and the draft is never indexed.
  assert.match(fs.readFileSync(path.join(out, "privacy/index.html"), "utf8"), /<mark class="ph"[^>]*>\{\{LEGAL_NAME\}\}<\/mark>/);
  assert.match(fs.readFileSync(path.join(out, "robots.txt"), "utf8"), /Disallow: \//);
  assert.match(fs.readFileSync(path.join(out, "_headers"), "utf8"), /X-Robots-Tag: noindex/);
});

test("_redirects only point at pages that exist", () => {
  const out = tmp("redirects");
  build({ draft: true, out, company: COMPANY, quiet: true });
  for (const line of fs.readFileSync(path.join(out, "_redirects"), "utf8").trim().split("\n")) {
    const [, to] = line.split(/\s+/);
    assert.ok(fs.existsSync(path.join(out, to, "index.html")), `redirect target ${to} missing`);
  }
});

test("production build fails loudly while placeholders are unfilled", () => {
  assert.throws(() => build({ draft: false, out: tmp("fail"), company: COMPANY, quiet: true }), (e) => {
    for (const key of REQUIRED_KEYS) assert.ok(e.missing.includes(key.toUpperCase()), `expected ${key} to be reported`);
    return true;
  });
  const cli = spawnSync(process.execPath, [path.join(WEB_DIR, "build.mjs"), "--out", tmp("cli")], { encoding: "utf8" });
  assert.equal(cli.status, 1);
  assert.match(cli.stderr, /refusing to build/);
  assert.match(cli.stderr, /\{\{LEGAL_NAME\}\}/);
});

test("production build with filled values: no placeholders, indexable, YouTube requirements present", () => {
  const out = tmp("prod");
  build({ draft: false, out, company: filledCompany(), quiet: true });
  for (const f of PAGE_FILES) {
    const html = fs.readFileSync(path.join(out, f), "utf8");
    assert.doesNotMatch(html, /\{\{|\}\}/, `${f} has a placeholder`);
    assert.doesNotMatch(html, /<mark class="ph"|draft-banner/, `${f} has draft markup`);
    assert.doesNotMatch(html, /<script|\sstyle="|\son[a-z]+="/i, `${f} has script or inline style (breaks the CSP)`);
    assert.doesNotMatch(html.replace(/<[^>]+>/g, ""), /\*\*|\]\(|^#{1,6}\s/m, `${f} has unrendered Markdown`);
  }
  const { problems } = checkLinks(out);
  assert.deepEqual(problems, []);

  const home = fs.readFileSync(path.join(out, "index.html"), "utf8");
  assert.match(home, /<h1>Learn from the way people <em>really speak\.<\/em><\/h1>/);
  assert.match(home, /Developed with <a href="https:\/\/www\.youtube\.com">YouTube<\/a>/);
  assert.match(home, /<a href="\/privacy\/">Privacy Policy<\/a>/);
  assert.match(home, /Coming soon to the App Store/);
  assert.match(home, /testflight\.apple\.com\/join\/TESTTEST/);

  const privacy = fs.readFileSync(path.join(out, "privacy/index.html"), "utf8");
  assert.match(privacy, /<h2 id="youtube">/);
  for (const url of ["https://www.youtube.com/t/terms", "https://policies.google.com/privacy", "https://security.google.com/settings/security/permissions"]) {
    assert.ok(privacy.includes(`href="${url}"`), `privacy policy must link ${url}`);
  }
  assert.match(privacy, /uses YouTube API Services/);
  assert.match(privacy, /Test Person/);
  assert.match(privacy, /<link rel="canonical" href="https:\/\/okiri\.app\/privacy\/">/);

  const terms = fs.readFileSync(path.join(out, "terms/index.html"), "utf8");
  assert.match(terms, /agree to be bound by the YouTube Terms of Service/);
  assert.match(terms, /the State of Texas, USA/);

  const robots = fs.readFileSync(path.join(out, "robots.txt"), "utf8");
  assert.match(robots, /Allow: \//);
  assert.match(robots, /Sitemap: https:\/\/okiri\.app\/sitemap\.xml/);
  const headers = fs.readFileSync(path.join(out, "_headers"), "utf8");
  assert.match(headers, /Strict-Transport-Security: max-age=\d+; includeSubDomains; preload/);
  assert.match(headers, /Content-Security-Policy: default-src 'none'/);
  assert.doesNotMatch(headers, /X-Robots-Tag/);
});

test("--include merges a prebuilt site without losing the legal pages", () => {
  const extra = tmp("extra");
  fs.mkdirSync(path.join(extra, "french"), { recursive: true });
  fs.writeFileSync(path.join(extra, "french", "index.html"), "<!doctype html><title>French</title>");
  fs.writeFileSync(path.join(extra, "index.html"), "<!doctype html><title>Marketing root</title>");
  fs.writeFileSync(path.join(extra, "sitemap.xml"), "<urlset></urlset>");
  fs.writeFileSync(path.join(extra, "_headers"), "/assets/*\n  Cache-Control: immutable\n/*\n  X-Content-Type-Options: nosniff\n");
  const out = tmp("merged");
  build({ draft: false, out, company: filledCompany(), include: extra, quiet: true });
  assert.ok(fs.existsSync(path.join(out, "french", "index.html")));
  assert.match(fs.readFileSync(path.join(out, "index.html"), "utf8"), /<h1>Learn from the way people <em>really speak\.<\/em><\/h1>/);
  assert.ok(fs.existsSync(path.join(out, "sitemap-learn.xml")));
  assert.match(fs.readFileSync(path.join(out, "robots.txt"), "utf8"), /sitemap-learn\.xml/);
  const headers = fs.readFileSync(path.join(out, "_headers"), "utf8");
  assert.match(headers, /\/assets\/\*\n {2}Cache-Control: immutable/);
  assert.match(headers, /\/privacy\/\*\n {2}X-Frame-Options: DENY\n {2}Content-Security-Policy/);
});

test("the app's legal URLs point at pages this site builds", () => {
  const tuning = fs.readFileSync(path.join(REPO_DIR, "ios/Okiri/Services/Tuning.swift"), "utf8");
  const site = JSON.parse(fs.readFileSync(COMPANY, "utf8")).site_url;
  for (const name of ["legalPrivacyPolicyURL", "legalTermsURL", "legalSupportURL"]) {
    const m = tuning.match(new RegExp(`static let ${name}: String = "([^"]+)"`));
    assert.ok(m, `Tuning.${name} not found`);
    assert.ok(m[1].startsWith(site + "/"), `Tuning.${name} (${m[1]}) is not on ${site}`);
    const route = m[1].slice(site.length).replace(/\/?$/, "/");
    assert.ok(ROUTES.includes(route), `Tuning.${name} → ${route} is not a built page`);
  }
});

test("markdown: headings with ids, nested lists, tables, hard breaks", () => {
  const { html, title, headings } = markdown("# T\n\nA **b**\\\nC [d](https://e.example)\n\n## Two {#two}\n\n- one\n  - nested\n- two\n  continued\n\n| a | b |\n|---|---|\n| 1 | 2 |\n");
  assert.equal(title, "T");
  assert.deepEqual(headings.map((h) => h.id), ["two"]);
  assert.match(html, /<p>A <strong>b<\/strong><br>\nC <a href="https:\/\/e\.example">d<\/a><\/p>/);
  assert.match(html, /<ul><li>one<ul><li>nested<\/li><\/ul><\/li><li>two continued<\/li><\/ul>/);
  assert.match(html, /<th scope="col">a<\/th>.*<td>2<\/td>/s);
});
