// Hub pages: the root, one hub per language, one per section, the "How do you say…?" search
// page, the subscribe thank-you page, /go/<campaign>/ redirects and the 404.
import { esc } from "../util.mjs";
import { layout } from "./layout.mjs";
import { txt } from "./components.mjs";

export function tile(p, cfg) {
  const label = cfg.page_types[p.page.type]?.label ?? p.page.type;
  return `<a class="tile" href="${esc(p.url)}"><span class="tag">${esc(label)}</span><h3>${txt(p.page.title)}</h3><p>${txt(p.page.description)}</p></a>`;
}

export function rootPage(ctx, langs) {
  const main = `<header class="hero"><p class="kicker">Real speech, explained</p><h1>Learn how people actually talk</h1><p class="lede">Stories at your level, the many ways to say one thing, real clips line by line, and a daily word game.</p></header>
<div class="hub-grid">${langs.map((l) => `<a class="tile" href="/${esc(l.slug)}/"><span class="tag">${esc(l.count)} pages</span><h3>${esc(l.lang.name)}</h3><p>Stories, phrases, clips and games in ${esc(l.lang.name)}.</p></a>`).join("")}</div>`;
  return layout(ctx, { title: `${ctx.cfg.brand}: learn languages from real speech`, description: "Graded stories, real ways to say things, clip breakdowns and daily games, per language.", main, ld: { "@context": "https://schema.org", "@type": "WebSite", name: ctx.cfg.brand, url: ctx.abs("/") }, ogType: "website", robots: ctx.robots });
}

export function langHub(ctx, items, latestGame) {
  const bySection = Object.keys(ctx.cfg.page_types).map((t) => [t, items.filter((p) => p.page.type === t && t !== "game")]).filter(([, xs]) => xs.length);
  const main = `<header class="hero"><p class="kicker">${esc(ctx.lang.name)}</p><h1>${esc(ctx.lang.name)} the way people really speak it</h1><p class="lede">Ask "How do you say…?" above, read a story at your level, or play today's word.</p></header>
${latestGame ? `<a class="tile" href="${esc(latestGame.url)}"><span class="tag">Daily game · ${esc(latestGame.page.body.day)}</span><h3>Today's ${esc(ctx.lang.name)} word</h3><p>Six tries. Share your grid, not the answer.</p></a>` : ""}
${bySection.map(([t, xs]) => `<section><h2><a href="${esc(ctx.sectionUrl(t))}">${esc(ctx.cfg.page_types[t].label)}</a></h2><div class="hub-grid">${xs.slice(0, 6).map((p) => tile(p, ctx.cfg)).join("")}</div></section>`).join("")}`;
  return layout(ctx, { title: `${ctx.lang.name} phrases, stories and games | ${ctx.cfg.brand}`, description: `Learn ${ctx.lang.name} from real speech: graded stories, ways to say it, clip breakdowns, quizzes and a daily game.`, main, ld: { "@context": "https://schema.org", "@type": "CollectionPage", name: `${ctx.lang.name} on ${ctx.cfg.brand}`, url: ctx.abs(ctx.url) }, ogType: "website", robots: ctx.robots });
}

export function sectionHub(ctx, type, items) {
  const label = ctx.cfg.page_types[type].label;
  const main = `<header class="hero"><p class="kicker">${esc(ctx.lang.name)}</p><h1>${esc(ctx.lang.name)}: ${esc(label.toLowerCase())}</h1></header><div class="hub-grid">${items.map((p) => tile(p, ctx.cfg)).join("") || "<p>Coming soon.</p>"}</div>`;
  return layout(ctx, { title: `${ctx.lang.name} ${label.toLowerCase()} | ${ctx.cfg.brand}`, description: `${label} for ${ctx.lang.name} learners, from real speech.`, main, ld: { "@context": "https://schema.org", "@type": "CollectionPage", name: `${ctx.lang.name} ${label}`, url: ctx.abs(ctx.url), hasPart: items.map((p) => ({ "@type": "WebPage", url: ctx.abs(p.url), name: p.page.title })) }, ogType: "website", robots: ctx.robots });
}

export function searchPage(ctx, items) {
  const az = [...items].sort((a, b) => a.page.title.localeCompare(b.page.title));
  const main = `<section data-search-page data-index="/${esc(ctx.langSlug)}/search-index.json" data-threshold="${ctx.cfg.search.match_threshold}">
<header class="hero"><p class="kicker">${esc(ctx.lang.name)}</p><h1>How do you say…?</h1><p class="lede">Type what you want to say in English. If we've answered it, you go straight to the page. If not, we'll write it.</p></header>
<div class="search-none card" hidden><h2>Not answered yet</h2><p>Nobody has asked “<span class="search-q"></span>” before. We've noted it and it's on the list for a new page. Meanwhile, these might help:</p><ul class="results-list"></ul></div>
<section><h2>Everything we've answered</h2><ul class="results-list">${az.map((p) => `<li><a href="${esc(p.url)}">${txt(p.page.title)}</a></li>`).join("")}</ul></section></section>`;
  return layout(ctx, { title: `How do you say it in ${ctx.lang.name}? | ${ctx.cfg.brand}`, description: `Ask how to say anything in ${ctx.lang.name}. Real answers, with audio and examples.`, main, robots: "noindex,follow", ogType: "website" });
}

