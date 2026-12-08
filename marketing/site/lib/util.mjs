// Small shared helpers: HTML escaping, slugs, hashing, text normalisation. Nothing language-specific.
import crypto from "node:crypto";
import fs from "node:fs";
import path from "node:path";

export function esc(s) {
  return String(s ?? "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c]);
}

/** Escapes, then turns **marked** spans into <mark>. Used for reviewed text that carries emphasis. */
export function marks(s) {
  return esc(s).replace(/\*\*(.+?)\*\*/g, '<mark>$1</mark>');
}

export function stripMarks(s) {
  return String(s ?? "").replace(/\*\*/g, "");
}

export function slugify(s) {
  return String(s ?? "")
    .normalize("NFD").replace(/\p{M}+/gu, "")
    .toLowerCase().replace(/['’]/g, "").replace(/[^a-z0-9]+/g, "-").replace(/^-+|-+$/g, "").slice(0, 80);
}

export function hash(s, n = 12) {
  return crypto.createHash("sha256").update(String(s)).digest("hex").slice(0, n);
}

/** Lower case, accents removed, apostrophes unified, words only. Same idea as checks.common.norm_words. */
export function normWords(s) {
  return (String(s ?? "").toLowerCase().replace(/’/g, "'").normalize("NFD").replace(/\p{M}+/gu, "")
    .match(/[\p{L}\p{N}']+/gu) ?? []).join(" ");
}

export function wordCount(s) {
  return (String(s ?? "").match(/[\p{L}\p{N}][\p{L}\p{N}'’-]*/gu) ?? []).length;
}

export function readJson(file, fallback = undefined) {
  if (!fs.existsSync(file)) {
    if (fallback !== undefined) return fallback;
    throw new Error(`missing ${file}`);
  }
  return JSON.parse(fs.readFileSync(file, "utf8"));
}

export function writeFile(file, data) {
  fs.mkdirSync(path.dirname(file), { recursive: true });
  fs.writeFileSync(file, data);
}

export function jsonAttr(obj) {
  return esc(JSON.stringify(obj));
}

export function addDays(day, n) {
  const d = new Date(`${day}T00:00:00Z`);
  d.setUTCDate(d.getUTCDate() + n);
  return d.toISOString().slice(0, 10);
}

export function daysBetween(a, b) {
  return Math.round((Date.parse(`${b}T00:00:00Z`) - Date.parse(`${a}T00:00:00Z`)) / 86400000);
}

/** ISO weekday 1 (Mon) .. 7 (Sun) and ISO week number of a YYYY-MM-DD day. */
export function isoWeekday(day) {
  const d = new Date(`${day}T00:00:00Z`).getUTCDay();
  return d === 0 ? 7 : d;
}

export function isoWeek(day) {
  const d = new Date(`${day}T00:00:00Z`);
  d.setUTCDate(d.getUTCDate() + 4 - isoWeekday(day));
  const yearStart = new Date(Date.UTC(d.getUTCFullYear(), 0, 1));
  return Math.ceil(((d - yearStart) / 86400000 + 1) / 7);
}

export function today() {
  return new Date().toISOString().slice(0, 10);
}

/** Walks every string in a value, with a dotted path. */
export function* walkStrings(v, at = "") {
  if (typeof v === "string") yield [at, v];
  else if (Array.isArray(v)) for (let i = 0; i < v.length; i++) yield* walkStrings(v[i], `${at}[${i}]`);
  else if (v && typeof v === "object") for (const [k, x] of Object.entries(v)) yield* walkStrings(x, at ? `${at}.${k}` : k);
}
