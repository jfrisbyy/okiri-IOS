// HQ v1.1 alerts (docs/okiri-hq-v11.md §4): the `hq-alerts` cron function. Scheduler-only; per channel the outbox,
// "not configured" without secrets (nothing marked), one Resend email per run marked after a 2xx (ok=false
// otherwise), a VAPID-signed payload-less push that verifies with the public key, 404/410 → hq_push_gone, the push
// host allow-list (no SSRF), redaction of everything sent, and settings off → nothing at all. No real network.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { HQ_ALERTS_CONFIG } from "../_shared/config.ts";
import {
  allowedPushEndpoint, base64urlDecode, base64urlEncode, buildEmail, emailSubject, handleHqAlerts, importVapidKey, parseOutbox,
  vapidJwt,
} from "../_shared/hq_alerts.ts";
import type { Channel, HqAlertsDeps, MarkItem } from "../_shared/hq_alerts.ts";

const CRON = "cron-secret-0123456789";
const RESEND_KEY = "re_live_abcdefghijklmnop";
const OWNER = "owner.private@example.com";
const NOW = new Date("2026-12-09T12:00:00Z");

async function vapidKeys(): Promise<{ pub: string; priv: string; verifyKey: CryptoKey }> {
  const pair = await crypto.subtle.generateKey({ name: "ECDSA", namedCurve: "P-256" }, true, ["sign", "verify"]) as CryptoKeyPair;
  const raw = new Uint8Array(await crypto.subtle.exportKey("raw", pair.publicKey));
  const jwk = await crypto.subtle.exportKey("jwk", pair.privateKey) as JsonWebKey;
  return { pub: base64urlEncode(raw), priv: jwk.d!, verifyKey: pair.publicKey };
}

interface World {
  deps: HqAlertsDeps;
  fetches: Array<{ url: string; init: RequestInit }>;
  marks: Array<{ channel: Channel; items: MarkItem[]; ok: boolean; error: string | null }>;
  gone: string[];
  logs: string[];
  outboxCalls: Channel[];
}

function world(opts: {
  env?: Record<string, string>;
  outbox?: Partial<Record<Channel, unknown>>;
  respond?: (url: string, init: RequestInit) => Response | Promise<Response>;
}): World {
  const w: World = { deps: null as unknown as HqAlertsDeps, fetches: [], marks: [], gone: [], logs: [], outboxCalls: [] };
  const env: Record<string, string> = { CLIP_POOL_CRON_SECRET: CRON, ...(opts.env ?? {}) };
  w.deps = {
    env: (n) => env[n],
    now: () => NOW,
    outbox(channel) {
      w.outboxCalls.push(channel);
      const v = opts.outbox?.[channel];
      if (v instanceof Error) return Promise.reject(v);
      return Promise.resolve(v ?? { settings: {}, alerts: [], approvals: [], subscriptions: [] });
    },
    mark(channel, items, ok, error) {
      w.marks.push({ channel, items, ok, error });
      return Promise.resolve();
    },
    pushGone(endpoint) {
      w.gone.push(endpoint);
      return Promise.resolve();
    },
    fetch(url, init) {
      w.fetches.push({ url, init: init ?? {} });
      return Promise.resolve(opts.respond ? opts.respond(url, init ?? {}) : new Response("{}", { status: 200 }));
    },
    log: (l) => w.logs.push(l),
  };
  return w;
}

const cronReq = (secret: string | null = CRON, method = "POST") =>
  new Request("https://x/functions/v1/hq-alerts", { method, headers: secret === null ? {} : { "x-okiri-cron-secret": secret } });

const SETTINGS = { email: true, push: true, min_severity: "warning", approvals: true };
const ALERTS = [
  { id: 1, kind: "provider_down", severity: "critical", message: "openrouter primary 401 for key sk-or-v1-abcdefghijklmnopqrstuvwxyz", raised_at: "2026-12-09T11:00:00Z" },
  { id: 2, kind: "budget", severity: "critical", message: "llm spend at 95%", raised_at: "2026-12-09T11:10:00Z" },
  { id: 3, kind: "smoke", severity: "warning", message: "smoke failed for learner jane@example.com from 10.1.2.3 <script>", raised_at: null },
];
const APPROVALS = [{ id: 9, kind: "send", title: "Send the French digest", extra: "ignored" }];
const emailBox = (over: Record<string, unknown> = {}) => ({ settings: SETTINGS, alerts: ALERTS, approvals: APPROVALS, subscriptions: [], ...over });
const EMAIL_ENV = { RESEND_API_KEY: RESEND_KEY, HQ_ALERT_EMAIL_TO: OWNER };

