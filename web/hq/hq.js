// Okiri HQ: the owner dashboard. Plain script, no framework, no build step.
//
// Talks to Supabase as the signed-in owner through the vendored supabase-js (window.supabase) and the hq_* RPCs of
// backend/migrations/0080_okiri_hq.sql and 0081_okiri_hq_v11.sql (docs/okiri-hq-v11.md), which refuse anyone who is not in hq_admins with an MFA-verified (aal2)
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
  const TABS = ["overview", "usage", "spend", "content", "languages", "health", "providers", "approvals", "alerts", "controls"];
  const DAY_CHOICES = [7, 14, 30, 90];

  const sb = window.supabase.createClient(CFG.SUPABASE_URL, CFG.SUPABASE_PUBLISHABLE_KEY, {
    // sessionStorage, not localStorage: the session lives only in this tab, so a script on another okiri.app page
    // (another tab) cannot read the HQ refresh token. Closing the tab ends the session on this device.
    auth: { persistSession: true, autoRefreshToken: true, detectSessionInUrl: false, flowType: "pkce",
            storageKey: "okiri-hq-auth", storage: window.sessionStorage },
  });

  const state = {
    screen: "loading",
    tab: "overview",
    loaded: {},
    refreshedAt: {},
    usageDays: 14,
    spendDays: 14,
    mfa: null, // { factorId, mode: "enrol" | "challenge" }
    pending: null, // the action waiting in the confirm dialog
    routeSeq: 0,
    approvalsView: "pending", // "pending" | "decided"
    rollout: { row: null, draft: null, stale: false, killSwitches: [], features: [] }, // the Rollouts editor
    rolloutBox: null,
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
    for (const id of ["loading", "signin", "mfa", "pin", "denied", "app"]) $(`screen-${id}`).hidden = id !== name;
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
    for (const b of ["approvals", "alerts"]) setBadge(b, 0);
    state.rollout = { row: null, draft: null, stale: false, killSwitches: [], features: [] };
    state.rolloutBox = null;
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
    if (!who.factor_pinned) { wipeData(); return showScreen("pin"); }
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
    if (!password) return setMsg("signin-msg", "Enter your password.", "error");
    setMsg("signin-msg", "Signing in…");
    const { error } = await sb.auth.signInWithPassword({ email, password });
    $("in-password").value = "";
    if (error) return setMsg("signin-msg", error.status === 429 ? "Too many attempts. Wait a minute and try again." : "Sign-in failed. Check the email and password.", "error");
    markActivity(true);
    route();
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

  for (const id of ["btn-signout", "btn-signout-mfa", "btn-signout-pin", "btn-signout-denied"]) $(id).addEventListener("click", () => signOut());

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
    refreshBadges();
  }

  // Tab badges: pending approvals and open, unacknowledged critical alerts. Best effort: a failure (for example
  // before migration 0081 is applied) just leaves the badge off; the tab itself reports the error.
  function setBadge(tab, n) {
    const el = $(`badge-${tab}`);
    if (!el) return;
    el.textContent = n > 0 ? String(n) : "";
    el.hidden = !(n > 0);
    el.title = n > 0 ? (tab === "approvals" ? `${n} pending approvals` : `${n} open critical alerts`) : "";
  }
  const pendingCount = (a) => num(a && a.counts && a.counts.pending);
  const openCriticalCount = (a) => (a && Array.isArray(a.open) ? a.open.filter((x) => x.severity === "critical" && !x.acked_at).length : 0);
  async function refreshBadges() {
    const [ap, al] = await Promise.allSettled([rpc("hq_approvals", { p_status: "pending", p_limit: 1 }), rpc("hq_alerts", { p_limit: 100 })]);
    if (state.screen !== "app") return;
    if (ap.status === "fulfilled") setBadge("approvals", pendingCount(ap.value));
    if (al.status === "fulfilled") setBadge("alerts", openCriticalCount(al.value));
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
  window.addEventListener("hashchange", () => {
    const tab = location.hash.replace(/^#/, "");
    if (state.screen === "app" && TABS.includes(tab) && tab !== state.tab) selectTab(tab);
  });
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
    overview: loadOverview, usage: loadUsage, spend: loadSpend, content: loadContent, languages: loadLanguages, health: loadHealth,
    providers: loadProviders, approvals: loadApprovals, alerts: loadAlerts, controls: loadControls,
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
  /** The per-language pipeline table (hq_pipeline): ready vs waiting on captions, last runs, failures. */
  function pipelinePanels(pipe, langName) {
    const vids = pipe.videos || [];
    const runs = new Map((pipe.runs || []).map((r) => [`${r.language ?? ""}|${r.job}`, r]));
    const fails = pipe.failures || [];
    const langSet = [...new Set([...vids.map((v) => v.language), ...(pipe.runs || []).map((r) => r.language), ...fails.map((f) => f.language)]
      .filter((l) => l != null))].sort();
    const runCell = (lang, job) => {
      const r = runs.get(`${lang}|${job}`) || runs.get(`|${job}`);
      if (!r) return "–";
      const s = r.status || (r.finished_at ? "?" : "running");
      return h("span", { class: s === "ok" ? "" : "bad" }, `${s} · ${ago(r.started_at)}`);
    };
    const failCount = (lang) => fails.filter((f) => f.language === lang).reduce((t, f) => t + num(f.n), 0);
    const rows = langSet.map((lang) => {
      const v = vids.find((x) => x.language === lang) || {};
      return { lang, ready: num(v.ready), waiting: num(v.waiting_captions), candidates: num(v.candidates), failures: failCount(lang) };
    });
    return [
      panelBox("Pipeline (per language)", table([
        { key: "lang", label: "Language", cell: (r) => langName(r.lang) },
        { key: "ready", label: "Videos ready", num: true, cell: (r) => fmtN(r.ready) },
        { key: "waiting", label: "Waiting on captions", num: true, cell: (r) => `${fmtN(r.waiting)} (of ${fmtN(r.candidates)} candidates)` },
        { key: "news", label: "Last news run", cell: (r) => runCell(r.lang, "news_ingest") },
        { key: "discover", label: "Last discover run", cell: (r) => runCell(r.lang, "discover_agent") },
        { key: "reverse", label: "Last reverse run", cell: (r) => runCell(r.lang, "reverse") },
        { key: "failures", label: "Failures (48 h)", num: true, cell: (r) => fmtN(r.failures) },
      ], rows, { empty: "No videos or runs yet.", rowClass: (r) => (r.failures > 0 ? "bad" : r.waiting > 0 ? "warn" : null) })),
      fails.length ? panelBox("Pipeline failures (48 h: error, partial or stuck past 30 min)", table([
        { key: "language", label: "Language", cell: (r) => (r.language == null ? "–" : langName(r.language)) },
        { key: "job", label: "Job", cell: (r) => h("code", null, String(r.job)) },
        { key: "n", label: "Runs", num: true },
        { key: "stuck", label: "Stuck", num: true },
        { key: "last_at", label: "Last", cell: (r) => when(r.last_at) },
        { key: "last_stats", label: "Last stats (redacted)", cell: (r) => h("code", { class: "wrap" }, JSON.stringify(r.last_stats ?? {})) },
      ], fails, { rowClass: () => "bad" })) : null,
    ];
  }

  async function loadContent(panel) {
    const [c, pipe] = await Promise.all([rpc("hq_content"), rpc("hq_pipeline").catch(() => null)]);
    const langs = c.languages || [];
    const names = new Map(langs.map((l) => [l.code, l.display_name_en]));
    const langName = (code) => (names.has(code) ? `${code} · ${names.get(code)}` : code);
    const lex = new Map((c.lexicon || []).map((l) => [l.language, l]));
    const vids = c.videos || [];
    const sumBy = (rows, lang, key) => rows.filter((r) => String(r.language) === lang).reduce((t, r) => t + num(r[key]), 0);
    const origins = c.originals || [];
    panel.replaceChildren(
      ...(pipe ? pipelinePanels(pipe, langName) : [h("p", { class: "notice warn" }, "hq_pipeline() is missing (apply migration 0081's latest version for the pipeline table).")]),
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
    const others = switches.filter((x) => x.key !== "store_mode" && x.key !== ROLLOUTS_KEY);
    const ro = state.rollout;
    ro.row = switches.find((x) => x.key === ROLLOUTS_KEY) || null;
    ro.killSwitches = switches.filter((x) => typeof x.value === "boolean" && !NOT_ROLLOUTABLE.has(x.key)).map((x) => ({ key: x.key, on: x.value }));
    const feat = switches.find((x) => x.key === "features");
    ro.features = feat && feat.value && typeof feat.value === "object" && !Array.isArray(feat.value) ? Object.keys(feat.value).sort() : [];
    ro.stale = false;
    state.rolloutBox = h("div", { id: "rollouts" });
    drawRollouts();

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
      panelBox("Rollouts", state.rolloutBox),
      panelBox("Audit log (last 50)", table([
        { key: "at", label: "When", cell: (r) => fmtTime(r.at) },
        { key: "target", label: "Switch", cell: (r) => h("code", null, String(r.target)) },
        { key: "change", label: "Change", cell: (r) => h("code", null, `${json(r.old_value)} → ${json(r.new_value)}`) },
        { key: "reason", label: "Reason" },
        { key: "by_me", label: "By", cell: (r) => (r.by_me ? "me" : "another admin") },
        { key: "aal", label: "MFA" },
      ], cfg.audit, { empty: "No HQ changes yet." })));
  }

  // ── Rollouts (docs/okiri-hq-v11.md §1) ─────────────────────────────────────────────────────────────────────
  // The rules live in the remote_config row "rollouts" (read through hq_config) and change only through
  // hq_set_rollout, one rule at a time. The checks below mirror hq_rollouts_valid so the owner sees mistakes before
  // saving; the server stays authoritative.
  const ROLLOUTS_KEY = "rollouts";
  const ROLLOUT_APPS = ["okiri", "kids"];
  const NOT_ROLLOUTABLE = new Set(["store_mode", "player_identity"]);
  const LANG_RE = /^[a-z]{2,3}(-[A-Z]{2}|-[A-Z][a-z]{3})?$/;
  const MAX_RULES = 100, MAX_LANGS = 60, MAX_ROLLOUTS_BYTES = 32768;
  const isPlainObject = (v) => v != null && typeof v === "object" && !Array.isArray(v);
  const isPct = (v) => Number.isInteger(v) && v >= 0 && v <= 100;
  const hasOwn = (o, k) => Object.prototype.hasOwnProperty.call(o, k);
  const utf8 = new TextEncoder();

  /** FNV-1a 32-bit over the UTF-8 bytes (offset basis 2166136261, prime 16777619), unsigned. */
  function fnv1a32(str) {
    let hash = 0x811c9dc5;
    for (const b of utf8.encode(String(str))) {
      hash ^= b;
      hash = Math.imul(hash, 0x01000193) >>> 0;
    }
    return hash >>> 0;
  }
  const rolloutBucket = (name, installId) => fnv1a32(`${name}:${installId}`) % 100;

  /** The app's evaluation: null = no rule (no opinion), else true/false for this install. */
  function evaluateRollout(rollouts, name, ctx) {
    const rule = isPlainObject(rollouts) && hasOwn(rollouts, name) ? rollouts[name] : undefined;
    if (!isPlainObject(rule)) return null;
    if (!rule.on) return false;
    const a = isPlainObject(rule.apps) && isPlainObject(rule.apps[ctx.app]) ? rule.apps[ctx.app] : undefined;
    const l = ctx.language && isPlainObject(rule.langs) && isPlainObject(rule.langs[ctx.language]) ? rule.langs[ctx.language] : undefined;
    if ((a && a.on === false) || (l && l.on === false)) return false;
    const pct = (l && l.pct != null ? l.pct : a && a.pct != null ? a.pct : rule.pct);
    return rolloutBucket(name, ctx.installId) < pct;
  }
  /** The share of installs that get it for an app and (optional) language: 0–100. */
  function effectivePct(rule, app, language) {
    if (!isPlainObject(rule) || !rule.on) return 0;
    const a = isPlainObject(rule.apps) ? rule.apps[app] : undefined;
    const l = language && isPlainObject(rule.langs) ? rule.langs[language] : undefined;
    if ((a && a.on === false) || (l && l.on === false)) return 0;
    const pct = l && l.pct != null ? l.pct : a && a.pct != null ? a.pct : rule.pct;
    return Number.isFinite(pct) ? Math.max(0, Math.min(100, pct)) : 0;
  }
  // Exposed for the smoke test (it checks the shared FNV vectors). Read-only and holds no data.
  window.OKIRI_HQ_ROLLOUT = Object.freeze({ fnv1a32, bucket: rolloutBucket, evaluate: evaluateRollout, effectivePct });

  /** jsonb's text form (`{"a": 1, "b": [1, 2]}`), so the size check matches the server's length(value::text). */
  function jsonbText(v) {
    if (Array.isArray(v)) return `[${v.map(jsonbText).join(", ")}]`;
    if (isPlainObject(v)) return `{${Object.entries(v).map(([k, x]) => `${JSON.stringify(k)}: ${jsonbText(x)}`).join(", ")}}`;
    return JSON.stringify(v);
  }
  function overrideErrors(o, where) {
    if (!isPlainObject(o)) return [`${where}: must be an object`];
    const errs = [];
    for (const k of Object.keys(o)) if (k !== "on" && k !== "pct") errs.push(`${where}: unknown key "${k}"`);
    if (hasOwn(o, "on") && typeof o.on !== "boolean") errs.push(`${where}: on must be true or false`);
    if (hasOwn(o, "pct") && !isPct(o.pct)) errs.push(`${where}: % must be a whole number from 0 to 100`);
    if (!hasOwn(o, "on") && !hasOwn(o, "pct")) errs.push(`${where}: set on/off or a %`);
    return errs;
  }
  function ruleErrors(name, rule) {
    const errs = [];
    if (!FLAG_RE.test(name)) errs.push("Name: a-z, 0-9 and _, starting with a letter, at most 64 characters.");
    else if (NOT_ROLLOUTABLE.has(name)) errs.push(`Name: ${name} cannot be rolled out (store mode and player identity are global).`);
    if (!isPlainObject(rule)) return [...errs, "The rule must be an object."];
    for (const k of Object.keys(rule)) if (!["on", "pct", "apps", "langs"].includes(k)) errs.push(`Unknown key "${k}".`);
    if (typeof rule.on !== "boolean") errs.push("On must be true or false.");
    if (!isPct(rule.pct)) errs.push("% must be a whole number from 0 to 100.");
    if (hasOwn(rule, "apps")) {
      if (!isPlainObject(rule.apps)) errs.push("apps must be an object.");
      else for (const [app, o] of Object.entries(rule.apps)) {
        if (!ROLLOUT_APPS.includes(app)) errs.push(`apps: only okiri and kids, not "${app}".`);
        else errs.push(...overrideErrors(o, `App ${app}`));
      }
    }
    if (hasOwn(rule, "langs")) {
      if (!isPlainObject(rule.langs)) errs.push("langs must be an object.");
      else {
        const codes = Object.keys(rule.langs);
        if (codes.length > MAX_LANGS) errs.push(`At most ${MAX_LANGS} language overrides.`);
        for (const code of codes) {
          if (!LANG_RE.test(code)) errs.push(`Language "${code}": use a code like fr, ceb, pt-BR or zh-Hant.`);
          else errs.push(...overrideErrors(rule.langs[code], `Language ${code}`));
        }
      }
    }
    return errs;
  }
  function rolloutsErrors(all) {
    const names = Object.keys(all);
    const errs = [];
    if (names.length > MAX_RULES) errs.push(`At most ${MAX_RULES} rules.`);
    const bytes = utf8.encode(jsonbText(all)).length;
    if (bytes > MAX_ROLLOUTS_BYTES) errs.push(`All rules together would be ${nf.format(bytes)} bytes; the limit is ${nf.format(MAX_ROLLOUTS_BYTES)}.`);
    return errs;
  }

  // The editor's draft keeps raw input strings; ruleFromDraft turns it into a rule plus the problems found.
  const ovDraft = (o) => ({ on: isPlainObject(o) && o.on === true ? "on" : isPlainObject(o) && o.on === false ? "off" : "", pct: isPlainObject(o) && o.pct != null ? String(o.pct) : "" });
  function draftFromRule(name, rule, isNew) {
    const r = isPlainObject(rule) ? rule : { on: true, pct: 100 };
    return {
      name: name || "", isNew, on: r.on !== false, pct: r.pct != null ? String(r.pct) : "100",
      apps: Object.fromEntries(ROLLOUT_APPS.map((a) => [a, ovDraft(isPlainObject(r.apps) ? r.apps[a] : null)])),
      langs: isPlainObject(r.langs) ? Object.entries(r.langs).map(([code, o]) => ({ code, ...ovDraft(o) })) : [],
      sampleId: (window.crypto && crypto.randomUUID) ? crypto.randomUUID() : "sample-install", sampleApp: "okiri", sampleLang: "",
    };
  }
  const toNum = (s) => (String(s).trim() === "" ? NaN : Number(String(s).trim()));
  function ovFromDraft(d) {
    const o = {};
    if (d.on === "on") o.on = true;
    if (d.on === "off") o.on = false;
    if (String(d.pct).trim() !== "") o.pct = toNum(d.pct);
    return Object.keys(o).length ? o : null;
  }
  function ruleFromDraft(d) {
    const errors = [];
    const name = d.name.trim();
    const rule = { on: !!d.on, pct: toNum(d.pct) };
    const apps = {};
    for (const a of ROLLOUT_APPS) { const o = ovFromDraft(d.apps[a]); if (o) apps[a] = o; }
    if (Object.keys(apps).length) rule.apps = apps;
    const langs = {};
    for (const row of d.langs) {
      const code = row.code.trim();
      const o = ovFromDraft(row);
      if (!code && !o) continue; // an empty row
      if (!code) { errors.push("A language row has no code."); continue; }
      if (hasOwn(langs, code)) { errors.push(`Language ${code} is listed twice.`); continue; }
      if (!o) { errors.push(`Language ${code}: set on/off or a %.`); continue; }
      langs[code] = o;
    }
    if (Object.keys(langs).length) rule.langs = langs;
    errors.push(...ruleErrors(name, rule));
    const current = rolloutsValue();
    if (d.isNew && hasOwn(current, name)) errors.push(`A rule named ${name} already exists: edit it instead.`);
    if (!errors.length) errors.push(...rolloutsErrors({ ...current, [name]: rule }));
    return { name, rule, errors };
  }
  const rolloutsValue = () => (state.rollout.row && isPlainObject(state.rollout.row.value) ? state.rollout.row.value : {});

  const ovText = (o) => (!isPlainObject(o) ? "" : [o.on === false ? "off" : o.on === true ? "on" : null, o.pct != null ? `${o.pct}%` : null].filter(Boolean).join(" "));
  function ruleKind(name) {
    const ks = state.rollout.killSwitches.find((k) => k.key === name);
    if (ks) return { label: "kill switch", note: ks.on ? null : `The ${name} kill switch is OFF, so nobody gets it whatever this rule says (a rollout only narrows a kill switch).` };
    if (state.rollout.features.includes(name)) return { label: "feature flag", note: "The rule replaces features." + name + " while it exists." };
    return { label: "feature", note: "No kill switch or feature flag has this name: apps that know the feature read this rule." };
  }

  function drawRollouts() {
    const box = state.rolloutBox;
    if (!box) return;
    const ro = state.rollout;
    if (!ro.row) {
      box.replaceChildren(h("p", { class: "msg error" }, "No rollouts row in remote_config yet. Migration 0081 adds it (docs/okiri-hq-v11.md §1)."));
      return;
    }
    if (!isPlainObject(ro.row.value)) {
      box.replaceChildren(h("p", { class: "msg error" }, `The rollouts row is not an object: ${json(ro.row.value)}`));
      return;
    }
    const rules = rolloutsValue();
    const names = Object.keys(rules).sort();
    const rows = names.map((name) => ({ name, rule: rules[name] }));
    const staleBox = ro.stale ? h("div", { class: "notice warn", id: "ro-stale", role: "alert" },
      h("p", null, "Rollouts changed since this page loaded them (another tab or admin), so nothing was saved. Reload to see the current rules; your edit stays in the form."),
      h("button", { type: "button", class: "btn btn-small", id: "ro-reload", onclick: () => loadTab("controls", true) }, "Reload rollouts")) : null;
    const list = table([
      { key: "name", label: "Rule", cell: (r) => h("code", null, r.name) },
      { key: "kind", label: "Kind", cell: (r) => ruleKind(r.name).label },
      { key: "on", label: "On", cell: (r) => (isPlainObject(r.rule) && r.rule.on ? pill("on", "ok") : pill("off", "bad")) },
      { key: "pct", label: "%", num: true, cell: (r) => (isPlainObject(r.rule) ? `${r.rule.pct}%` : "–") },
      { key: "apps", label: "Apps", cell: (r) => (isPlainObject(r.rule) && isPlainObject(r.rule.apps) ? Object.entries(r.rule.apps).map(([a, o]) => `${a} ${ovText(o)}`).join(", ") : "–") || "–" },
      { key: "langs", label: "Languages", cell: (r) => (isPlainObject(r.rule) && isPlainObject(r.rule.langs) ? Object.entries(r.rule.langs).map(([c, o]) => `${c} ${ovText(o)}`).join(", ") : "–") || "–" },
      { key: "act", label: "", cell: (r) => h("span", { class: "row" },
        h("button", { type: "button", class: "btn btn-small ro-edit", "data-rule": r.name, onclick: () => { ro.draft = draftFromRule(r.name, r.rule, false); drawRollouts(); } }, "Edit"),
        h("button", { type: "button", class: "btn btn-small btn-quiet ro-delete", "data-rule": r.name, onclick: () => deleteRollout(r.name) }, "Delete")) },
    ], rows, { empty: "No rollout rules yet: every kill switch and feature flag applies to everyone." });
    box.replaceChildren(
      h("p", { class: "muted small" }, "A rule narrows a kill switch or decides a feature flag per app, per language and for a percentage of installs (each install has a fixed bucket 0–99 per rule). ",
        `Updated ${fmtTime(ro.row.updated_at)} (${ago(ro.row.updated_at)}).`),
      staleBox, list,
      ro.draft ? rolloutEditor(ro.draft) : h("div", { class: "row" },
        h("button", { type: "button", class: "btn", id: "ro-add", onclick: () => { ro.draft = draftFromRule("", null, true); drawRollouts(); } }, "Add rule")));
  }

  function deleteRollout(name) {
    const ro = state.rollout;
    openAction({
      title: `Delete rollout ${name}`, desc: "Without a rule, the kill switch or feature flag applies to everyone again.",
      oldValue: rolloutsValue()[name], newValue: null, okLabel: "Delete rule", tab: "controls",
      run: (reason) => rpc("hq_set_rollout", { p_name: name, p_rule: null, p_reason: reason, p_expected_updated_at: ro.row.updated_at }),
      done: (res) => { if (ro.draft && ro.draft.name === name) ro.draft = null; banner(res && res.changed === false ? `No rule named ${name}; nothing changed.` : `Rollout ${name} deleted.`, "info"); },
      stale: () => { ro.stale = true; drawRollouts(); return "keep"; },
    });
  }

  const SELECT_OV = [["", "inherit"], ["on", "on"], ["off", "off"]];
  function ovInputs(d, idPrefix, label, onChange) {
    const sel = h("select", { id: `${idPrefix}-on`, "aria-label": `${label} on/off` }, SELECT_OV.map(([v, t]) => h("option", { value: v, selected: d.on === v }, t)));
    const pct = h("input", { id: `${idPrefix}-pct`, type: "number", min: "0", max: "100", step: "1", inputmode: "numeric", placeholder: "inherit", "aria-label": `${label} %`, value: d.pct });
    sel.addEventListener("change", () => { d.on = sel.value; onChange(); });
    pct.addEventListener("input", () => { d.pct = pct.value; onChange(); });
    return [sel, pct];
  }

  function rolloutEditor(d) {
    const ro = state.rollout;
    const msg = h("p", { class: "msg", id: "ro-msg", role: "status" });
    const preview = h("div", { class: "ro-preview", id: "ro-preview", "aria-live": "polite" });
    const update = () => drawPreview(d, preview);
    const suggestions = [...new Set([...ro.killSwitches.map((k) => k.key), ...ro.features])].filter((n) => !hasOwn(rolloutsValue(), n)).sort();
    const nameIn = h("input", { id: "ro-name", type: "text", maxlength: "64", autocomplete: "off", spellcheck: "false", list: "ro-names", value: d.name, readOnly: !d.isNew, placeholder: "kill switch or feature name" });
    nameIn.addEventListener("input", () => { d.name = nameIn.value; update(); });
    const onIn = h("input", { id: "ro-on", type: "checkbox", checked: d.on });
    onIn.addEventListener("change", () => { d.on = onIn.checked; update(); });
    const pctIn = h("input", { id: "ro-pct", type: "number", min: "0", max: "100", step: "1", inputmode: "numeric", value: d.pct });
    pctIn.addEventListener("input", () => { d.pct = pctIn.value; update(); });

    const langRows = d.langs.map((row, i) => {
      const code = h("input", { class: "ro-lang-code", type: "text", maxlength: "8", autocomplete: "off", spellcheck: "false", placeholder: "fr, pt-BR…", "aria-label": "Language code", value: row.code });
      code.addEventListener("input", () => { row.code = code.value; update(); });
      const [sel, pct] = ovInputs(row, `ro-lang-${i}`, `Language ${i + 1}`, update);
      sel.classList.add("ro-lang-on");
      pct.classList.add("ro-lang-pct");
      return h("div", { class: "ro-lang" }, code, sel, pct,
        h("button", { type: "button", class: "btn btn-small btn-quiet ro-lang-remove", "aria-label": "Remove this language", onclick: () => { d.langs.splice(i, 1); drawRollouts(); } }, "Remove"));
    });

    const save = h("button", { type: "button", class: "btn btn-primary", id: "ro-save", disabled: ro.stale }, d.isNew ? "Save new rule" : "Save rule");
    save.addEventListener("click", () => {
      const { name, rule, errors } = ruleFromDraft(d);
      if (errors.length) { msg.textContent = errors.join(" "); msg.className = "msg error"; return; }
      msg.textContent = ""; msg.className = "msg";
      const old = rolloutsValue()[name];
      openAction({
        title: `${old === undefined ? "Add" : "Change"} rollout ${name}`, desc: ruleKind(name).note || "", oldValue: old ?? null, newValue: rule, tab: "controls",
        run: (reason) => rpc("hq_set_rollout", { p_name: name, p_rule: rule, p_reason: reason, p_expected_updated_at: ro.row.updated_at }),
        done: (res) => { ro.draft = null; banner(res && res.changed === false ? `Rollout ${name} already had that rule; nothing changed.` : `Rollout ${name} saved.`, "info"); },
        stale: () => { ro.stale = true; drawRollouts(); return "keep"; },
      });
    });

    const appRows = ROLLOUT_APPS.map((a) => h("div", { class: "ro-app" }, h("span", { class: "ro-app-name" }, a), ...ovInputs(d.apps[a], `ro-app-${a}`, `App ${a}`, update)));
    const sampleId = h("input", { id: "ro-sample-id", type: "text", autocomplete: "off", spellcheck: "false", "aria-label": "Sample install id", value: d.sampleId });
    sampleId.addEventListener("input", () => { d.sampleId = sampleId.value; update(); });
    const sampleApp = h("select", { id: "ro-sample-app", "aria-label": "Sample app" }, ROLLOUT_APPS.map((a) => h("option", { value: a, selected: d.sampleApp === a }, a)));
    sampleApp.addEventListener("change", () => { d.sampleApp = sampleApp.value; update(); });
    const sampleLang = h("input", { id: "ro-sample-lang", type: "text", maxlength: "8", autocomplete: "off", spellcheck: "false", placeholder: "none", "aria-label": "Sample language", value: d.sampleLang });
    sampleLang.addEventListener("input", () => { d.sampleLang = sampleLang.value; update(); });

    const form = h("div", { class: "ro-editor", id: "ro-editor" },
      h("h3", null, d.isNew ? "New rule" : `Edit ${d.name}`),
      h("datalist", { id: "ro-names" }, suggestions.map((n) => h("option", { value: n }))),
      h("div", { class: "ro-grid" },
        h("label", null, "Name", nameIn),
        h("label", { class: "inline-label" }, onIn, "On (off = nobody gets it)"),
        h("label", null, "% of installs", pctIn)),
      h("h4", null, "App overrides"), h("p", { class: "muted small" }, "Leave on \"inherit\" and % empty to use the rule's values."),
      h("div", { class: "ro-apps" }, appRows),
      h("h4", null, "Language overrides"),
      langRows.length ? h("div", { class: "ro-langs" }, langRows) : h("p", { class: "empty" }, "No language overrides."),
      h("button", { type: "button", class: "btn btn-small", id: "ro-lang-add", onclick: () => { d.langs.push({ code: "", on: "", pct: "" }); drawRollouts(); } }, "Add language"),
      h("h4", null, "Who gets it"), preview,
      h("div", { class: "ro-sample" }, h("span", { class: "muted small" }, "Check one install:"), sampleId, sampleApp, sampleLang, h("output", { id: "ro-sample-out" })),
      msg,
      h("div", { class: "row-end" },
        h("button", { type: "button", class: "btn btn-quiet", id: "ro-cancel", onclick: () => { ro.draft = null; drawRollouts(); } }, "Cancel"), save));
    update();
    return form;
  }

  function drawPreview(d, box) {
    const { name, rule, errors } = ruleFromDraft(d);
    const out = $("ro-sample-out") || box.parentNode && box.parentNode.querySelector("#ro-sample-out");
    const kind = FLAG_RE.test(name) ? ruleKind(name) : null;
    if (errors.length) {
      box.replaceChildren(h("p", { class: "msg error" }, errors.join(" ")));
      if (out) out.textContent = "";
      return;
    }
    const langCodes = isPlainObject(rule.langs) ? Object.keys(rule.langs) : [];
    const lines = ROLLOUT_APPS.map((app) => h("li", null, h("strong", null, app), ": ",
      `${effectivePct(rule, app, null)}% of installs`, langCodes.length ? " (languages without an override)" : "",
      langCodes.map((c) => `; ${c} ${effectivePct(rule, app, c)}%`).join("")));
    box.replaceChildren(h("ul", { class: "ro-who" }, lines), kind && kind.note ? h("p", { class: "muted small" }, kind.note) : null);
    if (out) {
      const lang = d.sampleLang.trim() || null;
      const bucket = rolloutBucket(name, d.sampleId);
      const got = evaluateRollout({ [name]: rule }, name, { app: d.sampleApp, language: lang, installId: d.sampleId });
      out.textContent = `bucket ${bucket} → ${got ? "gets it" : "does not get it"}`;
      out.className = got ? "ok" : "bad";
    }
  }

  // ── Languages (docs/okiri-hq-v11.md §5) ────────────────────────────────────────────────────────────────────
  const CHECK_IDS = ["C1", "C2", "C3", "C4", "C5", "C6", "R1", "R2", "R3", "R4", "R5", "R6", "R7"];
  const checkLabel = (id) => `${id} ${(CFG.CHECK_LABELS && CFG.CHECK_LABELS[id]) || ""}`.trim();

  /** The acceptance report the build copied next to the page, or null when this build has none. */
  async function fetchReport() {
    const res = await fetch("data/acceptance-report.json", { cache: "no-store", credentials: "same-origin", referrerPolicy: "no-referrer" });
    if (res.status === 404) return null;
    if (!res.ok) throw new Error(`The acceptance report answered HTTP ${res.status}.`);
    const body = await res.json();
    if (!Array.isArray(body)) throw new Error("The acceptance report is not a list.");
    return body;
  }

  async function loadLanguages(panel) {
    const [report, content, cfg] = await Promise.all([fetchReport(), rpc("hq_content"), rpc("hq_config")]);
    const langs = new Map((content.languages || []).map((l) => [l.code, l]));
    const pools = new Map();
    for (const v of content.videos || []) {
      const p = pools.get(v.language) || { total: 0, ready: 0 };
      p.total += num(v.n);
      if (v.pool_status === "ready") p.ready += num(v.n);
      pools.set(v.language, p);
    }
    const rolloutsRow = (cfg.switches || []).find((x) => x.key === ROLLOUTS_KEY);
    const rules = rolloutsRow && isPlainObject(rolloutsRow.value) ? rolloutsRow.value : {};
    const rulesFor = (code) => Object.entries(rules).filter(([, r]) => isPlainObject(r) && isPlainObject(r.langs) && hasOwn(r.langs, code))
      .map(([n, r]) => `${n}: ${ovText(r.langs[code])}`);

    if (!report) {
      panel.replaceChildren(panelBox("Language readiness", empty("No acceptance report in this build."),
        h("p", { class: "muted small" }, "The report is docs/languages/acceptance-report.json (ios/tools/languages/acceptance.py --write). web/build.mjs publishes it with HQ when it exists.")));
      return;
    }
    const total = report.length;
    const cur = report.filter((r) => r.curriculum === true).length;
    const run = report.filter((r) => r.runtime === true).length;
    const gate = (ok) => (ok ? pill("pass", "ok") : pill("FAIL", "bad"));
    const checkCell = (r, id) => {
      const c = r.checks && r.checks[id];
      if (!c) return h("span", { class: "muted", title: `${checkLabel(id)}: not reported` }, "–");
      const msgs = Array.isArray(c.messages) ? c.messages.map(String) : [];
      const el = c.ok ? pill("pass", "ok") : pill("FAIL", "bad");
      el.title = `${checkLabel(id)}${msgs.length ? `: ${msgs.join("; ")}` : c.ok ? ": passes" : ""}`;
      return el;
    };
    const problems = (r) => {
      const failing = CHECK_IDS.filter((id) => r.checks && r.checks[id] && !r.checks[id].ok);
      if (!failing.length) return "–";
      return h("details", { class: "inline-details" }, h("summary", null, `${failing.length} failing`),
        h("ul", { class: "small" }, failing.map((id) => h("li", null, h("strong", null, checkLabel(id)),
          (r.checks[id].messages || []).length ? `: ${r.checks[id].messages.map(String).join("; ")}` : ""))));
    };
    const rows = report.map((r) => ({ ...r, code: String(r.code) }));
    panel.replaceChildren(
      h("div", { class: "tiles" },
        tile("Curriculum gate", `${cur} of ${total}`, "C1–C6 pass"),
        tile("Runtime gate", `${run} of ${total}`, "R1–R7 pass"),
        tile("Wired", `${rows.filter((r) => r.wired === "shipped").length} shipped`, `${rows.filter((r) => r.wired === "gated").length} gated`)),
      panelBox(`Language readiness: curriculum gate ${cur} of ${total}, runtime ${run} of ${total}`,
        h("p", { class: "muted small" }, "From the acceptance report published with this build; hover a check for its messages. Flags and pools are live (hq_content); rollouts are the rules with an override for the language."),
        table([
          { key: "code", label: "Language", cell: (r) => (langs.get(r.code)?.display_name_en ? `${r.code} · ${langs.get(r.code).display_name_en}` : r.code) },
          { key: "curriculum", label: "Curriculum", cell: (r) => gate(r.curriculum === true) },
          { key: "runtime", label: "Runtime", cell: (r) => gate(r.runtime === true) },
          { key: "wired", label: "Wired", cell: (r) => (r.wired === "shipped" ? pill("shipped", "ok") : r.wired === "gated" ? pill("gated", "warn") : String(r.wired ?? "–")) },
          ...CHECK_IDS.map((id) => ({ key: id, label: id, cell: (r) => checkCell(r, id) })),
          { key: "problems", label: "Problems", cell: problems },
          { key: "enabled", label: "Enabled", cell: (r) => (langs.has(r.code) ? yesNo(langs.get(r.code).enabled) : "–") },
          { key: "feed_ready", label: "Feed ready", cell: (r) => (langs.has(r.code) ? yesNo(langs.get(r.code).feed_ready) : "–") },
          { key: "lexicon_version", label: "Lexicon", cell: (r) => String(langs.get(r.code)?.lexicon_version ?? "–") },
          { key: "pool", label: "Videos ready / all", num: true, cell: (r) => (pools.has(r.code) ? `${fmtN(pools.get(r.code).ready)} / ${fmtN(pools.get(r.code).total)}` : "–") },
          { key: "rollouts", label: "Rollouts", cell: (r) => rulesFor(r.code).join(", ") || "–" },
        ], rows, { rowClass: (r) => (r.runtime === true ? null : r.curriculum === true ? "warn" : null) })),
      h("p", { class: "muted small" }, "Check names: ", CHECK_IDS.map(checkLabel).join(" · "), ". Source: docs/languages/STANDARD.md §4."));
  }

  // ── Providers (docs/okiri-hq-v11.md §2) ────────────────────────────────────────────────────────────────────
  const NOT_INSTALLED = "Reliability layer not installed yet (migration 0037).";
  const sevPill = (sev) => pill(String(sev ?? "–"), sev === "critical" ? "bad" : sev === "warning" ? "warn" : "");
  const when = (iso) => (iso ? `${fmtTime(iso)} (${ago(iso)})` : "–");
  /** pass_rate as a percentage: a fraction (0–1) or already a percentage. */
  const fmtRate = (v, all) => {
    if (v == null || v === "") return "–";
    const n = num(v);
    return `${(all.every((x) => x == null || num(x) <= 1) ? n * 100 : n).toFixed(0)}%`;
  };

  function alertsTable(rows, { ackable }) {
    return table([
      { key: "severity", label: "Severity", cell: (r) => sevPill(r.severity) },
      { key: "kind", label: "Kind", cell: (r) => h("code", null, String(r.kind ?? "")) },
      { key: "message", label: "Message", cell: (r) => h("span", { class: "msg-text" }, String(r.message ?? "")) },
      { key: "raised_at", label: "Raised", cell: (r) => when(r.raised_at) },
      ackable ? { key: "last_seen", label: "Last seen", cell: (r) => when(r.last_seen) } : { key: "resolved_at", label: "Resolved", cell: (r) => when(r.resolved_at) },
      ...(ackable ? [
        { key: "seen_count", label: "Seen", num: true },
        { key: "ack", label: "Acknowledged", cell: (r) => (r.acked_at ? h("span", null, pill("acked", "ok"), " ", h("span", { class: "muted small" }, `${ago(r.acked_at)}${r.ack_note ? `: ${r.ack_note}` : ""}`)) : "–") },
        { key: "act", label: "", cell: (r) => h("button", { type: "button", class: "btn btn-small ack-btn", "data-alert": String(r.id), onclick: () => ackAlert(r) }, r.acked_at ? "Re-acknowledge" : "Acknowledge") },
      ] : []),
    ], rows, { empty: ackable ? "No open alerts." : "No alerts resolved in the window.", rowClass: (r) => (ackable && !r.acked_at ? (r.severity === "critical" ? "bad" : "warn") : null) });
  }
  function ackAlert(r) {
    openAction({
      title: `Acknowledge alert #${r.id}`, desc: `${r.severity ?? ""} ${r.kind ?? ""}: ${r.message ?? ""}`.trim(),
      oldValue: r.acked_at ? { acked: true, note: r.ack_note ?? null } : { acked: false }, newValue: { acked: true }, okLabel: "Acknowledge", tab: state.tab,
      run: (reason) => rpc("hq_ack_alert", { p_alert_id: r.id, p_reason: reason }),
      done: () => { banner(`Alert #${r.id} acknowledged.`, "info"); refreshBadges(); },
    });
  }

  /** One provider's at-a-glance card: today's usage against its cap, 24 h failure signals, open alerts. */
  function providerGlanceCard(name, rows, ev, nAlerts) {
    const worst = rows.reduce((w, r) => Math.max(w, r.cap ? (num(r.used) * 100) / r.cap : 0), 0);
    const bad = nAlerts > 0 || worst >= 90 || num(ev && ev.n_402) > 0;
    const warn = worst >= 70 || num(ev && ev.n_429) > 0 || num(ev && ev.failures) > 0;
    return h("section", { class: `panel glance${bad ? " bad" : warn ? " warn" : ""}`, "data-glance": name },
      h("h3", null, name, " ", bad ? pill("attention", "bad") : warn ? pill("watch", "warn") : pill("ok", "ok")),
      rows.map((r) => {
        const pct = r.cap ? Math.round((num(r.used) * 100) / r.cap) : null;
        return h("p", { class: `glance-line${pct >= 90 ? " bad" : pct >= 70 ? " warn" : ""}` },
          h("strong", null, r.label), ": ", r.text ?? `${fmtN(r.used)} / ${fmtN(r.cap)} ${r.unit} (${pct}%)`);
      }),
      ev ? h("p", { class: "muted small" },
        `24 h: ${fmtN(ev.failures)} failures`,
        num(ev.n_402) ? ` · ${fmtN(ev.n_402)} × 402` : "", num(ev.n_429) ? ` · ${fmtN(ev.n_429)} × 429` : "",
        ev.last_at ? ` · last ${ago(ev.last_at)}` : "") : null,
      nAlerts > 0 ? h("p", { class: "small bad" }, `${fmtN(nAlerts)} open alert${nAlerts === 1 ? "" : "s"} (below).`) : null);
  }

  /** The at-a-glance strip: OpenRouter, Supadata, YouTube, ElevenLabs and X, from hq_providers(). */
  function providerGlance(pv) {
    const C = CFG.COSTS;
    const ev = new Map((pv.events || []).map((e) => [String(e.provider), e]));
    const openAlerts = (p) => (pv.alerts_open || []).filter((a) => String(a.kind || "").includes(p)).length;
    const llm = (pv.openrouter && pv.openrouter.llm_today) || {};
    const proxyMicro = (llm.by_task || []).filter((t) => t.task === C.PROXY_LLM_TASK).reduce((s, t) => s + num(t.micro_usd), 0);
    const backendMicro = num(llm.micro_usd) - proxyMicro;
    const usd = (micro) => `$${(micro / 1e6).toFixed(2)}`;
    const xCheck = (pv.checks || []).find((c) => /^x([_-]|$)/.test(String(c.name)));
    return h("div", { class: "grid glance-grid" },
      providerGlanceCard("OpenRouter", [
        { label: "Backend LLM today", used: backendMicro, cap: C.LLM_DAILY_BUDGET_USD * 1e6, text: `${usd(backendMicro)} / $${C.LLM_DAILY_BUDGET_USD} (${Math.round(backendMicro / (C.LLM_DAILY_BUDGET_USD * 1e4))}%)` },
        { label: "Learner proxy today", used: proxyMicro, cap: C.PROXY_LLM_DAILY_BUDGET_USD * 1e6, text: `${usd(proxyMicro)} / $${C.PROXY_LLM_DAILY_BUDGET_USD} (${Math.round(proxyMicro / (C.PROXY_LLM_DAILY_BUDGET_USD * 1e4))}%)` },
      ], ev.get("openrouter"), openAlerts("openrouter")),
      providerGlanceCard("Supadata", [
        { label: "Credits today", used: num(pv.supadata && pv.supadata.today && pv.supadata.today.credits), cap: C.SUPADATA_PLAN_DAILY_CREDITS, unit: "credits" },
      ], ev.get("supadata"), openAlerts("supadata")),
      providerGlanceCard("YouTube", [
        { label: "Units today (PT)", used: num(pv.youtube && pv.youtube.today && pv.youtube.today.units), cap: C.YOUTUBE_DAILY_UNITS, unit: "units" },
      ], ev.get("youtube"), openAlerts("youtube")),
      providerGlanceCard("ElevenLabs", [
        { label: "TTS characters today", used: num(pv.elevenlabs && pv.elevenlabs.tts_chars_today), cap: C.TTS_GLOBAL_DAILY_CHARS, unit: "chars" },
      ], ev.get("elevenlabs"), openAlerts("elevenlabs")),
      providerGlanceCard("X", xCheck
        ? [{ label: "Last check", used: 0, cap: 0, text: `${xCheck.ok ? "ok" : "failing"} · ${ago(xCheck.at)}` }]
        : [{ label: "Status", used: 0, cap: 0, text: "no server-side signal (posting runs in the marketing pipeline)" }],
        ev.get("x"), openAlerts(":x")));
  }

  async function loadProviders(panel) {
    const [rel, pv] = await Promise.all([
      rpc("hq_reliability", { p_hours: CFG.RELIABILITY_HOURS }),
      rpc("hq_providers").catch(() => null),
    ]);
    const installed = rel.installed !== false;
    const events = rel.events || [], hourly = rel.hourly || [], checks = rel.checks || [];
    const cards = (rel.routing || []).map((rt) => {
      const prov = rt.provider;
      const slot = rt.preferred_slot === "standby" ? "standby" : "primary";
      const other = slot === "primary" ? "standby" : "primary";
      const ev = events.filter((e) => e.provider === prov);
      const hr = hourly.filter((x) => x.provider === prov);
      const sum = (k) => hr.reduce((t, x) => t + num(x[k]), 0);
      const btn = h("button", { type: "button", class: `btn btn-small provider-switch${slot === "standby" ? "" : " btn-danger"}` }, `Switch to ${other}`);
      btn.addEventListener("click", () => openAction({
        title: `Route ${prov} to ${other}`,
        desc: `The backend tries the ${other} key first for ${prov} within about a minute (each function caches the choice for 60 s and falls back to primary if it cannot read it).`,
        oldValue: { preferred_slot: slot }, newValue: { preferred_slot: other }, okLabel: `Switch to ${other}`, tab: "providers",
        run: (reason) => rpc("hq_set_provider_route", { p_provider: prov, p_slot: other, p_reason: reason, p_expected_updated_at: rt.updated_at }),
        done: (res) => banner(res && res.changed === false ? `${prov} already preferred ${other}; nothing changed.` : `${prov} now prefers ${other}.`, "info"),
        stale: () => banner(`${prov} routing changed since this page loaded it (another tab or admin). Reloaded: check and try again.`),
      }));
      return h("section", { class: `panel provider-card${slot === "standby" ? " standby" : ""}`, "data-provider": String(prov) },
        h("h2", null, String(prov), h("span", { class: "state" }, slot === "primary" ? pill("primary", "ok") : pill("standby", "warn"))),
        h("div", { class: "row" }, btn, h("span", { class: "muted small" }, `Preferred slot since ${when(rt.updated_at)}`)),
        installed ? h("div", null,
          h("div", { class: "tiles compact" },
            tile("Failovers", fmtN(sum("failovers"))), tile("Failures", fmtN(sum("failures"))), tile("Recoveries", fmtN(sum("recoveries")))),
          table([
            { key: "slot", label: "Slot" },
            { key: "outcome", label: "Outcome" },
            { key: "status", label: "Status" },
            { key: "n", label: "Events", num: true },
            { key: "last_at", label: "Last", cell: (r) => when(r.last_at) },
          ], ev, { empty: `No ${prov} events in the window.`, rowClass: (r) => (r.outcome && !/^(ok|success|succeeded)$/i.test(String(r.outcome)) ? "warn" : null) }))
          : h("p", { class: "muted small" }, NOT_INSTALLED));
    });
    const llm = rel.llm_today || {};
    panel.replaceChildren(
      installed ? null : h("p", { class: "notice warn", id: "providers-not-installed" }, NOT_INSTALLED, " Routing works without it; events, checks and alerts appear once it is applied."),
      h("div", { class: "tiles" },
        tile("Last smoke test", rel.last_smoke_at ? ago(rel.last_smoke_at) : "–", rel.last_smoke_at ? fmtTime(rel.last_smoke_at) : null),
        tile("LLM calls today", fmtN(llm.calls), `${fmtN(llm.settled)} settled`)),
      pv ? providerGlance(pv) : h("p", { class: "notice warn" }, "hq_providers() is missing (apply migration 0081's latest version for the at-a-glance cards)."),
      cards.length ? h("div", { class: "grid" }, cards) : panelBox("Routing", empty("No provider routing rows (migration 0081).")),
      panelBox(`Health checks (last ${CFG.RELIABILITY_HOURS} h)`, installed ? table([
        { key: "name", label: "Check", cell: (r) => h("code", null, String(r.name)) },
        { key: "ok", label: "Latest", cell: (r) => (r.ok ? pill("ok", "ok") : pill("failing", "bad")) },
        { key: "at", label: "At", cell: (r) => when(r.at) },
        { key: "pass_rate", label: "Pass rate", num: true, cell: (r) => fmtRate(r.pass_rate, checks.map((c) => c.pass_rate)) },
        { key: "runs", label: "Runs", num: true },
        { key: "detail", label: "Detail", cell: (r) => (r.detail == null ? "–" : h("code", { class: "wrap" }, typeof r.detail === "string" ? r.detail : JSON.stringify(r.detail))) },
      ], checks, { empty: "No health checks in the window.", rowClass: (r) => (r.ok ? null : "bad") }) : empty(NOT_INSTALLED)),
      panelBox("Open alerts", installed ? alertsTable(rel.alerts_open || [], { ackable: true }) : empty(NOT_INSTALLED)),
      installed ? panelBox("Resolved in the window", alertsTable(rel.alerts_recent || [], { ackable: false })) : null);
  }

  // ── Approvals (docs/okiri-hq-v11.md §3) ────────────────────────────────────────────────────────────────────
  /** A producer's link, only when it is https:// or a path on this site (never javascript:, data:, //host…). */
  function safeLink(url) {
    if (typeof url !== "string" || url.length > 500) return null;
    if (!/^https:\/\/[^\s]+$/i.test(url) && !/^\/(?![/\\])[^\s]*$/.test(url)) return null;
    return h("a", { href: url, target: "_blank", rel: "noopener noreferrer" }, url);
  }
  function decide(item, decision) {
    const verb = decision === "approve" ? "Approve" : "Reject";
    openAction({
      title: `${verb}: ${item.title}`, desc: `${item.kind} from ${item.source}. ${verb === "Approve" ? "The producer acts on it the next time it checks." : "The producer drops it."}`,
      oldValue: { status: "pending" }, newValue: { status: decision === "approve" ? "approved" : "rejected" }, okLabel: verb, tab: "approvals",
      run: (reason) => rpc("hq_decide_approval", { p_id: item.id, p_decision: decision, p_reason: reason }),
      done: () => banner(`#${item.id} ${decision === "approve" ? "approved" : "rejected"}.`, "info"),
      stale: () => banner(`#${item.id} is no longer pending (decided in another tab or expired). The list was reloaded.`),
      notFound: `#${item.id} no longer exists. The list was reloaded.`,
    });
  }
  function approvalCard(it) {
    const link = it.link ? safeLink(it.link) : null;
    return h("article", { class: "approval", "data-approval": String(it.id) },
      h("div", { class: "approval-head" }, pill(String(it.kind), "warn"), h("h3", null, String(it.title)), h("span", { class: "muted small" }, `#${it.id}`)),
      it.summary ? h("p", { class: "approval-summary" }, String(it.summary)) : null,
      h("p", { class: "muted small" }, `From ${it.source} · requested ${when(it.requested_at)}`, it.expires_at ? ` · expires ${when(it.expires_at)}` : ""),
      link ? h("p", { class: "small" }, "Link: ", link) : it.link ? h("p", { class: "muted small" }, "Link not shown (not https:// or a site path): ", h("code", null, String(it.link))) : null,
      h("details", { class: "payload" }, h("summary", null, "Payload"), h("pre", null, JSON.stringify(it.payload ?? {}, null, 2))),
      h("div", { class: "row" },
        h("button", { type: "button", class: "btn btn-primary approve-btn", onclick: () => decide(it, "approve") }, "Approve"),
        h("button", { type: "button", class: "btn reject-btn", onclick: () => decide(it, "reject") }, "Reject")));
  }

  async function loadApprovals(panel) {
    const view = state.approvalsView;
    const a = await rpc("hq_approvals", { p_status: view, p_limit: 100 });
    const items = a.items || [];
    const c = a.counts || {};
    const byKind = c.pending_by_kind || {};
    setBadge("approvals", pendingCount(a));
    const viewBtn = (v, label) => h("button", { type: "button", class: `btn btn-small${v === view ? " btn-primary" : ""}`, "aria-pressed": String(v === view), id: `approvals-${v}`,
      onclick: () => { if (state.approvalsView !== v) { state.approvalsView = v; loadTab("approvals", true); } } }, label);
    const held = a.held_elsewhere || [];
    panel.replaceChildren(
      h("div", { class: "tiles" },
        tile("Pending", fmtN(c.pending), ["content", "job", "send", "other"].map((k) => `${k} ${fmtN(byKind[k] ?? 0)}`).join(" · ")),
        tile("Approved (7d)", fmtN(c.approved_7d)), tile("Rejected (7d)", fmtN(c.rejected_7d))),
      h("div", { class: "toolbar" }, viewBtn("pending", "Pending"), viewBtn("decided", "Decided")),
      view === "pending"
        ? panelBox(`Waiting for you (${items.length})`, items.length ? h("div", { class: "approvals" }, items.map(approvalCard)) : empty("Nothing waiting for approval."))
        : panelBox("Decided", table([
          { key: "id", label: "#", num: true },
          { key: "kind", label: "Kind" },
          { key: "title", label: "Title" },
          { key: "status", label: "Decision", cell: (r) => pill(String(r.status), r.status === "approved" ? "ok" : r.status === "rejected" ? "bad" : "") },
          { key: "decided_at", label: "Decided", cell: (r) => when(r.decided_at) },
          { key: "by_me", label: "By", cell: (r) => (r.decided_at ? (r.by_me ? "me" : "another admin") : "–") },
          { key: "decision_note", label: "Reason" },
          { key: "consumed_at", label: "Acted on", cell: (r) => (r.consumed_at ? when(r.consumed_at) : "not yet") },
          { key: "payload", label: "Payload", cell: (r) => h("details", { class: "inline-details" }, h("summary", null, "show"), h("pre", null, JSON.stringify(r.payload ?? {}, null, 2))) },
        ], items, { empty: "No decided approvals yet." })),
      panelBox("Held elsewhere", h("p", { class: "muted small" }, "Content waiting in other review queues (decided where it lives, not here)."),
        table([
          { key: "label", label: "Queue" },
          { key: "source", label: "Source", cell: (r) => h("code", null, String(r.source)) },
          { key: "count", label: "Waiting", num: true },
        ], held, { empty: "Nothing held in other queues.", rowClass: (r) => (num(r.count) > 0 ? "warn" : null) })));
  }

  // ── Alerts (docs/okiri-hq-v11.md §4) ───────────────────────────────────────────────────────────────────────
  const ALERT_KEYS = ["email", "push", "min_severity", "approvals"];
  /** hq_alerts' settings, as { value, updatedAt }: either the bare value or a { value, updated_at } row. */
  function alertSettings(a) {
    const st = a && a.settings;
    if (isPlainObject(st) && isPlainObject(st.value)) return { value: st.value, updatedAt: st.updated_at ?? null };
    return { value: isPlainObject(st) ? st : {}, updatedAt: (a && a.settings_updated_at) ?? null };
  }

  function settingsForm(a) {
    const { value, updatedAt } = alertSettings(a);
    const box = (key, label) => {
      const input = h("input", { type: "checkbox", id: `as-${key}`, checked: value[key] === true });
      return [input, h("label", { class: "inline-label" }, input, label)];
    };
    const [email, emailL] = box("email", "Email (Resend, to HQ_ALERT_EMAIL_TO)");
    const [push, pushL] = box("push", "Web push to the devices below");
    const [appr, apprL] = box("approvals", "Also notify for new approvals");
    const sev = h("select", { id: "as-min_severity" }, ["warning", "critical"].map((v) => h("option", { value: v, selected: value.min_severity === v }, v)));
    const msg = h("p", { class: "msg", id: "as-msg" });
    const save = h("button", { type: "button", class: "btn btn-primary", id: "as-save" }, "Save settings");
    save.addEventListener("click", () => {
      const next = { email: email.checked, push: push.checked, min_severity: sev.value, approvals: appr.checked };
      if (!["warning", "critical"].includes(next.min_severity)) { msg.textContent = "Minimum severity is warning or critical."; msg.className = "msg error"; return; }
      const old = Object.fromEntries(ALERT_KEYS.filter((k) => hasOwn(value, k)).map((k) => [k, value[k]]));
      if (JSON.stringify(old) === JSON.stringify(next)) { msg.textContent = "Nothing changed."; msg.className = "msg"; return; }
      msg.textContent = "";
      openAction({
        title: "Change alert settings", desc: "Applies from the next hq-alerts run (every 5 minutes).", oldValue: value, newValue: next, tab: "alerts",
        run: (reason) => rpc("hq_set_alert_settings", { p_value: next, p_reason: reason, p_expected_updated_at: updatedAt }),
        done: () => banner("Alert settings saved.", "info"),
        stale: () => banner("Alert settings changed since this page loaded them (another tab or admin). Reloaded: check and try again."),
      });
    });
    return panelBox("Settings",
      h("div", { class: "stack settings" }, emailL, pushL, apprL, h("label", { class: "inline-label" }, "Notify from severity", sev), msg,
        h("div", { class: "row" }, save, h("span", { class: "muted small" }, updatedAt ? `Updated ${when(updatedAt)}` : ""))));
  }

  // Web push on this device: register sw.js, subscribe with the VAPID public key, hand the endpoint to the server.
  const isIos = () => /iPad|iPhone|iPod/.test(navigator.userAgent) || (navigator.platform === "MacIntel" && navigator.maxTouchPoints > 1);
  const isStandalone = () => (window.matchMedia && window.matchMedia("(display-mode: standalone)").matches) || navigator.standalone === true;
  function pushSupport() {
    if (!CFG.VAPID_PUBLIC_KEY) return { ok: false, why: "Push isn't set up yet: VAPID_PUBLIC_KEY in web/hq/config.js is empty. The owner fills it in with the hq-alerts public key (HQ_VAPID_PUBLIC_KEY)." };
    if (isIos() && !isStandalone()) return { ok: false, ios: true, why: "On iPhone and iPad, add HQ to the Home Screen first: in Safari tap Share, then Add to Home Screen. Open Okiri HQ from the Home Screen, sign in, and enable push there." };
    if (!window.isSecureContext || !("serviceWorker" in navigator) || !("PushManager" in window)) return { ok: false, why: "This browser doesn't support web push." };
    return { ok: true };
  }
  function b64uToBytes(s) {
    const b64 = String(s).replace(/-/g, "+").replace(/_/g, "/").padEnd(Math.ceil(String(s).length / 4) * 4, "=");
    const bin = atob(b64);
    return Uint8Array.from(bin, (c) => c.charCodeAt(0));
  }
  function deviceLabel() {
    const ua = navigator.userAgent;
    const dev = /iPhone/.test(ua) ? "iPhone" : /iPad/.test(ua) || (navigator.platform === "MacIntel" && navigator.maxTouchPoints > 1) ? "iPad"
      : /Android/.test(ua) ? "Android" : /Mac OS X/.test(ua) ? "Mac" : /Windows/.test(ua) ? "Windows" : /Linux/.test(ua) ? "Linux" : "Browser";
    const br = /Edg\//.test(ua) ? "Edge" : /Firefox\//.test(ua) ? "Firefox" : /Chrome\//.test(ua) ? "Chrome" : /Safari\//.test(ua) ? "Safari" : "";
    return br ? `${dev} · ${br}` : dev;
  }
  async function enablePush(label, msg) {
    const say = (t, kind) => { msg.textContent = t; msg.className = `msg${kind ? ` ${kind}` : ""}`; };
    try {
      if ("Notification" in window && Notification.permission === "default") await Notification.requestPermission();
      if ("Notification" in window && Notification.permission === "denied") return say("Notifications are blocked for this site. Allow them in the browser's site settings, then try again.", "error");
      say("Registering this device…");
      const reg = await navigator.serviceWorker.register("sw.js", { scope: "./" });
      await navigator.serviceWorker.ready;
      const key = b64uToBytes(CFG.VAPID_PUBLIC_KEY);
      let sub = await reg.pushManager.getSubscription();
      if (sub && sub.options && sub.options.applicationServerKey) {
        const had = new Uint8Array(sub.options.applicationServerKey);
        if (had.length !== key.length || had.some((b, i) => b !== key[i])) { await sub.unsubscribe(); sub = null; } // the key was rotated
      }
      if (!sub) sub = await reg.pushManager.subscribe({ userVisibleOnly: true, applicationServerKey: key });
      const j = sub.toJSON();
      if (!j || !j.endpoint || !j.keys || !j.keys.p256dh || !j.keys.auth) throw new Error("the browser returned an incomplete subscription");
      await rpc("hq_push_subscribe", { p_endpoint: j.endpoint, p_p256dh: j.keys.p256dh, p_auth: j.keys.auth, p_label: (label || "").trim().slice(0, 80) || null });
      say("Push is on for this device.", "ok");
      banner("Push enabled on this device.", "info");
      await loadTab("alerts", true);
    } catch (e) {
      if (e && AUTH_LOST.has(e.code)) return handleError(e, "Enabling push");
      say(`Couldn't enable push: ${e && e.message ? e.message : e}${e && e.code ? ` (${e.code})` : ""}`, "error");
    }
  }
  function pushPanel(a) {
    const sup = pushSupport();
    const subs = a.push_subscriptions || [];
    let enable;
    if (!sup.ok) enable = h("p", { class: `notice${sup.ios ? " warn" : ""}`, id: "push-unavailable" }, sup.why);
    else {
      const label = h("input", { type: "text", id: "push-label", maxlength: "80", value: deviceLabel(), "aria-label": "Name for this device" });
      const msg = h("p", { class: "msg", id: "push-msg", role: "status" });
      const btn = h("button", { type: "button", class: "btn btn-primary", id: "push-enable" }, "Enable push on this device");
      btn.addEventListener("click", async () => { btn.disabled = true; await enablePush(label.value, msg); btn.disabled = false; });
      enable = h("div", { class: "stack" }, h("label", null, "Device name", label), h("div", { class: "row" }, btn), msg);
    }
    return panelBox("Push",
      h("p", { class: "muted small" }, "A push says only that something is waiting; details open here after sign-in."),
      enable,
      h("h3", null, "Devices"),
      table([
        { key: "label", label: "Device", cell: (r) => String(r.label || "–") },
        { key: "host", label: "Push service", cell: (r) => h("code", null, String(r.host ?? "")) },
        { key: "created_at", label: "Added", cell: (r) => when(r.created_at) },
        { key: "revoked_at", label: "State", cell: (r) => (r.revoked_at ? h("span", null, pill("removed"), " ", h("span", { class: "muted small" }, ago(r.revoked_at))) : pill("active", "ok")) },
        { key: "act", label: "", cell: (r) => (r.revoked_at ? "" : h("button", { type: "button", class: "btn btn-small push-remove", "data-sub": String(r.id), onclick: () => openAction({
          title: `Remove push device "${r.label || r.host}"`, desc: "That device stops getting HQ pushes.", oldValue: { active: true }, newValue: { active: false }, okLabel: "Remove", tab: "alerts",
          run: (reason) => rpc("hq_push_unsubscribe", { p_id: r.id, p_reason: reason }),
          done: () => banner("Push device removed.", "info"),
        }) }, "Remove")) },
      ], subs, { empty: "No devices yet." }));
  }

  async function loadAlerts(panel) {
    const a = await rpc("hq_alerts", { p_limit: 100 });
    const installed = a.installed !== false && Array.isArray(a.open);
    if (installed) setBadge("alerts", openCriticalCount(a));
    panel.replaceChildren(
      installed ? null : h("p", { class: "notice warn" }, NOT_INSTALLED, " Settings, push devices and approval notifications still work."),
      panelBox(`Open alerts (${installed ? a.open.length : 0})`, installed ? alertsTable(a.open, { ackable: true }) : empty(NOT_INSTALLED)),
      panelBox("Recent alerts", installed && Array.isArray(a.recent) ? alertsTable(a.recent, { ackable: false }) : empty(NOT_INSTALLED)),
      h("div", { class: "grid" }, settingsForm(a), pushPanel(a)),
      panelBox("Notification log (last 50)", table([
        { key: "sent_at", label: "Sent", cell: (r) => when(r.sent_at) },
        { key: "channel", label: "Channel" },
        { key: "subject", label: "About", cell: (r) => `${r.subject_kind} #${r.subject_id}` },
        { key: "ok", label: "Result", cell: (r) => (r.ok ? pill("sent", "ok") : pill("failed", "bad")) },
        { key: "error", label: "Error", cell: (r) => (r.error ? h("span", { class: "msg-text" }, String(r.error)) : "–") },
      ], a.notifications || [], { empty: "Nothing sent yet.", rowClass: (r) => (r.ok ? null : "bad") })));
  }

  // ── Confirm dialog ─────────────────────────────────────────────────────────────────────────────────────────
  // Every write goes through here: it shows what changes, asks for a reason (saved in the audit log), runs the RPC,
  // and reloads the tab. An action: { title, desc, oldValue, newValue, needsWord, okLabel, tab,
  //   run(reason) → Promise<result>, done(result), stale(error) → "keep" to skip the reload, notFound }.
  const dlg = $("confirm-dialog");
  function confirmValid() {
    const p = state.pending;
    if (!p) return false;
    const reason = $("confirm-reason").value.trim();
    return reason.length > 0 && reason.length <= 500 && (!p.needsWord || $("confirm-word").value.trim() === "STORE");
  }
  const showValue = (v) => (v === undefined || v === null ? "(none)" : typeof v === "string" ? v : JSON.stringify(v, null, 1));
  function openAction(action) {
    state.pending = action;
    $("confirm-title").textContent = action.title;
    $("confirm-desc").textContent = action.desc || "";
    $("confirm-old").textContent = showValue(action.oldValue);
    $("confirm-new").textContent = showValue(action.newValue);
    $("confirm-reason").value = "";
    $("confirm-word").value = "";
    $("confirm-word-wrap").hidden = !action.needsWord;
    $("confirm-ok").textContent = action.okLabel || "Apply change";
    setMsg("confirm-msg", "");
    $("confirm-ok").disabled = true;
    dlg.showModal();
    $("confirm-reason").focus();
  }
  function openConfirm(sw, newValue) {
    openAction({
      title: `Change ${sw.key}`, desc: sw.description || "", oldValue: sw.value, newValue, needsWord: sw.key === "store_mode", tab: "controls",
      run: (reason) => rpc("hq_set_config", { p_key: sw.key, p_value: newValue, p_reason: reason, p_expected_updated_at: sw.updated_at }),
      done: (res) => banner(res && res.changed === false ? `${sw.key} already had that value; nothing changed.` : `${sw.key} saved.`, "info"),
      stale: () => banner(`${sw.key} changed since this page loaded it (another tab or admin). The switches were reloaded: check the current value and try again.`),
    });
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
    let reload = true;
    try {
      const res = await p.run($("confirm-reason").value.trim());
      dlg.close();
      if (p.done) p.done(res);
    } catch (e) {
      if (e.code === "40001") {
        dlg.close();
        if (p.stale) reload = p.stale(e) !== "keep";
        else banner(`${p.title}: someone changed this since the page loaded it (another tab or admin). Reloaded: check and try again.`);
      } else if (e.code === "P0002") {
        dlg.close();
        banner(p.notFound || `${p.title}: not found any more. Reloaded.`);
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
    if (reload && p.tab) await loadTab(p.tab, true);
  });

  // ── Start ──────────────────────────────────────────────────────────────────────────────────────────────────
  $("env-label").textContent = CFG.ENVIRONMENT;

  sb.auth.onAuthStateChange((event) => {
    // Never await Supabase calls inside this callback (it holds the auth lock); defer instead.
    if (event === "SIGNED_OUT") setTimeout(() => { if (state.screen !== "signin") showSignIn("Signed out."); }, 0);
  });

  (async () => {
    const stale = storedActivity();
    const { data } = await sb.auth.getSession();
    if (data && data.session && stale && Date.now() - stale > IDLE_MS) {
      return signOut(`Signed out after ${CFG.IDLE_SIGN_OUT_MINUTES} minutes without activity.`);
    }
    markActivity(true);
    route();
  })();
})();
