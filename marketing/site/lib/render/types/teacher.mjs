// Teacher resource: a printable worksheet (HTML with print CSS, plus a PDF rendered at build
// time when a browser is available) with objectives, vocabulary, exercises and an answer key
// on its own page. Heritage-language schools first.
import { esc } from "../../util.mjs";
import { target, txt } from "../components.mjs";

function item(it, ex, ctx) {
  if (ex.kind === "gap") return `${target(String(it.t ?? "").replace(/_{3,}/g, "＿＿＿＿"), ctx)}`;
  if (ex.kind === "translate") return `${txt(it.en ?? "")} <span class="line-blank" aria-hidden="true"></span>`;
  if (ex.kind === "match") return `${target(it.t ?? "", ctx)} <span class="dots" aria-hidden="true">……</span>`;
  return txt(it.en ?? it.t ?? "");
}

export function render(page, ctx) {
  const b = page.body;
  const exercises = (b.exercises ?? []).map((ex, i) => {
    const matchOptions = ex.kind === "match" ? `<p class="options">${[...(ex.items ?? [])].map((x) => x.en).sort().map((x) => `<span>${txt(x)}</span>`).join(" · ")}</p>` : "";
    return `<section class="ex"><h3>${i + 1}. ${txt(ex.title_en ?? ex.kind)}</h3><p class="instr">${txt(ex.instructions_en ?? "")}</p>${matchOptions}<ol>${(ex.items ?? []).map((it) => `<li>${item(it, ex, ctx)}</li>`).join("")}</ol></section>`;
  }).join("");
  const key = (b.exercises ?? []).map((ex, i) => `<li><strong>${i + 1}.</strong> ${(ex.items ?? []).map((it, j) => `${j + 1}) ${ex.kind === "match" ? txt(it.en ?? "") : target(it.answer ?? "", ctx)}`).join("; ")}</li>`).join("");
  const pdf = ctx.assets?.pdf ? `<a class="btn ghost" href="${esc(ctx.assets.pdf)}" download>Download PDF</a>` : "";
  const main = `
<header class="hero no-print">
  <p class="kicker">Free ${esc(ctx.lang.name)} worksheet${b.level ? ` · ${esc(b.level)}` : ""}${b.minutes ? ` · ${esc(b.minutes)} min` : ""}</p>
  <h1>${txt(page.title)}</h1>
  <p class="lede">${txt(b.audience_en ?? page.description)}</p>
  <p class="actions"><button type="button" class="btn" data-print>Print</button> ${pdf}</p>
</header>
<article class="worksheet">
  <header class="ws-head"><p class="ws-brand">${esc(ctx.cfg.brand)} · ${esc(ctx.lang.name)}</p><h2>${txt(page.title)}</h2><p class="ws-fields">Name: <span class="line-blank"></span> Date: <span class="line-blank short"></span></p></header>
  ${(b.objectives_en ?? []).length ? `<section><h3>You will be able to</h3><ul>${b.objectives_en.map((o) => `<li>${txt(o)}</li>`).join("")}</ul></section>` : ""}
  <section><h3>Vocabulary</h3><table class="vocab"><tbody>${(b.vocab ?? []).map((v) => `<tr><td>${target(v.t, ctx)}</td><td>${txt(v.en)}</td></tr>`).join("")}</tbody></table></section>
  ${exercises}
  <section class="answer-key"><h3>Answer key</h3><ol class="plain">${key}</ol></section>
  <footer class="ws-foot">${esc(ctx.abs(ctx.url))} · free to copy for classroom use</footer>
</article>`;
  return { main, ld: [{ "@type": "LearningResource", learningResourceType: "Worksheet", educationalLevel: b.level, audience: { "@type": "EducationalAudience", educationalRole: "teacher" }, inLanguage: [ctx.lang.lang, "en"], isAccessibleForFree: true }] };
}
