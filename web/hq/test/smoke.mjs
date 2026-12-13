#!/usr/bin/env node
// Okiri HQ smoke test in headless Chromium (Playwright). Never talks to the real Supabase project: every request to
// it is answered from web/hq/test/fixtures.json (shapes from backend/migrations/0080_okiri_hq.sql).
//
//   node web/hq/test/smoke.mjs [--shots <dir>]
//
// Builds a draft site into a temp folder, serves it locally with the /hq/* headers from the built _headers (so the
// real CSP applies), then walks: sign-in form → password sign-in → TOTP enrolment → every tab → store-mode change
// (reason + STORE required) → a stale write (40001) → hq-logs not connected → the v1.1 tabs (languages, providers,
// approvals, alerts, the rollouts editor, push on a device; docs/okiri-hq-v11.md) → lost access (42501) → sign out →
// a non-admin account. Fails on any console error, page error or CSP violation.

import fs from "node:fs";
import http from "node:http";
import os from "node:os";
import path from "node:path";
import { createRequire } from "node:module";
import { fileURLToPath } from "node:url";
import { build } from "../../build.mjs";

const require = createRequire(import.meta.url);
const { chromium } = require("playwright");

const HERE = path.dirname(fileURLToPath(import.meta.url));
const WEB_DIR = path.resolve(HERE, "..", "..");
const argv = process.argv.slice(2);
const SHOTS = path.resolve(argv.includes("--shots") ? argv[argv.indexOf("--shots") + 1] : fs.mkdtempSync(path.join(os.tmpdir(), "okiri-hq-shots-")));
fs.mkdirSync(SHOTS, { recursive: true });

// ── Fixtures, with every date moved so the fixture's "asOf" day is today (UTC) ────────────────────────────────
const raw = JSON.parse(fs.readFileSync(path.join(HERE, "fixtures.json"), "utf8"));
const shiftMs = Date.parse(`${new Date().toISOString().slice(0, 10)}T00:00:00Z`) - Date.parse(`${raw.asOf}T00:00:00Z`);
function shift(v) {
  if (typeof v === "string" && /^\d{4}-\d{2}-\d{2}/.test(v)) {
    const isDay = v.length === 10;
    const d = new Date(Date.parse(isDay ? `${v}T00:00:00Z` : v) + shiftMs).toISOString();
    return isDay ? d.slice(0, 10) : d;
  }
  if (Array.isArray(v)) return v.map(shift);
  if (v && typeof v === "object") return Object.fromEntries(Object.entries(v).map(([k, x]) => [k, shift(x)]));
  return v;
}
const FX = shift(raw);
FX.config.switches.forEach((sw, i) => { sw.updated_at = raw.config.switches[i].updated_at; }); // keep exact timestamps

// ── Build and serve ────────────────────────────────────────────────────────────────────────────────────────────
const out = fs.mkdtempSync(path.join(os.tmpdir(), "okiri-hq-dist-"));
const REPORT = path.join(HERE, "acceptance-report.sample.json");
const VECTORS = JSON.parse(fs.readFileSync(path.resolve(WEB_DIR, "..", "backend", "supabase", "functions", "tests", "support", "rollout_vectors.json"), "utf8"));
build({ draft: true, out, company: path.join(WEB_DIR, "company.json"), quiet: true, acceptanceReport: REPORT });
const hqBlock = fs.readFileSync(path.join(out, "_headers"), "utf8").split(/\n(?=\S)/).find((b) => b.startsWith("/hq/*\n"));
const hqHeaders = Object.fromEntries(hqBlock.split("\n").slice(1).map((l) => l.trim()).filter((l) => l && !l.startsWith("!"))
  .map((l) => [l.slice(0, l.indexOf(":")), l.slice(l.indexOf(":") + 1).trim()]));
const TYPES = { ".html": "text/html; charset=utf-8", ".js": "text/javascript", ".css": "text/css", ".svg": "image/svg+xml", ".json": "application/json", ".txt": "text/plain", ".webmanifest": "application/manifest+json" };
const server = http.createServer((req, res) => {
  const url = new URL(req.url, "http://x");
  let file = path.join(out, decodeURIComponent(url.pathname));
  if (!file.startsWith(out)) { res.writeHead(403).end(); return; }
  if (fs.existsSync(file) && fs.statSync(file).isDirectory()) file = path.join(file, "index.html");
  if (!fs.existsSync(file)) { res.writeHead(404).end("not found"); return; }
  const headers = { "Content-Type": TYPES[path.extname(file)] || "application/octet-stream" };
  if (url.pathname.startsWith("/hq/")) Object.assign(headers, hqHeaders);
  res.writeHead(200, headers).end(fs.readFileSync(file));
});
await new Promise((r) => server.listen(0, "127.0.0.1", r));
const ORIGIN = `http://127.0.0.1:${server.address().port}`;

// ── A fake Supabase (auth, PostgREST RPCs, the hq-logs function) ─────────────────────────────────────────────
const SUPABASE = "https://ubclvjqvddglcsvgxlaz.supabase.co";
const b64u = (o) => Buffer.from(JSON.stringify(o)).toString("base64url");
function session(aal) {
  const now = Math.floor(Date.now() / 1000);
  const user = fake.user();
  return {
    access_token: `${b64u({ alg: "HS256", typ: "JWT" })}.${b64u({ sub: user.id, aal, role: "authenticated", email: user.email, iat: now, exp: now + 3600, session_id: "s1", is_anonymous: false })}.c2ln`,
    token_type: "bearer", expires_in: 3600, expires_at: now + 3600, refresh_token: `r-${aal}`, user,
  };
}
const fake = {
  aal: "aal1", listed: true, pinned: true, factors: [], logsConnected: true, failJobs: false, staleWrite: false, lostAdmin: false,
  writes: [], rpcCalls: [], v11Writes: [], reliabilityInstalled: true,
  user() {
    return { id: "00000000-0000-4000-8000-000000000001", aud: "authenticated", role: "authenticated", email: "owner@example.com",
      app_metadata: {}, user_metadata: {}, created_at: "2026-01-01T00:00:00Z", factors: this.factors };
  },
};
const V11_WRITES = new Set(["hq_set_rollout", "hq_set_provider_route", "hq_decide_approval", "hq_ack_alert", "hq_set_alert_settings", "hq_push_subscribe", "hq_push_unsubscribe"]);
const lastWrite = (fn) => fake.v11Writes.filter((w) => w.fn === fn).at(-1);
const same = (a, b) => JSON.stringify(a) === JSON.stringify(b);
const CORS = { "Access-Control-Allow-Origin": "*", "Access-Control-Allow-Headers": "*", "Access-Control-Allow-Methods": "GET,POST,PUT,PATCH,DELETE,OPTIONS" };
const reply = (route, status, body) => route.fulfill({ status, headers: { ...CORS, "Content-Type": "application/json" }, body: body === undefined ? "" : JSON.stringify(body) });
const pgError = (code, message) => ({ code, message, details: null, hint: null });