// ---------------------------------------------------------------------------
// Authentication

Deno.test("hq alerts: only the scheduler's secret is let in (401 otherwise, nothing read)", async () => {
  for (const secret of [null, "", "wrong", CRON + "x", CRON.slice(0, -1)]) {
    const w = world({});
    const res = await handleHqAlerts(cronReq(secret), w.deps);
    assertEquals(res.status, 401, String(secret));
    assertEquals(await res.json(), { error: "unauthorized" });
    assertEquals(w.outboxCalls.length, 0);
  }
  const unset = world({});
  const deps = { ...unset.deps, env: () => undefined };
  assertEquals((await handleHqAlerts(cronReq(""), deps)).status, 401, "no secret configured = nobody");
  assertEquals((await handleHqAlerts(cronReq(CRON, "GET"), world({}).deps)).status, 405);
  const ok = await handleHqAlerts(cronReq(), world({}).deps);
  assertEquals(ok.status, 200);
});

// ---------------------------------------------------------------------------
// Email

Deno.test("hq alerts: nothing in the outbox → idle, nothing sent or marked", async () => {
  const w = world({ env: EMAIL_ENV });
  const res = await handleHqAlerts(cronReq(), w.deps);
  assertEquals(await res.json(), {
    email: { status: "idle", alerts: 0, approvals: 0 },
    push: { status: "idle", sent: 0, gone: 0, failed: 0 },
    watch: "absent",
  });
  assertEquals(w.outboxCalls, ["email", "push"]);
  assertEquals(w.fetches.length, 0);
  assertEquals(w.marks.length, 0);
});

Deno.test("hq alerts: settings off → the outbox is empty, the channel reads off, nothing is sent or marked", async () => {
  const off = { settings: { ...SETTINGS, email: false, push: false }, alerts: [], approvals: [], subscriptions: [] };
  const keys = await vapidKeys();
  const w = world({ env: { ...EMAIL_ENV, HQ_VAPID_PUBLIC_KEY: keys.pub, HQ_VAPID_PRIVATE_KEY: keys.priv }, outbox: { email: off, push: off } });
  const body = await (await handleHqAlerts(cronReq(), w.deps)).json();
  assertEquals(body.email.status, "off");
  assertEquals(body.push.status, "off");
  assertEquals(w.fetches.length, 0);
  assertEquals(w.marks.length, 0);
  assertEquals(w.gone.length, 0);
});

Deno.test("hq alerts: email without RESEND_API_KEY or HQ_ALERT_EMAIL_TO is not configured, and nothing is marked", async () => {
  const envs: Record<string, string>[] = [{}, { RESEND_API_KEY: RESEND_KEY }, { HQ_ALERT_EMAIL_TO: OWNER }, { RESEND_API_KEY: RESEND_KEY, HQ_ALERT_EMAIL_TO: "not-an-address" }];
  for (const env of envs) {
    const w = world({ env, outbox: { email: emailBox() } });
    const body = await (await handleHqAlerts(cronReq(), w.deps)).json();
    assertEquals(body.email, { status: "not_configured", alerts: 3, approvals: 1 }, JSON.stringify(env));
    assertEquals(w.fetches.length, 0);
    assertEquals(w.marks.length, 0);
  }
});

Deno.test("hq alerts: one Resend email per run, built from every item, marked ok after a 2xx", async () => {
  const w = world({ env: EMAIL_ENV, outbox: { email: emailBox() }, respond: () => new Response('{"id":"x"}', { status: 200 }) });
  const body = await (await handleHqAlerts(cronReq(), w.deps)).json();
  assertEquals(body.email, { status: "sent", alerts: 3, approvals: 1 });
  assertEquals(w.fetches.length, 1, "one email");
  const call = w.fetches[0];
  assertEquals(call.url, "https://api.resend.com/emails");
  assertEquals(call.init.method, "POST");
  const h = call.init.headers as Record<string, string>;
  assertEquals(h.authorization, `Bearer ${RESEND_KEY}`);
  const sent = JSON.parse(String(call.init.body));
  assertEquals(sent.from, "Okiri HQ <alerts@okiri.app>");
  assertEquals(sent.to, [OWNER]);
  assertEquals(sent.subject, "[Okiri] 2 critical, 1 warning, 1 approval waiting");
  assert(sent.text.includes("https://okiri.app/hq/#alerts"));
  assert(sent.text.includes("https://okiri.app/hq/#approvals"));
  assert(sent.text.includes("[CRITICAL] provider_down"));
  assert(sent.text.includes("[send] Send the French digest"));
  assert(sent.html.includes('href="https://okiri.app/hq/#approvals"'));
  assertEquals(w.marks, [{
    channel: "email",
    items: [{ kind: "alert", id: 1 }, { kind: "alert", id: 2 }, { kind: "alert", id: 3 }, { kind: "approval", id: 9 }],
    ok: true,
    error: null,
  }]);
  // The recipient and the keys are never in the reply or the logs.
  const all = JSON.stringify(body) + w.logs.join("\n");
  assert(!all.includes(OWNER) && !all.includes(RESEND_KEY));
});

