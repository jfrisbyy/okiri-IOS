// Quizzes and tools, one framework with four kinds; every result ends in a shareable card.
//   personality  "Which <...> are you?": answers vote for results; the top result is the card
//   cognates     "You already know N words": tap the words you understand, then reveal
//   accent       accent guesser: listen to each clip, pick the region
//   names        name pronouncer: searchable names with respelling, IPA and an audio slot
import { esc, jsonAttr } from "../../util.mjs";
import { audioSlot, quiz, target, txt } from "../components.mjs";
import { quizLd } from "../../seo.mjs";

function personality(b, ctx) {
  const qs = (b.questions ?? []).map((q, i) => `<fieldset class="q"><legend>${i + 1}. ${txt(q.q_en)}</legend><ul class="choices">${(q.choices ?? []).map((c) =>
    `<li><label><input type="radio" name="p${i}" value="${esc(c.result)}" required> ${c.t != null ? target(c.t, ctx) : txt(c.en)}</label></li>`).join("")}</ul></fieldset>`).join("");
  const results = Object.entries(b.results ?? {}).map(([k, r]) => `<div class="result" data-result="${esc(k)}" hidden><p class="kicker">Your result</p><h2>${txt(r.title_en)}</h2>${r.t ? `<p class="big">${target(r.t, ctx)}</p>` : ""}${r.en ? `<p>${txt(r.en)}</p>` : ""}<p>${txt(r.description_en ?? "")}</p></div>`).join("");
  return `<section class="card personality" data-personality data-langname="${esc(ctx.lang.name)}"><form>${qs}<button class="btn" type="submit">See my result</button></form><div class="results" aria-live="polite">${results}<button type="button" class="btn" data-share-card hidden>Share my card</button></div></section>`;
}

function cognates(b, ctx) {
  const words = (b.words ?? []).map((w, i) => `<li><button type="button" class="cog" aria-pressed="false" data-i="${i}">${target(w.t, ctx)}<span class="tr" lang="en">${txt(w.en)}</span></button></li>`).join("");
  return `<section class="card cognates" data-cognates data-langname="${esc(ctx.lang.name)}" data-total="${(b.words ?? []).length}"><p>Tap every word you understand without help, then reveal.</p><ul class="cog-grid">${words}</ul>
<div class="quiz-foot"><button type="button" class="btn" data-reveal>Reveal meanings</button><output class="score" aria-live="polite"></output></div><button type="button" class="btn" data-share-card hidden>Share my card</button></section>`;
}

function accent(b, ctx) {
  const items = (b.clips ?? []).map((c) => ({ q_en: c.q_en ?? "Where is this speaker from?", choices: c.choices, answer: c.answer, explain_en: c.explain_en }));
  const players = (b.clips ?? []).map((c, i) => `<li>Clip ${i + 1}: ${audioSlot(c.audio, `Clip ${i + 1}`)}</li>`).join("");
  return `<section class="card"><h2>Listen first</h2><ol class="clips">${players}</ol></section>${quiz(items, ctx, "Guess the accent")}`;
}

function names(b, ctx) {
  const rows = (b.names ?? []).map((n) => `<li class="name" data-name="${esc(String(n.name).toLowerCase())}"><div><p class="big">${target(n.name, ctx)}</p><p>${txt(n.respelling_en ?? "")}${n.ipa ? ` <code>/${esc(n.ipa)}/</code>` : ""}</p>${n.note_en ? `<p class="note">${txt(n.note_en)}</p>` : ""}</div>${audioSlot(n.audio, `Say ${n.name}`)}</li>`).join("");
  return `<section class="card names" data-names><label for="nf">Find a name</label><input id="nf" type="search" placeholder="Type a name" data-filter><ul class="name-list">${rows}</ul></section>`;
}

export function render(page, ctx) {
  const b = page.body;
  const kinds = { personality, cognates, accent, names };
  const body = (kinds[b.kind] ?? (() => '<p class="ph">Unknown quiz kind</p>'))(b, ctx);
  const main = `
<header class="hero">
  <p class="kicker">${esc(ctx.lang.name)} ${esc(b.kind === "names" ? "tool" : "quiz")}</p>
  <h1>${txt(page.title)}</h1>
  <p class="lede">${txt(b.intro_en ?? page.description)}</p>
</header>
${body}
<template id="card-data">${jsonAttr({ brand: ctx.cfg.brand, accent: ctx.cfg.accent, lang: ctx.lang.name, title: page.title, url: ctx.abs(ctx.url) })}</template>`;
  const ld = [];
  if (b.kind === "accent") ld.push(quizLd(page, (b.clips ?? []).map((c) => ({ q_en: c.q_en ?? "Where is this speaker from?", choices: c.choices, answer: c.answer })), ctx));
  else if (b.kind === "names") ld.push({ "@type": "ItemList", name: page.title, itemListElement: (b.names ?? []).map((n, i) => ({ "@type": "ListItem", position: i + 1, name: n.name })) });
  else ld.push({ "@type": "Quiz", name: page.title, about: `${ctx.lang.name} language`, educationalAlignment: { "@type": "AlignmentObject", alignmentType: "educationalSubject", targetName: `${ctx.lang.name} language` } });
  return { main, ld };
}
