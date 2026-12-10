// hq_alerts.ts — Okiri HQ v1.1 alerts (docs/okiri-hq-v11.md §4): tells the owner about open ops alerts and pending
// approvals, by one email (Resend) and a payload-less Web Push "tickle" (VAPID) per run. Pure: the unit tests import
// it with fakes; hq_alerts_store.ts wires the database and hq-alerts/index.ts serves it.
//
// POST /functions/v1/hq-alerts   header x-okiri-cron-secret   (cron `hq-alerts`, every 5 minutes, hq_alerts_invoke())
//   → 401 {"error":"unauthorized"}   no or wrong scheduler secret (compared in constant time)
//   → 200 {"email": {status, alerts, approvals}, "push": {status, sent, gone, failed}}
//
// For each channel, email then push:
//   1. hq_alert_outbox(channel) → {settings, alerts, approvals, subscriptions}; the database already filters by the
//      settings, min_severity, acks and what was notified before.
//   2. Nothing to tell → "off" (the channel is off in the settings) or "idle". Nothing is sent or marked.
//   3. A secret missing → "not_configured". Nothing is sent or marked: the items wait for the secrets.
//   4. Send. Email: the items are marked ok after a 2xx, else ok=false with the status (recorded once, never retried
//      forever; the owner sees it in HQ). Push: each subscription gets a tickle; 404/410 → hq_push_gone(endpoint);
//      the items are marked ok when at least one tickle was accepted, else ok=false.
//
// Everything sent goes through hq_logs.ts's redaction. The recipient's address and the keys are never logged or
// echoed. A push endpoint is called only when it is https on a known push service host (re-checked here, so a bad
// row cannot make the function call an arbitrary host), and redirects are not followed.

import { HQ_ALERTS_CONFIG } from "./config.ts";
import { redact } from "./hq_logs.ts";

export type HqAlertsSettings = typeof HQ_ALERTS_CONFIG;
export type Channel = "email" | "push";

export interface OutboxAlert {
  id: number;
  kind: string;
  severity: string;
  message: string;
  raised_at: string | null;
}

export interface OutboxApproval {
  id: number;
  kind: string;
  title: string;
}

export interface OutboxSubscription {
  endpoint: string;
}

export interface Outbox {
  settings: Record<string, unknown>;
  alerts: OutboxAlert[];
  approvals: OutboxApproval[];
  subscriptions: OutboxSubscription[];
}

export interface MarkItem {
  kind: "alert" | "approval";
  id: number;
}

export interface HqAlertsDeps {
  /** An Edge Function secret / env var by name. */
  env(name: string): string | undefined;
  /** hq_alert_outbox(p_channel) (raw; parsed here). Throws when it cannot be read. */
  outbox(channel: Channel): Promise<unknown>;
  /** hq_alert_mark(p_channel, p_items, p_ok, p_error). Throws on failure. */
  mark(channel: Channel, items: MarkItem[], ok: boolean, error: string | null): Promise<void>;
  /** hq_push_gone(p_endpoint). Throws on failure. */
  pushGone(endpoint: string): Promise<void>;
  /** hq_provider_watch() — raises/resolves the provider alerts (OpenRouter 402, Supadata 429, quota caps) before
   * the outbox is read, so a new incident is in this very run's email and push. Optional: absent or failing, the
   * run goes on with whatever ops_alerts already holds. */
  providerWatch?(): Promise<unknown>;
  fetch(input: string, init?: RequestInit): Promise<Response>;
  now(): Date;
  /** Diagnostics (already redacted). Default console.error. */
  log?(line: string): void;
}

export interface EmailSummary {
  status: "off" | "idle" | "not_configured" | "sent" | "failed" | "error";
  alerts: number;
  approvals: number;
}

export interface PushSummary {
  status: "off" | "idle" | "not_configured" | "sent" | "failed" | "error";
  sent: number;
  gone: number;
  failed: number;
}

// ── Small pieces ─────────────────────────────────────────────────────────────────────────────────────────────────

/** Constant-time string comparison (the same rule as runtime.ts's isScheduler). */
export function safeEqual(a: string, b: string): boolean {
  const ea = new TextEncoder().encode(a);
  const eb = new TextEncoder().encode(b);
  let diff = ea.length ^ eb.length;
  for (let i = 0; i < Math.max(ea.length, eb.length); i++) diff |= (ea[i] ?? 0) ^ (eb[i] ?? 0);
  return diff === 0;
}