Deno.test("hq alerts: HQ_ALERT_EMAIL_FROM overrides the sender", async () => {
  const w = world({ env: { ...EMAIL_ENV, HQ_ALERT_EMAIL_FROM: "Ops <ops@okiri.app>" }, outbox: { email: emailBox() } });
  await handleHqAlerts(cronReq(), w.deps);
  assertEquals(JSON.parse(String(w.fetches[0].init.body)).from, "Ops <ops@okiri.app>");
});

Deno.test("hq alerts: a non-2xx send marks the items ok=false with the status (recorded once, not retried forever)", async () => {
  for (const status of [400, 403, 429, 500]) {
    const w = world({ env: EMAIL_ENV, outbox: { email: emailBox() }, respond: () => new Response("{}", { status }) });
    const body = await (await handleHqAlerts(cronReq(), w.deps)).json();
    assertEquals(body.email.status, "failed");
    assertEquals(w.marks.length, 1);
    assertEquals(w.marks[0].ok, false);
    assertEquals(w.marks[0].error, `resend ${status}`);
    assertEquals(w.marks[0].items.length, 4);
  }
  const down = world({ env: EMAIL_ENV, outbox: { email: emailBox() } });
  down.deps.fetch = () => Promise.reject(new Error(`connect failed with ${RESEND_KEY}`));
  const body = await (await handleHqAlerts(cronReq(), down.deps)).json();
  assertEquals(body.email.status, "failed");
  assertEquals(down.marks[0].ok, false);
  assert(down.marks[0].error!.startsWith("resend unreachable"));
  assert(!down.marks[0].error!.includes(RESEND_KEY), "the key is redacted from the recorded error");
});

Deno.test("hq alerts: an outbox failure is an error for that channel only", async () => {
  const w = world({ env: EMAIL_ENV, outbox: { email: new Error("hq_alert_outbox failed: boom") } });
  const body = await (await handleHqAlerts(cronReq(), w.deps)).json();
  assertEquals(body.email.status, "error");
  assertEquals(body.push.status, "idle");
  assertEquals(w.marks.length, 0);
});

Deno.test("hq alerts: everything sent is redacted (emails, keys, IPs) and the HTML is escaped", async () => {
  const w = world({ env: EMAIL_ENV, outbox: { email: emailBox() } });
  await handleHqAlerts(cronReq(), w.deps);
  const sent = JSON.parse(String(w.fetches[0].init.body));
  for (const part of [sent.subject, sent.text, sent.html]) {
    assert(!part.includes("jane@example.com"), "learner email");
    assert(!part.includes("sk-or-v1-abcdefghijklmnopqrstuvwxyz"), "provider key");
    assert(!part.includes("10.1.2.3"), "ip");
  }
  assert(sent.text.includes("[email]") && sent.text.includes("[key]") && sent.text.includes("[ip]"));
  assert(!sent.html.includes("<script>"), "escaped");
  assert(sent.html.includes("&lt;script&gt;"));
});

Deno.test("hq alerts: at most maxItems items go in one email; the rest wait for the next run", async () => {
  const many = Array.from({ length: 60 }, (_, i) => ({ id: i + 1, kind: "k", severity: "warning", message: "m" }));
  const w = world({ env: EMAIL_ENV, outbox: { email: emailBox({ alerts: many, approvals: APPROVALS }) } });
  const body = await (await handleHqAlerts(cronReq(), w.deps)).json();
  assertEquals(body.email, { status: "sent", alerts: HQ_ALERTS_CONFIG.maxItems, approvals: 0 });
  assertEquals(w.marks[0].items.length, HQ_ALERTS_CONFIG.maxItems);
});

