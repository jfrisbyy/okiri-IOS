// One daily issue per language list, built only from site pages that passed the site gate
// (status published), so the email adds no new target-language text. The phrase of the day
// comes from the day's "ways to say", word or grammar page; the issue also links the day's
// story, game and one more page. Shape: contracts/newsletter-issue.schema.json.
import { langSlug } from "../../site/lib/config.mjs";
import { headlinePhrase } from "../../site/lib/cards.mjs";
import { pageUrl } from "../../site/lib/model.mjs";
import { hash, stripMarks } from "../../site/lib/util.mjs";

const clean = (s) => stripMarks(String(s ?? "")).trim();
const PHRASE_TYPES = ["ways", "word", "grammar", "clip", "scenario"];

function pick(list, day, salt) {
  if (!list.length) return null;
  return [...list].sort((a, b) => hash(`${day}|${salt}|${a.id}`).localeCompare(hash(`${day}|${salt}|${b.id}`)))[0];
}

/**
 * buildIssue({cfg, lang, day, pages, base, includeUnpublished}) → issue or null (nothing gated to send)
 * Pages published on `day` are preferred; otherwise the most recent ones (evergreen pages are fine).
 */
export function buildIssue({ cfg, lang, day, pages, base, includeUnpublished = false }) {
  const site = cfg.site;
  const ok = pages.filter((p) => p.lang === lang.lang && (includeUnpublished || (p.status === "published" && (p.published_on ?? "") <= day)));
  const fresh = (types) => {
    const xs = ok.filter((p) => types.includes(p.type));
    const todays = xs.filter((p) => p.published_on === day);
    return todays.length ? todays : xs;
  };
  const phrasePage = pick(fresh(PHRASE_TYPES).filter((p) => headlinePhrase(p)), day, "phrase");
  if (!phrasePage) return null;
  const phrase = headlinePhrase(phrasePage);
  const utm = (u, content) => `${base}${u}?utm_source=newsletter&utm_medium=email&utm_campaign=${encodeURIComponent(`${lang.lang}-newsletter-${day}`)}&utm_content=${encodeURIComponent(content)}`;
  const story = pick(fresh(["discover"]), day, "story");
  const game = ok.find((p) => p.type === "game" && p.body?.day === day);
  const extra = pick(fresh(["scenario", "clip", "culture", "quiz", "word", "grammar"]).filter((p) => p.id !== phrasePage.id), day, "extra");
  const example = phrasePage.type === "ways" ? phrasePage.body.ways?.find((w) => w.t === phrase.t)?.example : null;
  const sections = [];
  if (story) sections.push({ kind: "story", title: clean(story.title), text_en: clean(story.body?.summary_en ?? story.description), url: utm(pageUrl(site, lang, story), "story"), page: story.id });
  if (game) sections.push({ kind: "game", title: `Today's ${lang.name} word game`, text_en: `Clue: ${clean(game.body.hint_en)}. Six tries, and a grid to share.`, url: utm(pageUrl(site, lang, game), "game"), page: game.id });
  if (extra) sections.push({ kind: extra.type, title: clean(extra.title), text_en: clean(extra.description), url: utm(pageUrl(site, lang, extra), extra.type), page: extra.id });
  const subjectMax = cfg.newsletter.subject_max ?? 70;
  let subject = `${clean(phrase.t)}: ${clean(phrase.en ?? phrasePage.title)}`;
  if (subject.length > subjectMax) subject = `${lang.name} phrase of the day: ${clean(phrase.t)}`;
  if (subject.length > subjectMax) subject = `${subject.slice(0, subjectMax - 1).trimEnd()}…`;
  const pre = `${clean(phrasePage.title)}${game ? " · plus today's word game" : ""}`;
  return {
    id: `${lang.lang}-${day}`, lang: lang.lang, lang_name: lang.name, day, list: lang.newsletter?.list ?? lang.lang,
    subject, preheader: pre.length > (cfg.newsletter.preheader_max ?? 110) ? `${pre.slice(0, (cfg.newsletter.preheader_max ?? 110) - 1)}…` : pre,
    phrase: { t: clean(phrase.t), en: clean(phrase.en ?? ""), register: phrasePage.type === "ways" ? phrasePage.body.ways?.find((w) => w.t === phrase.t)?.register ?? null : null, example: example ? { t: clean(example.t), en: clean(example.en) } : null, url: utm(pageUrl(site, lang, phrasePage), "phrase"), page: phrasePage.id, title: clean(phrasePage.title) },
    sections,
    cta: { text: `Learn ${lang.name} on ${site.brand}`, url: `${base}/go/${lang.lang}-newsletter/?from=${encodeURIComponent(`issue-${day}`)}` },
    site: `${base}/${langSlug(lang)}/`,
    pages: [phrasePage.id, ...sections.map((s) => s.page)],
  };
}
