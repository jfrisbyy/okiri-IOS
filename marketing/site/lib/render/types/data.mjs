// Data story for press and backlinks: headline numbers, an accessible bar chart (inline SVG
// with a data table), the story, the method and at least two sources.
import { esc } from "../../util.mjs";
import { sources, txt } from "../components.mjs";

export function barChart(chart, accent) {
  const series = chart?.series ?? [];
  if (!series.length) return "";
  const max = Math.max(...series.map((s) => Number(s.value) || 0), 1);
  const rowH = 34, w = 640, labelW = 220, h = series.length * rowH + 10;
  const bars = series.map((s, i) => {
    const bw = Math.round(((Number(s.value) || 0) / max) * (w - labelW - 70));
    const y = 5 + i * rowH;
    return `<text x="${labelW - 8}" y="${y + 21}" text-anchor="end" class="cl">${esc(String(s.label_en ?? "").replace(/^\[PLACEHOLDER\]\s*/, ""))}</text><rect x="${labelW}" y="${y + 6}" width="${bw}" height="20" rx="4" fill="${esc(accent)}"/><text x="${labelW + bw + 6}" y="${y + 21}" class="cv">${esc(s.value)}${esc(chart.unit_en ?? "")}</text>`;
  }).join("");
  const table = `<table class="sr"><caption>${esc(chart.title_en ?? "")}</caption><tbody>${series.map((s) => `<tr><th scope="row">${esc(s.label_en)}</th><td>${esc(s.value)}${esc(chart.unit_en ?? "")}</td></tr>`).join("")}</tbody></table>`;
  return `<figure class="chart"><figcaption>${txt(chart.title_en ?? "")}</figcaption><svg viewBox="0 0 ${w} ${h}" role="img" aria-label="${esc(chart.title_en ?? "Chart")}" preserveAspectRatio="xMinYMin meet">${bars}</svg>${table}</figure>`;
}

export function render(page, ctx) {
  const b = page.body;
  const stats = (b.stats ?? []).map((s) => `<div class="stat"><p class="stat-v">${txt(String(s.value))}${s.unit_en ? `<small>${txt(s.unit_en)}</small>` : ""}</p><p class="stat-l">${txt(s.label_en)}</p></div>`).join("");
  const main = `
<header class="hero">
  <p class="kicker">${esc(ctx.lang.name)} data story</p>
  <h1>${txt(page.title)}</h1>
  <p class="lede">${txt(b.headline_en ?? page.description)}</p>
</header>
<section class="stats">${stats}</section>
${barChart(b.chart, ctx.cfg.accent)}
<section class="prose">${(b.body_en ?? []).map((p) => `<p>${txt(p, { mark: true })}</p>`).join("")}</section>
${b.method_en ? `<section class="card"><h2>Method</h2><p>${txt(b.method_en)}</p></section>` : ""}
${sources(page.sources)}
<p class="press">Journalists: you may reuse these figures and the chart with a link to this page.</p>`;
  return { main, ld: [{ "@type": "Article" }, { "@type": "Dataset", name: page.title, description: page.description, creator: { "@type": "Organization", name: ctx.cfg.brand }, isAccessibleForFree: true, citation: (page.sources ?? []).map((s) => s.url).filter(Boolean) }] };
}
