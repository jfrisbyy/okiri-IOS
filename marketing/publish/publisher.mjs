// The publisher: approved items in, scheduled Upload-Post jobs out.
//
//   enqueue(requests)   publish requests (contracts/publish-request.schema.json) from the review page or
//                       from analytics routing (winners -> grid / TikTok) go into publisher/queue
//   publishDay(day)     gates every queued request, plans slots within the caps, schedules each post
//                       through the adapter with its idempotency key, records publisher/posts
//   syncStatus()        polls Upload-Post for scheduled and submitted posts (the webhook does the same
//                       work when deployed) and logs published ones to publisher/published
//
// Gates, in order: kill switch, account paused, platform not on for the language, report not
// publishable (failed checks, mock judges), approval (stage 1: the owner approved every item; stage 2:
// auto only for items without owner_review_required), expired, Shorts parent age, platform rules
// (lengths, counts, Pinterest board), already posted (same post id), caps.

import { accountKey, kindFor, profileFor, timezoneFor, platformsFor, iso, hash, dayInZone, daysBetween, PLATFORMS } from "./config.mjs";
import { accountState, killState } from "./accounts.mjs";
import { capCheck, capFor, NOT_COUNTED } from "./caps.mjs";
import { assignSlot, occupiedFrom } from "./planner.mjs";
import { validatePost } from "./uploadpost.mjs";
import { classifyError, incident, markPublished } from "./guard.mjs";

const QUEUE = "publisher/queue";
const POSTS = "publisher/posts";

export function postId(req) {
  return `${req.item_id}~${req.platform}`;
}

export function idemKey(id, attempt = 1) {
  return `okiri-${hash(id)}${hash(`${id}#${attempt}`)}-${attempt}`;
}

const REQUIRED = ["id", "item_id", "lang", "platform", "format", "type", "media", "caption", "report"];

/** Adds requests to the queue. Returns {added, rejected}. Requests are not trusted: shape is checked. */
export async function enqueue(ctx, requests) {
  const added = [];
  const rejected = [];
  for (const r of [].concat(requests)) {
    const missing = REQUIRED.filter((k) => r?.[k] == null);
    if (missing.length) { rejected.push({ id: r?.id ?? null, reason: `missing ${missing.join(", ")}` }); continue; }
    if (!PLATFORMS.includes(r.platform)) { rejected.push({ id: r.id, reason: `unknown platform ${r.platform}` }); continue; }
    if (!ctx.langs[r.lang]) { rejected.push({ id: r.id, reason: `no active language ${r.lang}` }); continue; }
    added.push({ ...r, queued_at: iso(ctx.now), status: "queued" });
  }
  if (added.length) await ctx.store.putMany(QUEUE, added);
  return { added: added.map((r) => r.id), rejected };
}

function flagsFor(ctx, req) {
  const f = ctx.pcfg.flags;
  return {
    ai_generated: req.flags?.ai_generated ?? f.ai_generated_default,
    brand_organic: f.brand_organic,
    branded_paid: f.branded_paid,
  };
}

/** The post record for a request (before scheduling). Compact: media and caption go once to the API. */
export function buildPost(ctx, req, attempt = 1) {
  const lang = ctx.langs[req.lang];
  const id = postId(req);
  return {
    id,
    idem_key: idemKey(id, attempt),
    attempt,
    request: req.id,
    item_id: req.item_id,
    item: req.item ?? null,
    lang: req.lang,
    platform: req.platform,
    format: req.format,
    kind: kindFor(req.platform, req.format),
    type: req.type,
    idea_id: req.idea_id ?? null,
    variant_id: req.variant_id ?? null,
    order_day: req.order_day ?? null,
    dims: req.dims ?? null,
    parent: req.parent ?? null,
    profile: profileFor(ctx.pcfg, lang),
    timezone: timezoneFor(ctx.pcfg, lang),
    flags: flagsFor(ctx, req),
    report_status: req.report.status,
    promotable: !!req.report.promotable,
    rights_tier: req.report.rights_tier ?? null,
    music: req.music ?? null,
    duration_s: req.duration_s ?? null,
    approved_by: req.approved_by ?? null,
    pinterest_board_id: req.platform === "pinterest" ? (lang.publish?.pinterest_board_id ?? null) : undefined,
    privacy_level: req.privacy_level,
    media: req.media,
    caption: req.caption,
    caption_credits: req.caption_credits ?? [],
    cover_ms: req.cover_ms,
    official: req.official ?? undefined,
    created_at: iso(ctx.now),
    status: "planned",
  };
}

function compact(post) {
  // what stays in the committed store once the API has the media and caption
  const { media, caption, caption_credits, ...rest } = post;
  return { ...rest, title: caption?.title ?? null };
}

