// Word or slang deep dive: every use of one core word (or an idiom with its origin), with
// examples per sense, related idioms, a quick quiz. schema.org DefinedTerm.
import { esc } from "../../util.mjs";
import { audioSlot, quiz, sentence, target, txt, videoEmbed } from "../components.mjs";
import { quizLd } from "../../seo.mjs";

export function render(page, ctx) {
  const b = page.body;
  const senses = (b.senses ?? []).map((s, i) => `<section class="card sense"><h2><span class="num">${i + 1}</span> ${txt(s.meaning_en)}</h2>${s.note_en ? `<p class="note">${txt(s.note_en)}</p>` : ""}<ul class="examples">${(s.examples ?? []).map((e) => `<li>${sentence(e, ctx)}</li>`).join("")}</ul></section>`).join("");
  const idioms = (b.idioms ?? []).length ? `<section class="card"><h2>Expressions with it</h2><ul class="examples">${b.idioms.map((e) => `<li>${sentence(e, ctx)}${e.note_en ? `<small class="note">${txt(e.note_en)}</small>` : ""}</li>`).join("")}</ul></section>` : "";
  const main = `
<header class="hero">
  <p class="kicker">${esc(ctx.lang.name)} word deep dive${b.pos ? ` · ${esc(b.pos)}` : ""}</p>
  <h1>${txt(page.title)}</h1>
  <p class="term-line"><span class="term">${target(b.term, ctx)}</span> ${audioSlot(b.audio, "Pronunciation")}</p>
  <p class="answer"><strong>In short:</strong> ${txt(b.gloss_en ?? "")}</p>
</header>
${senses}
${idioms}
${b.origin_en ? `<section class="card origin"><h2>Where it comes from</h2><p>${txt(b.origin_en)}</p></section>` : ""}
${videoEmbed(page.video, { title: page.title })}
${quiz(b.quiz, ctx)}`;
  const ld = [{ "@type": "Article" }, { "@type": "DefinedTerm", name: b.term, description: b.gloss_en, inLanguage: ctx.lang.lang, inDefinedTermSet: { "@type": "DefinedTermSet", name: `${ctx.lang.name} words on ${ctx.cfg.brand}`, url: ctx.abs(ctx.sectionUrl("word")) } }];
  if (b.quiz?.length) ld.push(quizLd(page, b.quiz, ctx));
  return { main, ld };
}