Deno.test("hq alerts: the subject counts critical, warnings and approvals", () => {
  const box = parseOutbox(emailBox());
  assertEquals(emailSubject(box.alerts, box.approvals), "[Okiri] 2 critical, 1 warning, 1 approval waiting");
  assertEquals(emailSubject([], [{ id: 1, kind: "job", title: "t" }, { id: 2, kind: "job", title: "u" }]), "[Okiri] 2 approvals waiting");
  assertEquals(emailSubject(box.alerts.filter((a) => a.severity === "warning").concat(box.alerts.slice(2)), []), "[Okiri] 2 warnings");
  assertEquals(emailSubject([], []), HQ_ALERTS_CONFIG.defaultSubject);
  const mail = buildEmail([], box.approvals);
  assert(!mail.text.includes("#alerts"), "no alerts section without alerts");
});

Deno.test("hq alerts: the outbox is read tolerantly (rows without ids dropped, unknown severity is a warning)", () => {
  const box = parseOutbox({
    settings: SETTINGS,
    alerts: [{ id: "5", kind: "x", severity: "CRITICAL", message: "m" }, { kind: "no id" }, null, { id: 6, severity: "info", message: "x".repeat(400) }],
    approvals: [{ id: 0, title: "bad" }, { id: 7, kind: "job", title: "ok" }],
    subscriptions: [{ endpoint: "" }, { endpoint: "https://fcm.googleapis.com/fcm/send/a" }, "junk"],
  });
  assertEquals(box.alerts.map((a) => [a.id, a.severity]), [[5, "critical"], [6, "warning"]]);
  assert(box.alerts[1].message.length <= HQ_ALERTS_CONFIG.messageChars);
  assertEquals(box.approvals, [{ id: 7, kind: "job", title: "ok" }]);
  assertEquals(box.subscriptions, [{ endpoint: "https://fcm.googleapis.com/fcm/send/a" }]);
  assertEquals(parseOutbox(null), { settings: {}, alerts: [], approvals: [], subscriptions: [] });
});

// ---------------------------------------------------------------------------
// Push

const FCM = "https://fcm.googleapis.com/fcm/send/abc123";
const MOZ = "https://updates.push.services.mozilla.com/wpush/v2/xyz";
const APPLE = "https://web.push.apple.com/QOk-abc";
const WNS = "https://db5p.notify.windows.com/w/?token=abc";

Deno.test("hq alerts: push without both VAPID keys is not configured, and nothing is marked", async () => {
  const keys = await vapidKeys();
  const box = { settings: SETTINGS, alerts: ALERTS, approvals: [], subscriptions: [{ endpoint: FCM }] };
  const envs: Record<string, string>[] = [{}, { HQ_VAPID_PUBLIC_KEY: keys.pub }, { HQ_VAPID_PRIVATE_KEY: keys.priv }, { HQ_VAPID_PUBLIC_KEY: "AAAA", HQ_VAPID_PRIVATE_KEY: keys.priv }];
  for (const env of envs) {
    const w = world({ env, outbox: { push: box } });
    const body = await (await handleHqAlerts(cronReq(), w.deps)).json();
    assertEquals(body.push, { status: "not_configured", sent: 0, gone: 0, failed: 0 }, JSON.stringify(Object.keys(env)));
    assertEquals(w.fetches.length, 0);
    assertEquals(w.marks.length, 0);
    assert(!w.logs.join("\n").includes(keys.priv), "the private key is never logged");
  }
});

