// Structured data (schema.org JSON-LD), sitemap, RSS and robots.txt.
import { esc, stripMarks } from "./util.mjs";

const clean = (s) => stripMarks(String(s ?? "")).replace(/^\[PLACEHOLDER\]\s*/, "");

export function quizLd(page, items, ctx) {
  return {
    "@type": "Quiz",
    name: `${clean(page.title)}: quiz`,
    about: `${ctx.lang.name} language`,
    hasPart: items.map((q) => {
      const label = (c) => clean(c?.t ?? c?.en ?? "");
      return {
        "@type": "Question",
        eduQuestionType: "Multiple choice",
        text: clean([q.t, q.q_en].filter(Boolean).join(" ")),
        suggestedAnswer: (q.choices ?? []).filter((_, i) => i !== q.answer).map((c) => ({ "@type": "Answer", text: label(c) })),
        acceptedAnswer: { "@type": "Answer", text: label(q.choices?.[q.answer]) },
      };
    }),
  };
}

export function faqLd(faq) {
  return { "@type": "FAQPage", mainEntity: faq.map((f) => ({ "@type": "Question", name: clean(f.q_en), acceptedAnswer: { "@type": "Answer", text: clean(f.a_en) } })) };
}

/** Fills the page-level fields every node shares and wraps them in one @graph. */
export function graph(nodes, page, ctx) {
  const url = ctx.abs(ctx.url);
  const publisher = { "@type": "Organization", name: ctx.cfg.brand, url: ctx.abs("/"), logo: { "@type": "ImageObject", url: ctx.abs("/assets/icon-512.png") } };
  const out = nodes.map((n) => {
    if (n["@type"] === "Article" || n["@type"] === "LearningResource") {
      return { headline: clean(page.title).slice(0, 110), description: clean(page.description), url, mainEntityOfPage: url, image: ctx.ogImage, datePublished: page.published_on ?? page.updated, dateModified: page.updated ?? page.published_on, inLanguage: "en", about: `${ctx.lang.name} language`, author: publisher, publisher, ...n };
    }
    return { url, ...n };
  });
  out.push({
    "@type": "BreadcrumbList",
    itemListElement: ctx.crumbs.map((c, i) => ({ "@type": "ListItem", position: i + 1, name: c.name, item: ctx.abs(c.url) })),
  });
  return { "@context": "https://schema.org", "@graph": out };
}

export function ldScript(obj) {
  return `<script type="application/ld+json">${JSON.stringify(obj).replace(/</g, "\\u003c")}</script>`;
}

export function sitemap(entries) {
  return `<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n${entries.map((e) =>
    `  <url><loc>${esc(e.loc)}</loc>${e.lastmod ? `<lastmod>${esc(e.lastmod)}</lastmod>` : ""}</url>`).join("\n")}\n</urlset>\n`;
}

export function rss({ title, link, description, self, items }) {
  const date = (d) => new Date(`${d}T09:00:00Z`).toUTCString();
  return `<?xml version="1.0" encoding="UTF-8"?>\n<rss version="2.0" xmlns:atom="http://www.w3.org/2005/Atom"><channel>
<title>${esc(title)}</title><link>${esc(link)}</link><description>${esc(description)}</description><language>en</language>
<atom:link href="${esc(self)}" rel="self" type="application/rss+xml"/>
${items.map((i) => `<item><title>${esc(clean(i.title))}</title><link>${esc(i.link)}</link><guid isPermaLink="true">${esc(i.link)}</guid>${i.date ? `<pubDate>${date(i.date)}</pubDate>` : ""}<description>${esc(clean(i.description))}</description><category>${esc(i.category)}</category></item>`).join("\n")}
</channel></rss>\n`;
}

export function robots({ production, sitemapUrl }) {
  return production ? `User-agent: *\nAllow: /\nDisallow: /go/\nDisallow: /api/\nSitemap: ${sitemapUrl}\n` : "User-agent: *\nDisallow: /\n";
}
