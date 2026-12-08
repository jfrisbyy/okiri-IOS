// Small text helpers shared by the picker and the checker: normalisation, keyword and pattern
// matching, and the near-duplicate measures used by the no-reuse rule.

const NONWORD = /[^\p{L}\p{N}]+/gu;

/** Lower-case, accents and emoji removed, punctuation to spaces, single spaces. */
export function normText(s) {
  return String(s ?? "")
    .normalize("NFKD")
    .replace(/\p{M}+/gu, "")
    .toLowerCase()
    .replace(/[’‘`]/g, "'")
    .replace(/'/g, "")
    .replace(NONWORD, " ")
    .trim();
}

function escapeRe(s) {
  return s.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
}

const cache = new Map();
function re(src, flags) {
  const k = `${flags}/${src}`;
  if (!cache.has(k)) cache.set(k, new RegExp(src, flags));
  return cache.get(k);
}

/** A config entry is a regex when it has a backslash or regex syntax; otherwise a plain phrase. */
function isPattern(entry) {
  return /[\\[\](){}^$|?*+]/.test(entry);
}

/** Whole-word (or whole-phrase) match, case-insensitive. Patterns are used as given. */
export function matchWord(text, entry) {
  const t = String(text ?? "");
  if (isPattern(entry)) return re(entry, "iu").test(t);
  return re(`(^|[^\\p{L}\\p{N}])${escapeRe(entry)}($|[^\\p{L}\\p{N}])`, "iu").test(t);
}

/** Match at a word start only (so "humiliat" finds "humiliating", "day " finds "day 100" but not "today"). */
export function matchPrefix(text, entry) {
  const t = String(text ?? "");
  if (isPattern(entry)) return re(entry, "iu").test(t);
  return re(`(^|[^\\p{L}\\p{N}])${escapeRe(entry)}`, "iu").test(t);
}

/** The entries of `list` that match `text` (first `max`). */
export function hits(text, list, { prefix = false, max = Infinity } = {}) {
  const out = [];
  for (const e of list ?? []) {
    if ((prefix ? matchPrefix : matchWord)(text, e)) out.push(e);
    if (out.length >= max) break;
  }
  return out;
}

/** The first entry of `list` that matches, with the words it matched: {entry, match} or null. */
export function firstMatch(text, list, { prefix = false } = {}) {
  const t = String(text ?? "");
  for (const e of list ?? []) {
    const r = isPattern(e) ? re(e, "iu") : prefix ? re(`(^|[^\\p{L}\\p{N}])${escapeRe(e)}`, "iu") : re(`(^|[^\\p{L}\\p{N}])${escapeRe(e)}($|[^\\p{L}\\p{N}])`, "iu");
    const m = r.exec(t);
    if (m) return { entry: e, match: m[0].trim() };
  }
  return null;
}

export function removePhrases(text, phrases) {
  let t = String(text ?? "");
  for (const p of phrases ?? []) t = t.replace(re(escapeRe(p), "giu"), " ");
  return t;
}

function trigrams(s) {
  const t = ` ${s} `;
  const out = new Map();
  for (let i = 0; i < t.length - 2; i++) {
    const g = t.slice(i, i + 3);
    out.set(g, (out.get(g) ?? 0) + 1);
  }
  return out;
}

/** Dice coefficient over character trigrams of the normalised texts (0..1). */
export function trigramDice(a, b) {
  const x = trigrams(normText(a));
  const y = trigrams(normText(b));
  let inter = 0;
  let nx = 0;
  let ny = 0;
  for (const v of x.values()) nx += v;
  for (const v of y.values()) ny += v;
  for (const [g, v] of x) inter += Math.min(v, y.get(g) ?? 0);
  return nx + ny === 0 ? 0 : (2 * inter) / (nx + ny);
}

/** Jaccard over word sets of the normalised texts (0..1). */
export function wordJaccard(a, b) {
  const x = new Set(normText(a).split(" ").filter(Boolean));
  const y = new Set(normText(b).split(" ").filter(Boolean));
  if (!x.size && !y.size) return 0;
  let inter = 0;
  for (const w of x) if (y.has(w)) inter += 1;
  return inter / (x.size + y.size - inter);
}

/** Exact (after normalisation) or near duplicate, per config engage.checker.near_duplicate. */
export function sameLine(a, b, nd) {
  const na = normText(a);
  const nb = normText(b);
  if (!na || !nb) return null;
  if (na === nb) return "exact";
  const words = Math.min(na.split(" ").length, nb.split(" ").length);
  if (trigramDice(na, nb) >= nd.trigram_dice) return "near";
  if (words >= nd.min_words && wordJaccard(na, nb) >= nd.word_jaccard) return "near";
  return null;
}

/** Characters as people count them (code points; emoji with modifiers may count more). */
export function charCount(s) {
  return [...String(s ?? "")].length;
}

const EMOJI = /\p{Extended_Pictographic}/gu;
export function emojiCount(s) {
  return (String(s ?? "").match(EMOJI) ?? []).length;
}

/** Letters outside plain ASCII (accents, other scripts): a sign the line is not English-only. */
export function hasNonAsciiLetters(s) {
  return /[^\x00-\x7F]/.test(String(s ?? "").replace(EMOJI, "").replace(/[‍️\u{1F3FB}-\u{1F3FF}’‘“”…—–]/gu, "")) && /\p{L}/u.test(String(s ?? "").replace(/[\x00-\x7F]/g, ""));
}