async function supabaseRoute(route) {
  const req = route.request();
  const url = new URL(req.url());
  const p = url.pathname;
  if (req.method() === "OPTIONS") return route.fulfill({ status: 204, headers: CORS });
  const body = (() => { try { return req.postDataJSON(); } catch { return null; } })();

  if (p === "/auth/v1/token") {
    if (url.searchParams.get("grant_type") === "password") return reply(route, 200, session(fake.aal));
    return reply(route, 200, session(fake.aal));
  }
  if (p === "/auth/v1/user") return reply(route, 200, fake.user());
  if (p === "/auth/v1/logout") return route.fulfill({ status: 204, headers: CORS });
  if (p === "/auth/v1/factors" && req.method() === "POST") {
    const f = { id: "f-totp-1", factor_type: "totp", friendly_name: body.friendly_name, status: "unverified", created_at: new Date().toISOString(), updated_at: new Date().toISOString() };
    fake.factors = [f];
    const svg = "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 10 10'><rect width='10' height='10' fill='white'/><rect x='1' y='1' width='3' height='3'/><rect x='6' y='1' width='3' height='3'/><rect x='1' y='6' width='3' height='3'/><rect x='5' y='5' width='2' height='2'/></svg>";
    return reply(route, 200, { id: f.id, type: "totp", friendly_name: f.friendly_name, totp: { qr_code: svg, secret: "JBSWY3DPEHPK3PXP", uri: "otpauth://totp/Okiri:owner?secret=JBSWY3DPEHPK3PXP" } });
  }
  let m;
  if ((m = p.match(/^\/auth\/v1\/factors\/([^/]+)\/challenge$/))) return reply(route, 200, { id: "c-1", type: "totp", expires_at: Math.floor(Date.now() / 1000) + 300 });
  if ((m = p.match(/^\/auth\/v1\/factors\/([^/]+)\/verify$/))) {
    if (body.code !== "123456") return reply(route, 422, { code: "mfa_verification_failed", msg: "Invalid TOTP code entered", error_code: "mfa_verification_failed" });
    fake.factors = fake.factors.map((f) => ({ ...f, status: "verified" }));
    fake.aal = "aal2";
    return reply(route, 200, session("aal2"));
  }
  if ((m = p.match(/^\/auth\/v1\/factors\/([^/]+)$/)) && req.method() === "DELETE") {
    fake.factors = fake.factors.filter((f) => f.id !== m[1]);
    return reply(route, 200, { id: m[1] });
  }

  if ((m = p.match(/^\/rest\/v1\/rpc\/(hq_[a-z_]+)$/))) {
    const fn = m[1];
    fake.rpcCalls.push({ fn, body });
    const admin = fake.aal === "aal2" && fake.listed && fake.pinned && !fake.lostAdmin;
    if (fn === "hq_whoami") return reply(route, 200, { signed_in: true, aal: fake.lostAdmin ? "aal1" : fake.aal, listed: fake.listed, factor_pinned: fake.listed && fake.pinned, admin });
    if (!admin) return reply(route, 403, pgError("42501", "hq: not authorised"));
    if (fn === "hq_jobs" && fake.failJobs) { fake.lostAdmin = true; return reply(route, 403, pgError("42501", "hq: not authorised")); }
    if (fn === "hq_set_config") {
      fake.writes.push(body);
      if (fake.staleWrite) return reply(route, 409, pgError("40001", `hq: ${body.p_key} changed since you loaded it; reload and try again`));
      return reply(route, 200, { key: body.p_key, value: body.p_value, changed: true, updated_at: new Date().toISOString() });
    }
    if (fn === "hq_reliability") return reply(route, 200, fake.reliabilityInstalled ? FX.reliability : FX.reliability_not_installed);
    if (fn === "hq_approvals") return reply(route, 200, body && body.p_status === "decided" ? FX.approvals_decided : FX.approvals_pending);
    if (fn === "hq_alerts") return reply(route, 200, FX.alerts);
    if (V11_WRITES.has(fn)) {
      fake.v11Writes.push({ fn, body });
      if (fake.staleWrite) return reply(route, 409, pgError("40001", `hq: changed since you loaded it; reload and try again`));
      return reply(route, 200, fn === "hq_push_subscribe" ? { id: 6, host: "fcm.googleapis.com" } : { changed: true, updated_at: new Date().toISOString() });
    }
    const map = { hq_overview: FX.overview, hq_usage: FX.usage, hq_spend: FX.spend, hq_content: FX.content, hq_jobs: FX.jobs, hq_config: FX.config, hq_providers: FX.providers, hq_pipeline: FX.pipeline };
    if (map[fn]) return reply(route, 200, map[fn]);
    return reply(route, 404, pgError("PGRST202", `no function ${fn}`));
  }
  if (p === "/functions/v1/hq-logs") {
    const auth = req.headers().authorization || "";
    if (!auth.startsWith("Bearer ") || req.headers().apikey !== "sb_publishable_67N2r32_JjV9rUzufnqjqQ_6vqgj9kb") return reply(route, 401, { error: "missing auth" });
    return reply(route, 200, fake.logsConnected ? FX.logs_connected : FX.logs_disconnected);
  }
  return reply(route, 404, { error: `unhandled ${req.method()} ${p}` });
}