/** Whether a request carries the scheduler's secret. */
export function isCron(req: Request, env: (name: string) => string | undefined, cfg: HqAlertsSettings = HQ_ALERTS_CONFIG): boolean {
  const expected = env(cfg.cronSecret)?.trim();
  const got = req.headers.get("x-okiri-cron-secret")?.trim();
  return !!expected && !!got && safeEqual(got, expected);
}

function toId(v: unknown): number | null {
  const n = typeof v === "string" && /^\d+$/.test(v) ? Number(v) : v;
  return typeof n === "number" && Number.isSafeInteger(n) && n > 0 ? n : null;
}

function str(v: unknown): string {
  return typeof v === "string" ? v : v === null || v === undefined ? "" : String(v);
}

function list(v: unknown): Record<string, unknown>[] {
  return Array.isArray(v) ? v.filter((x): x is Record<string, unknown> => !!x && typeof x === "object" && !Array.isArray(x)) : [];
}

/** hq_alert_outbox's answer, read tolerantly: rows without an id are dropped, text is redacted and cut. */
export function parseOutbox(raw: unknown, secrets: readonly string[] = [], cfg: HqAlertsSettings = HQ_ALERTS_CONFIG): Outbox {
  const obj = raw && typeof raw === "object" && !Array.isArray(raw) ? raw as Record<string, unknown> : {};
  const settings = obj.settings && typeof obj.settings === "object" && !Array.isArray(obj.settings) ? obj.settings as Record<string, unknown> : {};
  const alerts: OutboxAlert[] = [];
  for (const r of list(obj.alerts)) {
    const id = toId(r.id);
    if (id === null) continue;
    alerts.push({
      id,
      kind: redact(r.kind, 60, secrets) || "alert",
      severity: str(r.severity).toLowerCase() === "critical" ? "critical" : "warning",
      message: redact(r.message, cfg.messageChars, secrets),
      raised_at: typeof r.raised_at === "string" ? r.raised_at : null,
    });
  }
  const approvals: OutboxApproval[] = [];
  for (const r of list(obj.approvals)) {
    const id = toId(r.id);
    if (id === null) continue;
    approvals.push({ id, kind: redact(r.kind, 20, secrets) || "other", title: redact(r.title, cfg.titleChars, secrets) });
  }
  const subscriptions: OutboxSubscription[] = [];
  for (const r of list(obj.subscriptions)) {
    if (typeof r.endpoint === "string" && r.endpoint) subscriptions.push({ endpoint: r.endpoint });
  }
  return { settings, alerts, approvals, subscriptions };
}

/** Whether `endpoint` is an https URL on a known push service (no credentials, no port other than 443). */
export function allowedPushEndpoint(endpoint: string, cfg: HqAlertsSettings = HQ_ALERTS_CONFIG): boolean {
  let u: URL;
  try {
    u = new URL(endpoint);
  } catch {
    return false;
  }
  if (u.protocol !== "https:" || u.username || u.password || (u.port && u.port !== "443")) return false;
  const host = u.hostname.toLowerCase();
  if (cfg.allowedPushHosts.includes(host)) return true;
  return cfg.allowedPushHostSuffixes.some((s) => host.endsWith(s) && host.length > s.length);
}

function plural(n: number, one: string, many: string): string {
  return `${n} ${n === 1 ? one : many}`;
}

/** `[Okiri] 2 critical, 1 warning, 1 approval waiting`. */
export function emailSubject(alerts: readonly OutboxAlert[], approvals: readonly OutboxApproval[], cfg: HqAlertsSettings = HQ_ALERTS_CONFIG): string {
  const critical = alerts.filter((a) => a.severity === "critical").length;
  const warning = alerts.length - critical;
  const parts: string[] = [];
  if (critical) parts.push(`${critical} critical`);
  if (warning) parts.push(plural(warning, "warning", "warnings"));
  if (approvals.length) parts.push(`${plural(approvals.length, "approval", "approvals")} waiting`);
  return parts.length ? `${cfg.subjectPrefix} ${parts.join(", ")}` : cfg.defaultSubject;
}

function escapeHtml(s: string): string {
  return s.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;").replace(/'/g, "&#39;");
}