Deno.test("hq alerts: a push tickle is payload-less and signed with a VAPID ES256 JWT that verifies with the public key", async () => {
  const keys = await vapidKeys();
  const box = { settings: SETTINGS, alerts: ALERTS, approvals: APPROVALS, subscriptions: [{ endpoint: FCM }, { endpoint: MOZ }] };
  const w = world({ env: { HQ_VAPID_PUBLIC_KEY: keys.pub, HQ_VAPID_PRIVATE_KEY: keys.priv }, outbox: { push: box }, respond: () => new Response(null, { status: 201 }) });
  const body = await (await handleHqAlerts(cronReq(), w.deps)).json();
  assertEquals(body.push, { status: "sent", sent: 2, gone: 0, failed: 0 });
  assertEquals(w.fetches.map((f) => f.url), [FCM, MOZ]);
  for (const f of w.fetches) {
    assertEquals(f.init.method, "POST");
    assertEquals(f.init.body, undefined, "no payload");
    assertEquals(f.init.redirect, "manual", "redirects are not followed");
    const h = f.init.headers as Record<string, string>;
    assertEquals(h.ttl, "3600");
    assertEquals(h.urgency, "high", "a critical alert is urgent");
    const m = /^vapid t=([^,]+), k=(.+)$/.exec(h.authorization);
    assert(m, h.authorization);
    assertEquals(m![2], keys.pub);
    const [hb, cb, sb] = m![1].split(".");
    assertEquals(JSON.parse(new TextDecoder().decode(base64urlDecode(hb))), { typ: "JWT", alg: "ES256" });
    const claims = JSON.parse(new TextDecoder().decode(base64urlDecode(cb)));
    assertEquals(claims.aud, new URL(f.url).origin);
    assertEquals(claims.sub, "mailto:alerts@okiri.app");
    assertEquals(claims.exp, Math.floor(NOW.getTime() / 1000) + 12 * 3600);
    const sig = base64urlDecode(sb);
    assertEquals(sig.length, 64, "raw r||s");
    const ok = await crypto.subtle.verify({ name: "ECDSA", hash: "SHA-256" }, keys.verifyKey, sig, new TextEncoder().encode(`${hb}.${cb}`));
    assert(ok, "the JWT verifies with the public key");
  }
  assertEquals(w.marks, [{ channel: "push", items: [{ kind: "alert", id: 1 }, { kind: "alert", id: 2 }, { kind: "alert", id: 3 }, { kind: "approval", id: 9 }], ok: true, error: null }]);
});

Deno.test("hq alerts: the JWT verifies with a key imported from the base64url public point, and a custom subject is used", async () => {
  const keys = await vapidKeys();
  const signKey = await importVapidKey(keys.pub, keys.priv);
  const jwt = await vapidJwt(signKey, "https://web.push.apple.com", "mailto:ops@okiri.app", NOW, 60);
  const [hb, cb, sb] = jwt.split(".");
  const pubKey = await crypto.subtle.importKey("raw", base64urlDecode(keys.pub), { name: "ECDSA", namedCurve: "P-256" }, false, ["verify"]);
  assert(await crypto.subtle.verify({ name: "ECDSA", hash: "SHA-256" }, pubKey, base64urlDecode(sb), new TextEncoder().encode(`${hb}.${cb}`)));
  assertEquals(JSON.parse(new TextDecoder().decode(base64urlDecode(cb))).sub, "mailto:ops@okiri.app");

  const w = world({
    env: { HQ_VAPID_PUBLIC_KEY: keys.pub, HQ_VAPID_PRIVATE_KEY: keys.priv, HQ_VAPID_SUBJECT: "mailto:ops@okiri.app" },
    outbox: { push: { settings: SETTINGS, alerts: [ALERTS[2]], approvals: [], subscriptions: [{ endpoint: APPLE }] } },
  });
  await handleHqAlerts(cronReq(), w.deps);
  const h = w.fetches[0].init.headers as Record<string, string>;
  assertEquals(h.urgency, "normal", "warnings only: not urgent");
  const claims = JSON.parse(new TextDecoder().decode(base64urlDecode(/t=([^,]+)/.exec(h.authorization)![1].split(".")[1])));
  assertEquals(claims.sub, "mailto:ops@okiri.app");
  assertEquals(claims.aud, "https://web.push.apple.com");
});

Deno.test("hq alerts: 404 and 410 call hq_push_gone; other failures count as failed; one success marks ok", async () => {
  const keys = await vapidKeys();
  const subs = [{ endpoint: FCM }, { endpoint: MOZ }, { endpoint: APPLE }, { endpoint: WNS }];
  const status: Record<string, number> = { [FCM]: 410, [MOZ]: 404, [APPLE]: 500, [WNS]: 201 };
  const w = world({
    env: { HQ_VAPID_PUBLIC_KEY: keys.pub, HQ_VAPID_PRIVATE_KEY: keys.priv },
    outbox: { push: { settings: SETTINGS, alerts: ALERTS, approvals: [], subscriptions: subs } },
    respond: (url) => new Response(null, { status: status[url] }),
  });
  const body = await (await handleHqAlerts(cronReq(), w.deps)).json();
  assertEquals(body.push, { status: "sent", sent: 1, gone: 2, failed: 1 });
  assertEquals(w.gone, [FCM, MOZ]);
  assertEquals(w.marks[0].ok, true);

  const allGone = world({
    env: { HQ_VAPID_PUBLIC_KEY: keys.pub, HQ_VAPID_PRIVATE_KEY: keys.priv },
    outbox: { push: { settings: SETTINGS, alerts: ALERTS, approvals: [], subscriptions: [{ endpoint: FCM }] } },
    respond: () => new Response(null, { status: 410 }),
  });
  const b2 = await (await handleHqAlerts(cronReq(), allGone.deps)).json();
  assertEquals(b2.push, { status: "failed", sent: 0, gone: 1, failed: 0 });
  assertEquals(allGone.marks[0].ok, false);
  assertEquals(allGone.marks[0].error, "push: none delivered (410)");
});

