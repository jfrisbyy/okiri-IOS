// Shared helpers for engagement sources. A source returns raw posts by OTHER accounts:
//   { source, lang, platform: "tiktok"|"instagram", url, open_url, link_kind: "post"|"search",
//     thumbnail, title, text, published_at, signal 0..1, hashtag?, category_hint?, metrics?,
//     sensitivity?, source_language?, author_hint?, mock? }
// No source opens a post page, automates a browser or calls an unofficial API.

import { normaliseUrl } from "../../ideas/card.mjs";

export function platformOf(url) {
  let host = "";
  try { host = new URL(url).hostname.toLowerCase(); } catch { return null; }
  if (host === "tiktok.com" || host.endsWith(".tiktok.com")) return "tiktok";
  if (host === "instagram.com" || host.endsWith(".instagram.com") || host === "instagr.am") return "instagram";
  return null;
}

export function postKey(post) {
  return `${post.lang}|${normaliseUrl(post.url)}`;
}

export function clamp01(x) {
  return Math.max(0, Math.min(1, Number(x) || 0));
}

export function httpsOrNull(u) {
  return typeof u === "string" && /^https:\/\//.test(u) ? u : null;
}
