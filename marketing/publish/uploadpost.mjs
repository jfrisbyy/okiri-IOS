// The Upload-Post adapter (docs/social-posting-services.md 3.1; API docs at docs.upload-post.com).
//
//   UploadPostClient   builds every request (pure: buildUpload) and sends it through a transport
//   transports         dry-run (default; an in-memory fake of the API, nothing leaves the machine),
//                      live (fetch to api.upload-post.com with the key from the env var named in config)
//   MockUploadPost     the fake API used by dry-run and the tests: idempotency keys, scheduled jobs,
//                      cancel, async status, profiles, connect links, per-post analytics, comments
//
// Endpoints used (verified on the vendor docs, 8 December 2026):
//   POST /api/upload                     video: TikTok, Instagram Reels and trial Reels, YouTube, Pinterest video
//   POST /api/upload_photos              photos: TikTok photo carousel, Instagram carousel, Pinterest pin
//   GET  /api/uploadposts/status         ?request_id= | ?job_id=
//   GET  /api/uploadposts/schedule       ?profile_username=&from=&to=    DELETE /api/uploadposts/schedule/<job_id>
//   POST /api/uploadposts/users          {username, display_name}        GET /api/uploadposts/users
//   POST /api/uploadposts/users/generate-jwt {username, platforms, redirect_url, ...} -> access_url (48 h)
//   GET  /api/uploadposts/post-analytics/<request_id>?platform=
//   GET  /api/uploadposts/post-analytics/cached?user=&platform=&limit=&cursor=&since=
//   GET  /api/uploadposts/comments?user=&platform=&post_id=
// Auth: "Authorization: Apikey <key>". Idempotency: "Idempotency-Key" header (a retry returns the same job).
// Trial Reels: Instagram share_mode TRIAL_REELS_DONT_SHARE_TO_FOLLOWERS | TRIAL_REELS_SHARE_TO_FOLLOWERS_IF_LIKED
// (videos only; share_to_feed and collaborators are not allowed with them).

import fs from "node:fs";
import { hash, localMinutes, dayInZone, fmtHhmm } from "./config.mjs";

const b = (v) => (v ? "true" : "false");

/** Local wall time "YYYY-MM-DDTHH:MM:00" of a UTC instant, for scheduled_date + timezone. */
export function wallTime(ms, timeZone) {
  return `${dayInZone(ms, timeZone)}T${fmtHhmm(localMinutes(ms, timeZone))}:00`;
}

/** The caption text a platform shows: body, credits moved off screen, hashtags. Never cut: too long is an error. */
export function captionText(caption = {}, credits = []) {
  const parts = [];
  if (caption.text) parts.push(caption.text);
  if (credits.length) parts.push(credits.join("\n"));
  if (caption.hashtags?.length) parts.push(caption.hashtags.map((h) => (h.startsWith("#") ? h : `#${h}`)).join(" "));
  return parts.join("\n\n");
}

/** The longest YouTube Short allowed for a content type: max_duration_s_by_type[type], else max_duration_s. */
export function shortMaxS(p, type) {
  const byType = p.max_duration_s_by_type?.[type];
  return typeof byType === "number" ? byType : p.max_duration_s;
}

