// Scenario guide: a real-life dialogue line by line (each with its audio slot), the key
// phrases to take away, and a mini quiz.
import { esc } from "../../util.mjs";
import { audioSlot, quiz, sentence, txt, videoEmbed, wordList } from "../components.mjs";
import { quizLd } from "../../seo.mjs";

export function render(page, ctx) {
  const b = page.body;
  const speakers = [...new Set((b.dialogue ?? []).map((d) => d.speaker))];
  const lines = (b.dialogue ?? []).map((d) => `<li class="line side-${speakers.indexOf(d.speaker) % 2}"><span class="who">${esc(d.speaker ?? "")}</span><div class="bubble">${sentence(d, ctx)}${audioSlot(d.audio, "Listen")}</div></li>`).join("");
  const main = `
<header class="hero">
  <p class="kicker">${esc(ctx.lang.name)} scenario</p>
  <h1>${txt(page.title)}</h1>
  <p class="lede">${txt(b.setting_en ?? page.description)}</p>
</header>
<div class="reader-tools"><label class="toggle"><input type="checkbox" data-bilingual> Show English</label></div>
<section class="dialogue" aria-label="Dialogue"><ol>${lines}</ol>${b.source_en ? `<p class="credit">${txt(b.source_en)}</p>` : ""}</section>
${videoEmbed(page.video, { title: page.title })}
${wordList(b.phrases, ctx, "Key phrases")}
${b.tips_en?.length ? `<section class="card"><h2>Good to know</h2><ul>${b.tips_en.map((x) => `<li>${txt(x)}</li>`).join("")}</ul></section>` : ""}
${quiz(b.quiz, ctx, "Mini quiz")}`;
  const ld = [{ "@type": "Article" }];
  if (b.quiz?.length) ld.push(quizLd(page, b.quiz, ctx));
  return { main, ld };
}
