// Shared test helpers: temp dirs, the fixture languages (fr + a second config, es), config
// overrides, copies of the seed pages, and scripted language reviewers (no subprocess, no API).
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { loadConfig, loadLanguages } from "../lib/config.mjs";
import { loadPages, savePage } from "../lib/model.mjs";

export const HERE = path.dirname(fileURLToPath(import.meta.url));
export const FIXTURES = path.join(HERE, "fixtures");
export const SEEDS = path.resolve(HERE, "..", "pages");

export function tmp(prefix = "okiri-site-") {
  return fs.mkdtempSync(path.join(os.tmpdir(), prefix));
}

export function langs(codes = null) {
  return loadLanguages(path.join(FIXTURES, "languages"), codes);
}

export function cfg(overrides) {
  return loadConfig({ overrides });
}

/** Copies the seed pages of `lang` (or the es fixtures) into a temp dir; `edit(page)` may change each. */
export function copyPages(lang, edit = null) {
  const dir = tmp(`okiri-pages-${lang}-`);
  const src = lang === "es" ? path.join(FIXTURES, "pages", "es") : path.join(SEEDS, lang);
  for (const p of loadPages(src)) savePage(dir, edit ? edit(p) ?? p : p);
  return dir;
}

export function seeds(lang = "fr") {
  return loadPages(path.join(SEEDS, lang));
}

/** Scripted bridge results: both reviewers pass/fail, live or not. */
export function runner({ verdicts = ["pass", "pass"], live = true, topics = [] } = {}) {
  const seen = [];
  const fn = (bundle, mode) => {
    seen.push(bundle);
    return { mode: live ? "live" : "mock", live, verdict: verdicts.every((v) => v === "pass") ? "pass" : "fail", topics, reviews: verdicts.map((v, i) => ({ reviewer: "ab"[i], verdict: v, live, issues: v === "pass" ? [] : [{ where: "page:body", text: "x", problem: "scripted fail", fix: "-" }] })) };
  };
  fn.seen = seen;
  return fn;
}

/**
 * A page that meets every minimum for its type, built only from reviewed French already in
 * content/fr (test fixture: lines are reused, not invented).
 */
export function fullWaysPage(id = "fr-ways-test-full") {
  const ex = [
    ["On va au ciné.", "We're going to the movies."], ["Nous allons au cinéma.", "We are going to the cinema."], ["On y va ?", "Shall we go?"],
    ["On se voit demain ?", "See you tomorrow?"], ["J'ai pas que ça à faire !", "I've got better things to do!"],
  ];
  return {
    id, lang: "fr", type: "ways", slug: "test-full-ways", status: "draft", title: "Test: a complete ways page built from reviewed lines",
    description: "A test fixture that meets every minimum, made only of reviewed French lines.", updated: "2026-12-08", published_on: null,
    review: ["content/fr/04-phrase/REVIEW.md", "content/fr/04-phrase/script.json", "content/fr/07-viral-en/REVIEW.md", "content/fr/07-viral-en/script.json"],
    body: {
      answer_en: "use on in conversation.", intro_en: "This fixture exists so the tests can see a page that passes every quality threshold without inventing any French at all. ".repeat(3),
      ways: ex.map(([t, en], i) => ({ t, en, register: ["casual", "formal", "casual", "neutral", "slang"][i], audio: null, note_en: "Reviewed in the video's accuracy pass, reused here as a test fixture with a longer note so the page has real substance for readers.", example: { t: ex[(i + 1) % 5][0], en: ex[(i + 1) % 5][1] } })),
      mistakes: [{ wrong: "Personne n'a le temps pour ça", right: "J'ai pas que ça à faire !", why_en: "Word for word it is correct but sounds like a subtitle." }, { wrong: "Nous allons au cinéma.", right: "On va au ciné.", why_en: "Correct, but careful; in conversation people use on." }],
      faq: [{ q_en: "Is nous wrong?", a_en: "No, it survives in writing and formal speech." }, { q_en: "Which verb form goes with on?", a_en: "The il/elle form." }],
    },
  };
}