export function subscribedPage(ctx) {
  const main = `<header class="hero"><h1>Almost there</h1><p class="lede">Check your inbox and confirm your address. Your first phrase arrives the next morning.</p></header>`;
  return layout(ctx, { title: `Confirm your subscription | ${ctx.cfg.brand}`, description: "Confirm your email address.", main, robots: "noindex" });
}

export function notFound(ctx) {
  return layout(ctx, { title: `Page not found | ${ctx.cfg.brand}`, description: "This page does not exist.", main: `<header class="hero"><h1>That page doesn't exist</h1><p class="lede"><a href="/">Back to the start</a></p></header>`, robots: "noindex" });
}

/** /go/<campaign>/: logs the click, then sends on to the App Store campaign link. */
export function goPage({ campaign, target, clickEndpoint, brand }) {
  return `<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><meta name="robots" content="noindex,nofollow">
<title>${esc(brand)} on the App Store</title>
<noscript><meta http-equiv="refresh" content="0;url=${esc(target)}"></noscript>
<style>body{font:17px/1.5 system-ui,sans-serif;display:grid;place-items:center;min-height:100vh;margin:0;background:#141416;color:#fff}a{color:#FF6A1A}</style></head>
<body><p>Opening the App Store… <a href="${esc(target)}">Continue</a></p>
<script>
(function(){var t=${JSON.stringify(target)},p=new URLSearchParams(location.search),d=JSON.stringify({campaign:${JSON.stringify(campaign)},from:p.get("from"),ref:document.referrer||null});
try{if(!(navigator.sendBeacon&&navigator.sendBeacon(${JSON.stringify(clickEndpoint)},new Blob([d],{type:"application/json"}))))fetch(${JSON.stringify(clickEndpoint)},{method:"POST",body:d,keepalive:true})}catch(e){}
setTimeout(function(){location.replace(t)},60);})();
</script></body></html>`;
}

/** App Store campaign URL for a campaign token (or the fallback until the app is listed). */
export function appStoreUrl(appStore, campaign, env = process.env) {
  const id = appStore.app_id ?? env[appStore.app_id_env];
  const pt = appStore.provider_token ?? env[appStore.provider_token_env];
  const ct = campaign.slice(0, appStore.campaign_max_len ?? 40);
  if (!id) return `${appStore.fallback_url}${appStore.fallback_url.includes("?") ? "&" : "?"}ct=${encodeURIComponent(ct)}`;
  return `https://apps.apple.com/app/apple-store/id${encodeURIComponent(id)}?${pt ? `pt=${encodeURIComponent(pt)}&` : ""}ct=${encodeURIComponent(ct)}&mt=8`;
}
