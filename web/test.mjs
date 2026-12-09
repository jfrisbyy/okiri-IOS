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

const PAGE_FILES = ["index.html", "privacy/index.html", "terms/index.html", "support/index.html", "delete-account/index.html", "404.html"];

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
function checkLinks(out) {
  const problems = [];
  const htmlFiles = PAGE_FILES.map((f) => path.join(out, f));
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
  assert.match(home, /<h1>Okiri<\/h1>/);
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
  assert.doesNotMatch(headers.split("\n/hq/*\n")[0], /X-Robots-Tag/, "the public pages must be indexable (only /hq/* is noindex)");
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
  assert.match(fs.readFileSync(path.join(out, "index.html"), "utf8"), /<h1>Okiri<\/h1>/);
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

test("Okiri HQ: published under /hq/ with self-hosted scripts, its own CSP, and kept out of search", () => {
  for (const [mode, opts] of [["draft", { draft: true, company: COMPANY }], ["production", { draft: false, company: filledCompany() }]]) {
    const out = tmp(`hq-${mode}`);
    build({ ...opts, out, quiet: true });
    const page = path.join(out, "hq", "index.html");
    assert.ok(fs.existsSync(page), `${mode}: dist/hq/index.html missing`);
    const html = fs.readFileSync(page, "utf8");
    const scripts = [...html.matchAll(/<script\b([^>]*)>([\s\S]*?)<\/script>/gi)];
    assert.ok(scripts.length >= 3, `${mode}: expected the vendored supabase-js, config.js and hq.js`);
    for (const [, attrs, bodyText] of scripts) {
      const src = attrs.match(/\ssrc="([^"]+)"/);
      assert.ok(src, `${mode}: inline <script> in hq/index.html (the CSP blocks it)`);
      assert.equal(bodyText.trim(), "", `${mode}: <script src> with a body`);
      assert.doesNotMatch(src[1], /^(https?:)?\/\//, `${mode}: third-party script ${src[1]}`);
      assert.ok(fs.existsSync(path.join(out, "hq", src[1])), `${mode}: script ${src[1]} not published`);
    }
    for (const m of html.matchAll(/<link\b[^>]*href="([^"]+)"/gi)) assert.doesNotMatch(m[1], /^(https?:)?\/\//, `${mode}: external ${m[1]}`);
    assert.doesNotMatch(html, /\sstyle="|<style\b|\son[a-z]+="/i, `${mode}: inline style or handler in hq/index.html`);
    assert.match(html, /<meta name="robots" content="noindex, nofollow">/);
    assert.ok(!fs.existsSync(path.join(out, "hq", "test")), `${mode}: hq/test must not be published`);
    assert.ok(!fs.existsSync(path.join(out, "hq", "README.md")), `${mode}: hq/README.md must not be published`);
    for (const f of ["sw.js", "manifest.webmanifest"]) assert.ok(fs.existsSync(path.join(out, "hq", f)), `${mode}: hq/${f} must be published`);
    assert.match(html, /<link rel="manifest" href="manifest\.webmanifest">/, `${mode}: no manifest link`);
    for (const f of ["hq.js", "sw.js"]) {
      const js = fs.readFileSync(path.join(out, "hq", f), "utf8");
      assert.doesNotMatch(js, /\.innerHTML\s*=|insertAdjacentHTML|document\.write|setAttribute\(\s*["']style/, `${mode}: ${f} writes HTML or inline styles`);
    }

    const headers = fs.readFileSync(path.join(out, "_headers"), "utf8");
    const block = headers.split(/\n(?=\S)/).find((b) => b.startsWith("/hq/*\n"));
    assert.ok(block, `${mode}: no /hq/* block in _headers`);
    assert.match(block, /^ {2}! Content-Security-Policy$/m);
    assert.match(block, /^ {2}Content-Security-Policy: default-src 'none'; script-src 'self'; style-src 'self'; img-src 'self' data:; connect-src https:\/\/ubclvjqvddglcsvgxlaz\.supabase\.co 'self'; worker-src 'self'; manifest-src 'self'; base-uri 'none'; form-action 'none'; frame-ancestors 'none'$/m);
    assert.match(block, /^ {2}X-Robots-Tag: noindex, nofollow$/m);
    assert.match(block, /^ {2}Cache-Control: no-store$/m);
    assert.match(block, /^ {2}X-Frame-Options: DENY$/m);
    assert.match(block, /^ {2}Referrer-Policy: no-referrer$/m);

    assert.match(fs.readFileSync(path.join(out, "robots.txt"), "utf8"), /^Disallow: \/hq\/$/m, `${mode}: robots.txt must disallow /hq/`);
    assert.doesNotMatch(fs.readFileSync(path.join(out, "sitemap.xml"), "utf8"), /\/hq/, `${mode}: /hq in the sitemap`);
  }
});

test("Okiri HQ: --include keeps the /hq/* block and its CSP", () => {
  const extra = tmp("hq-extra");
  fs.writeFileSync(path.join(extra, "index.html"), "<!doctype html><title>x</title>");
  const out = tmp("hq-merged");
  build({ draft: false, out, company: filledCompany(), include: extra, quiet: true });
  assert.ok(fs.existsSync(path.join(out, "hq", "index.html")));
  assert.match(fs.readFileSync(path.join(out, "_headers"), "utf8"), /\/hq\/\*\n {2}! Content-Security-Policy\n[\s\S]*?connect-src https:\/\/ubclvjqvddglcsvgxlaz\.supabase\.co/);
  assert.match(fs.readFileSync(path.join(out, "robots.txt"), "utf8"), /Disallow: \/hq\//);
});

test("Okiri HQ: the CSP allows the site itself for fetches, the service worker and the manifest, and nothing wider", () => {
  const out = tmp("hq-csp");
  build({ draft: true, out, company: COMPANY, quiet: true, acceptanceReport: null });
  const block = fs.readFileSync(path.join(out, "_headers"), "utf8").split(/\n(?=\S)/).find((b) => b.startsWith("/hq/*\n"));
  const csp = block.match(/^ {2}Content-Security-Policy: (.+)$/m)[1];
  const dir = Object.fromEntries(csp.split(/;\s*/).map((d) => { const [k, ...v] = d.trim().split(/\s+/); return [k, v]; }));
  assert.deepEqual(dir["connect-src"].sort(), ["'self'", "https://ubclvjqvddglcsvgxlaz.supabase.co"].sort());
  assert.deepEqual(dir["worker-src"], ["'self'"]);
  assert.deepEqual(dir["manifest-src"], ["'self'"]);
  assert.deepEqual(dir["script-src"], ["'self'"]);
  assert.deepEqual(dir["default-src"], ["'none'"]);
  assert.doesNotMatch(csp, /\*|unsafe-|blob:|https:\s|http:/, "no wildcard, unsafe-*, blob: or scheme source");
  const sw = fs.readFileSync(path.join(out, "hq", "sw.js"), "utf8");
  assert.doesNotMatch(sw, /addEventListener\(\s*["']fetch["']|\bonfetch\b|\bcaches\.\w+\(/, "sw.js must not intercept fetches or cache");
  const manifest = JSON.parse(fs.readFileSync(path.join(out, "hq", "manifest.webmanifest"), "utf8"));
  assert.equal(manifest.display, "standalone");
  assert.equal(manifest.start_url, "./");
});

test("Okiri HQ: the acceptance report is published to /hq/data/ when present, and its absence is not an error", () => {
  const sample = path.join(WEB_DIR, "hq", "test", "acceptance-report.sample.json");
  const out = tmp("hq-report");
  build({ draft: true, out, company: COMPANY, quiet: true, acceptanceReport: sample });
  const published = path.join(out, "hq", "data", "acceptance-report.json");
  assert.ok(fs.existsSync(published), "report not copied");
  assert.deepEqual(JSON.parse(fs.readFileSync(published, "utf8")), JSON.parse(fs.readFileSync(sample, "utf8")));
  assert.ok(!fs.existsSync(path.join(out, "hq", "test")), "the sample report (hq/test) must not be published");

  const out2 = tmp("hq-noreport");
  build({ draft: true, out: out2, company: COMPANY, quiet: true, acceptanceReport: path.join(tmp("none"), "acceptance-report.json") });
  assert.ok(fs.existsSync(path.join(out2, "hq", "index.html")));
  assert.ok(!fs.existsSync(path.join(out2, "hq", "data")), "no data folder without a report");

  const bad = path.join(tmp("bad"), "acceptance-report.json");
  fs.writeFileSync(bad, "{not json");
  assert.throws(() => build({ draft: true, out: tmp("hq-bad"), company: COMPANY, quiet: true, acceptanceReport: bad }));
});
