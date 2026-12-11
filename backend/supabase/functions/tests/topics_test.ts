// FE-4: the topic hierarchy — tree integrity, the copies (seed, iOS), the
// mappings (YouTube topic URLs, category ids, news categories, channel
// defaults), classifier-output validation, the merge by trust, the affinity
// spread and the tagging hook. Language-keyed parts run for "fr" and "xx".

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import { MAX_TOPICS_PER_ITEM } from "../_shared/feed_v2_contract.ts";
import { languageConfig } from "../_shared/languages.ts";
import { classifierInput, classifierPrompt, configuredTopicClassifier, StubTopicClassifier, transcriptHead } from "../_shared/topic_classifier.ts";
import type { TopicClassifier } from "../_shared/topic_classifier.ts";
import { renderTopicSeedSql } from "../_shared/topic_seed.ts";
import { runTopicTagging } from "../_shared/topic_store.ts";
import type { Db } from "../_shared/runtime.ts";
import { tagItem } from "../_shared/topic_tagging.ts";
import type { TaggableItem } from "../_shared/topic_tagging.ts";
import {
  ancestorsOf, backOffAffinity, buildTopicTree, childrenOf, depthOf, deriveChannelDefaults, FEED_TOPICS, feedTopicOf,
  isSensitive, isTasteNode, legacyTopicFor, level1ForFeedTopic, level1Of, mergeTopicSources, nodeForNewsCategory,
  nodeForYouTubeCategory, parseClassifierOutput, siblingsOf, spreadDelta, tagsForChannelDefaults, tagsForWikipediaUrls,
  TOPIC_TREE, TOPIC_TREE_FILE, topicTreeProblems, wikipediaKey,
} from "../_shared/topics.ts";
import type { TopicTag, TopicTreeFile } from "../_shared/topics.ts";
import { topicForCategory } from "../_shared/youtube.ts";
import { languageRuns } from "./support/synthetic_language.ts";

const T = TOPIC_TREE;
const cfg = CONFIG.topics;
const W = (title: string) => `https://en.wikipedia.org/wiki/${title}`;
const sum = (tags: TopicTag[]) => tags.reduce((s, t) => s + t.w, 0);
const close = (a: number, b: number, eps = 1e-9) => Math.abs(a - b) <= eps;
const TREE_JSON = new URL("../_shared/topic_tree_v1.json", import.meta.url);
const SEED_SQL = new URL("../../../seed/topics_v1.sql", import.meta.url);
const IOS_TREE = new URL("../../../../ios/Okiri/Resources/FeedTopicTree.json", import.meta.url);

/** YouTube's documented topicDetails categories (Data API v3, topic IDs list). */
const YOUTUBE_TOPIC_URLS = [
  "Music", "Christian_music", "Classical_music", "Country_music", "Electronic_music", "Hip_hop_music", "Independent_music",
  "Jazz", "Music_of_Asia", "Music_of_Latin_America", "Pop_music", "Reggae", "Rhythm_and_blues", "Rock_music", "Soul_music",
  "Video_game_culture", "Action_game", "Action-adventure_game", "Casual_game", "Music_video_game", "Puzzle_video_game",
  "Racing_video_game", "Role-playing_video_game", "Simulation_video_game", "Sports_game", "Strategy_video_game",
  "Sport", "American_football", "Association_football", "Baseball", "Basketball", "Boxing", "Cricket", "Golf", "Ice_hockey",
  "Mixed_martial_arts", "Motorsport", "Professional_wrestling", "Tennis", "Volleyball", "Physical_fitness",
  "Entertainment", "Humour", "Film", "Performing_arts", "Television_program",
  "Lifestyle_(sociology)", "Fashion", "Physical_attractiveness", "Food", "Hobby", "Pet", "Tourism", "Vehicle", "Health",
  "Society", "Business", "Knowledge", "Politics", "Religion", "Military", "Technology",
].map(W);

/** A small tree for the error cases. */
function miniTree(over: (f: TopicTreeFile) => void = () => {}): TopicTreeFile {
  const f: TopicTreeFile = structuredClone(TOPIC_TREE_FILE);
  over(f);
  return f;
}

// ---------------------------------------------------------------------------
// The tree

