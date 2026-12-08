// Guard: watches post status and comments, pauses an account and alerts the owner on a takedown,
// a copyright claim, an expired login or a spike of "this is wrong" comments. Also the kill switch.
// The webhook spec is in publish/README.md ("Guard webhook"); server.mjs serves handleWebhook over HTTP.

import crypto from "node:crypto";
import { iso, hash, PLATFORMS } from "./config.mjs";
import { pauseAccount, resumeAccount, langForProfile, setKill, killState } from "./accounts.mjs";
import { recordOfficial, withdrawOfficial } from "./official.mjs";

const ALERTS = "guard/alerts";
const DELIVERIES = "guard/deliveries";
const COMMENTS = "guard/comments";
const POSTS = "publisher/posts";
const PUBLISHED = "publisher/published";

// Upload-Post platform name -> our account platforms on it.
const API_TO_PLATFORMS = { tiktok: ["tiktok"], instagram: ["instagram", "instagram_trial"], youtube: ["youtube_shorts"], pinterest: ["pinterest"] };

/** "copyright" | "takedown" | "auth" | null for an error text. */
export function classifyError(pcfg, text) {
  const t = String(text ?? "").toLowerCase();
  if (!t) return null;
  for (const cls of ["copyright", "takedown", "auth"]) if (pcfg.guard.error_patterns[cls].some((p) => t.includes(p))) return cls;
  return null;
}

export async function raiseAlert(ctx, a) {
  const alert = {
    id: `al_${hash(`${a.kind}|${a.account ?? ""}|${a.post_id ?? ""}|${ctx.now}|${a.message}`)}`,
    at: iso(ctx.now),
    ts: iso(ctx.now),
    severity: a.severity ?? "warn",
    kind: a.kind,
    account: a.account ?? null,
    lang: a.lang ?? null,
    platform: a.platform ?? null,
    post_id: a.post_id ?? null,
    message: a.message,
    action: a.action ?? null,
    paused: a.paused ?? [],
  };
  await ctx.store.append(ALERTS, alert);
  await ctx.notifier.send(alert);
  return alert;
}

const PAUSE_KINDS = { takedown: "critical", copyright: "critical", reauth: "critical", disconnected: "critical", comment_spike: "critical" };

/**
 * One incident on an account: pause it (every kind in PAUSE_KINDS) and alert.
 * kind: takedown | copyright | reauth | disconnected | comment_spike | upload_failed | comment_warning
 */
export async function incident(ctx, { kind, lang, platform, post_id = null, message }) {
  let paused = [];
  const pause = kind in PAUSE_KINDS && lang;
  if (pause) {
    // a takedown or claim on one platform pauses that account only; a login problem pauses the login's accounts
    paused = await pauseAccount(ctx, lang, platform ?? "*", kind);
  }
  const actions = {
    takedown: "check the post and the account standing, then resume",
    copyright: "check the claim and the rights tier of the item, then resume",
    reauth: "open the Upload-Post connect link and log in again; the account resumes itself when reconnected",
    disconnected: "reconnect the account in Upload-Post; it resumes itself when reconnected",
    comment_spike: "read the comments, fix or delete the post, then resume",
    upload_failed: "nothing paused; check the error",
    comment_warning: "read the comments",
  };
  return raiseAlert(ctx, {
    kind, severity: PAUSE_KINDS[kind] ?? "warn", lang, platform, post_id,
    account: lang ? `${lang}/${platform ?? "*"}` : null, message, action: actions[kind], paused,
  });
}

// ---- signatures ----

export function webhookSecrets(ctx) {
  return ctx.pcfg.upload_post.webhook_secret_envs.map((n) => ctx.env[n]).filter(Boolean);
}

export function sign(secret, timestamp, rawBody) {
  return `sha256=${crypto.createHmac("sha256", secret).update(`${timestamp}.`).update(rawBody).digest("hex")}`;
}

/** Verifies X-Upload-Post-Signature (HMAC-SHA256 hex of "<timestamp>.<raw body>"). */
export function verifySignature(secrets, headers, rawBody, nowMs, toleranceS) {
  const sig = headers["x-upload-post-signature"];
  const ts = headers["x-upload-post-timestamp"];
  if (!sig || !ts) return { ok: false, reason: "missing signature or timestamp" };
  if (!/^\d+$/.test(String(ts))) return { ok: false, reason: "bad timestamp" };
  if (Math.abs(nowMs / 1000 - Number(ts)) > toleranceS) return { ok: false, reason: "stale timestamp" };
  const got = Buffer.from(String(sig));
  for (const s of secrets) {
    const want = Buffer.from(sign(s, ts, rawBody));
    if (want.length === got.length && crypto.timingSafeEqual(want, got)) return { ok: true };
  }
  return { ok: false, reason: "bad signature" };
}

