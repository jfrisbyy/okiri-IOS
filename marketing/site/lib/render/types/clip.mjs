// Clip breakdown: the embedded video, then every line with its translation and a note;
// "play from here" buttons restart the embed at that line.
import { esc } from "../../util.mjs";
import { quiz, sentence, txt, videoEmbed } from "../components.mjs";
import { quizLd } from "../../seo.mjs";

const clock = (s) => `${Math.floor(s / 60)}:${String(Math.floor(s % 60)).padStart(2, "0")}`;

export function render(page, ctx) {
  const b = page.body;
  const v = page.video ?? {};
  const lines = (b.lines ?? []).map((l) => `<li class="cline${l.key ? " key" : ""}">
  ${l.at != null && v.id ? `<button type="button" class="seek" data-seek="${Number(v.start ?? 0) + Number(l.at)}" aria-label="Play from ${clock(l.at)}">${clock(l.at)}</button>` : ""}
  <div>${sentence(l, ctx)}${l.note_en ? `<p class="note">${txt(l.note_en)}</p>` : ""}</div></li>`).join("");
  const main = `
<header class="hero">
  <p class="kicker">${esc(ctx.lang.name)} clip breakdown</p>
  <h1>${txt(page.title)}</h1>
  <p class="lede">${txt(b.intro_en ?? page.description)}</p>
</header>
<div class="sticky-video">${videoEmbed(v, { title: page.title })}</div>
<div class="reader-tools"><label class="toggle"><input type="checkbox" data-bilingual checked> Show English</label></div>
<section class="clip-lines" aria-label="Line by line"><h2>Line by line</h2><ol>${lines}</ol></section>
${b.takeaways_en?.length ? `<section class="card"><h2>What to take away</h2><ul>${b.takeaways_en.map((x) => `<li>${txt(x, { mark: true })}</li>`).join("")}</ul></section>` : ""}
${quiz(b.quiz, ctx)}`;
  const ld = [{ "@type": "Article" }];
  if (v.id && v.provider === "youtube") ld.push({ "@type": "VideoObject", name: v.title ?? page.title, description: page.description, embedUrl: `https://www.youtube-nocookie.com/embed/${v.id}`, thumbnailUrl: `https://i.ytimg.com/vi/${v.id}/hqdefault.jpg`, uploadDate: v.upload_date ?? page.updated });
  if (b.quiz?.length) ld.push(quizLd(page, b.quiz, ctx));
  return { main, ld };
}