/** Problems with a post for its platform (lengths, counts, required fields). Empty when fine. */
export function validatePost(post, pcfg) {
  const p = pcfg.platforms[post.platform];
  const errs = [];
  const text = captionText(post.caption, post.caption_credits);
  const title = post.caption?.title ?? "";
  const photos = post.media?.photos ?? [];
  const isPhoto = post.format === "carousel" || post.format === "pin";
  if (isPhoto && photos.length === 0) errs.push("no photos");
  if (!isPhoto && !post.media?.video) errs.push("no video");
  if (p.photos_max && photos.length > p.photos_max) errs.push(`${photos.length} photos > ${p.photos_max}`);
  if (post.platform === "tiktok") {
    if (isPhoto) {
      if (title.length > p.title_max) errs.push(`title ${title.length} > ${p.title_max} chars`);
      if (text.length > p.photo_description_max) errs.push(`caption ${text.length} > ${p.photo_description_max} chars`);
    } else if (text.length > p.caption_max) errs.push(`caption ${text.length} > ${p.caption_max} chars`);
  } else {
    if (p.caption_max && text.length > p.caption_max) errs.push(`caption ${text.length} > ${p.caption_max} chars`);
    if (p.title_max && title.length > p.title_max) errs.push(`title ${title.length} > ${p.title_max} chars`);
  }
  if (p.hashtags_max && (post.caption?.hashtags?.length ?? 0) > p.hashtags_max) errs.push(`more than ${p.hashtags_max} hashtags`);
  if (post.platform === "youtube_shorts") {
    if (!title) errs.push("YouTube needs a title");
    const maxS = shortMaxS(p, post.type);
    if (post.duration_s != null && post.duration_s > maxS) errs.push(`Short ${post.duration_s}s > ${maxS}s`);
  }
  if (post.platform === "pinterest") {
    if (!post.pinterest_board_id) errs.push("no Pinterest board (languages/<code>.json publish.pinterest_board_id)");
    if ((post.caption?.alt ?? "").length > p.alt_max) errs.push(`alt text > ${p.alt_max} chars`);
    if (post.caption?.link) {
      let host = null;
      try { host = new URL(post.caption.link).hostname; } catch { errs.push("bad pin link"); }
      if (host && !p.link_hosts.some((h) => host === h || host.endsWith(`.${h}`))) errs.push(`pin link host ${host} not allowed`);
    }
  }
  if (post.platform === "instagram_trial" && post.format !== "video") errs.push("trial Reels are videos only");
  return errs;
}

/** The exact request for one post. Pure: no I/O. */
export function buildUpload(post, pcfg) {
  const p = pcfg.platforms[post.platform];
  const isPhoto = post.format === "carousel" || post.format === "pin";
  const text = captionText(post.caption, post.caption_credits);
  const title = post.caption?.title ?? "";
  const ai = !!post.flags?.ai_generated;
  const f = [];
  const add = (k, v) => { if (v !== undefined && v !== null && v !== "") f.push([k, String(v)]); };
  add("user", post.profile);
  add("platform[]", p.api_platform);
  add("external_id", post.id);
  if (post.scheduled_at) {
    add("scheduled_date", wallTime(Date.parse(post.scheduled_at), post.timezone));
    add("timezone", post.timezone);
  } else if (pcfg.upload_post.async_upload) {
    add("async_upload", "true");
  }
  add("title", title || undefined);
  if (isPhoto) for (const ph of post.media.photos) add("photos[]", ph);
  else add("video", post.media.video);

  switch (post.platform) {
    case "tiktok": {
      if (isPhoto) {
        add("tiktok_title", title);
        add("tiktok_description", text);
        add("auto_add_music", b(p.auto_add_music));
        add("photo_cover_index", post.cover_index ?? 0);
      } else {
        add("tiktok_title", text);
        add("post_mode", p.post_mode);
        add("disable_duet", b(p.disable_duet));
        add("disable_stitch", b(p.disable_stitch));
        if (post.cover_ms != null) add("cover_timestamp", post.cover_ms);
      }
      add("privacy_level", post.privacy_level ?? p.privacy_level);
      add("disable_comment", b(p.disable_comment));
      add("is_aigc", b(ai));
      add("brand_organic_toggle", b(post.flags?.brand_organic));
      add("brand_content_toggle", b(post.flags?.branded_paid));
      add("disclose_commercial", b(post.flags?.brand_organic || post.flags?.branded_paid));
      break;
    }
    case "instagram": {
      add("instagram_description", text);
      add("is_ai_generated", b(ai));
      if (isPhoto) {
        add("media_type", "IMAGE");
        if (post.caption?.alt) add("instagram_alt_text", post.caption.alt);
      } else {
        add("media_type", "REELS");
        add("share_mode", "CUSTOM");
        add("share_to_feed", b(p.share_to_feed));
      }
      break;
    }
    case "instagram_trial": {
      add("instagram_description", text);
      add("is_ai_generated", b(ai));
      add("media_type", "REELS");
      add("share_mode", p.share_mode);
      break;
    }
    case "youtube_shorts": {
      add("youtube_title", title);
      add("youtube_description", text);
      add("privacyStatus", p.privacy_status);
      add("containsSyntheticMedia", b(ai));
      add("categoryId", p.category_id);
      add("selfDeclaredMadeForKids", b(p.made_for_kids));
      break;
    }
    case "pinterest": {
      add("pinterest_board_id", post.pinterest_board_id);
      add("pinterest_title", title);
      add("pinterest_description", text);
      add("pinterest_link", post.caption?.link);
      add("pinterest_alt_text", post.caption?.alt);
      break;
    }
    default:
      throw new Error(`unknown platform ${post.platform}`);
  }
  return {
    method: "POST",
    path: isPhoto ? "/api/upload_photos" : "/api/upload",
    headers: { "Idempotency-Key": post.idem_key },
    fields: f,
  };
}

