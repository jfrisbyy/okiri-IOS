// The page model: one JSON file per page (contracts/site-page.schema.json), one renderer per type.
//
// Text convention (shared by every type, so the language gate and the renderers need no
// per-language code): a key named in TARGET_KEYS holds target-language text; `en` and keys
// ending in `_en` hold English; glossary keys are target-language tokens. Placeholder text
// starts with the configured marker ("[PLACEHOLDER]") and can never pass the quality gate.
import path from "node:path";
import fs from "node:fs";
import { PAGE_TYPES, langSlug } from "./config.mjs";
import { walkStrings, wordCount } from "./util.mjs";

export const TARGET_KEYS = new Set(["t", "term", "answer", "wrong", "right", "textbook", "real", "name"]);

function lastKey(p) {
  return p.split(".").pop().replace(/\[\d+\]/g, "");
}

export function isTargetPath(p) {
  return TARGET_KEYS.has(lastKey(p));
}

export function isEnglishPath(p) {
  const last = lastKey(p);
  return last === "en" || last.endsWith("_en") || ["title", "description", "label", "heading", "q", "kicker"].includes(last);
}

/** Every text the language reviewers must see: [{text, lang: "target"|"en", where}]. */
export function pageTexts(page) {
  const out = [];
  for (const [p, s] of walkStrings({ body: page.body ?? {}, video: page.video ?? {} })) {
    if (!s.trim()) continue;
    if (isTargetPath(p)) out.push({ text: s, lang: "target", where: `page:${p}` });
    else if (isEnglishPath(p)) out.push({ text: s, lang: "en", where: `page:${p}` });
  }
  for (const [k, g] of Object.entries(page.glossary ?? {})) {
    out.push({ text: k, lang: "target", where: `page:glossary.${k}` });
    if (g?.lemma) out.push({ text: g.lemma, lang: "target", where: `page:glossary.${k}.lemma` });
    if (g?.en) out.push({ text: g.en, lang: "en", where: `page:glossary.${k}.en` });
  }
  for (const k of ["title", "description"]) if (page[k]) out.push({ text: page[k], lang: "en", where: `page:${k}` });
  return out;
}

/** English claims about usage, origin or facts (what a reviewer must be able to defend). */
export function pageClaims(page) {
  const claimKeys = /^(note_en|why_en|origin_en|rule_en|explain_en|watch_out_en|body_en|method_en)$/;
  const out = [];
  for (const [p, s] of walkStrings(page.body ?? {})) {
    const last = p.replace(/\[\d+\]/g, "").split(".").pop();
    if (claimKeys.test(last) && s.trim()) out.push(s);
  }
  return out;
}

export function allStrings(page) {
  return [...walkStrings({ t: page.title, d: page.description, b: page.body, g: page.glossary ?? {}, v: page.video ?? {} })].map(([, s]) => s);
}

export function visibleWords(page) {
  const keys = Object.keys(page.glossary ?? {}).length;
  return allStrings(page).reduce((n, s) => n + wordCount(s), 0) - keys;
}

const len = (a) => (Array.isArray(a) ? a.length : 0);