Deno.test("the shipped tree is sound: three levels, sizes as planned, every FeedTopic a domain", () => {
  assertEquals(topicTreeProblems(TOPIC_TREE_FILE), []);
  const depth = (d: number) => [...T.nodes.keys()].filter((id) => depthOf(T, id) === d).length;
  assert(depth(1) >= 20 && depth(1) <= 30, `about 25 domains, got ${depth(1)}`);
  assert(depth(2) >= 150 && depth(2) <= 250, `150–250 topics, got ${depth(2)}`);
  assert(depth(3) > 0, "some niches");
  for (const t of FEED_TOPICS) assertEquals(feedTopicOf(T, level1ForFeedTopic(T, t)!), t, t);
  for (const slug of ["food", "beauty_fashion", "animals_nature", "history", "language_learning"]) {
    const id = T.bySlug.get(slug);
    assert(id !== undefined && depthOf(T, id) === 1, `new domain ${slug} (owner decision 10)`);
  }
  for (const id of T.nodes.keys()) {
    const root = level1Of(T, id)!;
    assertEquals(depthOf(T, root), 1);
    assert(FEED_TOPICS.includes(feedTopicOf(T, id)!), `node ${id} reaches a FeedTopic`);
  }
  // Practice cards are a domain but never a taste: nothing on media may carry it.
  const practice = level1ForFeedTopic(T, "learning")!;
  assertEquals(isTasteNode(T, practice), false);
  assertEquals(childrenOf(T, practice).length, 0);
});

Deno.test("integrity checks refuse cycles, orphans, depth 4, duplicates and domains without a FeedTopic", () => {
  const has = (f: TopicTreeFile, fragment: string) =>
    assert(topicTreeProblems(f).some((p) => p.includes(fragment)), `expected "${fragment}" in ${JSON.stringify(topicTreeProblems(f))}`);
  has(miniTree((f) => { f.nodes.find((n) => n.id === 12)!.parent = 1203; f.nodes.find((n) => n.id === 12)!.feedTopic = undefined; }), "cycle");
  has(miniTree((f) => { f.nodes.push({ id: 77, parent: 7777, slug: "orphan", label: "Orphan" }); }), "does not exist");
  has(miniTree((f) => { f.nodes.push({ id: 120111, parent: 12011, slug: "too_deep", label: "Too deep" }); }), "deeper than 3");
  has(miniTree((f) => { f.nodes.push({ id: 1299, parent: 12, slug: "basketball", label: "Again" }); }), "duplicate slug");
  has(miniTree((f) => { f.nodes.push({ id: 1203, parent: 12, slug: "basketball_two", label: "Again" }); }), "duplicate id");
  has(miniTree((f) => { f.nodes.push({ id: 99, parent: null, slug: "orphan_domain", label: "No topic" }); }), "needs feedTopic");
  has(miniTree((f) => { f.nodes.find((n) => n.id === 1203)!.feedTopic = "sports"; }), "only level-1");
  has(miniTree((f) => { f.nodes.find((n) => n.id === 1204)!.wikipedia = [W("Basketball")]; }), "already maps");
  has(miniTree((f) => { f.youtubeCategories["99"] = 424242; }), "is not a node");
  has(miniTree((f) => { f.nodes = f.nodes.filter((n) => n.slug !== "gaming" && n.parent !== 13 && ![1301, 1302].includes(n.parent ?? 0)); }),
    "FeedTopic gaming");
  let threw = false;
  try { buildTopicTree(miniTree((f) => { f.nodes.push({ id: 77, parent: 7777, slug: "orphan", label: "Orphan" }); })); } catch { threw = true; }
  assert(threw, "buildTopicTree throws on a broken file");
});

Deno.test("lookups: parents, ancestors, siblings, sensitive themes", () => {
  assertEquals(ancestorsOf(T, 12031), [1203, 12]);
  assertEquals(level1Of(T, 12031), 12);
  assertEquals(depthOf(T, 999999), null);
  assertEquals(level1Of(T, 999999), null);
  assert(siblingsOf(T, 1203).includes(1201) && !siblingsOf(T, 1203).includes(1203));
  assertEquals(siblingsOf(T, 12), [], "domains have no siblings");
  assert(isSensitive(T, 3107), "war & conflict");
  assert(!isSensitive(T, 3101), "elections are not flagged");
  assert(!isSensitive(T, 1203));
});

