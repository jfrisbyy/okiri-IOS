// originals — body-free metadata of the shared originals, for building cards.
//
// GET /functions/v1/originals?kind=news,discover&language=en&topics=sports,food&topicIds=12,1203&countries=US
//                            &outlets=cnn.com,espn.com&since=2026-12-01T00:00:00Z&limit=30
//   → { items: OriginalSummary[] }   (id, kind, language, headline, excerpt, lead image with credit,
//                                     topics, topicIds, countries, genre, outletId, outletName, url, publishedAt, hasFullText)
// GET /functions/v1/originals?catalogue=1
//   → { outlets: [{ id, name, stories }] }   (FE-7: the outlets search results have cited, most cited first;
//                                            an outlet's id is its domain, and following it narrows news searches to it)
//
// The article text is never returned here: it is third-party content. A learner
// reads the `rewrite` function's output, made from it at their level.

import { adminClient, json, preflight } from "../_shared/runtime.ts";
import { CONFIG } from "../_shared/config.ts";
import { SupabaseOriginals } from "../_shared/originals_store.ts";
import type { OriginalKind } from "../_shared/originals_types.ts";
import { isSourceLanguage } from "../_shared/languages.ts";

const list = (v: string | null): string[] | undefined => {
  const out = (v ?? "").split(",").map((s) => s.trim()).filter(Boolean).slice(0, 20);
  return out.length ? out : undefined;
};

Deno.serve(async (req) => {
  const pre = preflight(req);
  if (pre) return pre;
  if (req.method !== "GET") return json({ error: "method not allowed" }, 405);
  const url = new URL(req.url);
  const db = adminClient();

  if (url.searchParams.get("catalogue") === "1") {
    try {
      const outlets = (await new SupabaseOriginals(db).sources(500)).map((s) => ({ id: s.id, name: s.name, stories: s.stories }));
      return json({ outlets }, 200, { "cache-control": "public, max-age=600" });
    } catch {
      return json({ error: "could not read the outlets" }, 503);
    }
  }

  const kinds = list(url.searchParams.get("kind"))?.filter((k): k is OriginalKind => CONFIG.originals.kinds.includes(k));
  const languages = list(url.searchParams.get("language"))?.filter(isSourceLanguage);
  const topics = list(url.searchParams.get("topics"))?.filter((t) => CONFIG.newsTagging.topics.includes(t));
  const countries = list(url.searchParams.get("countries"))?.map((c) => c.toUpperCase()).filter((c) => /^[A-Z]{2}$/.test(c));
  const topicIds = list(url.searchParams.get("topicIds"))?.map(Number).filter((n) => Number.isInteger(n) && n > 0);
  const outletIds = list(url.searchParams.get("outlets"))?.map((o) => o.toLowerCase()).filter((o) => /^[a-z0-9][a-z0-9.-]{0,98}[a-z0-9]$/.test(o));
  const sinceRaw = url.searchParams.get("since");
  const since = sinceRaw && !Number.isNaN(Date.parse(sinceRaw)) ? new Date(sinceRaw).toISOString() : undefined;
  const limit = Math.min(Math.max(Number(url.searchParams.get("limit")) || 30, 1), CONFIG.originals.listPageMax);
  try {
    const items = await new SupabaseOriginals(db).list({ kinds, languages, topics, topicIds, countries, outletIds, since, limit });
    return json({ items }, 200, { "cache-control": "public, max-age=120" });
  } catch (e) {
    console.error(`originals list failed: ${e instanceof Error ? e.message : String(e)}`);
    return json({ error: "could not list originals" }, 503);
  }
});