/** Why a request cannot go out today, or null. Pure gates (no caps). */
export async function gate(ctx, req, day, posts) {
  const lang = ctx.langs[req.lang];
  const st = await accountState(ctx, req.lang, req.platform);
  if (st.status === "paused") return { hold: true, reason: `account ${accountKey(req.lang, req.platform)} paused (${st.reason})` };
  if (!platformsFor(lang).includes(req.platform)) return { reason: `${req.platform} is not on for ${req.lang}` };
  const rep = req.report;
  if (rep.status !== "pass" || rep.publishable !== true) return { reason: "check report is not publishable" };
  if (ctx.pcfg.approval.require_live_report && rep.mode === "mock" && ctx.mode === "live") return { reason: "mock-judge report never publishes" };
  if (ctx.mode === "live" && req.order_mode === "dry-run") return { reason: "dry-run order never publishes" };
  const stage = ctx.pcfg.approval.stage;
  if (req.approved_by !== "owner") {
    if (stage < 2 || req.approved_by !== "auto") return { hold: true, reason: "waiting for the owner's approval" };
    if (rep.owner_review_required) return { hold: true, reason: "owner review required (never auto-posted)" };
  }
  if (req.expires_at && Date.parse(req.expires_at) <= ctx.now) return { reason: "expired" };
  if (req.platform === "youtube_shorts") {
    const [lo, hi] = ctx.pcfg.platforms.youtube_shorts.parent_age_days;
    if (!req.parent_published_at) return { reason: "a Short needs parent_published_at (Shorts are winners, 1-2 days later)" };
    const age = daysBetween(dayInZone(Date.parse(req.parent_published_at), timezoneFor(ctx.pcfg, lang)), day);
    if (age < lo) return { hold: true, reason: `parent is ${age} day(s) old; Shorts go ${lo}-${hi} days later` };
    if (age > hi) return { reason: `parent is ${age} days old (> ${hi})` };
  }
  const post = buildPost(ctx, req);
  const errs = validatePost(post, ctx.pcfg);
  if (errs.length) return { reason: errs.join("; ") };
  const prev = posts.find((p) => p.id === post.id);
  if (prev && !NOT_COUNTED.has(prev.status)) return { done: true, reason: `already ${prev.status}` };
  return null;
}

/**
 * Plans and schedules one posting day (local day of each account). Returns a summary:
 * {day, kill, scheduled: [...], held: [...], blocked: [...], deferred: [...], errors: [...]}
 */
export async function publishDay(ctx, day, { requests = null } = {}) {
  const out = { day, mode: ctx.mode, scheduled: [], held: [], blocked: [], deferred: [], errors: [], done: [] };
  const kill = await killState(ctx);
  if (kill.on) return { ...out, kill };
  const queue = requests ?? (await ctx.store.all(QUEUE)).filter((r) => r.status === "queued");
  const posts = await ctx.store.all(POSTS);
  const occupied = occupiedFrom(ctx, posts);
  const due = queue.filter((r) => !r.day || r.day <= day).filter((r) => !r.not_before || Date.parse(r.not_before) <= ctx.now + 86_400_000);
  // deterministic order: language, platform, priority (high first), rank, id
  due.sort((a, b) => a.lang.localeCompare(b.lang) || PLATFORMS.indexOf(a.platform) - PLATFORMS.indexOf(b.platform)
    || (b.priority ?? 0) - (a.priority ?? 0) || (a.rank ?? 1e9) - (b.rank ?? 1e9) || a.id.localeCompare(b.id));
  const queueUpdates = [];
  for (const req of due) {
    const g = await gate(ctx, req, day, posts);
    if (g?.done) { out.done.push({ id: req.id, reason: g.reason }); queueUpdates.push({ ...req, status: "done" }); continue; }
    if (g?.hold) { out.held.push({ id: req.id, reason: g.reason }); continue; }
    if (g) { out.blocked.push({ id: req.id, reason: g.reason }); queueUpdates.push({ ...req, status: "blocked", reason: g.reason }); continue; }
    const lang = ctx.langs[req.lang];
    const capReason = await capCheck(ctx, posts, lang, req.platform, req.format, day);
    if (capReason) { out.deferred.push({ id: req.id, reason: capReason }); continue; }
    const cap = await capFor(ctx, lang, req.platform, kindFor(req.platform, req.format), day);
    const t = await assignSlot(ctx, occupied, lang, req.platform, req.format, day, cap);
    if (t == null) { out.deferred.push({ id: req.id, reason: "no free slot left today" }); continue; }
    const rolling = await capCheck(ctx, posts, lang, req.platform, req.format, day, t);
    if (rolling) { out.deferred.push({ id: req.id, reason: rolling }); continue; }
    const prev = posts.find((p) => p.id === postId(req));
    const post = buildPost(ctx, req, prev ? (prev.attempt ?? 1) + 1 : 1);
    post.scheduled_at = iso(t);
    let res;
    try {
      res = await ctx.client.upload(post);
    } catch (e) {
      res = { status: 0, json: { success: false, message: e.message } };
    }
    if (res.status >= 200 && res.status < 300 && res.json?.success) {
      post.status = res.json.job_id ? "scheduled" : "submitted";
      post.job_id = res.json.job_id ?? null;
      post.request_id = res.json.request_id ?? null;
      const rec = compact(post);
      posts.push(rec);
      await ctx.store.put(POSTS, rec);
      queueUpdates.push({ ...req, status: "done", post: post.id });
      out.scheduled.push({ id: req.id, post: post.id, account: accountKey(req.lang, req.platform), kind: post.kind, at: post.scheduled_at, job_id: post.job_id });
    } else {
      const msg = res.json?.message ?? res.json?.error ?? `HTTP ${res.status}`;
      const rec = { ...compact(post), status: "failed", error: String(msg).slice(0, 500) };
      posts.push(rec);
      await ctx.store.put(POSTS, rec);
      out.errors.push({ id: req.id, error: msg });
      const cls = classifyError(ctx.pcfg, msg);
      const kind = res.status === 401 ? "upload_failed" : cls === "auth" ? "reauth" : cls ?? "upload_failed";
      await incident(ctx, { kind, lang: req.lang, platform: req.platform, post_id: post.id, message: `schedule failed: ${msg}` });
    }
  }
  if (queueUpdates.length) await ctx.store.putMany(QUEUE, queueUpdates);
  return out;
}