Deno.test("the copies are current: the seed renders from the tree and the iOS copy is byte-identical", () => {
  const source = Deno.readTextFileSync(TREE_JSON);
  assertEquals(Deno.readTextFileSync(SEED_SQL), renderTopicSeedSql(JSON.parse(source)),
    "backend/seed/topics_v1.sql is stale: run backend/tools/topics/sync_topic_tree.ts");
  const a = Deno.readFileSync(TREE_JSON);
  const b = Deno.readFileSync(IOS_TREE);
  assertEquals(a.length, b.length, "FeedTopicTree.json length");
  assert(a.every((x, i) => x === b[i]), "FeedTopicTree.json differs from the backend tree: run sync_topic_tree.ts");
});

// ---------------------------------------------------------------------------
// Mappings

Deno.test("every YouTube topic category URL maps to a node; variants and unknown URLs are handled", () => {
  for (const url of YOUTUBE_TOPIC_URLS) assertEquals(tagsForWikipediaUrls(T, [url]).length, 1, url);
  assertEquals(wikipediaKey("http://en.wikipedia.org/wiki/Lifestyle_%28sociology%29"), wikipediaKey(W("Lifestyle_(sociology)")));
  assertEquals(tagsForWikipediaUrls(T, ["https://en.wikipedia.org/wiki/Lifestyle_%28sociology%29"]), [{ id: 40, w: 1 }]);
  assertEquals(tagsForWikipediaUrls(T, [W("Not_a_youtube_topic"), "https://example.com/wiki/Music", "garbage"]), []);
  // The specific node implies its ancestor: "Sport" + "Basketball" is basketball only.
  assertEquals(tagsForWikipediaUrls(T, [W("Sport"), W("Basketball")]), [{ id: 1203, w: 1 }]);
  const mixed = tagsForWikipediaUrls(T, [W("Basketball"), W("Pop_music")]);
  assertEquals(mixed.map((t) => t.id), [1203, 2001]);
  assert(close(sum(mixed), 1));
});

Deno.test("YouTube category ids agree with the app's FeedTopic mapping at level 1", () => {
  for (const id of Array.from({ length: 50 }, (_, i) => String(i))) {
    const legacy = topicForCategory(id);
    const node = nodeForYouTubeCategory(T, id);
    if (legacy !== null) assertEquals(node === null ? null : feedTopicOf(T, node), legacy, `category ${id}`);
  }
  assertEquals(nodeForYouTubeCategory(T, "17"), 12);
  assertEquals(nodeForYouTubeCategory(T, " 10 "), 20);
  assertEquals(nodeForYouTubeCategory(T, "35"), T.bySlug.get("documentaries"), "the server maps more ids than the app");
  assertEquals(nodeForYouTubeCategory(T, null), null);
  assertEquals(nodeForYouTubeCategory(T, "9999"), null);
});

Deno.test("news categories map to the domain the app's FeedTopic(newsCategory:) names", () => {
  const app: Record<string, string> = {
    all: "news", politics: "politics", culture: "culture", sports: "sports", science: "science", economy: "economy",
    society: "society", environment: "environment", technology: "technology",
  };
  for (const [category, topic] of Object.entries(app)) assertEquals(feedTopicOf(T, nodeForNewsCategory(T, category)!), topic, category);
  assertEquals(nodeForNewsCategory(T, "unknown"), null);
});

Deno.test("channel defaults: curated ids become tags; defaults derive from a channel's tagged items", () => {
  assertEquals(tagsForChannelDefaults(T, [12, 999999]), [{ id: 12, w: 1 }], "unknown ids ignored");
  assertEquals(tagsForChannelDefaults(T, [12, 1203]), [{ id: 1203, w: 1 }], "the specific node wins");
  assertEquals(tagsForChannelDefaults(T, [90]), [], "the practice node is never a channel default");
  const items: TopicTag[][] = [
    [{ id: 1203, w: 1 }], [{ id: 12031, w: 1 }], [{ id: 1203, w: 0.6 }, { id: 2001, w: 0.4 }], [{ id: 1201, w: 1 }], [{ id: 1203, w: 1 }],
  ];
  assertEquals(deriveChannelDefaults(T, items), [1203], "basketball carries 72% of the weight; sports is implied");
  assertEquals(deriveChannelDefaults(T, items.slice(0, 2)), [], "too few items");
});

