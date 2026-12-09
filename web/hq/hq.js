// Okiri HQ: the owner dashboard. Plain script, no framework, no build step.
//
// Talks to Supabase as the signed-in owner through the vendored supabase-js (window.supabase) and the hq_* RPCs of
// backend/migrations/0080_okiri_hq.sql, which refuse anyone who is not in hq_admins with an MFA-verified (aal2)
// session. Every value from the server reaches the page through textContent / createElement, never innerHTML.
"use strict";

(() => {
  const CFG = window.OKIRI_HQ_CONFIG;
  const $ = (id) => document.getElementById(id);

  if (!CFG || !window.supabase || typeof window.supabase.createClient !== "function") {
    $("screen-loading").replaceChildren(document.createTextNode("Okiri HQ could not start: a script failed to load."));
    return;
  }
  const COSTS = CFG.COSTS;
  const IDLE_MS = CFG.IDLE_SIGN_OUT_MINUTES * 60_000;
  const ACTIVITY_KEY = "okiri-hq-last-activity";
  const TAB_KEY = "okiri-hq-tab";
  const TABS = ["overview", "usage", "spend", "content", "health", "controls"];
  const DAY_CHOICES = [7, 14, 30, 90];

  const sb = window.supabase.createClient(CFG.SUPABASE_URL, CFG.SUPABASE_PUBLISHABLE_KEY, {
    auth: { persistSession: true, autoRefreshToken: true, detectSessionInUrl: true, flowType: "pkce", storageKey: "okiri-hq-auth" },
  });

  const state = {
    screen: "loading",
    tab: "overview",
    loaded: {},
    refreshedAt: {},
    usageDays: 14,
    spendDays: 14,
    mfa: null, // { factorId, mode: "enrol" | "challenge" }
    pending: null, // the change waiting in the confirm dialog
    routeSeq: 0,
  };

  // ── DOM helpers (text only; no HTML strings from data) ─────────────────────────────────────────────────────
  function h(tag, props, ...kids) {
    const el = document.createElement(tag);
    if (props) {
      for (const [k, v] of Object.entries(props)) {
        if (v == null || v === false) continue;
        if (k === "class") el.className = v;
        else if (k === "text") el.textContent = String(v);
        else if (k.startsWith("on") && typeof v === "function") el.addEventListener(k.slice(2), v);
        else if (k === "style" || k === "innerHTML") throw new Error(`h(): ${k} is not allowed`);
        else if (typeof v === "boolean") el[k] = v;
        else el.setAttribute(k, String(v));
      }
    }
    append(el, kids);
    return el;
  }
  function append(el, kids) {
    for (const k of kids.flat(Infinity)) {
      if (k == null || k === false) continue;
      el.append(k instanceof Node ? k : String(k));
    }
    return el;
  }
  const SVG_NS = "http://www.w3.org/2000/svg";
  function s(tag, attrs, ...kids) {
    const el = document.createElementNS(SVG_NS, tag);
    for (const [k, v] of Object.entries(attrs || {})) if (v != null) el.setAttribute(k, String(v));
    for (const k of kids.flat()) if (k != null) el.append(k instanceof Node ? k : String(k));
    return el;
  }

  // ── Formatting ─────────────────────────────────────────────────────────────────────────────────────────────
  const nf = new Intl.NumberFormat("en-US");
  const usd = new Intl.NumberFormat("en-US", { style: "currency", currency: "USD", minimumFractionDigits: 2, maximumFractionDigits: 2 });
  const usd4 = new Intl.NumberFormat("en-US", { style: "currency", currency: "USD", minimumFractionDigits: 2, maximumFractionDigits: 4 });
  const num = (v) => (v == null || v === "" || Number.isNaN(Number(v)) ? 0 : Number(v));
  const fmtN = (v) => (v == null || v === "" ? "–" : Number.isFinite(Number(v)) ? nf.format(Number(v)) : String(v));
  const fmtUsd = (v) => usd.format(num(v));
  const fmtUsdSmall = (v) => (num(v) !== 0 && Math.abs(num(v)) < 0.01 ? usd4 : usd).format(num(v));
  const microToUsd = (m) => num(m) / 1e6;
  function fmtTime(iso) {
    if (!iso) return "–";
    const d = new Date(iso);
    return Number.isNaN(d.getTime()) ? String(iso) : d.toLocaleString(undefined, { dateStyle: "medium", timeStyle: "short" });
  }
  function ago(iso) {
    if (!iso) return "";
    const ms = Date.now() - new Date(iso).getTime();
    if (!Number.isFinite(ms)) return "";
    const m = Math.round(ms / 60_000);
    if (m < 1) return "just now";
    if (m < 60) return `${m} min ago`;
    const hrs = Math.round(m / 60);
    if (hrs < 48) return `${hrs} h ago`;
    return `${Math.round(hrs / 24)} d ago`;
  }
  const json = (v) => (v === undefined ? "–" : JSON.stringify(v));
  const isoDay = (d) => d.toISOString().slice(0, 10);
  const utcToday = () => isoDay(new Date());
  const pacificToday = () => new Intl.DateTimeFormat("en-CA", { timeZone: "America/Los_Angeles", year: "numeric", month: "2-digit", day: "2-digit" }).format(new Date());
  const dayOf = (v) => String(v ?? "").slice(0, 10);

  // ── Banners ────────────────────────────────────────────────────────────────────────────────────────────────
  function banner(text, kind = "error") {
    const box = $("banners");
    for (const b of box.children) if (b.dataset.text === text) return;
    const el = h("div", { class: `banner ${kind}`, role: kind === "error" ? "alert" : "status" },
      h("p", { text }),
      h("button", { type: "button", class: "btn btn-quiet btn-small", "aria-label": "Dismiss", onclick: () => el.remove() }, "Dismiss"));
    el.dataset.text = text;
    box.append(el);
    if (kind === "info") setTimeout(() => el.remove(), 8000);
  }
  const clearBanners = () => $("banners").replaceChildren();

  // ── RPC ────────────────────────────────────────────────────────────────────────────────────────────────────
  async function rpc(name, args) {
    const { data, error } = await sb.rpc(name, args || {});
    if (error) {
      const e = new Error(error.message || `${name} failed`);
      e.code = error.code;
      e.rpc = name;
      throw e;
    }
    return data;
  }
  const AUTH_LOST = new Set(["42501", "PGRST301", "PGRST302", "PGRST303"]);
  function handleError(e, context) {
    if (e && AUTH_LOST.has(e.code)) {
      banner("Your session no longer has HQ access (signed out, MFA or admin row missing). Check in again.");
      state.loaded = {};
      route();
      return;
    }
    banner(`${context}: ${e && e.message ? e.message : e}${e && e.code ? ` (${e.code})` : ""}`);
  }

  // ── Screens ────────────────────────────────────────────────────────────────────────────────────────────────
  function showScreen(name) {
    state.screen = name;
    for (const id of ["loading", "signin", "mfa", "denied", "app"]) $(`screen-${id}`).hidden = id !== name;
    $("top-actions").hidden = name !== "app";
  }
  function setMsg(id, text, kind) {
    const el = $(id);
    el.textContent = text || "";
    el.className = `msg${kind ? ` ${kind}` : ""}`;
  }
  function wipeData() {
    state.loaded = {};
    state.refreshedAt = {};
    state.mfa = null;
    for (const t of TABS) $(`panel-${t}`).replaceChildren();
    $("who-email").textContent = "";
    $("refreshed-at").textContent = "Not loaded yet";
    $("mfa-qr").removeAttribute("src");
    $("mfa-secret").textContent = "";
    $("in-code").value = "";
  }
  function showSignIn(note, kind) {
    wipeData();
    showScreen("signin");
    setMsg("signin-msg", note || "", kind);
  }

  // Decide which screen the current session belongs on. Re-entrant: only the latest call acts.
  async function route() {
    const seq = ++state.routeSeq;
    const { data } = await sb.auth.getSession();
    if (seq !== state.routeSeq) return;
    const session = data && data.session;
    if (!session) return showSignIn();
    let who;
    try {
      who = await rpc("hq_whoami");
    } catch (e) {
      if (seq !== state.routeSeq) return;
      return showSignIn(`Couldn't check access: ${e.message}`, "error");
    }
    if (seq !== state.routeSeq) return;
    if (!who || !who.signed_in) return showSignIn();
    if (!who.listed) { wipeData(); return showScreen("denied"); }
    if (who.aal !== "aal2") return startMfa();
    if (!who.admin) { wipeData(); return showScreen("denied"); }
    enterApp(session);
  }

  async function signOut(note) {
    try { await sb.auth.signOut({ scope: "local" }); } catch { /* the local session is cleared either way */ }
    try { localStorage.removeItem(ACTIVITY_KEY); } catch { /* storage may be blocked */ }
    clearBanners();
    showSignIn(note || "Signed out.");
  }

  // ── Sign-in ────────────────────────────────────────────────────────────────────────────────────────────────
  $("form-signin").addEventListener("submit", async (ev) => {
    ev.preventDefault();
    const email = $("in-email").value.trim();
    const password = $("in-password").value;
    if (!email) return setMsg("signin-msg", "Enter your email.", "error");
    if (!password) return setMsg("signin-msg", "Enter your password, or use the email link.", "error");
    setMsg("signin-msg", "Signing in…");
    const { error } = await sb.auth.signInWithPassword({ email, password });
    $("in-password").value = "";
    if (error) return setMsg("signin-msg", error.status === 429 ? "Too many attempts. Wait a minute and try again." : "Sign-in failed. Check the email and password.", "error");
    markActivity(true);
    route();
  });

  $("btn-magic").addEventListener("click", async () => {
    const email = $("in-email").value.trim();
    if (!email) return setMsg("signin-msg", "Enter your email first.", "error");
    setMsg("signin-msg", "Sending…");
    const { error } = await sb.auth.signInWithOtp({
      email,
      options: { shouldCreateUser: false, emailRedirectTo: location.origin + CFG.REDIRECT_PATH },
    });
    // The same answer whether or not the address has an account (an unknown address is refused, never created).
    if (error && error.status === 429) return setMsg("signin-msg", "Too many requests. Wait a minute and try again.", "error");
    setMsg("signin-msg", "If this address has an HQ account, a sign-in link is on its way. Open it in this browser.", "ok");
  });

  // ── MFA ────────────────────────────────────────────────────────────────────────────────────────────────────
  async function startMfa() {
    showScreen("mfa");
    setMsg("mfa-msg", "");
    $("mfa-enrol").hidden = true;
    $("mfa-challenge-text").hidden = true;
    const { data, error } = await sb.auth.mfa.listFactors();
    if (error) return setMsg("mfa-msg", `Couldn't read your authenticator settings: ${error.message}`, "error");
    const verified = (data.totp || []).filter((f) => f.status === "verified");
    if (verified.length) {
      state.mfa = { factorId: verified[0].id, mode: "challenge" };
      $("mfa-challenge-text").hidden = false;
    } else {
      // An abandoned enrolment leaves an unverified factor behind; remove it before starting again.
      for (const f of data.all || []) {
        if (f.factor_type === "totp" && f.status !== "verified") await sb.auth.mfa.unenroll({ factorId: f.id });
      }
      const { data: en, error: e2 } = await sb.auth.mfa.enroll({ factorType: "totp", friendlyName: "Okiri HQ" });
      if (e2) return setMsg("mfa-msg", `Couldn't start authenticator setup: ${e2.message}. Is TOTP MFA enabled in Supabase Auth?`, "error");
      state.mfa = { factorId: en.id, mode: "enrol" };
      $("mfa-qr").src = en.totp.qr_code; // an SVG data: URL (CSP img-src allows data:)
      $("mfa-secret").textContent = en.totp.secret;
      $("mfa-enrol").hidden = false;
    }
    $("in-code").value = "";
    $("in-code").focus();
  }

  $("form-mfa").addEventListener("submit", async (ev) => {
    ev.preventDefault();
    const code = $("in-code").value.replace(/\s+/g, "");
    if (!/^\d{6}$/.test(code)) return setMsg("mfa-msg", "Enter the 6-digit code.", "error");
    if (!state.mfa) return startMfa();
    setMsg("mfa-msg", "Checking…");
    const { error } = await sb.auth.mfa.challengeAndVerify({ factorId: state.mfa.factorId, code });
    if (error) return setMsg("mfa-msg", "That code didn't work. Wait for the next one and try again.", "error");
    await sb.auth.refreshSession();
    $("in-code").value = "";
    markActivity(true);
    route();
  });

  for (const id of ["btn-signout", "btn-signout-mfa", "btn-signout-denied"]) $(id).addEventListener("click", () => signOut());

  // ── Idle sign-out ──────────────────────────────────────────────────────────────────────────────────────────
  let lastActivity = Date.now();
  let lastStored = 0;
  function markActivity(force) {
    lastActivity = Date.now();
    if (force || lastActivity - lastStored > 15_000) {
      lastStored = lastActivity;
      try { localStorage.setItem(ACTIVITY_KEY, String(lastActivity)); } catch { /* ignore */ }
    }
  }
  function storedActivity() {
    try { return Number(localStorage.getItem(ACTIVITY_KEY)) || 0; } catch { return 0; }
  }
  for (const evName of ["pointerdown", "keydown", "wheel", "touchstart", "scroll"]) {
    window.addEventListener(evName, () => markActivity(false), { passive: true, capture: true });
  }
  async function checkIdle() {
    if (state.screen === "signin" || state.screen === "loading") return;
    const last = Math.max(lastActivity, storedActivity()); // another HQ tab counts as activity
    if (Date.now() - last > IDLE_MS) await signOut(`Signed out after ${CFG.IDLE_SIGN_OUT_MINUTES} minutes without activity.`);
  }
  setInterval(checkIdle, 20_000);
  document.addEventListener("visibilitychange", () => { if (!document.hidden) checkIdle(); });

  // ── App shell ──────────────────────────────────────────────────────────────────────────────────────────────
  function enterApp(session) {
    clearBanners();
    showScreen("app");
    $("who-email").textContent = (session.user && session.user.email) || "";
    $("who-email").title = (session.user && session.user.email) || "";
    let tab = location.hash.replace(/^#/, "");
    if (!TABS.includes(tab)) { try { tab = localStorage.getItem(TAB_KEY) || ""; } catch { tab = ""; } }
    selectTab(TABS.includes(tab) ? tab : "overview");
  }

  function selectTab(tab) {
    state.tab = tab;
    for (const b of $("tabs").querySelectorAll("button[data-tab]")) b.setAttribute("aria-selected", String(b.dataset.tab === tab));
    for (const p of document.querySelectorAll(".tab-panel")) p.hidden = p.dataset.panel !== tab;
    if (location.hash !== `#${tab}`) history.replaceState(null, "", `#${tab}`);
    try { localStorage.setItem(TAB_KEY, tab); } catch { /* ignore */ }
    showRefreshed();
    loadTab(tab, false);
  }
  $("tabs").addEventListener("click", (ev) => {
    const b = ev.target.closest("button[data-tab]");
    if (b) selectTab(b.dataset.tab);
  });
  $("btn-refresh").addEventListener("click", () => {
    state.loaded = {};
    loadTab(state.tab, true);
  });

  function showRefreshed() {
    const at = state.refreshedAt[state.tab];
    $("refreshed-at").textContent = at ? `Refreshed ${at.toLocaleTimeString()}` : "Not loaded yet";
  }

  const LOADERS = {
    overview: loadOverview, usage: loadUsage, spend: loadSpend, content: loadContent, health: loadHealth, controls: loadControls,
  };
  async function loadTab(tab, force) {
    if (!force && state.loaded[tab]) return;
    const panel = $(`panel-${tab}`);
    if (!panel.firstChild) panel.replaceChildren(h("p", { class: "muted" }, "Loading…"));
    const btn = $("btn-refresh");
    btn.disabled = true;
    try {
      await LOADERS[tab](panel);
      state.loaded[tab] = true;
      state.refreshedAt[tab] = new Date();
      if (state.tab === tab) showRefreshed();
    } catch (e) {
      handleError(e, `Loading ${tab}`);
      if (!state.loaded[tab] && state.screen === "app") panel.replaceChildren(h("p", { class: "empty" }, "Couldn't load this tab. Try Refresh."));
    } finally {
      btn.disabled = false;
    }
  }

  // ── Building blocks ────────────────────────────────────────────────────────────────────────────────────────
  const panelBox = (title, ...kids) => h("section", { class: "panel" }, h("h2", null, title), ...kids);
  const tile = (k, v, sub) => h("div", { class: "tile" }, h("div", { class: "k" }, k), h("div", { class: "v" }, v), sub ? h("div", { class: "s" }, sub) : null);
  const estimateTag = () => h("span", { class: "estimate", title: "Estimated from list prices in config.js" }, "estimate");
  const empty = (text) => h("p", { class: "empty" }, text || "Nothing yet.");
  const pill = (text, kind) => h("span", { class: `pill ${kind || ""}` }, text);
  const yesNo = (v) => (v ? pill("yes", "ok") : pill("no"));

  /** columns: [{ key, label, num, fmt(v,row), cell(row) }]; opts: { rowClass(row), empty, footer: row } */
  function table(columns, rows, opts = {}) {
    if (!rows || rows.length === 0) return empty(opts.empty);
    const head = h("tr", null, columns.map((c) => h("th", { class: c.num ? "num" : null, scope: "col" }, c.label)));
    const mkRow = (r, cls) => h("tr", { class: cls || null }, columns.map((c) => {
      const content = c.cell ? c.cell(r) : c.fmt ? c.fmt(r[c.key], r) : c.num ? fmtN(r[c.key]) : (r[c.key] == null ? "–" : String(r[c.key]));
      return h("td", { class: c.num ? "num" : null }, content);
    }));
    const body = h("tbody", null, rows.map((r) => mkRow(r, opts.rowClass ? opts.rowClass(r) : null)));
    const foot = opts.footer ? h("tfoot", null, mkRow(opts.footer, "total")) : null;
    return h("div", { class: "table-wrap" }, h("table", null, h("thead", null, head), body, foot));
  }

  /** A rows × columns table from long-format rows. */
  function pivotTable(rows, { row, col, val, rowLabel = "", fmt = fmtN, extra = [], sortCols, rowName, totalCol = true }) {
    if (!rows || rows.length === 0) return empty();
    const rk = typeof row === "function" ? row : (r) => String(r[row] ?? "?");
    const ck = typeof col === "function" ? col : (r) => String(r[col] ?? "?");
    const vk = typeof val === "function" ? val : (r) => num(r[val]);
    const cells = new Map();
    const rowKeys = [];
    const colKeys = [];
    for (const r of rows) {
      const a = rk(r), b = ck(r);
      if (!cells.has(a)) { cells.set(a, new Map()); rowKeys.push(a); }
      if (!colKeys.includes(b)) colKeys.push(b);
      cells.get(a).set(b, (cells.get(a).get(b) || 0) + vk(r));
    }
    colKeys.sort(sortCols || ((x, y) => x.localeCompare(y)));
    const colTotals = colKeys.map((c) => rowKeys.reduce((t, r) => t + (cells.get(r).get(c) || 0), 0));
    const showTotal = totalCol && colKeys.length > 1; // off where columns are different units
    const head = h("tr", null, h("th", { scope: "col" }, rowLabel), colKeys.map((c) => h("th", { class: "num", scope: "col" }, c)),
      showTotal ? h("th", { class: "num", scope: "col" }, "Total") : null, extra.map((e) => h("th", { class: "num", scope: "col" }, e.label)));
    const body = rowKeys.map((r) => {
      const m = cells.get(r);
      const total = colKeys.reduce((t, c) => t + (m.get(c) || 0), 0);
      return h("tr", null, h("td", null, rowName ? rowName(r) : r),
        colKeys.map((c) => h("td", { class: "num" }, m.has(c) ? fmt(m.get(c)) : "–")),
        showTotal ? h("td", { class: "num total" }, fmt(total)) : null,
        extra.map((e) => h("td", { class: "num" }, e.fn(r))));
    });
    const foot = rowKeys.length > 1
      ? h("tfoot", null, h("tr", { class: "total" }, h("td", null, "Total"), colTotals.map((t) => h("td", { class: "num" }, fmt(t))),
        showTotal ? h("td", { class: "num" }, fmt(colTotals.reduce((a, b) => a + b, 0))) : null, extra.map((e) => h("td", { class: "num" }, e.total ? e.total() : ""))))
      : null;
    return h("div", { class: "table-wrap" }, h("table", null, h("thead", null, head), h("tbody", null, body), foot));
  }

  /** used / limit as a bar (green < 70 %, amber < 90 %, red beyond). */
  function budgetBar(label, used, limit, fmt, note) {
    const pct = limit > 0 ? (used / limit) * 100 : 0;
    const fill = h("div", { class: `fill${pct >= 90 ? " bad" : pct >= 70 ? " warn" : ""}` });
    fill.style.width = `${Math.min(100, Math.max(pct > 0 ? 1 : 0, pct)).toFixed(1)}%`; // CSSOM: allowed by the CSP
    return h("div", { class: "budget" },
      h("div", { class: "head" }, h("span", null, h("strong", null, label), note ? [" ", note] : null),
        h("span", { class: "num" }, `${fmt(used)} of ${fmt(limit)} (${pct.toFixed(0)}%)`)),
      h("div", { class: "track", role: "img", "aria-label": `${label}: ${pct.toFixed(0)} percent of the daily limit` }, fill));
  }

  /** Days from (today - n + 1) to today, UTC. */
  function dayRange(n) {
    const out = [];
    const t = new Date(`${utcToday()}T00:00:00Z`);
    for (let i = n - 1; i >= 0; i--) out.push(isoDay(new Date(t.getTime() - i * 86_400_000)));
    return out;
  }

  /** A bar chart; series2 (optional) is drawn as a narrower bar inside series1. */
  function barChart(points, { label, label2, fmt = fmtN }) {
    const W = 720, H = 190, L = 44, R = 8, T = 10, B = 24;
    const max = Math.max(1, ...points.map((p) => num(p.v)));
    const mag = 10 ** Math.floor(Math.log10(max));
    const top = Math.ceil(max / mag) * mag;
    const iw = W - L - R, ih = H - T - B;
    const bw = iw / Math.max(1, points.length);
    const y = (v) => T + ih - (num(v) / top) * ih;
    const svg = s("svg", { class: "chart", viewBox: `0 0 ${W} ${H}`, role: "img", "aria-label": label });
    for (const f of [0, 0.5, 1]) {
      const yy = T + ih - f * ih;
      svg.append(s("line", { class: "axis", x1: L, x2: W - R, y1: yy, y2: yy }));
      svg.append(s("text", { x: L - 6, y: yy + 3, "text-anchor": "end" }, fmt(top * f)));
    }
    const every = Math.ceil(points.length / 12);
    points.forEach((p, i) => {
      const x = L + i * bw;
      const tip = `${p.day}: ${label} ${fmt(p.v)}${label2 ? `, ${label2} ${fmt(p.v2)}` : ""}`;
      const hgt = Math.max(0, T + ih - y(p.v));
      svg.append(s("rect", { class: "bar", x: x + bw * 0.1, y: y(p.v), width: Math.max(1, bw * 0.8), height: hgt }, s("title", null, tip)));
      if (label2) {
        const h2 = Math.max(0, T + ih - y(p.v2));
        svg.append(s("rect", { class: "bar2", x: x + bw * 0.3, y: y(p.v2), width: Math.max(1, bw * 0.4), height: h2 }, s("title", null, tip)));
      }
      if (i % every === 0 || i === points.length - 1) svg.append(s("text", { x: x + bw / 2, y: H - 8, "text-anchor": "middle" }, p.day.slice(5)));
    });
    const legend = h("div", { class: "legend" }, h("span", null, h("span", { class: "swatch" }), label),
      label2 ? h("span", null, h("span", { class: "swatch b2" }), label2) : null);
    return h("div", null, svg, legend);
  }

  function daysSelect(current, onChange) {
    const sel = h("select", { "aria-label": "Days" }, DAY_CHOICES.map((d) => h("option", { value: String(d), selected: d === current }, `${d} days`)));
    sel.addEventListener("change", () => onChange(Number(sel.value)));
    return h("label", { class: "inline-label" }, "Window", sel);
  }

  // ── Overview ───────────────────────────────────────────────────────────────────────────────────────────────
  async function loadOverview(panel) {
    const o = await rpc("hq_overview");
    const a = o.accounts || {}, act = o.active || {}, fo = o.first_opens || {}, rev = o.revenue_30d || {}, sup = o.support || {};
    const ent = Object.entries(o.entitlements || {}).map(([k, n]) => {
      const [tier, status] = k.split(":");
      return { tier, status, n };
    }).sort((x, y) => num(y.n) - num(x.n));
    panel.replaceChildren(
      h("div", { class: "tiles" },
        tile("Accounts", fmtN(a.total), `${fmtN(a.anonymous)} anonymous`),
        tile("New accounts", fmtN(a.new_1d), `7d ${fmtN(a.new_7d)} · 30d ${fmtN(a.new_30d)}`),
        tile("Signed in (7d)", fmtN(a.signed_in_7d)),
        tile("DAU", fmtN(act.dau), "users + guest installs"),
        tile("WAU", fmtN(act.wau)),
        tile("MAU", fmtN(act.mau), `${fmtN(act.installs_30d)} installs · ${fmtN(act.signed_in_30d)} signed in`),
        tile("First opens (1d)", fmtN(fo.d1), `7d ${fmtN(fo.d7)} · 30d ${fmtN(fo.d30)}`),
        tile("Revenue (30d)", fmtUsd(rev.proceeds_usd), `${fmtN(rev.events)} events, sandbox excluded`)),
      h("div", { class: "grid" },
        panelBox("By language (30 days)", table([
          { key: "language", label: "Language" },
          { key: "users", label: "Active", num: true },
          { key: "events", label: "Events", num: true },
        ], o.by_language)),
        panelBox("Entitlements", table([
          { key: "tier", label: "Tier" },
          { key: "status", label: "Status" },
          { key: "n", label: "Accounts", num: true },
        ], ent, { empty: "No entitlements yet." })),
        panelBox("Support", table([
          { key: "k", label: "Counter" },
          { key: "v", label: "Now", num: true },
        ], [
          { k: "AI reports open", v: sup.ai_reports_open },
          { k: "Account deletions pending", v: sup.deletions_pending },
          { k: "Unplayable videos reported (7d)", v: sup.unplayable_videos_7d },
        ], { rowClass: (r) => (num(r.v) > 0 ? "warn" : null) }))),
      h("p", { class: "muted small" }, `Generated ${fmtTime(o.generated_at)}. Active = distinct signed-in users and guest installs with events.`));
  }

  // ── Usage ──────────────────────────────────────────────────────────────────────────────────────────────────
  async function loadUsage(panel) {
    const u = await rpc("hq_usage", { p_days: state.usageDays });
    const byDay = new Map((u.daily_active || []).map((r) => [dayOf(r.day), r]));
    const points = dayRange(num(u.days) || state.usageDays).map((d) => ({ day: d, v: num(byDay.get(d)?.active), v2: num(byDay.get(d)?.signed_in) }));
    panel.replaceChildren(
      h("div", { class: "toolbar" }, daysSelect(state.usageDays, (d) => { state.usageDays = d; loadTab("usage", true); }),
        h("span", { class: "muted small" }, "Days are UTC.")),
      panelBox("Daily active", barChart(points, { label: "active", label2: "signed in" }),
        h("details", null, h("summary", null, "Table"), table([
          { key: "day", label: "Day", fmt: dayOf },
          { key: "active", label: "Active", num: true },
          { key: "signed_in", label: "Signed in", num: true },
          { key: "events", label: "Events", num: true },
        ], [...(u.daily_active || [])].reverse()))),
      h("div", { class: "grid" },
        panelBox("Events by name", table([
          { key: "name", label: "Event" },
          { key: "n", label: "Count", num: true },
          { key: "actors", label: "Actors", num: true },
        ], u.events_by_name)),
        panelBox("Searches", table([
          { key: "day", label: "Day", fmt: dayOf },
          { key: "live_searches", label: "Live searches", num: true },
          { key: "users", label: "Users", num: true },
        ], [...(u.searches || [])].reverse()))),
      panelBox("Signed-in calls per service", pivotTable(u.signed_in_calls, { row: (r) => dayOf(r.day), col: "service", val: "calls", rowLabel: "Day" })),
      panelBox("Guest calls per service", pivotTable(u.guest_calls, { row: (r) => dayOf(r.day), col: "service", val: "calls", rowLabel: "Day" })));
  }

  // ── Spend ──────────────────────────────────────────────────────────────────────────────────────────────────
  async function loadSpend(panel) {
    const sp = await rpc("hq_spend", { p_days: state.spendDays });
    const today = utcToday();
    const llm = sp.llm || [], quota = sp.quota || [], counters = sp.counters || [], rej = sp.lesson_rejections || [];
    const isProxy = (r) => r.task === COSTS.PROXY_LLM_TASK;
    const sumUsd = (rows) => rows.reduce((t, r) => t + microToUsd(r.micro_usd), 0);
    const backendToday = sumUsd(llm.filter((r) => dayOf(r.day) === today && !isProxy(r)));
    const proxyToday = sumUsd(llm.filter((r) => dayOf(r.day) === today && isProxy(r)));
    const counterToday = (kind) => counters.filter((r) => dayOf(r.day) === today && r.kind === kind).reduce((t, r) => t + num(r.used), 0);
    const ttsToday = counterToday("tts_chars");
    const supaToday = counterToday("supadata_credits");
    const ptDay = pacificToday();
    const ytToday = quota.filter((r) => r.provider === "youtube" && dayOf(r.day) === ptDay).reduce((t, r) => t + num(r.units), 0);
    const ttsUsd = (chars) => (num(chars) / 1000) * COSTS.ELEVENLABS_USD_PER_1K_CHARS;
    const supaUsd = (credits) => num(credits) * COSTS.SUPADATA_USD_PER_CREDIT;

    // LLM by task over the window.
    const byTask = new Map();
    for (const r of llm) {
      const t = byTask.get(r.task) || { task: r.task, calls: 0, usd: 0, prompt_tokens: 0, completion_tokens: 0 };
      t.calls += num(r.calls); t.usd += microToUsd(r.micro_usd); t.prompt_tokens += num(r.prompt_tokens); t.completion_tokens += num(r.completion_tokens);
      byTask.set(r.task, t);
    }
    const tasks = [...byTask.values()].sort((a, b) => b.usd - a.usd);
    const llmTotal = tasks.reduce((t, r) => t + r.usd, 0);
    const llmByDay = new Map();
    for (const r of llm) llmByDay.set(dayOf(r.day), (llmByDay.get(dayOf(r.day)) || 0) + microToUsd(r.micro_usd));
    const llmPoints = dayRange(num(sp.days) || state.spendDays).map((d) => ({ day: d, v: llmByDay.get(d) || 0 }));

    const tts = counters.filter((r) => String(r.kind).startsWith("tts_chars"));
    const ttsGlobal = tts.filter((r) => r.kind === "tts_chars");
    const ttsTotalChars = ttsGlobal.reduce((t, r) => t + num(r.used), 0);
    const supa = counters.filter((r) => r.kind === "supadata_credits");
    const supaAllToday = quota.filter((r) => r.provider === "supadata" && dayOf(r.day) === today).reduce((t, r) => t + num(r.units), 0);
    const quotaTotals = new Map();
    for (const r of quota) {
      const k = `${r.provider} / ${r.kind}`;
      const t = quotaTotals.get(k) || { key: k, units: 0, calls: 0 };
      t.units += num(r.units); t.calls += num(r.calls);
      quotaTotals.set(k, t);
    }

    panel.replaceChildren(
      h("div", { class: "toolbar" }, daysSelect(state.spendDays, (d) => { state.spendDays = d; loadTab("spend", true); }),
        h("span", { class: "muted small" }, "LLM dollars are what the backend booked in llm_ledger (its own per-call estimates). Items marked ", estimateTag(), " use list prices from config.js.")),
      panelBox("Today against the daily caps",
        budgetBar("Backend LLM", backendToday, COSTS.LLM_DAILY_BUDGET_USD, fmtUsd),
        budgetBar("Learner LLM (llm-proxy)", proxyToday, COSTS.PROXY_LLM_DAILY_BUDGET_USD, fmtUsd),
        budgetBar("TTS characters", ttsToday, COSTS.TTS_GLOBAL_DAILY_CHARS, fmtN, h("span", { class: "muted small" }, `≈ ${fmtUsd(ttsUsd(ttsToday))}`, estimateTag())),
        budgetBar("Supadata credits, all uses (quota_ledger)", supaAllToday, COSTS.SUPADATA_PLAN_DAILY_CREDITS, fmtN),
        budgetBar("Supadata credits, proxy + lessons", supaToday, COSTS.SUPADATA_DAILY_CREDITS, fmtN, h("span", { class: "muted small" }, `≈ ${fmtUsdSmall(supaUsd(supaToday))}`, estimateTag())),
        budgetBar("YouTube units (Pacific day)", ytToday, COSTS.YOUTUBE_DAILY_UNITS, fmtN),
        h("p", { class: "muted small" }, `UTC day ${today}; YouTube quota resets at midnight Pacific (${ptDay}).`)),
      h("div", { class: "tiles" },
        tile(`LLM (${sp.days}d)`, fmtUsd(llmTotal), `${fmtN(tasks.reduce((t, r) => t + r.calls, 0))} calls`),
        tile(`TTS (${sp.days}d)`, fmtN(ttsTotalChars), h("span", null, `chars ≈ ${fmtUsd(ttsUsd(ttsTotalChars))}`, estimateTag())),
        tile(`Supadata (${sp.days}d)`, fmtN(supa.reduce((t, r) => t + num(r.used), 0)), h("span", null, `credits ≈ ${fmtUsd(supaUsd(supa.reduce((t, r) => t + num(r.used), 0)))}`, estimateTag()))),
      panelBox("LLM spend per day", barChart(llmPoints, { label: "USD", fmt: fmtUsd })),
      h("div", { class: "grid" },
        panelBox("LLM by task", table([
          { key: "task", label: "Task" },
          { key: "calls", label: "Calls", num: true },
          { key: "usd", label: "USD", num: true, fmt: fmtUsd },
          { key: "prompt_tokens", label: "Prompt tok", num: true },
          { key: "completion_tokens", label: "Completion tok", num: true },
        ], tasks, { footer: { task: "Total", calls: tasks.reduce((t, r) => t + r.calls, 0), usd: llmTotal,
          prompt_tokens: tasks.reduce((t, r) => t + r.prompt_tokens, 0), completion_tokens: tasks.reduce((t, r) => t + r.completion_tokens, 0) } })),
        panelBox("Quota ledger totals", table([
          { key: "key", label: "Provider / kind" },
          { key: "units", label: "Units / credits", num: true },
          { key: "calls", label: "Calls", num: true },
        ], [...quotaTotals.values()]))),
      panelBox("LLM USD per day and task", pivotTable(llm, { row: (r) => dayOf(r.day), col: "task", val: (r) => microToUsd(r.micro_usd), rowLabel: "Day", fmt: fmtUsd })),
      panelBox("Quota ledger per day (YouTube units, Supadata credits)", pivotTable(quota, { row: (r) => dayOf(r.day), col: (r) => `${r.provider} / ${r.kind}`, val: "units", rowLabel: "Day", totalCol: false })),
      h("div", { class: "grid" },
        panelBox("TTS characters per day", pivotTable(tts, { row: (r) => dayOf(r.day), col: "kind", val: "used", rowLabel: "Day", totalCol: false,
          extra: [{ label: "≈ USD (global)", fn: (d) => fmtUsd(ttsUsd(ttsGlobal.filter((r) => dayOf(r.day) === d).reduce((t, r) => t + num(r.used), 0))),
            total: () => fmtUsd(ttsUsd(ttsTotalChars)) }] }),
          h("p", { class: "muted small" }, "tts_chars is the global counter; tts_chars:* sums the per-account counters. ", estimateTag())),
        panelBox("Supadata credits per day", table([
          { key: "day", label: "Day", fmt: dayOf },
          { key: "used", label: "Credits", num: true },
          { key: "usd", label: "≈ USD", num: true, cell: (r) => fmtUsdSmall(supaUsd(r.used)) },
        ], [...supa].reverse(), { empty: "No Supadata credits counted." }))),
      panelBox("All daily counters", pivotTable(counters, { row: (r) => dayOf(r.day), col: "kind", val: "used", rowLabel: "Day", totalCol: false })),
      panelBox("Lesson rejections by stage", pivotTable(rej, { row: (r) => dayOf(r.day), col: "stage", val: "n", rowLabel: "Day" })));
  }

  // ── Content ────────────────────────────────────────────────────────────────────────────────────────────────
  async function loadContent(panel) {
    const c = await rpc("hq_content");
    const langs = c.languages || [];
    const names = new Map(langs.map((l) => [l.code, l.display_name_en]));
    const langName = (code) => (names.has(code) ? `${code} · ${names.get(code)}` : code);
    const lex = new Map((c.lexicon || []).map((l) => [l.language, l]));
    const vids = c.videos || [];
    const sumBy = (rows, lang, key) => rows.filter((r) => String(r.language) === lang).reduce((t, r) => t + num(r[key]), 0);
    const origins = c.originals || [];
    panel.replaceChildren(
      panelBox("Languages", table([
        { key: "code", label: "Language", cell: (r) => langName(r.code) },
        { key: "enabled", label: "Enabled", cell: (r) => yesNo(r.enabled) },
        { key: "feed_ready", label: "Feed ready", cell: (r) => yesNo(r.feed_ready) },
        { key: "lexicon_version", label: "Lexicon version" },
        { key: "lemmas", label: "Lemmas", num: true, cell: (r) => fmtN(lex.get(r.code)?.lemmas ?? 0) },
        { key: "lv", label: "Lemma version (max)", cell: (r) => String(lex.get(r.code)?.version ?? "–") },
      ], langs, { rowClass: (r) => (r.enabled && !r.feed_ready ? "warn" : null) })),
      panelBox("Videos by pool status", pivotTable(vids, { row: "language", col: "pool_status", val: "n", rowLabel: "Language", rowName: langName,
        extra: [
          { label: "Shorts", fn: (l) => fmtN(sumBy(vids, l, "shorts")), total: () => fmtN(vids.reduce((t, r) => t + num(r.shorts), 0)) },
          { label: "Native transcript", fn: (l) => fmtN(sumBy(vids, l, "native_transcript")), total: () => fmtN(vids.reduce((t, r) => t + num(r.native_transcript), 0)) },
          { label: "Lexicon profiled", fn: (l) => fmtN(sumBy(vids, l, "lexicon_profiled")), total: () => fmtN(vids.reduce((t, r) => t + num(r.lexicon_profiled), 0)) },
        ] })),
      h("div", { class: "grid" },
        panelBox("Transcripts by status", pivotTable(c.transcripts, { row: "language", col: "transcript_status", val: "n", rowLabel: "Language", rowName: langName })),
        panelBox("Captions by source", pivotTable(c.captions, { row: "lang", col: "source", val: "n", rowLabel: "Language", rowName: langName }))),
      panelBox("Originals by kind", pivotTable(origins, { row: "language", col: "kind", val: "n", rowLabel: "Language", rowName: langName,
        extra: [
          { label: "New (1d)", fn: (l) => fmtN(sumBy(origins, l, "new_1d")), total: () => fmtN(origins.reduce((t, r) => t + num(r.new_1d), 0)) },
          { label: "Expired", fn: (l) => fmtN(sumBy(origins, l, "expired")), total: () => fmtN(origins.reduce((t, r) => t + num(r.expired), 0)) },
        ] })),
      h("div", { class: "grid" },
        panelBox("Level versions by status", pivotTable(c.level_versions, { row: "language", col: "status", val: "n", rowLabel: "Language", rowName: langName })),
        panelBox("Official items by status", pivotTable(c.official_items, { row: "language", col: "status", val: "n", rowLabel: "Language", rowName: langName }))),
      panelBox("Lessons by type and status", pivotTable(c.lessons, { row: (r) => `${langName(r.language)} / ${r.type}`, col: "status", val: "n", rowLabel: "Language / type" })));
  }

  // ── Health ─────────────────────────────────────────────────────────────────────────────────────────────────
  async function fetchLogs() {
    const { data } = await sb.auth.getSession();
    const token = data && data.session && data.session.access_token;
    if (!token) return { connected: false, reason: "Not signed in." };
    const ctl = new AbortController();
    const timer = setTimeout(() => ctl.abort(), 15_000);
    try {
      const res = await fetch(`${CFG.SUPABASE_URL}/functions/v1/hq-logs?hours=${encodeURIComponent(CFG.LOGS_HOURS)}`, {
        headers: { Authorization: `Bearer ${token}`, apikey: CFG.SUPABASE_PUBLISHABLE_KEY },
        signal: ctl.signal,
        credentials: "omit",
        referrerPolicy: "no-referrer",
      });
      let body = null;
      try { body = await res.json(); } catch { body = null; }
      if (!res.ok) return { connected: false, reason: (body && (body.reason || body.error || body.message)) || `The hq-logs function answered HTTP ${res.status}.` };
      if (!body || typeof body !== "object") return { connected: false, reason: "The hq-logs function sent an unreadable answer." };
      return body;
    } catch (e) {
      return { connected: false, reason: e.name === "AbortError" ? "The hq-logs function timed out." : `Couldn't reach the hq-logs function (${e.message}).` };
    } finally {
      clearTimeout(timer);
    }
  }

  function renderLogs(logs) {
    if (!logs || logs.connected !== true) {
      return panelBox("Function errors", h("p", null, pill("Not connected", "warn"), " ", (logs && logs.reason) || "No answer from hq-logs."),
        logs && logs.detail ? h("p", { class: "muted small" }, String(logs.detail)) : null,
        h("p", { class: "muted small" }, "The hq-logs Edge Function reads the logs with an owner-set secret (HQ_MANAGEMENT_TOKEN, a Supabase management token). See web/hq/README.md."));
    }
    const fns = Array.isArray(logs.functions) ? [...logs.functions].sort((a, b) => num(b.errors) - num(a.errors)) : [];
    const samples = fns.filter((f) => Array.isArray(f.samples) && f.samples.length);
    return panelBox(`Function errors (last ${CFG.LOGS_HOURS} h)`,
      table([
        { key: "name", label: "Function" },
        { key: "total", label: "Requests", num: true },
        { key: "errors", label: "Errors", num: true },
        { key: "by_status", label: "By status", cell: (r) => Object.entries(r.by_status || {}).map(([k, v]) => `${k}: ${fmtN(v)}`).join(", ") || "–" },
        { key: "last_error_at", label: "Last error", cell: (r) => (r.last_error_at ? `${fmtTime(r.last_error_at)} (${ago(r.last_error_at)})` : "–") },
      ], fns, { empty: "No function invocations in the window.", rowClass: (r) => (num(r.errors) > 0 ? "bad" : null) }),
      samples.length ? h("h3", null, "Samples") : null,
      samples.map((f) => h("details", null, h("summary", null, h("strong", null, f.name), h("span", { class: "muted small" }, `${f.samples.length} samples`)),
        table([
          { key: "at", label: "At", fmt: (v) => fmtTime(v) },
          { key: "status", label: "Status" },
          { key: "message", label: "Message" },
        ], f.samples))));
  }

  async function loadHealth(panel) {
    const [j, logs] = await Promise.all([
      rpc("hq_jobs", { p_hours: CFG.JOBS_HOURS, p_stuck_minutes: CFG.JOBS_STUCK_MINUTES }),
      fetchLogs().catch((e) => ({ connected: false, reason: e.message })),
    ]);
    const jobs = j.ingest_jobs || [];
    const jobClass = (r) => (num(r.failed) > 0 || (r.last_status && !["ok", "partial", "running"].includes(r.last_status)) ? "bad"
      : num(r.stuck) > 0 || r.last_status == null ? "warn" : null);
    const statusPill = (st, stuck) => (stuck ? pill("stuck", "bad") : st == null ? pill("no status", "warn")
      : st === "ok" ? pill(st, "ok") : st === "partial" || st === "running" ? pill(st, "warn") : pill(st, "bad"));

    let cron;
    if (j.cron == null) cron = empty("pg_cron is not installed (or not readable).");
    else if (!Array.isArray(j.cron)) cron = h("p", { class: "msg error" }, `Couldn't read pg_cron: ${j.cron.error || json(j.cron)}`);
    else cron = table([
      { key: "jobname", label: "Job" },
      { key: "schedule", label: "Schedule", cell: (r) => h("code", null, String(r.schedule ?? "")) },
      { key: "runs", label: "Runs", num: true },
      { key: "succeeded", label: "OK", num: true },
      { key: "failed", label: "Failed", num: true },
      { key: "last_status", label: "Last", cell: (r) => statusPill(r.last_status === "succeeded" ? "ok" : r.last_status) },
      { key: "last_run_at", label: "Last run", cell: (r) => (r.last_run_at ? `${fmtTime(r.last_run_at)} (${ago(r.last_run_at)})` : "never") },
    ], j.cron, { rowClass: (r) => (num(r.failed) > 0 || r.last_status === "failed" ? "bad" : null) });

    let net;
    if (j.net == null) net = empty("pg_net is not installed (or not readable).");
    else if (j.net.error) net = h("p", { class: "msg error" }, `Couldn't read pg_net: ${j.net.error}`);
    else net = h("div", null,
      h("div", { class: "tiles" }, tile("Responses kept", fmtN(j.net.total)), tile("Not 2xx", fmtN(j.net.non_2xx))),
      table([{ key: "status", label: "Status" }, { key: "n", label: "Responses", num: true }],
        Object.entries(j.net.by_status || {}).map(([status, n]) => ({ status, n })).sort((a, b) => num(b.n) - num(a.n)),
        { rowClass: (r) => (r.status === "none" || !/^2/.test(r.status) ? "warn" : null) }));

    const recent = j.recent_runs || [];
    panel.replaceChildren(
      panelBox(`Ingest jobs (last ${j.hours} h)`, table([
        { key: "job", label: "Job" },
        { key: "runs", label: "Runs", num: true },
        { key: "ok", label: "OK", num: true },
        { key: "partial", label: "Partial", num: true },
        { key: "failed", label: "Failed", num: true },
        { key: "stuck", label: "Stuck", num: true },
        { key: "last_status", label: "Last status", cell: (r) => statusPill(r.last_status) },
        { key: "last_started_at", label: "Last started", cell: (r) => (r.last_started_at ? `${fmtTime(r.last_started_at)} (${ago(r.last_started_at)})` : "–") },
      ], jobs, { rowClass: jobClass }),
      h("p", { class: "muted small" }, `Stuck = started over ${CFG.JOBS_STUCK_MINUTES} min ago with no finished_at.`)),
      panelBox(`Recent runs that were not ok (${recent.length})`, recent.length === 0 ? empty("All runs in the window finished ok.") :
        recent.map((r) => h("details", null,
          h("summary", null, statusPill(r.status, r.stuck), h("strong", null, String(r.job)), r.language ? h("span", null, String(r.language)) : null,
            h("span", { class: "muted small" }, `${fmtTime(r.started_at)} (${ago(r.started_at)})`),
            h("span", { class: "muted small" }, r.finished_at ? `finished ${fmtTime(r.finished_at)}` : "not finished"),
            h("span", { class: "muted small" }, `#${r.id}`)),
          h("pre", null, JSON.stringify(r.stats ?? null, null, 2))))),
      h("div", { class: "grid" }, panelBox("Cron jobs (pg_cron)", cron), panelBox("HTTP from the database (pg_net)", net)),
      renderLogs(logs));
  }

  // ── Controls ───────────────────────────────────────────────────────────────────────────────────────────────
  const FLAG_RE = /^[a-z][a-z0-9_]{0,63}$/;

  function toggle(checked, label, onChange) {
    const input = h("input", { type: "checkbox", role: "switch", checked: !!checked, "aria-label": label });
    const stateLabel = h("span", { class: "state-label" }, checked ? "on" : "off");
    input.addEventListener("change", () => {
      const wanted = input.checked;
      input.checked = !wanted; // nothing changes until the owner confirms
      onChange(wanted);
    });
    return h("label", { class: "toggle" }, input, h("span", { class: "track-sw", "aria-hidden": "true" }), stateLabel);
  }

  function switchControl(sw) {
    const v = sw.value;
    if (typeof v === "boolean") return toggle(v, sw.key, (wanted) => openConfirm(sw, wanted));
    if (sw.key === "player_identity") {
      const sel = h("select", { "aria-label": "player_identity" },
        ["honest", "legacy_origin"].map((o) => h("option", { value: o, selected: v === o }, o)));
      sel.addEventListener("change", () => {
        const wanted = sel.value;
        sel.value = v;
        openConfirm(sw, wanted);
      });
      return sel;
    }
    if (v && typeof v === "object" && !Array.isArray(v)) return null; // features: rendered as a flag list below
    return h("span", { class: "muted small" }, h("code", null, json(v)), " (change in the SQL editor)");
  }

  function flagsBlock(sw) {
    const flags = sw.value || {};
    const names = Object.keys(flags).sort();
    const nameIn = h("input", { type: "text", placeholder: "new_flag_name", "aria-label": "New flag name", maxlength: "64", autocomplete: "off", spellcheck: "false" });
    const valIn = h("select", { "aria-label": "New flag value" }, h("option", { value: "true" }, "true"), h("option", { value: "false" }, "false"));
    const msg = h("span", { class: "msg small" });
    const add = h("button", { type: "button", class: "btn btn-small" }, "Add flag");
    add.addEventListener("click", () => {
      const name = nameIn.value.trim();
      if (!FLAG_RE.test(name)) { msg.textContent = "Use a-z, 0-9 and _, starting with a letter."; msg.className = "msg small error"; return; }
      if (Object.prototype.hasOwnProperty.call(flags, name)) { msg.textContent = "That flag already exists."; msg.className = "msg small error"; return; }
      msg.textContent = "";
      openConfirm(sw, { ...flags, [name]: valIn.value === "true" });
    });
    return h("div", { class: "flags" },
      names.length ? names.map((n) => h("div", { class: "row" },
        toggle(flags[n] === true, `features.${n}`, (wanted) => openConfirm(sw, { ...flags, [n]: wanted })), h("code", null, n)))
        : h("p", { class: "empty" }, "No feature flags yet."),
      h("div", { class: "flag-add" }, nameIn, valIn, add, msg));
  }

  async function loadControls(panel) {
    const cfg = await rpc("hq_config");
    const switches = cfg.switches || [];
    const store = switches.find((x) => x.key === "store_mode");
    const others = switches.filter((x) => x.key !== "store_mode");

    let storeCard = null;
    if (store) {
      const on = store.value === true;
      const btn = h("button", { type: "button", class: on ? "btn" : "btn btn-danger" }, on ? "Turn store mode OFF" : "Turn store mode ON");
      btn.addEventListener("click", () => openConfirm(store, !on));
      storeCard = h("section", { class: `panel store-card${on ? " on" : ""}` },
        h("h2", null, "Store mode", h("span", { class: "state" }, on ? "ON" : "OFF")),
        h("p", null, "When ON, every app gets the YouTube review experience: the YouTube player unobstructed (no Okiri overlays), YouTube's own captions, and no Supadata captions or transcripts for YouTube videos (Okiri's own originals keep theirs). Turn it ON for App Store or YouTube API review; leave it OFF for the full beta experience."),
        h("p", { class: "muted small" }, "Server description: ", store.description || "–"),
        h("div", { class: "row" }, btn, h("span", { class: "muted small" }, `Updated ${fmtTime(store.updated_at)} (${ago(store.updated_at)}). Apps pick changes up at next launch or foreground, after about a minute.`)));
    }

    const list = h("div", { class: "switch-list" }, others.map((sw) => h("div", { class: "switch-row" },
      h("div", null,
        h("div", { class: "key" }, sw.key),
        h("div", { class: "desc" }, sw.description || ""),
        h("div", { class: "meta" }, `Updated ${fmtTime(sw.updated_at)} (${ago(sw.updated_at)})`)),
      switchControl(sw),
      sw.value && typeof sw.value === "object" && !Array.isArray(sw.value) ? flagsBlock(sw) : null)));

    panel.replaceChildren(
      storeCard || h("p", { class: "msg error" }, "No store_mode row in remote_config."),
      panelBox("Switches", others.length ? list : empty("No other switches.")),
      panelBox("Audit log (last 50)", table([
        { key: "at", label: "When", cell: (r) => fmtTime(r.at) },
        { key: "target", label: "Switch", cell: (r) => h("code", null, String(r.target)) },
        { key: "change", label: "Change", cell: (r) => h("code", null, `${json(r.old_value)} → ${json(r.new_value)}`) },
        { key: "reason", label: "Reason" },
        { key: "by_me", label: "By", cell: (r) => (r.by_me ? "me" : "another admin") },
        { key: "aal", label: "MFA" },
      ], cfg.audit, { empty: "No HQ changes yet." })));
  }

  // ── Confirm dialog ─────────────────────────────────────────────────────────────────────────────────────────
  const dlg = $("confirm-dialog");
  function confirmValid() {
    const p = state.pending;
    if (!p) return false;
    const reason = $("confirm-reason").value.trim();
    return reason.length > 0 && reason.length <= 500 && (!p.needsWord || $("confirm-word").value.trim() === "STORE");
  }
  function openConfirm(sw, newValue) {
    state.pending = { key: sw.key, oldValue: sw.value, newValue, updatedAt: sw.updated_at, needsWord: sw.key === "store_mode" };
    $("confirm-title").textContent = `Change ${sw.key}`;
    $("confirm-desc").textContent = sw.description || "";
    $("confirm-old").textContent = JSON.stringify(sw.value, null, 1);
    $("confirm-new").textContent = JSON.stringify(newValue, null, 1);
    $("confirm-reason").value = "";
    $("confirm-word").value = "";
    $("confirm-word-wrap").hidden = !state.pending.needsWord;
    setMsg("confirm-msg", "");
    $("confirm-ok").disabled = true;
    dlg.showModal();
    $("confirm-reason").focus();
  }
  for (const id of ["confirm-reason", "confirm-word"]) $(id).addEventListener("input", () => { $("confirm-ok").disabled = !confirmValid(); });
  $("confirm-cancel").addEventListener("click", () => dlg.close());
  dlg.addEventListener("close", () => { state.pending = null; });
  $("form-confirm").addEventListener("submit", async (ev) => {
    ev.preventDefault();
    const p = state.pending;
    if (!p || !confirmValid()) return;
    $("confirm-ok").disabled = true;
    setMsg("confirm-msg", "Saving…");
    try {
      const res = await rpc("hq_set_config", {
        p_key: p.key, p_value: p.newValue, p_reason: $("confirm-reason").value.trim(), p_expected_updated_at: p.updatedAt,
      });
      dlg.close();
      banner(res && res.changed === false ? `${p.key} already had that value; nothing changed.` : `${p.key} saved.`, "info");
    } catch (e) {
      if (e.code === "40001") {
        dlg.close();
        banner(`${p.key} changed since this page loaded it (another tab or admin). The switches were reloaded: check the current value and try again.`);
      } else if (AUTH_LOST.has(e.code)) {
        dlg.close();
        handleError(e, "Saving");
        return;
      } else {
        setMsg("confirm-msg", `Not saved: ${e.message}${e.code ? ` (${e.code})` : ""}`, "error");
        $("confirm-ok").disabled = !confirmValid();
        return;
      }
    }
    await loadTab("controls", true);
  });

  // ── Start ──────────────────────────────────────────────────────────────────────────────────────────────────
  $("env-label").textContent = CFG.ENVIRONMENT;

  sb.auth.onAuthStateChange((event) => {
    // Never await Supabase calls inside this callback (it holds the auth lock); defer instead.
    if (event === "SIGNED_OUT") setTimeout(() => { if (state.screen !== "signin") showSignIn("Signed out."); }, 0);
  });

  (async () => {
    // Errors from an email link arrive in the URL (expired or already used).
    const params = new URLSearchParams(location.search);
    const hashParams = new URLSearchParams(location.hash.replace(/^#/, ""));
    const linkError = params.get("error_description") || hashParams.get("error_description");
    const stale = storedActivity();
    const { data } = await sb.auth.getSession(); // also completes an email-link (PKCE) sign-in
    const freshLink = params.has("code") || hashParams.has("access_token");
    if (freshLink || linkError) history.replaceState(null, "", CFG.REDIRECT_PATH);
    if (data && data.session && !freshLink && stale && Date.now() - stale > IDLE_MS) {
      return signOut(`Signed out after ${CFG.IDLE_SIGN_OUT_MINUTES} minutes without activity.`);
    }
    if (linkError && !(data && data.session)) return showSignIn(`The sign-in link didn't work: ${linkError}`, "error");
    markActivity(true);
    route();
  })();
})();
