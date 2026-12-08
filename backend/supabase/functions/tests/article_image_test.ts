// Wave 5, task #39: the article's own lead image (article_image.ts). robots.txt is obeyed, the
// page's own "no image previews" signal is respected, only the <head> is read, the image must load
// without a Referer, and it is credited "Image: <outlet>" and linked to the article. Network is a
// fake fetch; every page is placeholder HTML on .test hosts.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { articleImage, forbidsImages, headImage, parseRobots, RobotsCache, robotsAllows } from "../_shared/article_image.ts";
import type { FetchLike } from "../_shared/article_image.ts";
import { NEWS_QUALITY_CONFIG } from "../_shared/config.ts";

const STORY = "https://www.harbourtimes.test/news/2026/12/08/market-reopens";

function page(meta: string): string {
  return `<!doctype html><html><head><title>Placeholder</title>${meta}</head><body><p>Placeholder body that is never read.</p></body></html>`;
}

interface Route {
  status?: number;
  body?: string;
  type?: string;
}

/** A fake fetch over a route table; records every request (method, url, headers). */
function fakeFetch(routes: Record<string, Route | ((init?: RequestInit) => Route)>) {
  const calls: { url: string; method: string; headers: Record<string, string> }[] = [];
  const fn: FetchLike = (input, init) => {
    const url = String(input);
    const method = (init?.method ?? "GET").toUpperCase();
    calls.push({ url, method, headers: Object.fromEntries(new Headers(init?.headers).entries()) });
    const r = routes[`${method} ${url}`] ?? routes[url];
    const route = typeof r === "function" ? r(init) : r;
    if (!route) return Promise.resolve(new Response("not found", { status: 404, headers: { "content-type": "text/plain" } }));
    return Promise.resolve(new Response(method === "HEAD" ? null : route.body ?? "", {
      status: route.status ?? 200, headers: { "content-type": route.type ?? "text/html; charset=utf-8" },
    }));
  };
  return { fn, calls };
}

const OG = '<meta property="og:image" content="https://img.harbourtimes.test/lead.jpg"><meta property="og:image:width" content="1200">' +
  '<meta property="og:image:height" content="675"><meta property="og:image:alt" content="A placeholder harbour">';

Deno.test("robots.txt: the agent's own group wins over *, the longest rule wins, allow wins a tie, nothing listed allows", () => {
  const robots = "User-agent: *\nDisallow: /news/\nAllow: /news/public/\n\nUser-agent: OkiriBot\nUser-agent: other\nDisallow: /private/\n";
  assertEquals(parseRobots(robots).length, 2);
  assert(robotsAllows(robots, "okiribot", "/news/a"), "OkiriBot's own group has no /news/ rule");
  assert(!robotsAllows(robots, "okiribot", "/private/x"));
  assert(!robotsAllows(robots, "somebot", "/news/a"));
  assert(robotsAllows(robots, "somebot", "/news/public/a"), "the longer allow wins");
  assert(robotsAllows("User-agent: *\nDisallow:\n", "okiribot", "/anything"), "an empty Disallow allows");
  assert(!robotsAllows("User-agent: *\nDisallow: /*.html$\n", "okiribot", "/a/b.html"));
  assert(robotsAllows("User-agent: *\nDisallow: /*.html$\n", "okiribot", "/a/b.html?x=1"));
  assert(robotsAllows("", "okiribot", "/x"), "no robots file allows");
  assert(robotsAllows("User-agent: *\nAllow: /a\nDisallow: /a\n", "okiribot", "/a"), "allow wins a tie");
});

Deno.test("the page head: og:image first, then twitter:image, then image_src; relative URLs resolve; robots meta is read", () => {
  assertEquals(headImage(page(OG), STORY), { url: "https://img.harbourtimes.test/lead.jpg", width: 1200, height: 675, alt: "A placeholder harbour" });
  assertEquals(headImage(page('<meta name="twitter:image" content="/img/t.jpg">'), STORY)?.url, "https://www.harbourtimes.test/img/t.jpg");
  assertEquals(headImage(page('<link rel="image_src" href="https://img.harbourtimes.test/s.jpg">'), STORY)?.url, "https://img.harbourtimes.test/s.jpg");
  assertEquals(headImage(page('<meta property="og:image" content="https://a.test/x.jpg?w=1&amp;h=2">'), STORY)?.url, "https://a.test/x.jpg?w=1&h=2");
  assertEquals(headImage(page(""), STORY), null);
  assert(forbidsImages(page('<meta name="robots" content="index, noimageindex">')));
  assert(forbidsImages(page('<meta name="robots" content="max-image-preview:none">')));
  assert(!forbidsImages(page('<meta name="robots" content="max-image-preview:large">')));
});