export class UploadPostClient {
  constructor(pcfg, transport) {
    this.pcfg = pcfg;
    this.t = transport;
  }
  get live() { return this.t.live === true; }
  async upload(post) {
    const errs = validatePost(post, this.pcfg);
    if (errs.length) throw new Error(`invalid post ${post.id}: ${errs.join("; ")}`);
    return this.t.request(buildUpload(post, this.pcfg));
  }
  status({ request_id, job_id }) {
    return this.t.request({ method: "GET", path: "/api/uploadposts/status", query: request_id ? { request_id } : { job_id } });
  }
  listScheduled(profile, from, to) {
    return this.t.request({ method: "GET", path: "/api/uploadposts/schedule", query: { profile_username: profile, from, to } });
  }
  cancelScheduled(jobId) {
    return this.t.request({ method: "DELETE", path: `/api/uploadposts/schedule/${encodeURIComponent(jobId)}` });
  }
  listProfiles() { return this.t.request({ method: "GET", path: "/api/uploadposts/users" }); }
  createProfile(username, displayName) {
    return this.t.request({ method: "POST", path: "/api/uploadposts/users", json: { username, display_name: displayName } });
  }
  connectLink(username, opts = {}) {
    return this.t.request({
      method: "POST", path: "/api/uploadposts/users/generate-jwt",
      json: { username, platforms: opts.platforms ?? this.pcfg.upload_post.connect_platforms, redirect_url: opts.redirect_url, logo_image: opts.logo_image, connect_title: opts.connect_title },
    });
  }
  postAnalytics(requestId, platform) {
    return this.t.request({ method: "GET", path: `/api/uploadposts/post-analytics/${encodeURIComponent(requestId)}`, query: { platform } });
  }
  postAnalyticsCached({ user, platform, cursor, since, limit }) {
    return this.t.request({ method: "GET", path: "/api/uploadposts/post-analytics/cached", query: { user, platform, cursor, since, limit } });
  }
  comments({ user, platform, post_id, after, limit }) {
    return this.t.request({ method: "GET", path: "/api/uploadposts/comments", query: { user, platform, post_id, after, limit } });
  }
}

// ---- transports ----

export class LiveTransport {
  constructor(pcfg, env) {
    this.live = true;
    this.base = pcfg.upload_post.base_url;
    this.timeout = pcfg.upload_post.timeout_ms;
    const key = env[pcfg.upload_post.api_key_env];
    if (!key) throw new Error(`live posting needs the env var ${pcfg.upload_post.api_key_env}`);
    this.key = key;
  }
  async request(req) {
    const url = new URL(req.path, this.base);
    for (const [k, v] of Object.entries(req.query ?? {})) if (v != null) url.searchParams.set(k, String(v));
    const headers = { Authorization: `Apikey ${this.key}`, ...(req.headers ?? {}) };
    let body;
    if (req.fields) {
      body = new FormData();
      for (const [k, v] of req.fields) {
        const isMedia = (k === "video" || k === "photos[]") && !/^https:\/\//.test(v);
        if (isMedia) body.append(k, await fs.openAsBlob(v), v.split("/").pop());
        else body.append(k, v);
      }
    } else if (req.json) {
      body = JSON.stringify(req.json);
      headers["Content-Type"] = "application/json";
    }
    const res = await fetch(url, { method: req.method, headers, body, signal: AbortSignal.timeout(this.timeout) });
    let json = null;
    try { json = await res.json(); } catch { json = null; }
    return { status: res.status, json };
  }
}

/** Dry-run transport: every request goes to an in-memory MockUploadPost and is recorded. */
export class DryRunTransport {
  constructor(mock = new MockUploadPost()) {
    this.live = false;
    this.mock = mock;
    this.sent = [];
  }
  async request(req) {
    this.sent.push(req);
    return this.mock.handle(req);
  }
}