Deno.test("hq alerts: a push endpoint off the allow-list is never called (no SSRF), even if the outbox returns it", async () => {
  const keys = await vapidKeys();
  const evil = [
    "https://169.254.169.254/latest/meta-data",
    "https://localhost/x",
    "http://fcm.googleapis.com/fcm/send/a",
    "https://fcm.googleapis.com.evil.com/x",
    "https://evil.com/fcm.googleapis.com",
    "https://user:pass@fcm.googleapis.com/x",
    "https://fcm.googleapis.com:8443/x",
    "https://notify.windows.com/x",
    "https://evilnotify.windows.com/x",
    "not a url",
  ];
  const w = world({
    env: { HQ_VAPID_PUBLIC_KEY: keys.pub, HQ_VAPID_PRIVATE_KEY: keys.priv },
    outbox: { push: { settings: SETTINGS, alerts: ALERTS, approvals: [], subscriptions: evil.map((endpoint) => ({ endpoint })) } },
  });
  const body = await (await handleHqAlerts(cronReq(), w.deps)).json();
  assertEquals(w.fetches.length, 0);
  assertEquals(body.push, { status: "failed", sent: 0, gone: 0, failed: evil.length });
  assertEquals(w.gone.length, 0);
  assertEquals(w.marks[0].error, "push: none delivered (refused)");
  for (const e of evil) assert(!allowedPushEndpoint(e), e);
  for (const ok of [FCM, MOZ, APPLE, WNS, "https://push.services.mozilla.com/x", "https://fcm.googleapis.com:443/x"]) assert(allowedPushEndpoint(ok), ok);
});

Deno.test("hq alerts: push with items but no subscriptions is idle and marks nothing", async () => {
  const keys = await vapidKeys();
  const w = world({
    env: { HQ_VAPID_PUBLIC_KEY: keys.pub, HQ_VAPID_PRIVATE_KEY: keys.priv },
    outbox: { push: { settings: SETTINGS, alerts: ALERTS, approvals: [], subscriptions: [] } },
  });
  const body = await (await handleHqAlerts(cronReq(), w.deps)).json();
  assertEquals(body.push.status, "idle");
  assertEquals(w.fetches.length, 0);
  assertEquals(w.marks.length, 0);
});

Deno.test("hq alerts: base64url round-trips and refuses other alphabets", () => {
  const bytes = new Uint8Array([0, 251, 255, 62, 63, 1]);
  assertEquals(base64urlDecode(base64urlEncode(bytes)), bytes);
  let threw = false;
  try {
    base64urlDecode("ab+/");
  } catch {
    threw = true;
  }
  assert(threw);
});

// ---------------------------------------------------------------------------
// The provider watch (hq_provider_watch before the outbox)

Deno.test("hq alerts: providerWatch runs before the outbox is read; its failure never stops the run", async () => {
  const order: string[] = [];
  const w = world({});
  w.deps.providerWatch = () => {
    order.push("watch");
    return Promise.resolve({ installed: true });
  };
  const origOutbox = w.deps.outbox.bind(w.deps);
  w.deps.outbox = (c) => {
    order.push(`outbox:${c}`);
    return origOutbox(c);
  };
  let body = await (await handleHqAlerts(cronReq(), w.deps)).json();
  assertEquals(body.watch, "ok");
  assertEquals(order[0], "watch");

  const failing = world({});
  failing.deps.providerWatch = () => Promise.reject(new Error("rpc missing"));
  body = await (await handleHqAlerts(cronReq(), failing.deps)).json();
  assertEquals(body.watch, "failed");
  assertEquals(failing.logs.some((l) => l.includes("hq_provider_watch failed")), true);
  assertEquals(failing.outboxCalls.length, 2, "both channels still read");

  const absent = world({});
  body = await (await handleHqAlerts(cronReq(), absent.deps)).json();
  assertEquals(body.watch, "absent");
});