/** The email: subject, plain text and simple HTML. Every item's text was redacted by parseOutbox. */
export function buildEmail(
  alerts: readonly OutboxAlert[],
  approvals: readonly OutboxApproval[],
  cfg: HqAlertsSettings = HQ_ALERTS_CONFIG,
): { subject: string; text: string; html: string } {
  const alertsLink = `${cfg.linkBase}#alerts`;
  const approvalsLink = `${cfg.linkBase}#approvals`;
  const text: string[] = [];
  const html: string[] = [`<div style="font-family:-apple-system,Helvetica,Arial,sans-serif;font-size:14px;line-height:1.4">`];
  if (alerts.length) {
    text.push(`Alerts (${alerts.length}):`);
    html.push(`<h3 style="margin:0 0 8px">Alerts (${alerts.length})</h3><ul>`);
    for (const a of alerts) {
      text.push(`- [${a.severity.toUpperCase()}] ${a.kind}: ${a.message}`);
      html.push(`<li><strong>${escapeHtml(a.severity.toUpperCase())}</strong> ${escapeHtml(a.kind)}: ${escapeHtml(a.message)}</li>`);
    }
    text.push(`Open: ${alertsLink}`, "");
    html.push(`</ul><p><a href="${escapeHtml(alertsLink)}">Open alerts in Okiri HQ</a></p>`);
  }
  if (approvals.length) {
    text.push(`Approvals waiting (${approvals.length}):`);
    html.push(`<h3 style="margin:16px 0 8px">Approvals waiting (${approvals.length})</h3><ul>`);
    for (const p of approvals) {
      text.push(`- [${p.kind}] ${p.title}`);
      html.push(`<li><strong>${escapeHtml(p.kind)}</strong> ${escapeHtml(p.title)}</li>`);
    }
    text.push(`Decide: ${approvalsLink}`, "");
    html.push(`</ul><p><a href="${escapeHtml(approvalsLink)}">Open approvals in Okiri HQ</a></p>`);
  }
  text.push("Sent by Okiri HQ. Change what is sent in HQ → Alerts → Settings.");
  html.push(`<p style="color:#777;font-size:12px">Sent by Okiri HQ. Change what is sent in HQ → Alerts → Settings.</p></div>`);
  return { subject: emailSubject(alerts, approvals, cfg), text: text.join("\n"), html: html.join("") };
}

// ── VAPID (RFC 8292) ──────────────────────────────────────────────────────────────────────────────────────────────

export function base64urlDecode(s: string) {
  if (!/^[A-Za-z0-9_-]*={0,2}$/.test(s)) throw new Error("not base64url");
  const b64 = s.replace(/=+$/, "").replace(/-/g, "+").replace(/_/g, "/");
  const bin = atob(b64 + "===".slice((b64.length + 3) % 4));
  const out = new Uint8Array(bin.length);
  for (let i = 0; i < bin.length; i++) out[i] = bin.charCodeAt(i);
  return out;
}