// ---------------------------------------------------------------------------
// The classifier's output

Deno.test("classifier output: only existing taste ids, at most three, weights normalised", () => {
  const ok = parseClassifierOutput(T, { topics: [{ id: 1203, w: 2 }, { id: 2001, w: 1 }, { id: 3001, w: 1 }] });
  assertEquals(ok.problems, []);
  assertEquals(ok.tags.map((t) => t.id), [1203, 2001, 3001]);
  assert(close(sum(ok.tags), 1));
  assertEquals(ok.tags[0].w, 0.5);

  const invented = parseClassifierOutput(T, { topics: [{ id: 424242, w: 1 }, { id: 1203, w: 1 }] });
  assertEquals(invented.tags, [{ id: 1203, w: 1 }]);
  assert(invented.problems.some((p) => p.includes("invented id refused")));

  const many = parseClassifierOutput(T, JSON.stringify({ topics: [1, 2, 3, 4].map((i) => ({ id: [1203, 2001, 3001, 4401][i - 1], w: i })) }));
  assertEquals(many.tags.map((t) => t.id), [4401, 3001, 2001], "the three heaviest");
  assert(many.problems.some((p) => p.includes("kept the 3 heaviest")));

  const bad = parseClassifierOutput(T, { topics: [{ id: 90, w: 1 }, { id: 1203, w: -1 }, { id: 2001, w: 1 }, { id: 2001, w: 1 }, { id: "12", w: 1 }] });
  assertEquals(bad.tags, [{ id: 2001, w: 1 }]);
  assertEquals(bad.problems.length, 4);

  assertEquals(parseClassifierOutput(T, "not json").tags, []);
  assertEquals(parseClassifierOutput(T, [{ id: 1203, w: 1 }]).problems, ["output: expected {topics: [{id, w}]}"]);
  assertEquals(parseClassifierOutput(T, { topics: [] }), { tags: [], problems: [] });
});

// ---------------------------------------------------------------------------
// The merge

Deno.test("merge: trust order channel > YouTube topics > LLM > category for unrelated nodes", () => {
  const tags = mergeTopicSources(T, {
    category: [{ id: 33, w: 1 }], llm: [{ id: 3001, w: 1 }], youtube_topics: [{ id: 2001, w: 1 }], channel: [{ id: 4401, w: 1 }],
  });
  assertEquals(tags.map((t) => t.id), [4401, 2001, 3001], "the category's node is the fourth and is cut");
  assertEquals(tags.map((t) => t.source), ["channel", "youtube_topics", "llm"]);
  assert(tags[0].w > tags[1].w && tags[1].w > tags[2].w);
  assert(close(sum(tags), 1));
  assert(tags.length <= MAX_TOPICS_PER_ITEM && cfg.maxPerItem === MAX_TOPICS_PER_ITEM);
});

Deno.test("merge: a specific node refines its ancestor; owner tags replace the merge", () => {
  const refined = mergeTopicSources(T, { channel: [{ id: 12, w: 1 }], llm: [{ id: 1203, w: 1 }] });
  assertEquals(refined, [{ id: 1203, w: 1, source: "llm" }], "sports + basketball = basketball");
  const deep = mergeTopicSources(T, { channel: [{ id: 12, w: 1 }], youtube_topics: [{ id: 1203, w: 1 }], llm: [{ id: 12031, w: 1 }] });
  assertEquals(deep.map((t) => t.id), [12031]);
  const owner = mergeTopicSources(T, { owner: [{ id: 2002, w: 1 }], channel: [{ id: 12, w: 1 }] });
  assertEquals(owner, [{ id: 2002, w: 1, source: "owner" }]);
});

Deno.test("merge: light nodes dropped, unknown and practice ids ignored, empty stays empty", () => {
  const tags = mergeTopicSources(T, { channel: [{ id: 1203, w: 1 }], category: [{ id: 20, w: 1 }] });
  // channel 1.0 vs category 0.3: music would be 0.23 ≥ 0.15, kept.
  assertEquals(tags.map((t) => t.id), [1203, 20]);
  // Two category nodes at 0.15 each against the channel's 1.0: 0.115 each after normalising, below minWeight.
  const light = mergeTopicSources(T, { channel: [{ id: 1203, w: 1 }], category: [{ id: 20, w: 0.5 }, { id: 30, w: 0.5 }] });
  assertEquals(light, [{ id: 1203, w: 1, source: "channel" }]);
  assertEquals(mergeTopicSources(T, { llm: [{ id: 424242, w: 1 }, { id: 90, w: 1 }] }), []);
  assertEquals(mergeTopicSources(T, {}), []);
  assertEquals(legacyTopicFor(T, tags), "sports");
  assertEquals(legacyTopicFor(T, []), null);
});