// ── Run ──────────────────────────────────────────────────────────────────────────────────────────────────────
const results = [];
const pass = (name) => { results.push(name); console.log(`ok - ${name}`); };
function assert(cond, msg) { if (!cond) throw new Error(`FAILED: ${msg}`); }

const browser = await chromium.launch({ executablePath: process.env.CHROMIUM_PATH });
let failed = false;
try {
  const context = await browser.newContext({ viewport: { width: 1280, height: 900 } });
  const page = await context.newPage();
  const problems = [];
  let allowHttpErrors = false; // the wrong-code, 40001 and 42501 steps answer 4xx on purpose
  page.on("console", (msg) => {
    if (msg.type() !== "error") return;
    if (allowHttpErrors && /Failed to load resource: the server responded with a status of (403|404|409|422)/.test(msg.text())) return;
    problems.push(`console: ${msg.text()}`);
  });
  page.on("pageerror", (e) => problems.push(`pageerror: ${e.message}`));
  page.on("response", (r) => { if (r.status() === 403) console.log("DEBUG403", r.url(), r.request().postData(), results.length); });
  page.on("dialog", (d) => { problems.push(`unexpected dialog: ${d.message()}`); d.dismiss(); });
  await context.route(`${SUPABASE}/**`, supabaseRoute);
  // Anything else off-site would be a CSP violation anyway; make it loud.
  await context.route((u) => !u.href.startsWith(ORIGIN) && !u.href.startsWith(SUPABASE), (r) => { problems.push(`off-site request: ${r.request().url()}`); r.abort(); });

  // 1. Signed out: the sign-in form.
  const resp = await page.goto(`${ORIGIN}/hq/`);
  assert(resp.headers()["content-security-policy"]?.includes("connect-src https://ubclvjqvddglcsvgxlaz.supabase.co"), "CSP header served");
  await page.waitForSelector("#screen-signin:not([hidden])");
  assert(await page.isVisible("#in-email") && await page.isVisible("#in-password"), "sign-in form fields");
  assert(!(await page.$("#btn-magic")), "no email-link sign-in (its PKCE verifier cannot live in a per-tab store)");
  assert(!(await page.content()).match(/sign ?up/i), "no sign-up offered");
  await page.screenshot({ path: path.join(SHOTS, "01-signin.png") });
  assert(problems.length === 0, problems.join("\n"));
  pass("sign-in form renders with no console errors under the /hq/* CSP");

  // 2. Password sign-in at aal1 with no factor → TOTP enrolment.
  await page.fill("#in-email", "owner@example.com");
  await page.fill("#in-password", "pw");
  await page.click("#form-signin button[type=submit]");
  await page.waitForSelector("#mfa-enrol:not([hidden])");
  await page.waitForFunction(() => document.getElementById("mfa-qr").naturalWidth > 0);
  assert((await page.textContent("#mfa-secret")) === "JBSWY3DPEHPK3PXP", "TOTP secret shown");
  await page.screenshot({ path: path.join(SHOTS, "02-mfa-enrol.png") });
  allowHttpErrors = true; // the wrong code below answers 422
  await page.fill("#in-code", "000000");
  await page.click("#form-mfa button[type=submit]");
  await page.waitForFunction(() => /didn't work/.test(document.getElementById("mfa-msg").textContent));
  allowHttpErrors = false;
  await page.fill("#in-code", "123456");
  await page.click("#form-mfa button[type=submit]");
  await page.waitForSelector("#screen-app:not([hidden])");
  await page.waitForSelector("#panel-overview .tiles");
  pass("password sign-in → TOTP enrolment (QR + secret) → verify → dashboard");

  // 3. Every tab renders with data.
  const tabs = ["overview", "usage", "spend", "content", "languages", "health", "providers", "approvals", "alerts", "controls"];
  for (const [i, tab] of tabs.entries()) {
    await page.click(`#tabs button[data-tab=${tab}]`);
    await page.waitForSelector(`#panel-${tab} .panel`);
    await page.screenshot({ path: path.join(SHOTS, `${String(i + 3).padStart(2, "0")}-${tab}.png`), fullPage: true });
  }
  assert(await page.locator("#panel-usage svg.chart rect.bar").count() >= 14, "usage chart bars");
  assert(await page.locator("#panel-spend .budget").count() === 6, "six budget bars");
  assert((await page.textContent("#panel-spend")).includes("estimate"), "estimates marked");
  assert(await page.locator("#panel-health tr.bad, #panel-health tr.warn").count() >= 3, "unhealthy rows highlighted");
  assert((await page.textContent("#panel-health")).includes("<script>alert(1)</script> must render as text"), "log text escaped");
  assert(await page.locator("#panel-controls table b").count() === 0 && (await page.textContent("#panel-controls")).includes("<b>long</b>"), "audit reason escaped");
  // Content: the per-language pipeline table (hq_pipeline).
  const pipeText = await page.textContent("#panel-content");
  assert(pipeText.includes("23 (of 60 candidates)"), "fr videos waiting on captions");
  assert(pipeText.includes("Last news run") && pipeText.includes("Last discover run") && pipeText.includes("Last reverse run"), "run columns");
  assert(pipeText.includes("OpenRouter 402 at step 2"), "pipeline failure stats shown");
  assert(await page.locator("#panel-content tr.bad").count() >= 2, "failing pipeline rows highlighted");
  assert(problems.length === 0, problems.join("\n"));
  pass("all ten tabs render from fixtures; chart, budgets, highlights; data inserted as text");

  // 4. Store mode needs a reason and the word STORE, and sends the loaded updated_at.
  await page.click("#tabs button[data-tab=controls]");
  await page.click(".store-card button");
  await page.waitForSelector("#confirm-dialog[open]");
  assert(await page.isDisabled("#confirm-ok"), "apply disabled before a reason");
  await page.fill("#confirm-reason", "App Store review build");
  assert(await page.isDisabled("#confirm-ok"), "apply disabled before STORE");
  await page.fill("#confirm-word", "store");
  assert(await page.isDisabled("#confirm-ok"), "lower-case store is not enough");
  await page.fill("#confirm-word", "STORE");
  assert(!(await page.isDisabled("#confirm-ok")), "apply enabled");
  await page.screenshot({ path: path.join(SHOTS, "09-confirm-store-mode.png") });
  const configCallsBefore = fake.rpcCalls.filter((c) => c.fn === "hq_config").length;
  await page.click("#confirm-ok");
  await page.waitForSelector("#confirm-dialog:not([open])", { state: "attached" });
  await page.waitForFunction(() => /store_mode saved/.test(document.getElementById("banners").textContent));
  const w = fake.writes.at(-1);
  assert(w.p_key === "store_mode" && w.p_value === true && w.p_reason === "App Store review build" && w.p_expected_updated_at === "2026-12-08T09:12:44.123456+00:00", `hq_set_config args ${JSON.stringify(w)}`);
  assert(fake.rpcCalls.filter((c) => c.fn === "hq_config").length > configCallsBefore, "config reloaded after the write");
  pass("store mode: reason + STORE required; hq_set_config gets key, value, reason, exact updated_at; config reloads");

  // 5. A feature flag added, and a stale write (40001).
  await page.fill(".flag-add input[type=text]", "Bad-Name");
  await page.click(".flag-add button");
  assert((await page.textContent(".flag-add .msg")).includes("a-z"), "flag name validated");
  await page.fill(".flag-add input[type=text]", "dark_feed");
  await page.click(".flag-add button");
  await page.waitForSelector("#confirm-dialog[open]");
  assert((await page.isHidden("#confirm-word-wrap")), "STORE word only for store_mode");
  await page.fill("#confirm-reason", "try it");
  await page.click("#confirm-ok");
  await page.waitForSelector("#confirm-dialog:not([open])", { state: "attached" });
  assert(JSON.stringify(fake.writes.at(-1).p_value) === JSON.stringify({ new_paywall: false, story_mode: true, dark_feed: true }), "features object sent whole");
  allowHttpErrors = true;
  fake.staleWrite = true;
  await page.locator(".switch-row", { hasText: "kiri_chat" }).locator(".toggle").click();
  await page.waitForSelector("#confirm-dialog[open]");
  await page.fill("#confirm-reason", "test");
  await page.click("#confirm-ok");
  await page.waitForFunction(() => /changed since this page loaded it/.test(document.getElementById("banners").textContent));
  fake.staleWrite = false;
  pass("feature flag add validated and sent; a 40001 tells the owner and reloads");

  // 6. hq-logs not connected never breaks the page.
  fake.logsConnected = false;
  await page.click("#tabs button[data-tab=health]");
  await page.click("#btn-refresh");
  await page.waitForFunction(() => /Not connected/.test(document.getElementById("panel-health").textContent));
  assert((await page.textContent("#panel-health")).includes("HQ_MANAGEMENT_TOKEN is not set"), "reason shown");
  assert(await page.locator("#panel-health tr").count() > 5, "rest of Health still rendered");
  pass("hq-logs connected=false shows Not connected with the reason; the tab still renders");

  // 6a. Languages: the report joined with hq_content and the rollouts; the FNV bucket matches the shared vectors.
  await page.click("#tabs button[data-tab=languages]");
  await page.waitForSelector("#panel-languages table");
  assert(await page.locator("#panel-languages tbody tr").count() === 44, "44 language rows");
  const langText = await page.textContent("#panel-languages");
  assert(/curriculum gate 16 of 44, runtime 0 of 44/i.test(langText), "gate summary");
  const fr = page.locator("#panel-languages tbody tr", { hasText: "fr · French" });
  assert(await fr.count() === 1, "fr joined with hq_content's display name");
  const frText = await fr.textContent();
  assert(frText.includes("kiri_chat: 100%") && frText.includes("story_mode: 25%"), `fr rollouts column: ${frText}`);
  assert((await fr.locator(".pill.bad[title^='R3 Lexicon']").getAttribute("title")).includes("lexiconVersion not set"), "R3 FAIL with its message in the title");
  assert((await page.locator("#panel-languages tbody tr", { hasText: "ht · Haitian Creole" }).textContent()).includes("kiri_chat: off"), "ht rollout off");
  const fnvBad = await page.evaluate((vs) => vs.filter((v) => window.OKIRI_HQ_ROLLOUT.fnv1a32(`${v.name}:${v.installId}`) !== v.hash
    || window.OKIRI_HQ_ROLLOUT.bucket(v.name, v.installId) !== v.bucket), VECTORS);
  assert(VECTORS.length >= 10 && fnvBad.length === 0, `FNV vectors differ: ${JSON.stringify(fnvBad)}`);
  allowHttpErrors = true;
  await page.route("**/hq/data/acceptance-report.json", (r) => r.fulfill({ status: 404, body: "not found" }));
  await page.click("#btn-refresh");
  await page.waitForFunction(() => /No acceptance report in this build/.test(document.getElementById("panel-languages").textContent));
  await page.unroute("**/hq/data/acceptance-report.json");
  allowHttpErrors = false;
  pass(`languages: 44 rows, gate summary, checks with messages, flags and rollouts joined; ${VECTORS.length} FNV vectors match; no report → said so`);

  // 6b. Providers: cards, switch (reason, exact args), checks, alerts as text; "not installed" without 0037.
  await page.click("#tabs button[data-tab=providers]");
  await page.waitForSelector("#panel-providers .provider-card");
  assert(await page.locator("#panel-providers .provider-card").count() === 2, "two provider cards");
  assert((await page.textContent("#panel-providers")).includes("62%"), "pass rate as a percentage");
  // The at-a-glance strip (hq_providers): five cards, usage vs caps, 402/429 signals.
  assert(await page.locator("#panel-providers .glance").count() === 5, "five at-a-glance cards");
  const glance = await page.textContent("#panel-providers .glance-grid");
  assert(glance.includes("$3.10 / $5"), "OpenRouter backend spend vs cap");
  assert(glance.includes("95 / 100 credits (95%)"), "Supadata credits vs plan cap");
  assert(glance.includes("7,200 / 10,000 units (72%)") || glance.includes("7 200 / 10 000"), "YouTube units vs cap");
  assert(glance.includes("2 × 402"), "the OpenRouter 402s are shown");
  assert(glance.includes("5 × 429"), "the Supadata rate limits are shown");
  assert(glance.includes("no server-side signal"), "X card says there is no server-side signal");
  assert(await page.locator("#panel-providers .glance[data-glance=OpenRouter].bad").count() === 1, "OpenRouter card flagged bad on 402s");
  assert(await page.locator("#panel-providers img").count() === 0 && (await page.textContent("#panel-providers")).includes("<img src=x onerror=alert(1)>"), "alert message as text");
  await page.click(".provider-card[data-provider=openrouter] .provider-switch");
  await page.waitForSelector("#confirm-dialog[open]");
  assert(await page.isDisabled("#confirm-ok"), "switch needs a reason");
  await page.fill("#confirm-reason", "OpenRouter primary key out of credit");
  await page.click("#confirm-ok");
  await page.waitForSelector("#confirm-dialog:not([open])", { state: "attached" });
  const route0 = FX.reliability.routing.find((r) => r.provider === "openrouter");
  assert(same(lastWrite("hq_set_provider_route")?.body, { p_provider: "openrouter", p_slot: "standby", p_reason: "OpenRouter primary key out of credit", p_expected_updated_at: route0.updated_at }),
    `hq_set_provider_route args ${JSON.stringify(lastWrite("hq_set_provider_route"))}`);
  fake.reliabilityInstalled = false;
  await page.click("#btn-refresh");
  await page.waitForSelector("#providers-not-installed");
  assert((await page.textContent("#panel-providers")).includes("Reliability layer not installed yet (migration 0037)"), "not installed note");
  assert(await page.locator("#panel-providers .provider-switch").count() === 2, "routing still switchable without 0037");
  fake.reliabilityInstalled = true;
  pass("providers: cards with events and failovers, switch sends provider, slot, reason, exact updated_at; 'not installed' without 0037");

  // 6c. Approvals: badge, payload and title as text, safe links only, approve and reject with a reason, decided view.
  assert((await page.textContent("#badge-approvals")) === "3" && (await page.textContent("#badge-alerts")) === "1", "tab badges: 3 pending, 1 open critical");
  await page.click("#tabs button[data-tab=approvals]");
  await page.waitForSelector("#panel-approvals .approval");
  assert(await page.locator("#panel-approvals .approval").count() === 3, "three pending cards");
  assert(await page.locator("#panel-approvals script, #panel-approvals b").count() === 0, "no markup from data");
  assert((await page.locator(".approval[data-approval='101'] pre").textContent()).includes('"note": "<script>alert(1)</script>"'), "payload pretty-printed as text");
  assert(await page.locator(".approval[data-approval='101'] a[href='https://okiri.app/review/12']").count() === 1, "https link shown");
  assert(await page.locator(".approval[data-approval='102'] a").count() === 0, "javascript: link not linked");
  assert(await page.locator(".approval[data-approval='103'] a[href='/hq/#health']").count() === 1, "site path linked");
  await page.click(".approval[data-approval='101'] .approve-btn");
  await page.waitForSelector("#confirm-dialog[open]");
  assert(await page.isDisabled("#confirm-ok"), "approve needs a reason");
  await page.fill("#confirm-reason", "checked the batch");
  await page.click("#confirm-ok");
  await page.waitForSelector("#confirm-dialog:not([open])", { state: "attached" });
  assert(same(lastWrite("hq_decide_approval")?.body, { p_id: 101, p_decision: "approve", p_reason: "checked the batch" }), `approve args ${JSON.stringify(lastWrite("hq_decide_approval"))}`);
  await page.waitForSelector("#panel-approvals .approval[data-approval='102'] .reject-btn");
  await page.click(".approval[data-approval='102'] .reject-btn");
  await page.waitForSelector("#confirm-dialog[open]");
  await page.fill("#confirm-reason", "wrong list");
  await page.click("#confirm-ok");
  await page.waitForSelector("#confirm-dialog:not([open])", { state: "attached" });
  assert(same(lastWrite("hq_decide_approval")?.body, { p_id: 102, p_decision: "reject", p_reason: "wrong list" }), `reject args ${JSON.stringify(lastWrite("hq_decide_approval"))}`);
  await page.click("#approvals-decided");
  await page.waitForFunction(() => /typo in subject/.test(document.getElementById("panel-approvals").textContent));
  assert(fake.rpcCalls.some((c) => c.fn === "hq_approvals" && c.body.p_status === "decided" && c.body.p_limit === 100), "decided view asked for");
  assert((await page.textContent("#panel-approvals")).includes("Open AI reports"), "held elsewhere summary");
  await page.click("#approvals-pending");
  await page.waitForSelector("#panel-approvals .approval");
  pass("approvals: badge, payload as text, safe links only, approve and reject send id, decision, reason; decided view; held elsewhere");

  // 6d. Alerts: acknowledge, settings (exact value + updated_at), push not offered without a VAPID key, remove a device.
  await page.click("#tabs button[data-tab=alerts]");
  await page.waitForSelector("#panel-alerts .ack-btn");
  await page.click("#panel-alerts .ack-btn[data-alert='71']");
  await page.waitForSelector("#confirm-dialog[open]");
  await page.fill("#confirm-reason", "switched provider");
  await page.click("#confirm-ok");
  await page.waitForSelector("#confirm-dialog:not([open])", { state: "attached" });
  assert(same(lastWrite("hq_ack_alert")?.body, { p_alert_id: 71, p_reason: "switched provider" }), `ack args ${JSON.stringify(lastWrite("hq_ack_alert"))}`);
  await page.waitForSelector("#as-save");
  assert((await page.textContent("#push-unavailable")).includes("VAPID_PUBLIC_KEY"), "push not offered without a key");
  assert(await page.locator("#push-enable").count() === 0, "no enable button without a key");
  await page.uncheck("#as-email");
  await page.selectOption("#as-min_severity", "critical");
  await page.click("#as-save");
  await page.waitForSelector("#confirm-dialog[open]");
  await page.fill("#confirm-reason", "only criticals by email");
  await page.click("#confirm-ok");
  await page.waitForSelector("#confirm-dialog:not([open])", { state: "attached" });
  assert(same(lastWrite("hq_set_alert_settings")?.body, { p_value: { email: false, push: true, min_severity: "critical", approvals: true }, p_reason: "only criticals by email", p_expected_updated_at: FX.alerts.settings.updated_at }),
    `settings args ${JSON.stringify(lastWrite("hq_set_alert_settings"))}`);
  await page.waitForSelector("#panel-alerts .push-remove[data-sub='5']");
  assert(await page.locator("#panel-alerts .push-remove").count() === 1, "only active devices can be removed");
  await page.click("#panel-alerts .push-remove[data-sub='5']");
  await page.waitForSelector("#confirm-dialog[open]");
  await page.fill("#confirm-reason", "lost phone");
  await page.click("#confirm-ok");
  await page.waitForSelector("#confirm-dialog:not([open])", { state: "attached" });
  assert(same(lastWrite("hq_push_unsubscribe")?.body, { p_id: 5, p_reason: "lost phone" }), `unsubscribe args ${JSON.stringify(lastWrite("hq_push_unsubscribe"))}`);
  assert(await page.locator("#panel-alerts img").count() === 0, "alert text inserted as text");
  pass("alerts: acknowledge, settings with exact value and updated_at, push hidden without a VAPID key, device removal");

  // 6e. Rollouts editor: validation, overrides, the live preview with the FNV bucket, exact hq_set_rollout args,
  //     a stale save (40001) keeps the draft and offers a reload, delete.
  await page.click("#tabs button[data-tab=controls]");
  await page.waitForSelector("#rollouts table");
  assert(await page.locator("#rollouts tbody tr").count() === 2, "two rules listed");
  await page.click("#ro-add");
  const sugg = await page.$$eval("#ro-names option", (os) => os.map((o) => o.value));
  assert(sugg.includes("speech") && sugg.includes("new_paywall") && !sugg.includes("kiri_chat") && !sugg.includes("store_mode") && !sugg.includes("player_identity"), `name suggestions ${sugg}`);
  await page.fill("#ro-name", "store_mode");
  assert((await page.textContent("#ro-preview")).includes("cannot be rolled out"), "store_mode refused");
  await page.click("#ro-save");
  assert((await page.textContent("#ro-msg")).includes("cannot be rolled out") && !(await page.isVisible("#confirm-dialog")), "no dialog for an invalid rule");
  await page.fill("#ro-name", "speech");
  await page.fill("#ro-pct", "101");
  assert((await page.textContent("#ro-preview")).includes("0 to 100"), "pct range checked");
  await page.fill("#ro-pct", "30");
  await page.fill("#ro-app-okiri-pct", "50");
  await page.selectOption("#ro-app-kids-on", "off");
  await page.click("#ro-lang-add");
  await page.fill(".ro-lang-code >> nth=0", "fr");
  await page.fill(".ro-lang-pct >> nth=0", "100");
  await page.click("#ro-lang-add");
  await page.fill(".ro-lang-code >> nth=1", "pt-br");
  assert((await page.textContent("#ro-preview")).includes("pt-br"), "bad language code flagged");
  await page.fill(".ro-lang-code >> nth=1", "pt-BR");
  await page.selectOption(".ro-lang-on >> nth=1", "off");
  const who = await page.textContent("#ro-preview");
  assert(/okiri: 50% of installs.*fr 100%.*pt-BR 0%/.test(who) && /kids: 0% of installs/.test(who), `preview: ${who}`);
  const vec = VECTORS.find((v) => v.name === "speech");
  await page.fill("#ro-sample-id", vec.installId);
  await page.selectOption("#ro-sample-app", "okiri");
  await page.fill("#ro-sample-lang", "");
  assert((await page.textContent("#ro-sample-out")) === `bucket ${vec.bucket} → ${vec.bucket < 50 ? "gets it" : "does not get it"}`, `sample: ${await page.textContent("#ro-sample-out")}`);
  await page.fill("#ro-sample-lang", "fr");
  assert((await page.textContent("#ro-sample-out")) === `bucket ${vec.bucket} → gets it`, "fr at 100% gets it");
  await page.click("#ro-save");
  await page.waitForSelector("#confirm-dialog[open]");
  assert((await page.textContent("#confirm-old")) === "(none)", "a new rule shows (none) as the old value");
  await page.fill("#confirm-reason", "speech to half of okiri");
  await page.click("#confirm-ok");
  await page.waitForSelector("#confirm-dialog:not([open])", { state: "attached" });
  const ROLLOUTS_AT = raw.config.switches.find((x) => x.key === "rollouts").updated_at;
  assert(same(lastWrite("hq_set_rollout")?.body, {
    p_name: "speech",
    p_rule: { on: true, pct: 30, apps: { okiri: { pct: 50 }, kids: { on: false } }, langs: { fr: { pct: 100 }, "pt-BR": { on: false } } },
    p_reason: "speech to half of okiri", p_expected_updated_at: ROLLOUTS_AT,
  }), `hq_set_rollout args ${JSON.stringify(lastWrite("hq_set_rollout"))}`);
  await page.waitForSelector("#ro-add");
  // Stale: the draft stays, Save is off until a reload.
  await page.click(".ro-edit[data-rule=kiri_chat]");
  assert((await page.inputValue("#ro-pct")) === "50" && await page.locator(".ro-lang").count() === 2, "edit loads the rule");
  await page.fill("#ro-pct", "60");
  allowHttpErrors = true;
  fake.staleWrite = true;
  await page.click("#ro-save");
  await page.waitForSelector("#confirm-dialog[open]");
  await page.fill("#confirm-reason", "more chat");
  await page.click("#confirm-ok");
  await page.waitForSelector("#ro-stale");
  fake.staleWrite = false;
  allowHttpErrors = false;
  assert((await page.inputValue("#ro-pct")) === "60" && await page.isDisabled("#ro-save"), "draft kept, save off while stale");
  const cfgBefore = fake.rpcCalls.filter((c) => c.fn === "hq_config").length;
  await page.click("#ro-reload");
  await page.waitForFunction(() => !document.getElementById("ro-stale") && document.getElementById("ro-save") && !document.getElementById("ro-save").disabled);
  assert(fake.rpcCalls.filter((c) => c.fn === "hq_config").length > cfgBefore && (await page.inputValue("#ro-pct")) === "60", "reloaded, draft kept");
  await page.click("#ro-cancel");
  await page.click(".ro-delete[data-rule=story_mode]");
  await page.waitForSelector("#confirm-dialog[open]");
  await page.fill("#confirm-reason", "done");
  await page.click("#confirm-ok");
  await page.waitForSelector("#confirm-dialog:not([open])", { state: "attached" });
  assert(same(lastWrite("hq_set_rollout")?.body, { p_name: "story_mode", p_rule: null, p_reason: "done", p_expected_updated_at: ROLLOUTS_AT }), `delete args ${JSON.stringify(lastWrite("hq_set_rollout"))}`);
  assert(problems.length === 0, problems.join("\n"));
  pass("rollouts: validation, overrides, live preview with the FNV bucket, exact hq_set_rollout args, stale keeps the draft + reload, delete");

  // 6f. Push on a device: with a VAPID key, the page registers sw.js (scope /hq/) under the CSP, subscribes, and
  //     hands the endpoint and keys to hq_push_subscribe. On iPhone Safari outside the Home Screen it explains instead.
  {
    const vapid = Buffer.concat([Buffer.from([4]), Buffer.alloc(64, 7)]).toString("base64url");
    const withKey = async (ctx) => ctx.route(`${ORIGIN}/hq/config.js`, async (r) => {
      const res = await r.fetch();
      r.fulfill({ response: res, body: (await res.text()).replace('VAPID_PUBLIC_KEY: ""', `VAPID_PUBLIC_KEY: "${vapid}"`) });
    });
    const pushCtx = await browser.newContext();
    await pushCtx.grantPermissions(["notifications"], { origin: ORIGIN });
    await pushCtx.route(`${SUPABASE}/**`, supabaseRoute);
    await withKey(pushCtx);
    await pushCtx.addInitScript(() => {
      window.__push = [];
      // Headless Chromium answers "denied" even with the permission granted; a real browser asks the owner here.
      Object.defineProperty(Notification, "permission", { configurable: true, get: () => "granted" });
      PushManager.prototype.getSubscription = async function () { return null; };
      PushManager.prototype.subscribe = async function (opts) {
        window.__push.push({ userVisibleOnly: opts.userVisibleOnly, keyLen: new Uint8Array(opts.applicationServerKey).length });
        return { options: opts, toJSON: () => ({ endpoint: "https://fcm.googleapis.com/fcm/send/fake-endpoint", keys: { p256dh: "BFakeP256dh", auth: "fakeAuth" } }) };
      };
    });
    const pp2 = await pushCtx.newPage();
    const pushProblems = [];
    pp2.on("console", (m) => { if (m.type() === "error") pushProblems.push(m.text()); });
    pp2.on("pageerror", (e) => pushProblems.push(e.message));
    await pp2.goto(`${ORIGIN}/hq/#alerts`);
    await pp2.fill("#in-email", "owner@example.com");
    await pp2.fill("#in-password", "pw");
    await pp2.click("#form-signin button[type=submit]");
    await pp2.waitForSelector("#push-enable");
    await pp2.fill("#push-label", "Test laptop");
    await pp2.click("#push-enable");
    await pp2.waitForFunction(() => /Push is on|Couldn't|blocked/.test(document.getElementById("push-msg")?.textContent || "") || /Push enabled/.test(document.getElementById("banners").textContent));
    assert(/Push enabled/.test(await pp2.textContent("#banners")), `push: ${await pp2.textContent("#push-msg")}`);
    assert(same(lastWrite("hq_push_subscribe")?.body, { p_endpoint: "https://fcm.googleapis.com/fcm/send/fake-endpoint", p_p256dh: "BFakeP256dh", p_auth: "fakeAuth", p_label: "Test laptop" }),
      `hq_push_subscribe args ${JSON.stringify(lastWrite("hq_push_subscribe"))}`);
    const sub = await pp2.evaluate(() => window.__push);
    assert(sub.length === 1 && sub[0].userVisibleOnly === true && sub[0].keyLen === 65, `subscribe options ${JSON.stringify(sub)}`);
    const reg = await pp2.evaluate(async () => { const r = await navigator.serviceWorker.getRegistration("./"); return r && { scope: r.scope, script: (r.active || r.waiting || r.installing).scriptURL }; });
    assert(reg && reg.scope === `${ORIGIN}/hq/` && reg.script === `${ORIGIN}/hq/sw.js`, `service worker ${JSON.stringify(reg)}`);
    const man = await pp2.evaluate(async () => (await fetch(document.querySelector("link[rel=manifest]").href)).json());
    assert(man.name === "Okiri HQ" && man.display === "standalone", "manifest served");
    assert(pushProblems.length === 0, pushProblems.join("\n"));
    await pushCtx.close();

    const iosCtx = await browser.newContext({ viewport: { width: 390, height: 844 },
      userAgent: "Mozilla/5.0 (iPhone; CPU iPhone OS 18_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.1 Mobile/15E148 Safari/604.1" });
    await iosCtx.route(`${SUPABASE}/**`, supabaseRoute);
    await withKey(iosCtx);
    const ip = await iosCtx.newPage();
    await ip.goto(`${ORIGIN}/hq/#alerts`);
    await ip.fill("#in-email", "owner@example.com");
    await ip.fill("#in-password", "pw");
    await ip.click("#form-signin button[type=submit]");
    await ip.waitForSelector("#push-unavailable");
    assert((await ip.textContent("#push-unavailable")).includes("Add to Home Screen"), "iOS: Add to Home Screen first");
    await iosCtx.close();
  }
  pass("push: sw.js registered at /hq/ under the CSP, subscribe with the 65-byte VAPID key, hq_push_subscribe args; iOS Safari says Add to Home Screen");

  await page.click("#tabs button[data-tab=health]"); // check 7 refreshes Health
  await page.waitForSelector("#panel-health .panel");

  // 7. 42501 (lost MFA/admin) → back to the access check (here: the MFA code screen).
  allowHttpErrors = true; // hq_jobs answers 403 on purpose
  fake.failJobs = true;
  await page.click("#btn-refresh");
  await page.waitForSelector("#screen-mfa:not([hidden])");
  assert(await page.isVisible("#mfa-challenge-text") && await page.isHidden("#mfa-enrol"), "challenge, not enrolment, for a verified factor");
  fake.failJobs = false; fake.lostAdmin = false;
  allowHttpErrors = false;
  pass("a 42501 sends the owner back through the access check");

  // 8. Sign out.
  await page.click("#btn-signout-mfa");
  await page.waitForSelector("#screen-signin:not([hidden])");
  assert(await page.evaluate(() => ![localStorage, sessionStorage].some((st) => Object.keys(st).some((k) => k.startsWith("okiri-hq-auth") && st.getItem(k)))), "session removed");
  pass("sign out clears the session");

  // 9. Phone width.
  fake.aal = "aal2";
  const phone = await browser.newContext({ viewport: { width: 390, height: 844 }, deviceScaleFactor: 2 });
  await phone.route(`${SUPABASE}/**`, supabaseRoute);
  const pp = await phone.newPage();
  const phoneProblems = [];
  pp.on("console", (m) => { if (m.type() === "error") phoneProblems.push(m.text()); });
  pp.on("pageerror", (e) => phoneProblems.push(e.message));
  await pp.goto(`${ORIGIN}/hq/`);
  await pp.fill("#in-email", "owner@example.com");
  await pp.fill("#in-password", "pw");
  await pp.click("#form-signin button[type=submit]");
  await pp.waitForSelector("#panel-overview .tiles");
  for (const tab of ["overview", "spend", "languages", "providers", "approvals", "alerts", "controls"]) {
    await pp.click(`#tabs button[data-tab=${tab}]`);
    await pp.waitForSelector(`#panel-${tab} .panel`);
    const overflow = await pp.evaluate(() => document.documentElement.scrollWidth - window.innerWidth);
    assert(overflow <= 0, `${tab}: page scrolls sideways at phone width (${overflow}px)`);
    await pp.screenshot({ path: path.join(SHOTS, `10-phone-${tab}.png`), fullPage: true });
  }
  assert(phoneProblems.length === 0, phoneProblems.join("\n"));
  await phone.close();
  pass("phone width (390px): no sideways page scroll; tables scroll in their own box");

  // 10. Signed in but not an HQ admin.
  fake.aal = "aal1"; fake.listed = false; fake.factors = [];
  const other = await browser.newContext();
  await other.route(`${SUPABASE}/**`, supabaseRoute);
  const op = await other.newPage();
  await op.goto(`${ORIGIN}/hq/`);
  await op.fill("#in-email", "someone@example.com");
  await op.fill("#in-password", "pw");
  await op.click("#form-signin button[type=submit]");
  await op.waitForSelector("#screen-denied:not([hidden])");
  assert((await op.textContent("#screen-denied")).includes("This account is not an HQ admin"), "denied text");
  await other.close();
  pass("an account without an hq_admins row sees only 'not an HQ admin' and a sign-out button");

  // 11. A listed account whose authenticator is not pinned yet gets the pin instructions, never data; once pinned, a
  //     reload in the same tab (the session is in sessionStorage) opens the dashboard. Nothing in localStorage.
  fake.aal = "aal1"; fake.listed = true; fake.pinned = false;
  fake.factors = [{ id: "f-totp-1", factor_type: "totp", friendly_name: "Okiri HQ", status: "verified", created_at: new Date().toISOString(), updated_at: new Date().toISOString() }];
  const pinCtx = await browser.newContext();
  await pinCtx.route(`${SUPABASE}/**`, supabaseRoute);
  const pin = await pinCtx.newPage();
  await pin.goto(`${ORIGIN}/hq/`);
  await pin.fill("#in-email", "owner@example.com");
  await pin.fill("#in-password", "pw");
  await pin.click("#form-signin button[type=submit]");
  await pin.waitForSelector("#mfa-challenge-text:not([hidden])");
  await pin.fill("#in-code", "123456");
  await pin.click("#form-mfa button[type=submit]");
  await pin.waitForSelector("#screen-pin:not([hidden])");
  assert((await pin.textContent("#screen-pin")).includes("update public.hq_admins set factor_id"), "pin SQL shown");
  assert(await pin.isHidden("#screen-app"), "no dashboard before the factor is pinned");
  assert(await pin.evaluate(() => Object.keys(sessionStorage).some((k) => k.startsWith("okiri-hq-auth"))), "session in sessionStorage");
  assert(await pin.evaluate(() => !Object.keys(localStorage).some((k) => k.startsWith("okiri-hq-auth"))), "no session in localStorage");
  await pin.screenshot({ path: path.join(SHOTS, "11-pin.png") });
  fake.pinned = true;
  await pin.reload();
  await pin.waitForSelector("#panel-overview .tiles");
  await pinCtx.close();
  pass("unpinned authenticator: pin instructions only; after pinning, a reload in the same tab opens HQ; session per tab");

  assert(problems.length === 0, problems.join("\n"));
  await context.close();
} catch (e) {
  failed = true;
  console.error(e.stack || e.message);
} finally {
  await browser.close();
  server.close();
  fs.rmSync(out, { recursive: true, force: true });
}
console.log(`# ${results.length} passed${failed ? ", 1 failed" : ""}; screenshots in ${SHOTS}`);
process.exit(failed ? 1 : 0);
