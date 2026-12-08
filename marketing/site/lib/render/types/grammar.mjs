// Grammar in real speech: what the textbook says against what people actually say, why,
// examples from real speech, and a quiz.
import { esc } from "../../util.mjs";
import { quiz, sentence, target, txt, videoEmbed } from "../components.mjs";
import { quizLd } from "../../seo.mjs";

export function render(page, ctx) {
  const b = page.body;
  const pairs = (b.pairs ?? []).map((p) => `<tr><td>${target(p.textbook, ctx)}</td><td>${target(p.real, ctx)}</td><td>${txt(p.en ?? "")}</td></tr>`).join("");
  const main = `
<header class="hero">
  <p class="kicker">${esc(ctx.lang.name)} grammar in real speech</p>
  <h1>${txt(page.title)}</h1>
  <p class="answer"><strong>The rule people actually use:</strong> ${txt(b.rule_en ?? "")}</p>
</header>
<section class="card"><h2>Textbook vs real life</h2><div class="table-wrap"><table class="pairs"><thead><tr><th scope="col">Textbook</th><th scope="col">What you hear</th><th scope="col">Meaning</th></tr></thead><tbody>${pairs}</tbody></table></div></section>
${(b.explanation_en ?? []).length ? `<section class="prose"><h2>Why</h2>${b.explanation_en.map((p) => `<p>${txt(p, { mark: true })}</p>`).join("")}</section>` : ""}
<section class="card"><h2>More real examples</h2><ul class="examples">${(b.examples ?? []).map((e) => `<li>${sentence(e, ctx)}</li>`).join("")}</ul></section>
${b.watch_out_en ? `<aside class="callout"><strong>Watch out:</strong> ${txt(b.watch_out_en, { mark: true })}</aside>` : ""}
${videoEmbed(page.video, { title: page.title })}
${quiz(b.quiz, ctx)}`;
  const ld = [{ "@type": "Article" }];
  if (b.quiz?.length) ld.push(quizLd(page, b.quiz, ctx));
  return { main, ld };
}
