// Discover article: a graded reader. One page holds every level (A1 → native) behind a level
// switch, a bilingual toggle shows the English under each sentence, every glossary word is
// tappable, each level has its narration slot, the short video is embedded, and it ends with
// a word list and a quiz.
import { esc } from "../../util.mjs";
import { audioSlot, figure, quiz, sentence, txt, videoEmbed, wordList } from "../components.mjs";
import { quizLd } from "../../seo.mjs";

export function render(page, ctx) {
  const b = page.body;
  const levels = ctx.cfg.levels;
  const byLevel = new Map((b.levels ?? []).map((l) => [l.level, l]));
  const written = levels.filter((l) => (byLevel.get(l)?.paragraphs ?? []).flat().length);
  const start = byLevel.has(b.default_level) ? b.default_level : written[0];
  const tabs = levels.map((l) => {
    const ok = written.includes(l);
    return `<button type="button" role="tab" class="lvl" data-level="${esc(l)}" aria-selected="${l === start}"${ok ? "" : ' disabled title="Not written yet"'}>${esc(l === "native" ? "Native" : l)}</button>`;
  }).join("");
  const bodies = written.map((l) => {
    const lv = byLevel.get(l);
    const paras = lv.paragraphs.map((p) => `<p>${p.map((s) => sentence(s, ctx)).join(" ")}</p>`).join("");
    return `<section class="level" data-level="${esc(l)}" role="tabpanel"${l === start ? "" : " hidden"} aria-label="Level ${esc(l)}">
<div class="level-head"><span class="badge">${esc(l === "native" ? "Native" : l)}</span>${lv.label_en ? `<span>${txt(lv.label_en)}</span>` : ""}${audioSlot(lv.audio, `Narration, level ${l}`)}</div>${paras}</section>`;
  }).join("");
  const main = `
<header class="hero">
  <p class="kicker">${esc(ctx.lang.name)} story · graded reader</p>
  <h1>${txt(page.title)}</h1>
  <p class="lede">${txt(b.summary_en ?? page.description)}</p>
</header>
${(b.images ?? []).slice(0, 1).map(figure).join("")}
<div class="reader-tools" role="toolbar" aria-label="Reading tools">
  <div class="levels" role="tablist" aria-label="Level">${tabs}</div>
  <label class="toggle"><input type="checkbox" data-bilingual> Show English</label>
</div>
<p class="hint">Tap any <span class="w demo">underlined</span> word for its meaning.</p>
<article class="reader">${bodies || '<p class="ph">No level written yet.</p>'}</article>
${videoEmbed(page.video, { title: page.title })}
${(b.images ?? []).slice(1).map(figure).join("")}
${wordList(b.words, ctx, "Words from this story")}
${quiz(b.quiz, ctx, "Did you follow the story?")}`;
  const ld = [{ "@type": "Article", educationalLevel: written.join(", "), learningResourceType: "Graded reader", inLanguage: [ctx.lang.lang, "en"] }];
  if (b.quiz?.length) ld.push(quizLd(page, b.quiz, ctx));
  return { main, ld };
}
