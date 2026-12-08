// Culture or comparison: sections of English prose with target-language examples, an optional
// side-by-side comparison table (e.g. France vs Québec), and the sources behind every fact.
import { esc } from "../../util.mjs";
import { sentence, sources, txt, videoEmbed, figure } from "../components.mjs";

export function render(page, ctx) {
  const b = page.body;
  const sections = (b.sections ?? []).map((s) => `<section class="prose"><h2>${txt(s.heading)}</h2>${(s.body_en ? [].concat(s.body_en) : []).map((p) => `<p>${txt(p, { mark: true })}</p>`).join("")}${(s.examples ?? []).length ? `<ul class="examples">${s.examples.map((e) => `<li>${sentence(e, ctx)}</li>`).join("")}</ul>` : ""}</section>`).join("");
  const c = b.compare;
  const table = c?.rows?.length ? `<section class="card"><h2>${txt(c.title_en ?? "Side by side")}</h2><div class="table-wrap"><table><thead><tr><th scope="col"></th><th scope="col">${txt(c.a_label)}</th><th scope="col">${txt(c.b_label)}</th></tr></thead><tbody>${c.rows.map((r) => `<tr><th scope="row">${txt(r.aspect_en)}</th><td>${r.a?.t != null ? sentence(r.a, ctx) : txt(r.a?.en ?? r.a ?? "")}</td><td>${r.b?.t != null ? sentence(r.b, ctx) : txt(r.b?.en ?? r.b ?? "")}</td></tr>`).join("")}</tbody></table></div></section>` : "";
  const main = `
<header class="hero">
  <p class="kicker">${esc(ctx.lang.name)} culture</p>
  <h1>${txt(page.title)}</h1>
  <p class="lede">${txt(b.intro_en ?? page.description)}</p>
</header>
${(b.images ?? []).slice(0, 1).map(figure).join("")}
<div class="reader-tools"><label class="toggle"><input type="checkbox" data-bilingual checked> Show English</label></div>
${sections}
${table}
${videoEmbed(page.video, { title: page.title })}
${sources(page.sources)}`;
  return { main, ld: [{ "@type": "Article" }] };
}
