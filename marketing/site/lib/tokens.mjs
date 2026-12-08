// Tap-a-word: wraps the words of a target-language sentence that the page's precomputed
// glossary explains in buttons. No live API. Word boundaries come from Intl.Segmenter for the
// page's language, so the same code works for any language; multi-word glossary entries
// ("poser un lapin") are matched longest-first.
import { esc } from "./util.mjs";

const norm = (s) => String(s).toLowerCase().replace(/’/g, "'").replace(/\s+/g, " ").trim().normalize("NFC");

export function glossaryIndex(glossary = {}) {
  const map = new Map();
  let maxWords = 1;
  for (const key of Object.keys(glossary)) {
    const k = norm(key);
    map.set(k, key);
    maxWords = Math.max(maxWords, k.split(" ").length);
  }
  return { map, maxWords };
}

export function segmentWords(text, lang) {
  const seg = new Intl.Segmenter(lang, { granularity: "word" });
  return [...seg.segment(text)].filter((s) => s.isWordLike).map((s) => ({ start: s.index, end: s.index + s.segment.length }));
}

/** Returns [{start, end, key}] glossary hits, non-overlapping, longest match first. */
export function findHits(text, glossary, lang) {
  const { map, maxWords } = glossaryIndex(glossary);
  if (!map.size) return [];
  const words = segmentWords(text, lang);
  const hits = [];
  for (let i = 0; i < words.length; ) {
    let hit = null;
    for (let n = Math.min(maxWords + 2, words.length - i); n >= 1 && !hit; n--) {
      const start = words[i].start, end = words[i + n - 1].end;
      const key = map.get(norm(text.slice(start, end)));
      if (key) hit = { start, end, key, n };
    }
    if (hit) {
      hits.push(hit);
      i += hit.n;
    } else i++;
  }
  return hits;
}

/** HTML for one sentence: escaped text with glossary hits as <button class="w">. */
export function tapHtml(text, glossary, lang) {
  const hits = findHits(text, glossary, lang);
  let out = "", at = 0;
  for (const h of hits) {
    out += esc(text.slice(at, h.start));
    out += `<button type="button" class="w" data-k="${esc(h.key)}">${esc(text.slice(h.start, h.end))}</button>`;
    at = h.end;
  }
  return out + esc(text.slice(at));
}