/** Polls Upload-Post for posts not yet confirmed. Marks published ones and logs them. */
export async function syncStatus(ctx) {
  const posts = (await ctx.store.all(POSTS)).filter((p) => p.status === "scheduled" || p.status === "submitted");
  const res = { published: [], failed: [], pending: 0 };
  for (const p of posts) {
    if (p.status === "scheduled" && Date.parse(p.scheduled_at) > ctx.now) { res.pending++; continue; }
    const r = await ctx.client.status(p.job_id ? { job_id: p.job_id } : { request_id: p.request_id });
    if (r.status !== 200) { res.pending++; continue; }
    const api = ctx.pcfg.platforms[p.platform].api_platform;
    const results = Array.isArray(r.json.results) ? r.json.results : Object.entries(r.json.results ?? {}).map(([platform, v]) => ({ platform, ...v }));
    const pr = results.find((x) => x.platform === api);
    if (r.json.status === "completed" && pr?.success) {
      await markPublished(ctx, p, { url: pr.post_url ?? pr.url ?? null, platform_post_id: pr.platform_post_id ?? pr.post_id ?? null });
      res.published.push(p.id);
    } else if (r.json.status === "failed" || (r.json.status === "completed" && pr && !pr.success)) {
      p.status = "failed";
      p.error = String(pr?.message ?? r.json.message ?? "failed").slice(0, 500);
      await ctx.store.put(POSTS, p);
      const cls = classifyError(ctx.pcfg, p.error);
      await incident(ctx, { kind: cls === "auth" ? "reauth" : cls ?? "upload_failed", lang: p.lang, platform: p.platform, post_id: p.id, message: `upload failed: ${p.error}` });
      res.failed.push(p.id);
    } else res.pending++;
  }
  return res;
}

/** Drops old posts, finished queue entries and old guard logs (retention in config publish.retention_days). */
export async function prune(ctx) {
  const r = ctx.pcfg.retention_days;
  const cut = (days) => ctx.now - days * 86_400_000;
  const posts = await ctx.store.all(POSTS);
  const oldPosts = posts.filter((p) => Date.parse(p.published_at ?? p.scheduled_at ?? p.created_at) < cut(r.posts)).map((p) => p.id);
  if (oldPosts.length) await ctx.store.remove(POSTS, oldPosts);
  const q = await ctx.store.all(QUEUE);
  const oldQ = q.filter((x) => x.status !== "queued" && Date.parse(x.queued_at) < cut(r.queue_done)).map((x) => x.id);
  if (oldQ.length) await ctx.store.remove(QUEUE, oldQ);
  const g = ctx.pcfg.guard;
  for (const [log, days] of [["guard/deliveries", g.delivery_retention_days], ["guard/comments", g.comment_retention_days], ["guard/alerts", r.alerts]]) {
    const rows = await ctx.store.readLog(log);
    const keep = rows.filter((x) => Date.parse(x.ts ?? x.at) >= cut(days));
    if (keep.length !== rows.length) await ctx.store.rewriteLog(log, keep);
  }
  return { posts: oldPosts.length, queue: oldQ.length };
}

/** One Upload-Post profile per language, plus its connect link (the owner opens it once per account). */
export async function ensureProfiles(ctx) {
  const listed = await ctx.client.listProfiles();
  const have = new Set((listed.json?.profiles ?? []).map((p) => p.username.toLowerCase()));
  const out = [];
  for (const lang of Object.values(ctx.langs)) {
    const username = profileFor(ctx.pcfg, lang);
    let created = false;
    if (!have.has(username.toLowerCase())) {
      const r = await ctx.client.createProfile(username, `Okiri ${lang.name ?? lang.lang}`);
      if (r.status !== 201 && r.status !== 409) { out.push({ lang: lang.lang, username, error: r.json?.message ?? `HTTP ${r.status}` }); continue; }
      created = r.status === 201;
    }
    const link = await ctx.client.connectLink(username);
    out.push({
      lang: lang.lang, username, created, connect_url: link.json?.access_url ?? null,
      note: "Pinterest is not in Upload-Post's connect-link platforms: connect it in the Upload-Post dashboard.",
    });
  }
  return out;
}

export { capFor, QUEUE, POSTS };
