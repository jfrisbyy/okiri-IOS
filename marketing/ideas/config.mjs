// Config for the ideas package: the `ideas` section of marketing/config/pipeline.json,
// plus the per-language files in marketing/languages/<code>.json.
// Nothing here is language-specific; a language's optional `ideas` block overrides defaults.

import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

export const MARKETING_DIR = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");

export function loadPipelineConfig(file = path.join(MARKETING_DIR, "config", "pipeline.json")) {
  const all = JSON.parse(fs.readFileSync(file, "utf8"));
  if (!all.ideas) throw new Error(`${file} has no "ideas" section`);
  return all.ideas;
}

/** Reads every languages/<code>.json (or only `codes`). Returns {code: config}. */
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

/** "curated" (owner picks on the board) or "autopilot" (evergreen, low-risk auto-fill only). */
export function languageMode(cfg, lang) {
  const own = lang.ideas?.mode;
  if (own === "curated" || own === "autopilot") return own;
  return (cfg.curation.curated_languages ?? []).includes(lang.lang) ? "curated" : cfg.curation.default_mode;
}

/** Path relative to marketing/, with {lang} filled in. */
export function resolvePath(template, lang, base = MARKETING_DIR) {
  return path.resolve(base, template.replaceAll("{lang}", lang));
}

// ---- dates (everything is a posting day "YYYY-MM-DD" in the owner's time zone) ----

export function dayInZone(date, timeZone) {
  const parts = new Intl.DateTimeFormat("en-CA", { timeZone, year: "numeric", month: "2-digit", day: "2-digit" }).formatToParts(date);
  const get = (t) => parts.find((p) => p.type === t).value;
  return `${get("year")}-${get("month")}-${get("day")}`;
}

export function addDays(day, n) {
  const d = new Date(`${day}T00:00:00Z`);
  d.setUTCDate(d.getUTCDate() + n);
  return d.toISOString().slice(0, 10);
}

/** UTC instant of local midnight starting `day` in `timeZone`. */
export function dayStart(day, timeZone) {
  const guess = new Date(`${day}T00:00:00Z`);
  const offsetMin = zoneOffsetMinutes(guess, timeZone);
  return new Date(guess.getTime() - offsetMin * 60_000);
}

function zoneOffsetMinutes(date, timeZone) {
  const parts = new Intl.DateTimeFormat("en-US", {
    timeZone, hourCycle: "h23", year: "numeric", month: "2-digit", day: "2-digit", hour: "2-digit", minute: "2-digit", second: "2-digit",
  }).formatToParts(date);
  const v = (t) => Number(parts.find((p) => p.type === t).value);
  const asUtc = Date.UTC(v("year"), v("month") - 1, v("day"), v("hour"), v("minute"), v("second"));
  return Math.round((asUtc - date.getTime()) / 60_000);
}

export function daysBetween(a, b) {
  return Math.round((new Date(`${b}T00:00:00Z`) - new Date(`${a}T00:00:00Z`)) / 86_400_000);
}

/** Tomorrow's slots for one language, using plan section 10 and the new-account ramp. */
export function slotsFor(cfg, lang, day) {
  const s = cfg.slots;
  const full = s[s.basis];
  const started = lang.accounts?.tiktok?.started_on ?? lang.ideas?.accounts_started_on ?? null;
  if (!started || s.basis !== "tiktok_videos") return full;
  const age = daysBetween(started, day);
  if (age >= s.tiktok_ramp_days) return full;
  if (age <= 0) return s.tiktok_new_account_start_videos;
  const start = s.tiktok_new_account_start_videos;
  return Math.round(start + ((full - start) * age) / s.tiktok_ramp_days);
}
