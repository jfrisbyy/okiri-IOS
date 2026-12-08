// "How do you say…?" loop: search-log events (endpoint /api/search-log) are imported into the
// store collection site/questions, one doc per language + normalised query, with counts and the
// page that answers it. Unanswered questions become the next day's page topics; answered ones
// are added to that page's `questions` so search finds it next time.
import { normQuery, rank } from "../static/search-core.js";
import { hash } from "./util.mjs";

export function questionId(lang, q) {
  return `${lang}-${hash(normQuery(q), 10)}`;
}

/** events: [{q, lang, matched, at}] → upserts into store "questions". Returns the touched docs. */
export async function importSearchLog(store, events, { minLen = 2, maxLen = 120 } = {}) {
  const touched = new Map();
  for (const e of events) {
    const q = normQuery(e.q ?? "");
    if (!e.lang || q.length < minLen || q.length > maxLen) continue;
    const id = questionId(e.lang, q);
    const doc = touched.get(id) ?? (await store.get("questions", id)) ?? { id, lang: e.lang, q, count: 0, first_seen: e.at ?? null, last_seen: null, answered_by: null };
    doc.count++;
    doc.last_seen = e.at ?? doc.last_seen;
    if (e.matched) doc.answered_by = e.matched;
    touched.set(id, doc);
  }
  if (touched.size) await store.putMany("questions", [...touched.values()]);
  return [...touched.values()];
}

/** Re-matches open questions against the current pages (a new page may answer old questions). */
export async function rematch(store, lang, entries, { threshold, stop = [] }) {
  const open = (await store.all("questions")).filter((d) => d.lang === lang && !d.answered_by);
  const changed = [];
  for (const d of open) {
    const best = rank(d.q, entries, { stop })[0];
    if (best && best.score >= threshold) changed.push({ ...d, answered_by: best.entry.url });
  }
  if (changed.length) await store.putMany("questions", changed);
  return changed;
}

export async function unanswered(store, lang, { min = 1, limit = 20 } = {}) {
  return (await store.all("questions")).filter((d) => d.lang === lang && !d.answered_by && d.count >= min).sort((a, b) => b.count - a.count || a.q.localeCompare(b.q)).slice(0, limit);
}