// ---- posts ----

async function findPost(ctx, ev) {
  const posts = await ctx.store.all(POSTS);
  const ids = [ev.external_id, ev.request_id, ev.job_id].filter(Boolean);
  return posts.find((p) => ids.includes(p.id) || ids.includes(p.request_id) || ids.includes(p.job_id))
    ?? (ev.platform_post_id ? posts.find((p) => p.platform_post_id === ev.platform_post_id) : null)
    ?? null;
}

/** The published-item record (contracts/published-item.schema.json) for a post that went out. */
export function publishedRecord(post) {
  return {
    item_id: post.item_id, lang: post.lang, type: post.type, format: post.format, platform: post.platform,
    published_at: post.published_at, item: post.item ?? "", report_status: post.report_status ?? "pass",
    post_id: post.platform_post_id ?? post.id, variant_id: post.variant_id ?? null, ts: post.published_at,
  };
}

/** Marks a post published (once) and logs it for the audit. */
export async function markPublished(ctx, post, { url = null, platform_post_id = null, at = null } = {}) {
  if (post.status === "published") return post;
  post.status = "published";
  post.published_at = at ?? iso(ctx.now);
  post.url = url ?? post.url ?? null;
  post.platform_post_id = platform_post_id ?? post.platform_post_id ?? null;
  // the YouTube upload of an in-app item becomes an official Okiri item in the app (publish/official.mjs)
  if (post.official) {
    const r = await recordOfficial(ctx, post);
    post.official_result = { written: r.written, skip: r.skip ?? null, error: r.error ?? null };
  }
  await ctx.store.put(POSTS, post);
  await ctx.store.append(PUBLISHED, publishedRecord(post));
  return post;
}

async function onUploadCompleted(ctx, ev) {
  const post = await findPost(ctx, ev);
  const r = ev.result ?? {};
  if (!post) return { handled: false, note: "unknown post" };
  if (r.success) {
    await markPublished(ctx, post, { url: r.url, platform_post_id: r.post_id ?? r.publish_id, at: ev.created_at });
    return { handled: true, post: post.id, status: "published" };
  }
  post.status = "failed";
  post.error = String(r.error ?? "unknown error").slice(0, 500);
  await ctx.store.put(POSTS, post);
  const cls = classifyError(ctx.pcfg, post.error);
  const kind = cls === "auth" ? "reauth" : cls ?? "upload_failed";
  await incident(ctx, { kind, lang: post.lang, platform: post.platform, post_id: post.id, message: `upload failed: ${post.error}` });
  return { handled: true, post: post.id, status: "failed", incident: kind };
}

async function onAccountEvent(ctx, ev) {
  const lang = langForProfile(ctx, ev.profile_username ?? ev.user ?? ev.username) ?? (ev.lang && ctx.langs[ev.lang] ? ev.lang : null);
  const plats = API_TO_PLATFORMS[ev.platform] ?? [];
  if (!lang) {
    await raiseAlert(ctx, { kind: ev.event, severity: "warn", message: `account event for an unknown profile (${ev.profile_username ?? "?"}, ${ev.platform})` });
    return { handled: false, note: "unknown profile" };
  }
  if (ev.event === "social_account_connected") {
    const resumed = [];
    if (ctx.pcfg.guard.resume_on_connect) for (const p of plats) resumed.push(...(await resumeAccount(ctx, lang, p, { onlyLogin: true })));
    if (resumed.length) await raiseAlert(ctx, { kind: "reconnected", severity: "info", lang, platform: plats[0], account: `${lang}/${plats[0]}`, message: `reconnected; resumed ${resumed.join(", ")}` });
    return { handled: true, resumed };
  }
  const kind = ev.event === "social_account_reauth_required" ? "reauth" : "disconnected";
  const alerts = [];
  for (const p of plats.filter((x) => x !== "instagram_trial")) {
    alerts.push(await incident(ctx, { kind, lang, platform: p, message: `${ev.platform} login: ${ev.reason ?? kind}` }));
  }
  return { handled: true, incident: kind, alerts: alerts.map((a) => a.id) };
}

