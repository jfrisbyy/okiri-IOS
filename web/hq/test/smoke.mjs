#!/usr/bin/env node
// Okiri HQ smoke test in headless Chromium (Playwright). Never talks to the real Supabase project: every request to
// it is answered from web/hq/test/fixtures.json (shapes from backend/migrations/0080_okiri_hq.sql).
//
//   node web/hq/test/smoke.mjs [--shots <dir>]
//
// Builds a draft site into a temp folder, serves it locally with the /hq/* headers from the built _headers (so the
// real CSP applies), then walks: sign-in form → password sign-in → TOTP enrolment → every tab → store-mode change
// (reason + STORE required) → a stale write (40001) → hq-logs not connected → lost access (42501) → sign out →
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
build({ draft: true, out, company: path.join(WEB_DIR, "company.json"), quiet: true });
const hqBlock = fs.readFileSync(path.join(out, "_headers"), "utf8").split(/\n(?=\S)/).find((b) => b.startsWith("/hq/*\n"));
const hqHeaders = Object.fromEntries(hqBlock.split("\n").slice(1).map((l) => l.trim()).filter((l) => l && !l.startsWith("!"))
  .map((l) => [l.slice(0, l.indexOf(":")), l.slice(l.indexOf(":") + 1).trim()]));
const TYPES = { ".html": "text/html; charset=utf-8", ".js": "text/javascript", ".css": "text/css", ".svg": "image/svg+xml", ".json": "application/json", ".txt": "text/plain" };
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
  writes: [], rpcCalls: [],
  user() {
    return { id: "00000000-0000-4000-8000-000000000001", aud: "authenticated", role: "authenticated", email: "owner@example.com",
      app_metadata: {}, user_metadata: {}, created_at: "2026-01-01T00:00:00Z", factors: this.factors };
  },
};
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
    const map = { hq_overview: FX.overview, hq_usage: FX.usage, hq_spend: FX.spend, hq_content: FX.content, hq_jobs: FX.jobs, hq_config: FX.config };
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

const browser = await chromium.launch();
let failed = false;
try {
  const context = await browser.newContext({ viewport: { width: 1280, height: 900 } });
  const page = await context.newPage();
  const problems = [];
  let allowHttpErrors = false; // the wrong-code, 40001 and 42501 steps answer 4xx on purpose
  page.on("console", (msg) => {
    if (msg.type() !== "error") return;
    if (allowHttpErrors && /Failed to load resource: the server responded with a status of (403|409|422)/.test(msg.text())) return;
    problems.push(`console: ${msg.text()}`);
  });
  page.on("pageerror", (e) => problems.push(`pageerror: ${e.message}`));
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
  const tabs = ["overview", "usage", "spend", "content", "health", "controls"];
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
  assert(problems.length === 0, problems.join("\n"));
  pass("all six tabs render from fixtures; chart, budgets, highlights; data inserted as text");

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

  // 7. 42501 (lost MFA/admin) → back to the access check (here: the MFA code screen).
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
  for (const tab of ["overview", "spend", "controls"]) {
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
