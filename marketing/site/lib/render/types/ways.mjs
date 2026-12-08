// "Ways to say": one meaning, 5–10 real ways to say it from casual to formal, each with its
// register, an example, an audio slot and a note; then the common mistakes and an FAQ.
import { esc } from "../../util.mjs";
import { audioSlot, isPlaceholder, sentence, target, txt } from "../components.mjs";
import { faqLd } from "../../seo.mjs";

export function render(page, ctx) {
  const b = page.body;
  const order = ctx.cfg.registers;
  const ways = [...(b.ways ?? [])].sort((a, c) => order.indexOf(a.register) - order.indexOf(c.register));
  const scale = `<ol class="register-scale" aria-label="From casual to formal">${order.map((r) => `<li class="${ways.some((w) => w.register === r) ? "on" : ""}">${esc(r)}</li>`).join("")}</ol>`;
  const list = ways.map((w, i) => `
<li class="way card" id="way-${i + 1}">
  <div class="way-head"><span class="reg reg-${esc(w.register)}">${esc(w.register ?? "")}</span>${audioSlot(w.audio, "Listen")}</div>
  <p class="way-phrase">${target(w.t, ctx)}</p>
  <p class="way-en">${txt(w.en ?? "")}</p>
  ${w.note_en ? `<p class="note">${txt(w.note_en)}</p>` : ""}
  ${w.example ? `<div class="example"><span class="label">Example</span>${sentence(w.example, ctx, { tag: "p" })}</div>` : ""}
</li>`).join("");
  const mistakes = (b.mistakes ?? []).length ? `<section class="card mistakes"><h2>Common mistakes</h2><ul>${b.mistakes.map((m) =>
    `<li><p><span class="wrong">${target(m.wrong, ctx)}</span> <span aria-hidden="true">→</span> <span class="right">${target(m.right, ctx)}</span></p><p class="note">${txt(m.why_en ?? "")}</p></li>`).join("")}</ul></section>` : "";
  const faq = (b.faq ?? []).length ? `<section class="faq"><h2>Questions people ask</h2>${b.faq.map((f) => `<details><summary>${txt(f.q_en)}</summary><p>${txt(f.a_en)}</p></details>`).join("")}</section>` : "";
  const real = ways.filter((w) => !isPlaceholder(w.t));
  const top = real.find((w) => ["casual", "neutral"].includes(w.register)) ?? real[0] ?? ways[0];
  const main = `
<header class="hero">
  <p class="kicker">How to say it in ${esc(ctx.lang.name)}</p>
  <h1>${txt(page.title)}</h1>
  <p class="answer"><strong>Short answer:</strong> ${top ? `${target(top.t, ctx)} (${esc(top.register ?? "")})` : ""}${b.answer_en ? ` — ${txt(b.answer_en)}` : ""}</p>
  <p class="lede">${txt(b.intro_en ?? page.description)}</p>
</header>
${scale}
<ol class="ways">${list}</ol>
${mistakes}
${faq}`;
  const ld = [{ "@type": "Article" }];
  if (b.faq?.length) ld.push(faqLd(b.faq));
  return { main, ld };
}
