import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { canonicalUrl, titleSimilarity } from "../_shared/text_utils.ts";
import { countryFromUrl, freshness, isDuplicate, keywordTopics, newsExpiry, sectionTopics, tagItem, validateTopics } from "../_shared/news_tagging.ts";
import { outlet } from "./originals_fixtures.ts";

Deno.test("section words from categories and URL path map to topics", () => {
  assertEquals(sectionTopics(["Sport"], "https://x.example.test/a"), ["sports"]);
  assertEquals(sectionTopics([], "https://x.example.test/world/europe/story-1"), ["world"]);
  assertEquals(sectionTopics(["Recipes"], "https://x.example.test/lifestyle/a"), ["food", "lifestyle"]);
  assertEquals(sectionTopics([], "https://x.example.test/zzz"), []);
});

Deno.test("keywords need at least two hits for a topic", () => {
  assertEquals(keywordTopics("The coach praised the player after the match"), ["sports"]);
  assertEquals(keywordTopics("A match was played"), []);
});

Deno.test("tagItem: rules first, topical outlet prior, classifier flagged when nothing matches", () => {
  const generic = tagItem({ headline: "Something happened", excerpt: "", categories: [], url: "https://x.example.test/a", outlet: outlet() });
  assertEquals(generic.needsClassifier, true);
  const sport = tagItem({ headline: "Final", excerpt: "", categories: ["sports"], url: "https://x.example.test/a", outlet: outlet() });
  assertEquals(sport.topics, ["sports"]);
  assertEquals(sport.needsClassifier, false);
  const topical = tagItem({ headline: "Hmm", excerpt: "", categories: [], url: "https://x.example.test/a", outlet: outlet({ scope: "topical", topics: ["food"] }) });
  assertEquals(topical.topics, ["food"]);
});

Deno.test("countries: outlet's own, else ccTLD for country outlets", () => {
  assertEquals(countryFromUrl("https://www.thing.co.uk/a"), "GB");
  assertEquals(countryFromUrl("https://cnn.com/a"), null);
  const t = tagItem({ headline: "h", excerpt: "", categories: [], url: "https://paper.com.br/a", outlet: outlet({ scope: "country", countries: [] }) });
  assertEquals(t.countries, ["BR"]);
  const own = tagItem({ headline: "h", excerpt: "", categories: [], url: "https://x.example.test/a", outlet: outlet({ scope: "country", countries: ["US"] }) });
  assertEquals(own.countries, ["US"]);
});

Deno.test("classifier output is constrained to the topic list", () => {
  assertEquals(validateTopics(["sports", "made_up", "sports", "food", "travel", "world", "politics"]), ["sports", "food", "travel", "world"]);
  assertEquals(validateTopics("sports"), []);
});

Deno.test("dedupe: tracking params, same story from two outlets, window", () => {
  assertEquals(canonicalUrl("https://www.Example.test/a/?utm_source=x&b=1&fbclid=z#frag"), "https://example.test/a?b=1");
  assertEquals(canonicalUrl("ftp://x"), null);
  const known = [{ canonicalUrl: "https://example.test/a", headline: "Port Alder votes to rebuild its harbour market", publishedAt: "2026-12-07T08:00:00Z" }];
  assert(isDuplicate({ canonicalUrl: "https://example.test/a", headline: "different", publishedAt: null }, known));
  assert(isDuplicate({ canonicalUrl: "https://other.test/b", headline: "Port Alder votes to rebuild harbour market", publishedAt: "2026-12-07T10:00:00Z" }, known));
  assert(!isDuplicate({ canonicalUrl: "https://other.test/b", headline: "Port Alder votes to rebuild its harbour market", publishedAt: "2026-11-20T10:00:00Z" }, known));
  assert(!isDuplicate({ canonicalUrl: "https://other.test/c", headline: "Completely unrelated headline today", publishedAt: null }, known));
  assert(titleSimilarity("Élections à Paris", "elections a paris") > 0.9);
});

Deno.test("expiry is 7 days after publication; freshness halves every half-life", () => {
  const fetched = new Date("2026-12-07T09:00:00Z");
  assertEquals(newsExpiry("2026-12-07T08:00:00Z", fetched), "2026-12-14T08:00:00.000Z");
  // An old publication date cannot make an item expire before it was fetched.
  assert(Date.parse(newsExpiry("2026-12-01T00:00:00Z", fetched)) > fetched.getTime());
  const now = new Date("2026-12-07T09:00:00Z");
  assertEquals(freshness("2026-12-07T09:00:00Z", now), 1);
  assert(Math.abs(freshness("2026-12-05T21:00:00Z", now) - 0.5) < 1e-9);
  assertEquals(freshness(null, now), 0.5);
});