/** Deterministic mock metrics for a post: plausible numbers, stable per id. */
export function mockMetrics(id, platform) {
  const r = (salt, lo, hi) => lo + (parseInt(hash(`${id}:${salt}`), 16) % 10_000) / 10_000 * (hi - lo);
  const views = Math.round(r("v", 150, 6000));
  const m = {
    views,
    likes: Math.round(views * r("l", 0.02, 0.09)),
    comments: Math.round(views * r("c", 0.001, 0.01)),
    shares: Math.round(views * r("s", 0.002, 0.02)),
    saves: Math.round(views * r("sv", 0.002, 0.025)),
    reach: Math.round(views * r("re", 0.7, 0.95)),
  };
  if (platform === "tiktok") {
    m.full_video_watched_rate = +r("fw", 0.08, 0.45).toFixed(3);
    m.average_time_watched = +r("tw", 4, 18).toFixed(1);
    m.new_followers = Math.round(views * r("f", 0.0005, 0.006));
  } else if (platform === "youtube") {
    m.average_view_percentage = +r("vp", 40, 95).toFixed(1);
  } else if (platform === "instagram") {
    m.reels_skip_rate = +r("sk", 0.3, 0.7).toFixed(3);
    m.profile_activity = Math.round(views * r("pa", 0.002, 0.02));
  }
  return m;
}