async function onIncidentEvent(ctx, ev) {
  // Our own signed events (e.g. a platform email forwarded by a mail rule, or a status check):
  // {event: "post_removed" | "copyright_claim", external_id | platform_post_id, reason}
  const post = await findPost(ctx, ev);
  const kind = ev.event === "copyright_claim" ? "copyright" : "takedown";
  if (post) {
    post.status = kind === "takedown" ? "removed" : post.status;
    post.incident = kind;
    if (kind === "takedown") await withdrawOfficial(ctx, post);
    await ctx.store.put(POSTS, post);
  }
  const lang = post?.lang ?? langForProfile(ctx, ev.profile_username);
  const platform = post?.platform ?? API_TO_PLATFORMS[ev.platform]?.[0] ?? null;
  const a = await incident(ctx, { kind, lang, platform, post_id: post?.id ?? null, message: `${kind}: ${ev.reason ?? "reported"}` });
  return { handled: true, incident: kind, alert: a.id };
}

/**
 * The webhook handler. req: {headers (lower-case keys), rawBody (Buffer|string)}. Returns {status, body}.
 * 2xx for everything we accepted or deliberately ignore (so Upload-Post does not retry); 401 on a bad
 * signature; 400 on bad JSON; 503 in live mode with no secret configured.
 */
export async function handleWebhook(ctx, req) {
  const headers = Object.fromEntries(Object.entries(req.headers ?? {}).map(([k, v]) => [k.toLowerCase(), Array.isArray(v) ? v[0] : v]));
  const raw = Buffer.isBuffer(req.rawBody) ? req.rawBody : Buffer.from(req.rawBody ?? "");
  const secrets = webhookSecrets(ctx);
  if (secrets.length) {
    const v = verifySignature(secrets, headers, raw, ctx.now, ctx.pcfg.guard.signature_tolerance_s);
    if (!v.ok) return { status: 401, body: { ok: false, error: v.reason } };
  } else if (ctx.mode === "live") {
    return { status: 503, body: { ok: false, error: "no webhook secret configured" } };
  }
  let ev;
  try { ev = JSON.parse(raw.toString("utf8")); } catch { return { status: 400, body: { ok: false, error: "bad json" } }; }
  ev.event ??= headers["x-upload-post-event"];
  const delivery = headers["x-upload-post-delivery"];
  if (delivery) {
    const seen = (await ctx.store.readLog(DELIVERIES)).some((d) => d.id === delivery);
    if (seen) return { status: 200, body: { ok: true, duplicate: true } };
    await ctx.store.append(DELIVERIES, { id: delivery, event: ev.event, ts: iso(ctx.now) });
  }
  let result;
  switch (ev.event) {
    case "upload_completed": result = await onUploadCompleted(ctx, ev); break;
    case "social_account_reauth_required":
    case "social_account_disconnected":
    case "social_account_connected": result = await onAccountEvent(ctx, ev); break;
    case "comment_received": result = await ingestComments(ctx, [commentFromEvent(ev)]); break;
    case "post_removed":
    case "copyright_claim": result = await onIncidentEvent(ctx, ev); break;
    default: result = { handled: false, note: `ignored event ${ev.event}` };
  }
  return { status: 200, body: { ok: true, event: ev.event, ...result } };
}

// ---- comments ----

function commentFromEvent(ev) {
  const c = ev.comment ?? ev;
  return {
    id: String(c.id ?? c.comment_id ?? hash(JSON.stringify(c))),
    platform: ev.platform,
    platform_post_id: ev.post_id ?? ev.media_id ?? ev.video_id ?? c.post_id ?? null,
    external_id: ev.external_id ?? null,
    text: String(c.text ?? c.message ?? ""),
    text_en: c.text_en ?? null,
    likes: c.like_count ?? c.likes ?? 0,
    at: c.timestamp ?? c.created_at ?? ev.created_at ?? null,
  };
}

export function isWrongComment(pcfg, lang, c) {
  const pats = pcfg.guard.comment_spike.patterns_en;
  const terms = lang?.guard?.wrong_terms ?? [];
  const en = String(c.text_en ?? c.text ?? "").toLowerCase();
  const raw = String(c.text ?? "").toLowerCase();
  return pats.some((p) => en.includes(p)) || terms.some((t) => raw.includes(String(t).toLowerCase()));
}

/**
 * Stores new comments (deduped by id), writes viewer questions for the ideas package
 * (state/comments/<lang>.jsonl, contracts/comment-question.schema.json), then checks each touched
 * post for a spike.
 */
