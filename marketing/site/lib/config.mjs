// Config for the site package: the "site" section of marketing/config/pipeline.json, the
// checks section's shared sensitivity list (read only), and languages/<code>.json.
// Everything is per target language; nothing here names a language.
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { slugify } from "./util.mjs";

export const SITE_DIR = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
export const MARKETING_DIR = path.resolve(SITE_DIR, "..");

export function loadAll(file = path.join(MARKETING_DIR, "config", "pipeline.json")) {
  return JSON.parse(fs.readFileSync(file, "utf8"));
}

/** {site, newsletter, sensitivity} with optional deep overrides (tests). */
export function loadConfig({ file, overrides } = {}) {
  const all = loadAll(file);
  if (!all.site) throw new Error("pipeline.json has no \"site\" section");
  const cfg = { site: structuredClone(all.site), newsletter: structuredClone(all.newsletter ?? {}), sensitivity: structuredClone(all.checks?.sensitivity ?? { never_auto: [], block: [], keywords: {} }) };
  if (overrides) deepMerge(cfg, overrides);
  return cfg;
}

export function deepMerge(into, from) {
  for (const [k, v] of Object.entries(from)) {
    if (v && typeof v === "object" && !Array.isArray(v) && into[k] && typeof into[k] === "object" && !Array.isArray(into[k])) deepMerge(into[k], v);
    else into[k] = v;
  }
  return into;
}

/** languages/<code>.json, skipping `active: false`. Returns {code: lang}. */
export function loadLanguages(dir = path.join(MARKETING_DIR, "languages"), codes = null) {
  const out = {};
  for (const name of fs.readdirSync(dir).sort()) {
    if (!name.endsWith(".json")) continue;
    const lang = JSON.parse(fs.readFileSync(path.join(dir, name), "utf8"));
    const code = lang.lang ?? name.replace(/\.json$/, "");
    if (codes && !codes.includes(code)) continue;
    if (lang.active === false) continue;
    out[code] = { ...lang, lang: code };
  }
  return out;
}

/** Folder name on the site: languages/<code>.json site.slug, else the English name ("french"). */
export function langSlug(lang) {
  return lang.site?.slug ?? slugify(lang.name ?? lang.lang);
}

export function baseUrl(site, { env = process.env, flag } = {}) {
  const u = flag || env[site.base_url_env] || site.base_url;
  return String(u).replace(/\/+$/, "");
}

/** Absolute path under marketing/, with {lang} filled in. */
export function resolvePath(template, lang = "", base = MARKETING_DIR) {
  return path.resolve(base, template.replaceAll("{lang}", lang));
}

export const PAGE_TYPES = ["discover", "ways", "word", "scenario", "clip", "grammar", "culture", "game", "quiz", "teacher", "data"];