// ---------------------------------------------------------------------------
// The affinity spread (mirrors the app's FeedTopicSpread)

Deno.test("spread: a delta writes the node and half to its parent, never the siblings", () => {
  const writes = spreadDelta(T, 1203, 0.4);
  assertEquals([...writes.entries()], [[1203, 0.4], [12, 0.2]]);
  assertEquals(spreadDelta(T, 12, 0.4).size, 1, "a domain has no parent to write");
  assertEquals(spreadDelta(T, 999999, 0.4).size, 0);
  const a = new Map(writes);
  const read = (id: number) => a.get(id) ?? 0;
  assert(close(backOffAffinity(T, 1203, read), 0.4 + 0.5 * 0.2));
  assert(close(backOffAffinity(T, 1201, read), 0.5 * 0.2), "a sibling gains only through the parent");
  assert(close(backOffAffinity(T, 12011, read), 0.25 * 0.2), "a niche under a sibling reads the grandparent share");
  assertEquals(backOffAffinity(T, 2001, read), 0, "another domain gains nothing");
});

// ---------------------------------------------------------------------------
// Tagging (fr and xx)

const item = (over: Partial<TaggableItem> = {}): TaggableItem => ({
  id: "AAAAAAAAA01", channel_id: "UCaaaaaaaaaaaaaaaaaaaaaa", title: "placeholder title", description: "placeholder description",
  category_id: "17", topic_categories: [W("Sport")], topic: "sports", ...over,
});

Deno.test("tagging: every source merged; the stub classifier sees the item's language; fr and xx", async () => {
  for (const { code, cfg: c } of languageRuns()) {
    const lang = languageConfig(c, code)!;
    const stub = new StubTopicClassifier(() => ({ topics: [{ id: 12031, w: 0.8 }, { id: 424242, w: 0.2 }] }));
    const budget = { classifier: stub, callsLeft: 0 };
    const r = await tagItem(item(), { tree: T, lang, channelTopicIds: [1203], transcriptHead: "w1 w2", budget });
    assertEquals(r.tags.map((t) => t.id), [12031], code);
    assertEquals(r.legacyTopic, "sports");
    assert(r.classified && r.classifierProblems.some((p) => p.includes("invented")), code);
    assertEquals(stub.calls[0].language, code);
    assertEquals(stub.calls[0].languageName, lang.displayName);
    assertEquals(stub.calls[0].transcriptHead, "w1 w2");
    assertEquals(budget.callsLeft, 0, "a stub is not billable");
  }
});

Deno.test("tagging: no classifier, a failing classifier, the legacy fallback, the daily budget", async () => {
  const lang = languageConfig(CONFIG, "fr")!;
  const plain = await tagItem(item({ topic_categories: [], category_id: "10" }), { tree: T, lang, channelTopicIds: [], budget: { classifier: null, callsLeft: 0 } });
  assertEquals(plain.tags, [{ id: 20, w: 1, source: "category" }]);
  assertEquals(plain.classified, false);

  const failing: TopicClassifier = { id: "boom", billable: false, classify: () => Promise.reject(new Error("timeout")) };
  const failed = await tagItem(item(), { tree: T, lang, channelTopicIds: [], budget: { classifier: failing, callsLeft: 0 } });
  assertEquals(failed.tags.map((t) => t.id), [12], "YouTube topics and the category still tag it");
  assert(failed.classifierProblems[0].includes("timeout"));

  const legacy = await tagItem(item({ topic_categories: [], category_id: null, topic: "travel" }), { tree: T, lang, channelTopicIds: [], budget: { classifier: null, callsLeft: 0 } });
  assertEquals(legacy.tags, [{ id: 51, w: 1, source: "legacy" }], "an item no source tags keeps its domain");

  let calls = 0;
  const paid: TopicClassifier = { id: "paid", billable: true, classify: () => { calls++; return Promise.resolve({ topics: [{ id: 1203, w: 1 }] }); } };
  const budget = { classifier: paid, callsLeft: 1 };
  await tagItem(item(), { tree: T, lang, channelTopicIds: [], budget });
  const second = await tagItem(item(), { tree: T, lang, channelTopicIds: [], budget });
  assertEquals(calls, 1, "the cap stops the second call");
  assertEquals(budget.callsLeft, 0);
  assertEquals(second.classified, false);
});