Deno.test("a story's lead image: robots allows, og:image found, the image loads without a Referer → hotlinked and credited to the outlet", async () => {
  const f = fakeFetch({
    "https://www.harbourtimes.test/robots.txt": { body: "User-agent: *\nDisallow: /admin/\n", type: "text/plain" },
    [STORY]: { body: page(OG) },
    "HEAD https://img.harbourtimes.test/lead.jpg": { type: "image/jpeg" },
  });
  const got = await articleImage(f.fn, STORY, "Harbour Times");
  assert(got.ok, JSON.stringify(got));
  assertEquals(got.image, {
    url: "https://img.harbourtimes.test/lead.jpg", lead: true, afterParagraph: null, credit: "Image: Harbour Times", creditUrl: STORY,
    alt: "A placeholder harbour", width: 1200, height: 675, origin: "article", license: "source",
  });
  // An honest user agent on every request, and no Referer on the image check.
  assert(f.calls.every((c) => c.headers["user-agent"] === NEWS_QUALITY_CONFIG.image.userAgent));
  assert(f.calls.every((c) => !("referer" in c.headers)));
  assertEquals(f.calls.map((c) => c.method), ["GET", "GET", "HEAD"]);
});

Deno.test("no image when robots disallows the article, the page forbids previews, the image is hotlink-protected, small or not https", async () => {
  const base = {
    [STORY]: { body: page(OG) },
    "HEAD https://img.harbourtimes.test/lead.jpg": { type: "image/jpeg" },
  };
  const disallowed = fakeFetch({ ...base, "https://www.harbourtimes.test/robots.txt": { body: "User-agent: *\nDisallow: /news/\n", type: "text/plain" } });
  assertEquals(await articleImage(disallowed.fn, STORY, "Harbour Times"), { ok: false, miss: "robots_disallow" });
  assertEquals(disallowed.calls.length, 1, "the article itself is never fetched");

  const ownGroup = fakeFetch({ ...base, "https://www.harbourtimes.test/robots.txt": { body: "User-agent: OkiriBot\nDisallow: /\n", type: "text/plain" } });
  assertEquals(await articleImage(ownGroup.fn, STORY, "Harbour Times"), { ok: false, miss: "robots_disallow" });

  const down = fakeFetch({ ...base, "https://www.harbourtimes.test/robots.txt": { status: 503 } });
  assertEquals(await articleImage(down.fn, STORY, "Harbour Times"), { ok: false, miss: "robots_disallow" }, "an unreachable robots file disallows");

  const noRobots = fakeFetch(base);
  assert((await articleImage(noRobots.fn, STORY, "Harbour Times")).ok, "a missing robots file (404) allows");

  const noindex = fakeFetch({ [STORY]: { body: page(`<meta name="robots" content="noimageindex">${OG}`) } });
  assertEquals(await articleImage(noindex.fn, STORY, "Harbour Times"), { ok: false, miss: "noimageindex" });

  const protectedImg = fakeFetch({ [STORY]: { body: page(OG) }, "HEAD https://img.harbourtimes.test/lead.jpg": { status: 403, type: "text/html" } });
  assertEquals(await articleImage(protectedImg.fn, STORY, "Harbour Times"), { ok: false, miss: "image_unavailable" });

  const small = fakeFetch({ [STORY]: { body: page('<meta property="og:image" content="https://img.harbourtimes.test/s.jpg"><meta property="og:image:width" content="200">') } });
  assertEquals(await articleImage(small.fn, STORY, "Harbour Times"), { ok: false, miss: "image_too_small" });

  const plain = fakeFetch({ [STORY]: { body: page('<meta property="og:image" content="http://img.harbourtimes.test/lead.jpg">') } });
  assertEquals(await articleImage(plain.fn, STORY, "Harbour Times"), { ok: false, miss: "image_not_https" });

  const none = fakeFetch({ [STORY]: { body: page("") } });
  assertEquals(await articleImage(none.fn, STORY, "Harbour Times"), { ok: false, miss: "no_image_meta" });

  const gone = fakeFetch({ [STORY]: { status: 410 } });
  assertEquals(await articleImage(gone.fn, STORY, "Harbour Times"), { ok: false, miss: "page_unavailable" });

  const pdf = fakeFetch({ [STORY]: { body: "%PDF", type: "application/pdf" } });
  assertEquals(await articleImage(pdf.fn, STORY, "Harbour Times"), { ok: false, miss: "not_html" });

  const throws: FetchLike = () => Promise.reject(new Error("network down"));
  assertEquals((await articleImage(throws, STORY, "Harbour Times")).ok, false, "never throws");
});

Deno.test("a server that refuses HEAD is checked with a one-byte GET; robots files are fetched once per origin per run", async () => {
  const other = "https://www.harbourtimes.test/news/2026/12/08/second-story";
  const f = fakeFetch({
    [STORY]: { body: page(OG) },
    [other]: { body: page(OG) },
    "HEAD https://img.harbourtimes.test/lead.jpg": { status: 405, type: "text/plain" },
    "GET https://img.harbourtimes.test/lead.jpg": (init) => ({ status: new Headers(init?.headers).get("range") === "bytes=0-0" ? 206 : 200, type: "image/jpeg" }),
  });
  const robots = new RobotsCache();
  assert((await articleImage(f.fn, STORY, "Harbour Times", robots)).ok);
  assert((await articleImage(f.fn, other, "Harbour Times", robots)).ok);
  assertEquals(f.calls.filter((c) => c.url.endsWith("/robots.txt")).length, 1);
});
