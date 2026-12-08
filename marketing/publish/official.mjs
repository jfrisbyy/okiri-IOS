// In-app official items (marketing plan §13; contract: backend/migrations/0023_official_items.sql and
// docs/feed-engine-build-plan.md, "Task #35: official Okiri accounts in the feed").
//
// When a post on a platform in config publish.official.platforms (the YouTube upload) is confirmed
// live, the same video becomes an official Okiri item in the app: one row per (language, marketing
// item id) through rpc/upsert_official_item. A takedown writes the same row again as withdrawn.
//
//   officialPayload(ctx, post)   the exact upsert_official_item(p) JSON, or {skip: reason}
//   recordOfficial(ctx, post)    dry-run: appended to the store log publisher/official (nothing leaves
//                                the machine); live: POST <url>/rest/v1/rpc/upsert_official_item
//                                with the service-role key from the env vars named in config
//   withdrawOfficial(ctx, post)  the takedown path: status withdrawn
//
// Only requests that carry `official: {in_app: true, title, level, topics?}` are written, and only for
// types in official.in_app_types (rhyme today: the Rhymes & tales video is the in-app item by design).
// The title is the item's reviewed target-language title, from the script's `official` block, never
// written here. Nothing here is language-specific.

import { iso } from "./config.mjs";
import { raiseAlert } from "./guard.mjs";

export const OFFICIAL_LOG = "publisher/official";
const YT_ID = /^[A-Za-z0-9_-]{11}$/;

/** The YouTube video id of a published post: the platform post id, or the id inside its URL. */
export function youtubeId(post) {
  const cand = [post.platform_post_id, post.url].filter(Boolean).map(String);
  for (const c of cand) {
    if (YT_ID.test(c)) return c;
    const m = c.match(/(?:youtu\.be\/|[?&]v=|\/shorts\/|\/embed\/)([A-Za-z0-9_-]{11})/);
    if (m) return m[1];
  }
  return null;
}

export function accountFor(ocfg, type) {
  return ocfg.accounts?.[type] ?? ocfg.default_account ?? "okiri";
}

/** The upsert_official_item(p) payload for a published post, or {skip}. Pure. */
export function officialPayload(ctx, post, { status = "live" } = {}) {
  const ocfg = ctx.pcfg.official;
  if (!ocfg?.enabled) return { skip: "official items are off (publish.official.enabled)" };
  if (!ocfg.platforms.includes(post.platform)) return { skip: `${post.platform} is not an in-app platform` };
  const off = post.official;
  if (!off || off.in_app !== true) return { skip: "the request carries no official block with in_app: true" };
  if (!ocfg.in_app_types.includes(post.type)) return { skip: `type ${post.type} is not in publish.official.in_app_types` };
  if (post.report_status !== "pass") return { skip: "the check report did not pass" };
  const tier = post.rights_tier;
  if (!ocfg.in_app_rights_tiers.includes(tier)) return { skip: `rights tier ${tier} is not served in the app` };
  const videoId = youtubeId(post);
  if (!videoId) return { skip: "no YouTube video id on the published post" };
  const title = String(off.title ?? post.title ?? post.caption?.title ?? "").trim();
  if (!title || title.length > 200) return { skip: "official.title missing or longer than 200 characters" };
  const level = off.level ?? null;
  if (level != null && !ocfg.levels.includes(level)) return { skip: `level ${level} is not one of ${ocfg.levels.join(" ")}` };
  const dur = Math.round(Number(post.duration_s));
  if (!(dur > 0 && dur <= 3600)) return { skip: "duration_s missing or out of range" };
  const thumb = off.thumbnail_url ?? `https://i.ytimg.com/vi/${videoId}/hqdefault.jpg`;
  return {
    payload: {
      language: post.lang,
      marketingItemId: post.item_id,
      account: off.account ?? accountFor(ocfg, post.type),
      marketingType: post.type,
      format: "video",
      videoId,
      channelId: off.channel_id ?? null,
      durationSeconds: dur,
      isShort: post.platform === "youtube_shorts" && dur <= ocfg.short_max_s,
      title,
      thumbnailUrl: /^https:\/\//.test(thumb) ? thumb : null,
      level,
      topics: Array.isArray(off.topics) ? off.topics : [],
      targetLanguageAudio: off.target_language_audio ?? true,
      rightsTier: tier,
      inApp: true,
      status,
      publishedAt: post.published_at ?? iso(ctx.now),
      expiresAt: off.expires_at ?? null,
    },
  };
}

async function send(ctx, payload) {
  const ocfg = ctx.pcfg.official;
  if (ctx.mode !== "live") return { status: 200, dry_run: true };
  const base = ctx.env[ocfg.url_env];
  const key = ctx.env[ocfg.key_env];
  if (!base || !key) return { status: 0, error: `live official items need ${ocfg.url_env} and ${ocfg.key_env}` };
  const url = new URL(ocfg.rpc_path, base);
  const fetchFn = ctx.fetch ?? fetch;
  try {
    const res = await fetchFn(url, {
      method: "POST",
      headers: { apikey: key, Authorization: `Bearer ${key}`, "Content-Type": "application/json" },
      body: JSON.stringify({ p: payload }),
      signal: AbortSignal.timeout(ocfg.timeout_ms ?? 20000),
    });
    return { status: res.status, error: res.ok ? null : `HTTP ${res.status}` };
  } catch (e) {
    return { status: 0, error: String(e?.message ?? e) };
  }
}

/** Writes a published post to the app (or logs why not). Never throws: the post is already live. */
export async function recordOfficial(ctx, post, { status = "live" } = {}) {
  const r = officialPayload(ctx, post, { status });
  if (r.skip) return { written: false, skip: r.skip };
  const res = await send(ctx, r.payload);
  const row = { ts: iso(ctx.now), post_id: post.id, item_id: post.item_id, lang: post.lang, status, mode: ctx.mode, http: res.status, error: res.error ?? null, payload: r.payload };
  await ctx.store.append(OFFICIAL_LOG, row);
  if (res.error) {
    await raiseAlert(ctx, { kind: "official_item_failed", severity: "warn", lang: post.lang, platform: post.platform, post_id: post.id,
      message: `in-app item not written (${res.error}); re-run it once fixed: node publish/run.mjs official ${post.id}` });
    return { written: false, error: res.error, payload: r.payload };
  }
  post.official_written = status;
  return { written: true, payload: r.payload, dry_run: !!res.dry_run };
}

export async function withdrawOfficial(ctx, post) {
  if (!post?.official_written) return { written: false, skip: "never written to the app" };
  return recordOfficial(ctx, post, { status: "withdrawn" });
}
