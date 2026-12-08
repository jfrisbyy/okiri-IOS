// Daily game: a Wordle-style word challenge in the target language. Guesses are scored per
// grapheme (accent-insensitive, so any keyboard works), the streak lives in the reader's
// browser, and the result is shared as a spoiler-free grid. The clue is English; the answer
// and its example come from reviewed content.
import { esc } from "../../util.mjs";
import { graphemes } from "../../model.mjs";
import { sentence, txt } from "../components.mjs";

export function encodeAnswer(answer) {
  return Buffer.from([...answer.normalize("NFC")].reverse().join(""), "utf8").toString("base64");
}

export function render(page, ctx) {
  const b = page.body;
  const n = graphemes(b.answer ?? "").length;
  const max = b.max_guesses ?? 6;
  const rows = Array.from({ length: max }, () => `<div class="g-row">${Array.from({ length: n }, () => '<span class="g-cell"></span>').join("")}</div>`).join("");
  const main = `
<header class="hero">
  <p class="kicker">${esc(ctx.lang.name)} daily word · #${esc(b.number ?? "")} · ${esc(b.day)}</p>
  <h1>${txt(page.title)}</h1>
  <p class="lede">Guess the ${n}-letter ${esc(ctx.lang.name)} word in ${max} tries. Clue: <strong>${txt(b.hint_en ?? "")}</strong>${b.category_en ? ` (${txt(b.category_en)})` : ""}</p>
</header>
<section class="game card" data-game data-lang="${esc(ctx.lang.lang)}" data-langname="${esc(ctx.lang.name)}" data-day="${esc(b.day)}" data-number="${esc(b.number ?? "")}" data-len="${n}" data-max="${max}" data-a="${esc(encodeAnswer(b.answer ?? ""))}">
  <div class="g-board" aria-label="Your guesses" role="grid">${rows}</div>
  <form class="g-form" autocomplete="off"><label for="g-in" class="sr">Your guess</label><input id="g-in" name="g" lang="${esc(ctx.lang.lang)}" maxlength="${n * 3}" autocapitalize="off" spellcheck="false" placeholder="${n} letters" required><button class="btn" type="submit">Guess</button></form>
  <p class="g-msg" aria-live="polite"></p>
  <div class="g-end" hidden>
    <p class="g-answer"></p>
    <template class="g-explain">${b.explain ? sentence(b.explain, ctx, { tag: "p", tap: false }) : ""}${b.explain_en ? `<p class="note">${txt(b.explain_en)}</p>` : ""}</template>
    <div class="g-explain-slot"></div>
    <p class="g-stats"></p>
    <button type="button" class="btn" data-share>Share result</button>
  </div>
  <noscript><p>The game needs JavaScript.</p><details><summary>Show today's answer</summary><p lang="${esc(ctx.lang.lang)}">${esc(b.answer ?? "")}</p></details></noscript>
  <p class="legend"><span class="g-cell hit">a</span> right place <span class="g-cell near">b</span> in the word <span class="g-cell miss">c</span> not in it</p>
</section>`;
  return { main, ld: [{ "@type": "Game", name: page.title, description: page.description, inLanguage: ctx.lang.lang, gamePlatform: "Web browser" }] };
}
