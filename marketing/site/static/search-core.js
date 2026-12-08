// "How do you say…?" matching, shared by the browser (search page) and Node (tests, the
// questions report). Pure functions, no language-specific word lists in code: the stop words
// are the English question frame, plus the language's own name, passed in.
const FRAME = ["how", "do", "you", "i", "we", "say", "said", "saying", "in", "the", "a", "an", "to", "what", "is", "does", "mean", "meaning", "of", "word", "for", "translate", "translation", "english", "s", "it", "and", "or", "can", "way", "ways"];

export function normQuery(s) {
  return String(s ?? "").toLowerCase().replace(/[’`]/g, "'").normalize("NFD").replace(/\p{M}+/gu, "")
    .replace(/[^\p{L}\p{N}' ]+/gu, " ").replace(/\s+/g, " ").trim();
}

export function tokens(s, extraStop = []) {
  const stop = new Set([...FRAME, ...extraStop.map((x) => normQuery(x))]);
  return normQuery(s).split(" ").map((w) => w.replace(/^'+|'+$/g, "")).filter((w) => w && !stop.has(w));
}

/** entries: [{url, title, keys: [strings]}]. Returns [{entry, score}] best first. */
export function rank(query, entries, { stop = [] } = {}) {
  const q = new Set(tokens(query, stop));
  if (!q.size) return [];
  const out = [];
  for (const e of entries) {
    let best = 0;
    for (const k of [e.title, ...(e.keys ?? [])]) {
      const t = new Set(tokens(k, stop));
      if (!t.size) continue;
      let inter = 0;
      for (const w of q) if (t.has(w)) inter++;
      const s = inter / (q.size + t.size - inter);
      const cover = inter / q.size;
      best = Math.max(best, 0.5 * s + 0.5 * cover * (inter ? 1 : 0));
    }
    if (best > 0) out.push({ entry: e, score: Math.round(best * 1000) / 1000 });
  }
  return out.sort((a, b) => b.score - a.score);
}