export function base64urlEncode(bytes: Uint8Array): string {
  let bin = "";
  for (const b of bytes) bin += String.fromCharCode(b);
  return btoa(bin).replace(/\+/g, "-").replace(/\//g, "_").replace(/=+$/, "");
}

/** The VAPID signing key from the base64url uncompressed public point (65 bytes, 0x04‖x‖y) and private scalar d. */
export async function importVapidKey(publicKeyB64u: string, privateKeyB64u: string): Promise<CryptoKey> {
  const pub = base64urlDecode(publicKeyB64u.trim());
  const d = base64urlDecode(privateKeyB64u.trim());
  if (pub.length !== 65 || pub[0] !== 0x04) throw new Error("VAPID public key must be an uncompressed P-256 point");
  if (d.length !== 32) throw new Error("VAPID private key must be 32 bytes");
  const jwk: JsonWebKey = {
    kty: "EC",
    crv: "P-256",
    x: base64urlEncode(pub.slice(1, 33)),
    y: base64urlEncode(pub.slice(33, 65)),
    d: base64urlEncode(d),
    ext: false,
  };
  return await crypto.subtle.importKey("jwk", jwk, { name: "ECDSA", namedCurve: "P-256" }, false, ["sign"]);
}

/** An ES256 JWT for one push service origin: {aud, exp: now + lifetime, sub}. */
export async function vapidJwt(key: CryptoKey, audience: string, subject: string, now: Date, lifetimeSeconds: number): Promise<string> {
  const enc = new TextEncoder();
  const header = base64urlEncode(enc.encode(JSON.stringify({ typ: "JWT", alg: "ES256" })));
  const claims = base64urlEncode(enc.encode(JSON.stringify({
    aud: audience,
    exp: Math.floor(now.getTime() / 1000) + lifetimeSeconds,
    sub: subject,
  })));
  const input = `${header}.${claims}`;
  const sig = new Uint8Array(await crypto.subtle.sign({ name: "ECDSA", hash: "SHA-256" }, key, enc.encode(input)));
  return `${input}.${base64urlEncode(sig)}`;
}

/** The tickle request for one endpoint (no body: the service worker shows a fixed notification). */
export function pushRequest(jwt: string, publicKeyB64u: string, urgent: boolean, cfg: HqAlertsSettings = HQ_ALERTS_CONFIG): RequestInit {
  return {
    method: "POST",
    headers: {
      authorization: `vapid t=${jwt}, k=${publicKeyB64u}`,
      ttl: String(cfg.pushTtlSeconds),
      urgency: urgent ? "high" : "normal",
      "content-length": "0",
    },
    redirect: "manual",
  };
}

// ── The channels ─────────────────────────────────────────────────────────────────────────────────────────────────

const EMAIL_ADDRESS = /^[^\s@<>,;"]{1,64}@[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)+$/;

function markItems(alerts: readonly OutboxAlert[], approvals: readonly OutboxApproval[]): MarkItem[] {
  return [...alerts.map((a) => ({ kind: "alert" as const, id: a.id })), ...approvals.map((p) => ({ kind: "approval" as const, id: p.id }))];
}

function secretsOf(deps: HqAlertsDeps, cfg: HqAlertsSettings): string[] {
  const s = cfg.secrets;
  return [s.resendKey, s.vapidPrivate, s.emailTo].map((n) => deps.env(n)?.trim() ?? "").concat([deps.env(cfg.cronSecret)?.trim() ?? ""])
    .filter((v) => v.length >= 8);
}

async function sendEmail(deps: HqAlertsDeps, cfg: HqAlertsSettings, log: (l: string) => void): Promise<EmailSummary> {
  const secrets = secretsOf(deps, cfg);
  let box: Outbox;
  try {
    box = parseOutbox(await deps.outbox("email"), secrets, cfg);
  } catch (e) {
    log(`hq-alerts: email outbox failed: ${redact(e instanceof Error ? e.message : String(e), 200, secrets)}`);
    return { status: "error", alerts: 0, approvals: 0 };
  }
  const alerts = box.alerts.slice(0, cfg.maxItems);
  const approvals = box.approvals.slice(0, Math.max(0, cfg.maxItems - alerts.length));
  if (!alerts.length && !approvals.length) return { status: box.settings.email === false ? "off" : "idle", alerts: 0, approvals: 0 };
  const counts = { alerts: alerts.length, approvals: approvals.length };

  const key = deps.env(cfg.secrets.resendKey)?.trim();
  const to = deps.env(cfg.secrets.emailTo)?.trim();
  const from = deps.env(cfg.secrets.emailFrom)?.trim() || cfg.defaultFrom;
  if (!key || !to || !EMAIL_ADDRESS.test(to) || /[\r\n]/.test(from)) return { status: "not_configured", ...counts };

  const mail = buildEmail(alerts, approvals, cfg);
  const items = markItems(alerts, approvals);
  let ok = false;
  let error: string | null = null;
  try {
    const res = await deps.fetch(cfg.resendUrl, {
      method: "POST",
      headers: {
        authorization: `Bearer ${key}`,
        "content-type": "application/json",
        "idempotency-key": `hq-alerts-${items.map((i) => `${i.kind === "alert" ? "a" : "p"}${i.id}`).join("-")}`.slice(0, 256),
      },
      body: JSON.stringify({ from, to: [to], subject: mail.subject, text: mail.text, html: mail.html }),
      redirect: "manual",
      signal: AbortSignal.timeout(cfg.resendTimeoutMs),
    });
    await res.body?.cancel().catch(() => {});
    ok = res.status >= 200 && res.status < 300;
    if (!ok) error = `resend ${res.status}`;
  } catch (e) {
    error = redact(`resend unreachable: ${e instanceof Error ? e.message : String(e)}`, cfg.errorChars, secrets);
  }
  try {
    await deps.mark("email", items, ok, error);
  } catch (e) {
    log(`hq-alerts: email mark failed: ${redact(e instanceof Error ? e.message : String(e), 200, secrets)}`);
  }
  if (!ok) log(`hq-alerts: email not sent (${error})`);
  return { status: ok ? "sent" : "failed", ...counts };
}

async function sendPush(deps: HqAlertsDeps, cfg: HqAlertsSettings, log: (l: string) => void): Promise<PushSummary> {
  const secrets = secretsOf(deps, cfg);
  const none = { sent: 0, gone: 0, failed: 0 };
  let box: Outbox;
  try {
    box = parseOutbox(await deps.outbox("push"), secrets, cfg);
  } catch (e) {
    log(`hq-alerts: push outbox failed: ${redact(e instanceof Error ? e.message : String(e), 200, secrets)}`);
    return { status: "error", ...none };
  }
  const alerts = box.alerts.slice(0, cfg.maxItems);
  const approvals = box.approvals.slice(0, Math.max(0, cfg.maxItems - alerts.length));
  if (!alerts.length && !approvals.length) return { status: box.settings.push === false ? "off" : "idle", ...none };
  if (!box.subscriptions.length) return { status: "idle", ...none };

  const pub = deps.env(cfg.secrets.vapidPublic)?.trim();
  const priv = deps.env(cfg.secrets.vapidPrivate)?.trim();
  if (!pub || !priv) return { status: "not_configured", ...none };
  let key: CryptoKey;
  try {
    key = await importVapidKey(pub, priv);
  } catch (e) {
    log(`hq-alerts: VAPID keys unusable: ${redact(e instanceof Error ? e.message : String(e), 200, secrets)}`);
    return { status: "not_configured", ...none };
  }
  const subject = deps.env(cfg.secrets.vapidSubject)?.trim() || cfg.defaultVapidSubject;
  const urgent = alerts.some((a) => a.severity === "critical");
  const now = deps.now();
  const jwts = new Map<string, string>();
  const counts = { ...none };
  const statuses = new Set<string>();
  for (const sub of box.subscriptions.slice(0, cfg.maxSubscriptions)) {
    if (!allowedPushEndpoint(sub.endpoint, cfg)) {
      counts.failed++;
      statuses.add("refused");
      continue;
    }
    const origin = new URL(sub.endpoint).origin;
    try {
      let jwt = jwts.get(origin);
      if (!jwt) {
        jwt = await vapidJwt(key, origin, subject, now, cfg.jwtLifetimeSeconds);
        jwts.set(origin, jwt);
      }
      const res = await deps.fetch(sub.endpoint, { ...pushRequest(jwt, pub, urgent, cfg), signal: AbortSignal.timeout(cfg.pushTimeoutMs) });
      await res.body?.cancel().catch(() => {});
      if (res.status >= 200 && res.status < 300) {
        counts.sent++;
      } else if (res.status === 404 || res.status === 410) {
        counts.gone++;
        statuses.add(String(res.status));
        try {
          await deps.pushGone(sub.endpoint);
        } catch (e) {
          log(`hq-alerts: push_gone failed: ${redact(e instanceof Error ? e.message : String(e), 200, secrets)}`);
        }
      } else {
        counts.failed++;
        statuses.add(String(res.status));
      }
    } catch {
      counts.failed++;
      statuses.add("unreachable");
    }
  }
  const ok = counts.sent > 0;
  const error = ok ? null : redact(`push: none delivered (${[...statuses].sort().join(", ")})`, cfg.errorChars, secrets);
  try {
    await deps.mark("push", markItems(alerts, approvals), ok, error);
  } catch (e) {
    log(`hq-alerts: push mark failed: ${redact(e instanceof Error ? e.message : String(e), 200, secrets)}`);
  }
  return { status: ok ? "sent" : "failed", ...counts };
}

// ── The handler ──────────────────────────────────────────────────────────────────────────────────────────────────

function reply(body: unknown, status = 200): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store" },
  });
}

/** POST /functions/v1/hq-alerts (see the header). */
export async function handleHqAlerts(req: Request, deps: HqAlertsDeps, cfg: HqAlertsSettings = HQ_ALERTS_CONFIG): Promise<Response> {
  if (!isCron(req, deps.env, cfg)) return reply({ error: "unauthorized" }, 401);
  if (req.method !== "POST") return reply({ error: "method not allowed" }, 405);
  const log = deps.log ?? ((l: string) => console.error(l));
  let watch: "ok" | "absent" | "failed" = "absent";
  if (deps.providerWatch) {
    try {
      await deps.providerWatch();
      watch = "ok";
    } catch (e) {
      watch = "failed";
      log(`hq-alerts: hq_provider_watch failed: ${e instanceof Error ? e.message : String(e)}`);
    }
  }
  const email = await sendEmail(deps, cfg, log);
  const push = await sendPush(deps, cfg, log);
  return reply({ email, push, watch });
}