Deno.test("classifier input and prompt: public metadata only, trimmed; the list holds only taste nodes", () => {
  assertEquals(configuredTopicClassifier(() => "set"), null, "no client handed in: no live classifier (topic_tagger_test covers the live one)");
  const head = transcriptHead([{ text: "a b  c", start: 0, duration: 1 }, { text: "d e", start: 1, duration: 1 }], 4);
  assertEquals(head, "a b c d");
  for (const { code, cfg: c } of languageRuns()) {
    const lang = languageConfig(c, code)!;
    const input = classifierInput({ id: "x", title: " t ", description: "d".repeat(2000), tags: Array(40).fill("tag") }, lang, head);
    assertEquals(input.title, "t");
    assertEquals(input.description.length, cfg.classifierDescriptionChars);
    assertEquals(input.tags.length, cfg.classifierMaxTags);
    const prompt = classifierPrompt(T, input);
    assert(prompt.system.includes("1203\tSports > Basketball"));
    assert(!prompt.system.includes("Practice"), "the practice node is not offered");
    assertEquals(JSON.parse(prompt.user).language, lang.displayName);
  }
});

Deno.test("the enrich hook: queue → tags written per item, preferred ids passed, classifier spend recorded", async () => {
  for (const { code, cfg: c } of languageRuns()) {
    const rpcs: Array<{ name: string; args: Record<string, unknown> }> = [];
    const db = {
      rpc: (name: string, args: Record<string, unknown>) => {
        rpcs.push({ name, args });
        if (name === "topic_tag_queue") return Promise.resolve({ data: [item(), item({ id: "AAAAAAAAA02", channel_id: null, topic_categories: [], category_id: "23" })], error: null });
        return Promise.resolve({ data: null, error: null });
      },
      from: (table: string) => {
        const q = {
          select: () => q, in: () => q, eq: () => q,
          then: (res: (v: unknown) => unknown) => Promise.resolve(table === "channels"
            ? { data: [{ id: "UCaaaaaaaaaaaaaaaaaaaaaa", topic_ids: [1203] }], error: null }
            : { data: [{ units: 499 }], error: null }).then(res),
        };
        return q;
      },
    } as unknown as Db;
    const paid: TopicClassifier = { id: "paid", billable: true, classify: () => Promise.resolve({ topics: [{ id: 12031, w: 1 }] }) };
    const stats = await runTopicTagging(db, {
      tree: T, lang: languageConfig(c, code)!, cfg, day: "2026-12-07", classifier: paid,
      heads: new Map([["AAAAAAAAA02", "w"]]), timeLeft: () => 1_000,
    });
    assertEquals(stats.tagged, 2, code);
    assertEquals(stats.classified, 1, "one call left under the cap (500 − 499)");
    const queue = rpcs.find((r) => r.name === "topic_tag_queue")!;
    assertEquals(queue.args.p_language, code);
    assertEquals(queue.args.p_prefer, ["AAAAAAAAA02"]);
    const writes = rpcs.filter((r) => r.name === "set_item_topics");
    assertEquals(writes.map((w) => w.args.p_item_id), ["AAAAAAAAA01", "AAAAAAAAA02"]);
    assertEquals((writes[0].args.p_tags as TopicTag[]).map((t) => t.id), [12031], "channel basketball refined by the classifier");
    assertEquals((writes[1].args.p_tags as TopicTag[]).map((t) => t.id), [14], "category 23 is comedy");
    assert(writes.every((w) => w.args.p_language === code && w.args.p_version === cfg.taggerVersion));
    const spend = rpcs.find((r) => r.name === "record_quota_usage")!;
    assertEquals(spend.args, { p_day: "2026-12-07", p_provider: "openrouter", p_kind: "topic_classifier", p_units: 1, p_calls: 1 });
  }
});