/** In-memory fake of the Upload-Post API (the subset we use). */
export class MockUploadPost {
  constructor({ now = () => Date.now() } = {}) {
    this.now = now;
    this.byIdem = new Map(); // idem key -> response
    this.uploads = new Map(); // request_id | job_id -> {fields, status}
    this.profiles = new Map();
    this.metrics = new Map(); // request_id -> {platform -> metrics}
    this.commentsByPost = new Map(); // post_id -> [comments]
    this.calls = 0;
    this.fail = null; // optional (req) => response | null, for tests
  }
  setMetrics(requestId, platform, metrics) {
    if (!this.metrics.has(requestId)) this.metrics.set(requestId, {});
    this.metrics.get(requestId)[platform] = metrics;
  }
  setComments(postId, comments) { this.commentsByPost.set(postId, comments); }
  handle(req) {
    this.calls++;
    if (this.fail) {
      const r = this.fail(req);
      if (r) return r;
    }
    const { method, path } = req;
    const q = req.query ?? {};
    if (method === "POST" && (path === "/api/upload" || path === "/api/upload_photos")) return this.#upload(req);
    if (method === "GET" && path === "/api/uploadposts/status") {
      const u = this.uploads.get(q.request_id ?? q.job_id);
      if (!u) return { status: 404, json: { success: false, status: "not_found", message: "not found" } };
      const done = u.status === "published" || u.status === "failed";
      const results = u.platforms.map((pl) => (done
        ? { platform: pl, success: u.status === "published", message: u.status === "published" ? "Published" : (u.error ?? "failed"), post_url: u.results[pl].url, platform_post_id: u.results[pl].post_id }
        : { platform: pl, success: false, message: "Queued" }));
      return { status: 200, json: { success: true, status: done ? (u.status === "failed" ? "failed" : "completed") : u.status === "cancelled" ? "failed" : "pending", completed: done ? u.platforms.length : 0, total: u.platforms.length, results, external_id: u.external_id ?? null } };
    }
    if (method === "GET" && path === "/api/uploadposts/schedule") {
      const jobs = [...this.uploads.entries()].filter(([, u]) => u.job && u.status === "scheduled" && (!q.profile_username || u.user === q.profile_username))
        .map(([id, u]) => ({ job_id: id, scheduled_date: u.scheduled_date, profile_username: u.user, external_id: u.external_id, platforms: u.platforms }));
      return { status: 200, json: { success: true, scheduled_posts: jobs, total: jobs.length } };
    }
    if (method === "DELETE" && path.startsWith("/api/uploadposts/schedule/")) {
      const id = decodeURIComponent(path.split("/").pop());
      const u = this.uploads.get(id);
      if (!u || !u.job) return { status: 404, json: { success: false, message: "Job not found" } };
      u.status = "cancelled";
      return { status: 200, json: { success: true, message: "cancelled", credits_refunded: 0 } };
    }
    if (method === "GET" && path === "/api/uploadposts/users") {
      return { status: 200, json: { success: true, profiles: [...this.profiles.values()] } };
    }
    if (method === "POST" && path === "/api/uploadposts/users") {
      const u = req.json.username;
      if (this.profiles.has(u)) return { status: 409, json: { success: false, message: "exists" } };
      const prof = { username: u, display_name: req.json.display_name ?? null, social_accounts: {}, reauth_required: false, created_at: new Date(this.now()).toISOString() };
      this.profiles.set(u, prof);
      return { status: 201, json: { success: true, profile: prof } };
    }
    if (method === "POST" && path === "/api/uploadposts/users/generate-jwt") {
      if (!this.profiles.has(req.json.username)) return { status: 404, json: { success: false, error: "PROFILE_NOT_FOUND" } };
      return { status: 200, json: { success: true, access_url: `https://app.upload-post.com/connect/dry-run-${hash(req.json.username)}`, duration: "48h" } };
    }
    if (method === "GET" && path.startsWith("/api/uploadposts/post-analytics/") && path !== "/api/uploadposts/post-analytics/cached") {
      const id = decodeURIComponent(path.split("/").pop());
      const u = this.uploads.get(id);
      if (!u) return { status: 404, json: { success: false, message: "not found" } };
      const out = {};
      for (const plat of u.platforms) if (!q.platform || q.platform === plat) out[plat] = this.metrics.get(id)?.[plat] ?? mockMetrics(id, plat);
      return { status: 200, json: { success: true, request_id: id, platforms: out } };
    }
    if (method === "GET" && path === "/api/uploadposts/post-analytics/cached") {
      const rows = [];
      for (const [id, u] of this.uploads) {
        if (u.user !== q.user || u.status !== "published") continue;
        for (const plat of u.platforms) {
          if (q.platform && q.platform !== plat) continue;
          rows.push({ request_id: id, platform: plat, platform_post_id: u.results[plat]?.post_id, captured_at: new Date(this.now()).toISOString(), metrics: this.metrics.get(id)?.[plat] ?? mockMetrics(id, plat) });
        }
      }
      const start = Number(q.cursor ?? 0);
      const lim = Number(q.limit ?? 50);
      const page = rows.slice(start, start + lim);
      const more = start + lim < rows.length;
      return { status: 200, json: { success: true, posts: page, has_more: more, next_cursor: more ? String(start + lim) : null } };
    }
    if (method === "GET" && path === "/api/uploadposts/comments") {
      return { status: 200, json: { success: true, comments: this.commentsByPost.get(q.post_id) ?? [], pagination: { has_next: false, next_cursor: null } } };
    }
    return { status: 404, json: { success: false, message: `mock: no route ${method} ${path}` } };
  }
  #upload(req) {
    const key = req.headers?.["Idempotency-Key"];
    if (key && this.byIdem.has(key)) return structuredClone(this.byIdem.get(key));
    const fields = Object.fromEntries(req.fields.filter(([k]) => !k.endsWith("[]")));
    const platforms = req.fields.filter(([k]) => k === "platform[]").map(([, v]) => v);
    if (!fields.user || platforms.length === 0) return { status: 400, json: { success: false, message: "missing user or platform[]" } };
    if (platforms.includes("pinterest") && !fields.pinterest_board_id) return { status: 400, json: { success: false, message: "pinterest_board_id required" } };
    const id = `${fields.scheduled_date ? "job" : "req"}_${hash(`${key ?? Math.random()}`)}${hash(String(this.calls))}`;
    const results = Object.fromEntries(platforms.map((p) => [p, { success: true, url: `https://example.invalid/${p}/${id}`, post_id: `${p}_${id}` }]));
    let res;
    if (fields.scheduled_date) {
      this.uploads.set(id, { job: true, user: fields.user, platforms, external_id: fields.external_id, scheduled_date: fields.scheduled_date, status: "scheduled", results, fields });
      res = { status: 202, json: { success: true, job_id: id, scheduled_date: fields.scheduled_date } };
    } else {
      this.uploads.set(id, { job: false, user: fields.user, platforms, external_id: fields.external_id, status: "published", results, fields });
      res = { status: 200, json: { success: true, message: "Upload initiated successfully in background.", request_id: id, total_platforms: platforms.length } };
    }
    if (key) this.byIdem.set(key, structuredClone(res));
    return res;
  }
  /** Test/dry-run helper: mark a scheduled job as published (what the scheduler does at its time). */
  runDue() {
    for (const u of this.uploads.values()) if (u.job && u.status === "scheduled") u.status = "published";
  }
  /** Test helper: make one upload fail with an error message. */
  failUpload(id, error) {
    const u = this.uploads.get(id);
    u.status = "failed";
    u.error = error;
  }
}
