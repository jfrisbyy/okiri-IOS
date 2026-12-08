// Config for the publisher, guard and analytics: the `publish` and `analytics` sections of
// marketing/config/pipeline.json, the per-language files languages/<code>.json, and time helpers.
// Nothing here is language-specific. A language may add an optional `publish` block:
//   { "profile": "okiri-xx", "timezone": "America/New_York", "pinterest_board_id": "...",
//     "platforms": ["tiktok", "instagram", "instagram_trial", "youtube_shorts", "pinterest"] }
// and `accounts.<platform>.started_on` (YYYY-MM-DD, the same field the ideas package reads).

import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

export const MARKETING_DIR = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
export const CONFIG_FILE = path.join(MARKETING_DIR, "config", "pipeline.json");

export function loadAllConfig(file = CONFIG_FILE) {
  return JSON.parse(fs.readFileSync(file, "utf8"));
}

/** {publish, analytics, checks?} from pipeline.json. checks is read-only (promotion rules). */
export function loadConfig(file = CONFIG_FILE) {
  const all = loadAllConfig(file);
  for (const k of ["publish", "analytics"]) if (!all[k]) throw new Error(`${file} has no "${k}" section`);
  return { publish: all.publish, analytics: all.analytics, checks: all.checks ?? null };
}

/** Reads every languages/<code>.json (or only `codes`), skipping `active: false`. Returns {code: config}. */
export function loadLanguages(dir = path.join(MARKETING_DIR, "languages"), codes = null) {
  const out = {};
  for (const name of fs.readdirSync(dir).sort()) {
    if (!name.endsWith(".json")) continue;
    const lang = JSON.parse(fs.readFileSync(path.join(dir, name), "utf8"));
    const code = lang.lang ?? name.replace(/\.json$/, "");
    if (codes && !codes.includes(code)) continue;
    if (lang.active === false) continue;
    out[code] = lang;
  }
  return out;
}

export const PLATFORMS = ["tiktok", "instagram", "instagram_trial", "youtube_shorts", "pinterest"];

/** Which kind of post (cap bucket) an item is on a platform. */
export function kindFor(platform, format) {
  if (platform === "tiktok") return format === "carousel" ? "carousel" : "video";
  if (platform === "instagram") return format === "carousel" ? "carousel" : "reel";
  if (platform === "instagram_trial") return "trial_reel";
  if (platform === "youtube_shorts") return "short";
  if (platform === "pinterest") return "pin";
  throw new Error(`unknown platform ${platform}`);
}

export function accountKey(lang, platform) {
  return `${lang}/${platform}`;
}

/** Upload-Post profile username for a language. One profile holds all of a language's accounts. */
export function profileFor(pcfg, lang) {
  return lang.publish?.profile ?? `${pcfg.upload_post.profile_prefix}${lang.lang}`;
}

export function timezoneFor(pcfg, lang) {
  return lang.publish?.timezone ?? pcfg.schedule.timezone;
}

export function platformsFor(lang) {
  return lang.publish?.platforms ?? PLATFORMS;
}

export function startedOn(lang, platform) {
  const base = platform === "instagram_trial" ? "instagram" : platform;
  return lang.accounts?.[base]?.started_on ?? null;
}

// ---- time ----

function zoneOffsetMinutes(date, timeZone) {
  const parts = new Intl.DateTimeFormat("en-US", {
    timeZone, hourCycle: "h23", year: "numeric", month: "2-digit", day: "2-digit", hour: "2-digit", minute: "2-digit", second: "2-digit",
  }).formatToParts(date);
  const v = (t) => Number(parts.find((p) => p.type === t).value);
  const asUtc = Date.UTC(v("year"), v("month") - 1, v("day"), v("hour"), v("minute"), v("second"));
  return Math.round((asUtc - date.getTime()) / 60_000);
}

/** "YYYY-MM-DD" of an instant in a time zone. */
export function dayInZone(ms, timeZone) {
  const parts = new Intl.DateTimeFormat("en-CA", { timeZone, year: "numeric", month: "2-digit", day: "2-digit" }).formatToParts(new Date(ms));
  const get = (t) => parts.find((p) => p.type === t).value;
  return `${get("year")}-${get("month")}-${get("day")}`;
}

/** UTC ms of local wall time `day` + minutes-after-midnight in a time zone (DST-safe). */
export function localToUtc(day, minutes, timeZone) {
  const [y, m, d] = day.split("-").map(Number);
  const wall = Date.UTC(y, m - 1, d, 0, 0, 0) + minutes * 60_000;
  let guess = wall - zoneOffsetMinutes(new Date(wall), timeZone) * 60_000;
  guess = wall - zoneOffsetMinutes(new Date(guess), timeZone) * 60_000;
  return guess;
}

/** Minutes after local midnight of an instant. */
export function localMinutes(ms, timeZone) {
  const parts = new Intl.DateTimeFormat("en-US", { timeZone, hourCycle: "h23", hour: "2-digit", minute: "2-digit" }).formatToParts(new Date(ms));
  const v = (t) => Number(parts.find((p) => p.type === t).value);
  return v("hour") * 60 + v("minute");
}

export function hhmm(s) {
  const m = /^(\d{1,2}):(\d{2})$/.exec(s);
  if (!m) throw new Error(`bad time ${s}`);
  return Number(m[1]) * 60 + Number(m[2]);
}

export function fmtHhmm(min) {
  return `${String(Math.floor(min / 60)).padStart(2, "0")}:${String(min % 60).padStart(2, "0")}`;
}

export function addDays(day, n) {
  const d = new Date(`${day}T00:00:00Z`);
  d.setUTCDate(d.getUTCDate() + n);
  return d.toISOString().slice(0, 10);
}

export function daysBetween(a, b) {
  return Math.round((new Date(`${b}T00:00:00Z`) - new Date(`${a}T00:00:00Z`)) / 86_400_000);
}

/** ISO week "YYYY-Www" of a "YYYY-MM-DD" day. */
export function isoWeek(day) {
  const d = new Date(`${day}T00:00:00Z`);
  const dow = (d.getUTCDay() + 6) % 7; // Monday 0
  d.setUTCDate(d.getUTCDate() - dow + 3); // Thursday of this week
  const year = d.getUTCFullYear();
  const jan4 = new Date(Date.UTC(year, 0, 4));
  const week = 1 + Math.round(((d - jan4) / 86_400_000 - 3 + ((jan4.getUTCDay() + 6) % 7)) / 7);
  return `${year}-W${String(week).padStart(2, "0")}`;
}

/** Monday "YYYY-MM-DD" of an ISO week "YYYY-Www". */
export function weekStart(week) {
  const [y, w] = week.split("-W").map(Number);
  const jan4 = new Date(Date.UTC(y, 0, 4));
  const mon = new Date(jan4);
  mon.setUTCDate(jan4.getUTCDate() - ((jan4.getUTCDay() + 6) % 7) + (w - 1) * 7);
  return mon.toISOString().slice(0, 10);
}

export function iso(ms) {
  return new Date(ms).toISOString();
}

/** Small deterministic hash (FNV-1a, hex) for ids and jitter. */
export function hash(s) {
  let h = 0x811c9dc5;
  for (let i = 0; i < s.length; i++) {
    h ^= s.charCodeAt(i);
    h = Math.imul(h, 0x01000193) >>> 0;
  }
  return h.toString(16).padStart(8, "0");
}