export async function ingestComments(ctx, comments) {
  const known = new Set((await ctx.store.readLog(COMMENTS)).map((c) => c.id));
  const posts = await ctx.store.all(POSTS);
  const touched = new Map();
  const fresh = [];
  const questions = {};
  for (const c of comments) {
    if (known.has(c.id)) continue;
    known.add(c.id);
    const post = posts.find((p) => (c.platform_post_id && p.platform_post_id === c.platform_post_id) || (c.external_id && p.id === c.external_id) || (c.post_id && p.id === c.post_id));
    if (!post) continue;
    const lang = ctx.langs[post.lang];
    const at = c.at ? iso(Date.parse(c.at)) : iso(ctx.now);
    const row = { id: c.id, post: post.id, lang: post.lang, platform: post.platform, wrong: isWrongComment(ctx.pcfg, lang, c), at, ts: iso(ctx.now) };
    fresh.push(row);
    touched.set(post.id, post);
    if (c.text.includes("?")) {
      (questions[post.lang] ??= []).push({
        id: c.id, platform: post.platform === "youtube_shorts" ? "youtube" : post.platform === "instagram_trial" ? "instagram" : post.platform,
        post_url: post.url ?? null, idea_id: post.idea_id ?? null, text: c.text, text_en: c.text_en ?? null, is_question: true, likes: c.likes ?? 0, at,
      });
    }
  }
  if (fresh.length) await ctx.store.append(COMMENTS, fresh);
  for (const [code, qs] of Object.entries(questions)) await ctx.store.putMany(`comments/${code}`, qs);
  const spikes = [];
  for (const post of touched.values()) {
    const s = await checkSpike(ctx, post);
    if (s) spikes.push(s);
  }
  return { handled: true, comments: fresh.length, spikes };
}

/** Looks at one post's comments in the window; alerts (and pauses at pause_at) on a spike. */
export async function checkSpike(ctx, post) {
  const sc = ctx.pcfg.guard.comment_spike;
  const since = ctx.now - sc.window_hours * 3_600_000;
  const rows = (await ctx.store.readLog(COMMENTS)).filter((c) => c.post === post.id && Date.parse(c.at) >= since);
  const wrong = rows.filter((c) => c.wrong).length;
  if (wrong < sc.min_wrong || wrong / rows.length < sc.min_share) return null;
  const level = wrong >= sc.pause_at ? "pause" : "warn";
  const fresh = (await ctx.store.get(POSTS, post.id)) ?? post;
  if (fresh.spike_level === level || (fresh.spike_level === "pause" && level === "warn")) return null;
  fresh.spike_level = level;
  await ctx.store.put(POSTS, fresh);
  const msg = `${wrong} of ${rows.length} comments in ${sc.window_hours} h say the post is wrong (${fresh.url ?? fresh.id})`;
  const a = await incident(ctx, { kind: level === "pause" ? "comment_spike" : "comment_warning", lang: post.lang, platform: post.platform, post_id: post.id, message: msg });
  return { post: post.id, level, wrong, total: rows.length, alert: a.id };
}

/** Polls comments of recent published posts (webhook comment_received is opt-in; this is the fallback). */
export async function scanComments(ctx, { hours = 48 } = {}) {
  const since = ctx.now - hours * 3_600_000;
  const posts = (await ctx.store.all(POSTS)).filter((p) => p.status === "published" && p.platform_post_id && Date.parse(p.published_at) >= since);
  const all = [];
  for (const p of posts) {
    const api = ctx.pcfg.platforms[p.platform].api_platform;
    if (api === "pinterest") continue; // Upload-Post's comments API does not cover Pinterest
    const res = await ctx.client.comments({ user: p.profile, platform: api, post_id: p.platform_post_id, limit: 50 });
    if (res.status !== 200) continue;
    for (const c of res.json.comments ?? []) all.push({ id: String(c.id), platform: api, platform_post_id: p.platform_post_id, text: String(c.text ?? ""), text_en: c.text_en ?? null, likes: c.like_count ?? 0, at: c.timestamp ?? null });
  }
  return ingestComments(ctx, all);
}

/** Kill switch on: stop all publishing; in live mode optionally cancel every scheduled job. */
export async function killAll(ctx, reason, { cancelScheduled = false } = {}) {
  const doc = await setKill(ctx, true, reason);
  let cancelled = 0;
  if (cancelScheduled) {
    const posts = (await ctx.store.all(POSTS)).filter((p) => p.status === "scheduled" && p.job_id);
    for (const p of posts) {
      const r = await ctx.client.cancelScheduled(p.job_id);
      if (r.status === 200 || r.status === 404) {
        p.status = "cancelled";
        p.error = `kill switch: ${reason}`;
        await ctx.store.put(POSTS, p);
        cancelled++;
      }
    }
  }
  await raiseAlert(ctx, { kind: "kill_switch", severity: "critical", message: `kill switch on: ${reason}${cancelled ? `; ${cancelled} scheduled posts cancelled` : ""}`, action: "node publish/run.mjs kill off" });
  return { ...doc, cancelled };
}

export { killState, PLATFORMS };
