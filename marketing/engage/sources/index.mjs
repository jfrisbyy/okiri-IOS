// Engagement sources. Each: { name, find(ctx, {lang, langCfg}) -> {posts, note, ...} }.
// pasted: the owner's links (TikTok or Instagram); instagram: official Graph API hashtag search;
// scout: what marketing/ideas already found. No source scrapes or opens a post page.
import pasted from "./pasted.mjs";
import instagram from "./instagram.mjs";
import scout from "./scout.mjs";

export const SOURCES = { pasted, instagram, scout };