/** Substance numbers per type, compared against config site.quality.types. */
export function metrics(page) {
  const b = page.body ?? {};
  const m = { words: visibleWords(page) };
  switch (page.type) {
    case "discover": {
      const lv = (b.levels ?? []).filter((l) => (l.paragraphs ?? []).flat().length > 0);
      m.levels = lv.length;
      m.min_sentences_per_level = lv.length ? Math.min(...lv.map((l) => l.paragraphs.flat().length)) : 0;
      m.word_list = len(b.words);
      m.quiz = len(b.quiz);
      m.image_credit = (b.images ?? []).length > 0 && (b.images ?? []).every((i) => i.credit && i.license);
      m.audio = lv.some((l) => l.audio?.src);
      break;
    }
    case "ways":
      m.ways = len(b.ways);
      m.registers = new Set((b.ways ?? []).map((w) => w.register).filter(Boolean)).size;
      m.mistakes = len(b.mistakes);
      m.faq = len(b.faq);
      m.examples_ok = (b.ways ?? []).every((w) => w.example?.t);
      m.audio = (b.ways ?? []).some((w) => w.audio?.src);
      break;
    case "word":
      m.senses = len(b.senses);
      m.examples = (b.senses ?? []).reduce((n, s) => n + len(s.examples), 0) + len(b.idioms);
      m.quiz = len(b.quiz);
      break;
    case "scenario":
      m.dialogue = len(b.dialogue);
      m.phrases = len(b.phrases);
      m.quiz = len(b.quiz);
      m.audio = (b.dialogue ?? []).some((d) => d.audio?.src);
      break;
    case "clip":
      m.lines = len(b.lines);
      m.notes = (b.lines ?? []).filter((l) => l.note_en).length;
      m.video = Boolean(page.video?.id || page.video?.src);
      break;
    case "grammar":
      m.pairs = len(b.pairs);
      m.examples = len(b.examples);
      m.quiz = len(b.quiz);
      break;
    case "culture":
      m.sections = len(b.sections);
      m.examples = (b.sections ?? []).reduce((n, s) => n + len(s.examples), 0);
      m.sources = len(page.sources);
      break;
    case "game":
      m.answer_len = graphemes(b.answer ?? "").length;
      m.hint = Boolean(b.hint_en);
      break;
    case "quiz":
      m.kind = b.kind;
      m.questions = len(b.questions);
      m.results = Object.keys(b.results ?? {}).length;
      m.cognates = len(b.words);
      m.clips = len(b.clips);
      m.names = len(b.names);
      break;
    case "teacher":
      m.vocab = len(b.vocab);
      m.exercises = len(b.exercises);
      m.min_items = (b.exercises ?? []).length ? Math.min(...b.exercises.map((e) => len(e.items))) : 0;
      break;
    case "data":
      m.stats = len(b.stats);
      m.sources = len(page.sources);
      break;
    default:
      throw new Error(`unknown page type ${page.type}`);
  }
  return m;
}

export function graphemes(s) {
  return [...new Intl.Segmenter(undefined, { granularity: "grapheme" }).segment(String(s))].map((x) => x.segment);
}

// ---------------------------------------------------------------- urls and loading

export function sectionPath(cfgSite, type) {
  return cfgSite.page_types[type]?.path ?? type;
}

/** Root-relative URL of a page: /<language>/<section>/<slug>/ (daily games use their day). */
export function pageUrl(cfgSite, lang, page) {
  const s = langSlug(lang);
  if (page.type === "game") return `/${s}/${sectionPath(cfgSite, "game")}/${page.body?.day ?? page.slug}/`;
  return `/${s}/${sectionPath(cfgSite, page.type)}/${page.slug}/`;
}

export function validatePage(page) {
  const errs = [];
  for (const k of ["id", "lang", "type", "slug", "title", "description", "status", "body"]) if (page[k] == null || page[k] === "") errs.push(`missing ${k}`);
  if (page.type && !PAGE_TYPES.includes(page.type)) errs.push(`unknown type ${page.type}`);
  if (page.slug && !/^[a-z0-9][a-z0-9-]*$/.test(page.slug)) errs.push(`bad slug ${page.slug}`);
  if (page.status && !["seed", "draft", "review", "published", "retired"].includes(page.status)) errs.push(`bad status ${page.status}`);
  if (page.type === "game" && !/^\d{4}-\d{2}-\d{2}$/.test(page.body?.day ?? "")) errs.push("game needs body.day YYYY-MM-DD");
  return errs;
}

/** Reads <dir>/*.json. Invalid files throw with the file name, so a bad draft never builds silently. */
export function loadPages(dir) {
  if (!fs.existsSync(dir)) return [];
  const pages = [];
  for (const f of fs.readdirSync(dir).filter((n) => n.endsWith(".json")).sort()) {
    const page = JSON.parse(fs.readFileSync(path.join(dir, f), "utf8"));
    const errs = validatePage(page);
    if (errs.length) throw new Error(`${path.join(dir, f)}: ${errs.join("; ")}`);
    page._file = path.join(dir, f);
    pages.push(page);
  }
  return pages;
}

export function savePage(dir, page) {
  const { _file, ...clean } = page;
  fs.mkdirSync(dir, { recursive: true });
  const file = path.join(dir, `${page.id}.json`);
  fs.writeFileSync(file, JSON.stringify(clean, null, 1) + "\n");
  return file;
}
