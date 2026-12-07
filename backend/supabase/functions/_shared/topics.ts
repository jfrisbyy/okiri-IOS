// topics.ts — the topic hierarchy (FE-4, build plan §2.3, §2.4 and FE-4).
//
// The tree is DATA: topic_tree_v1.json beside this file (English labels and ids
// only, language-neutral; owner review pending, owner decision 10). It is the
// source of truth for three copies kept identical by tests:
//   • backend/seed/topics_v1.sql (the `topics` rows, migration 0009), rendered by
//     topic_seed.ts and written by backend/tools/topics/sync_topic_tree.ts;
//   • ios/FluentFrenchIOS/Resources/FeedTopicTree.json (byte-identical copy).
//
// Three levels: level 1 is a domain (the app's FeedTopic raw values, plus food,
// beauty & fashion, animals & nature, history and learning the language),
// level 2 a topic, level 3 a niche. Ids are stable forever: a node is retired,
// never renumbered or reused. Code never derives a parent from an id's digits;
// `parent` is the truth.
//
// This module is pure (no Deno APIs, no network): the tree and its lookups, the
// mappings from YouTube topic categories (Wikipedia URLs), YouTube category ids,
// news categories and channel defaults, validation of a constrained
// classifier's output, the merge of every tagging source by trust, and the
// affinity spread the device's taste uses (FeedTopicTree.swift mirrors it).

import TREE_V1_JSON from "./topic_tree_v1.json" with { type: "json" };
import { CONFIG } from "./config.ts";
import type { FeedTopic } from "./types.ts";

/** The app's FeedTopic raw values (Models/FeedItem.swift), in enum order. */
export const FEED_TOPICS: readonly FeedTopic[] = [
  "education", "music", "entertainment", "comedy", "film", "gaming", "sports", "travel", "lifestyle",
  "news", "politics", "culture", "science", "technology", "economy", "society", "environment", "learning",
];

/** The tree file's contract name. */
export const TOPIC_TREE_CONTRACT = "okiri.topic-tree";
/** Deepest level the tree may have. */
export const MAX_TOPIC_DEPTH = 3;

/** One node as the tree file stores it. */
export interface TopicNode {
  id: number;
  /** Null for a level-1 domain. */
  parent: number | null;
  /** Unique, lower snake case. */
  slug: string;
  /** English label (the UI language); never target-language text. */
  label: string;
  /** Level 1 only: the FeedTopic raw value the wire field `topic` carries. */
  feedTopic?: FeedTopic;
  /** False for nodes that are not a taste (Okiri's practice cards). Default true. */
  taste?: boolean;
  /** Sensitive theme; applies to the node and every descendant (§2.5). */
  sensitive?: boolean;
  /** YouTube topicDetails.topicCategories URLs that mean this node. */
  wikipedia?: string[];
  /** English note for curators and the classifier prompt. */
  description?: string;
}

/** The tree file (topic_tree_v1.json). */
export interface TopicTreeFile {
  contract: string;
  version: number;
  status?: string;
  notes?: string;
  /** YouTube videoCategoryId → node id. */
  youtubeCategories: Record<string, number>;
  /** The app's NewsCategory raw value → node id. */
  newsCategories: Record<string, number>;
  nodes: TopicNode[];
}

/** A node with a weight (item tags: weights sum to 1). */
export interface TopicTag {
  id: number;
  w: number;
}

/** Who said an item is about a node, most trusted first (build plan FE-4). */
export const TOPIC_SOURCES = ["owner", "channel", "youtube_topics", "llm", "category", "legacy"] as const;
export type TopicSource = typeof TOPIC_SOURCES[number];

/** A merged tag and the most trusted source that asserted that node. */
export interface SourcedTopicTag extends TopicTag {
  source: TopicSource;
}

/** The lookups built once from a tree file. */
export interface TopicTree {
  version: number;
  nodes: ReadonlyMap<number, TopicNode>;
  children: ReadonlyMap<number, readonly number[]>;
  bySlug: ReadonlyMap<string, number>;
  byWikipedia: ReadonlyMap<string, number>;
  youtubeCategories: ReadonlyMap<string, number>;
  newsCategories: ReadonlyMap<string, number>;
  /** Level-1 node ids in file order. */
  roots: readonly number[];
}

/** Widens `as const` literals so a caller (or a test) may pass other values of the same shape. */
type Widened<T> = T extends number ? number : T extends string ? string : T extends boolean ? boolean
  : { readonly [K in keyof T]: Widened<T[K]> };

export type TopicsConfig = Widened<typeof CONFIG.topics>;

const SLUG = /^[a-z0-9]+(_[a-z0-9]+)*$/;
const isObject = (v: unknown): v is Record<string, unknown> => typeof v === "object" && v !== null && !Array.isArray(v);

/**
 * The key a Wikipedia topic URL is matched by: the article title, decoded,
 * spaces as underscores, lower case. "http://en.wikipedia.org/wiki/Lifestyle_%28sociology%29"
 * and "https://en.wikipedia.org/wiki/Lifestyle_(sociology)" share a key. Null for
 * anything that is not an English Wikipedia article URL.
 */
export function wikipediaKey(url: string): string | null {
  const m = /^https?:\/\/en\.(?:m\.)?wikipedia\.org\/wiki\/([^?#]+)/i.exec(url.trim());
  if (!m) return null;
  let title = m[1];
  try {
    title = decodeURIComponent(title);
  } catch {
    // keep the raw title
  }
  title = title.replace(/ /g, "_").replace(/\/+$/, "");
  return title === "" ? null : title.toLowerCase();
}

/** Every way a tree file breaks the rules (empty when it is sound). */
export function topicTreeProblems(input: unknown): string[] {
  if (!isObject(input)) return ["tree: not an object"];
  const out: string[] = [];
  if (input.contract !== TOPIC_TREE_CONTRACT) out.push(`contract: expected ${TOPIC_TREE_CONTRACT}`);
  if (!Number.isInteger(input.version) || (input.version as number) < 1) out.push("version: expected a positive integer");
  if (!Array.isArray(input.nodes) || input.nodes.length === 0) return [...out, "nodes: expected a non-empty array"];
  const nodes = input.nodes as unknown[];
  const ids = new Map<number, Record<string, unknown>>();
  const slugs = new Set<string>();
  const wiki = new Map<string, number>();
  nodes.forEach((n, i) => {
    if (!isObject(n)) { out.push(`nodes[${i}]: not an object`); return; }
    const id = n.id;
    if (!Number.isInteger(id) || (id as number) <= 0) { out.push(`nodes[${i}]: id must be a positive integer`); return; }
    if (ids.has(id as number)) out.push(`node ${id}: duplicate id`);
    ids.set(id as number, n);
    if (typeof n.slug !== "string" || !SLUG.test(n.slug)) out.push(`node ${id}: slug must be lower snake case`);
    else if (slugs.has(n.slug)) out.push(`node ${id}: duplicate slug ${n.slug}`);
    else slugs.add(n.slug);
    if (typeof n.label !== "string" || n.label.trim() === "") out.push(`node ${id}: empty label`);
    if (n.parent !== null && !Number.isInteger(n.parent)) out.push(`node ${id}: parent must be null or an id`);
    if (n.taste !== undefined && typeof n.taste !== "boolean") out.push(`node ${id}: taste must be a boolean`);
    if (n.sensitive !== undefined && typeof n.sensitive !== "boolean") out.push(`node ${id}: sensitive must be a boolean`);
    if (n.description !== undefined && typeof n.description !== "string") out.push(`node ${id}: description must be a string`);
    if (n.wikipedia !== undefined) {
      if (!Array.isArray(n.wikipedia)) out.push(`node ${id}: wikipedia must be an array`);
      else for (const url of n.wikipedia) {
        const key = typeof url === "string" ? wikipediaKey(url) : null;
        if (!key) out.push(`node ${id}: ${String(url)} is not an English Wikipedia URL`);
        else if (wiki.has(key)) out.push(`node ${id}: ${url} already maps to node ${wiki.get(key)}`);
        else wiki.set(key, id as number);
      }
    }
  });
  // Parents, depth and cycles.
  for (const [id, n] of ids) {
    const seen = new Set<number>([id]);
    let depth = 1;
    let p = n.parent as number | null;
    while (p !== null && p !== undefined) {
      const parent = ids.get(p);
      if (!parent) { out.push(`node ${id}: parent ${p} does not exist`); break; }
      if (seen.has(p)) { out.push(`node ${id}: cycle through ${p}`); break; }
      seen.add(p);
      depth += 1;
      p = parent.parent as number | null;
    }
    if (depth > MAX_TOPIC_DEPTH) out.push(`node ${id}: depth ${depth} is deeper than ${MAX_TOPIC_DEPTH}`);
    const isRoot = n.parent === null;
    if (isRoot) {
      if (typeof n.feedTopic !== "string" || !(FEED_TOPICS as readonly string[]).includes(n.feedTopic)) {
        out.push(`node ${id}: a level-1 node needs feedTopic, a FeedTopic raw value`);
      }
    } else if (n.feedTopic !== undefined) {
      out.push(`node ${id}: only level-1 nodes carry feedTopic`);
    }
  }
  // Every FeedTopic is a level-1 slug (the 18 existing raw values are kept).
  const rootSlugs = new Set([...ids.values()].filter((n) => n.parent === null).map((n) => n.slug));
  for (const t of FEED_TOPICS) if (!rootSlugs.has(t)) out.push(`FeedTopic ${t} is not a level-1 slug`);
  for (const [field, map] of [["youtubeCategories", input.youtubeCategories], ["newsCategories", input.newsCategories]] as const) {
    if (!isObject(map)) { out.push(`${field}: expected an object`); continue; }
    for (const [k, v] of Object.entries(map)) {
      if (!Number.isInteger(v) || !ids.has(v as number)) out.push(`${field}.${k}: ${String(v)} is not a node`);
      else if (ids.get(v as number)!.taste === false) out.push(`${field}.${k}: ${v} is not a taste node`);
    }
  }
  return out;
}

/** The lookups for a tree file. Throws when the file breaks the rules. */
export function buildTopicTree(file: TopicTreeFile): TopicTree {
  const problems = topicTreeProblems(file);
  if (problems.length > 0) throw new Error(`topic tree: ${problems.slice(0, 5).join("; ")}`);
  const nodes = new Map<number, TopicNode>();
  const children = new Map<number, number[]>();
  const bySlug = new Map<string, number>();
  const byWikipedia = new Map<string, number>();
  const roots: number[] = [];
  for (const n of file.nodes) {
    nodes.set(n.id, n);
    bySlug.set(n.slug, n.id);
    if (n.parent === null) roots.push(n.id);
    else children.set(n.parent, [...(children.get(n.parent) ?? []), n.id]);
    for (const url of n.wikipedia ?? []) byWikipedia.set(wikipediaKey(url)!, n.id);
  }
  return {
    version: file.version,
    nodes,
    children,
    bySlug,
    byWikipedia,
    youtubeCategories: new Map(Object.entries(file.youtubeCategories)),
    newsCategories: new Map(Object.entries(file.newsCategories)),
    roots,
  };
}

/** The shipped tree file. */
export const TOPIC_TREE_FILE: TopicTreeFile = TREE_V1_JSON as unknown as TopicTreeFile;
/** The shipped tree (v1). */
export const TOPIC_TREE: TopicTree = buildTopicTree(TOPIC_TREE_FILE);

// ---------------------------------------------------------------------------
// Lookups

export function parentOf(tree: TopicTree, id: number): number | null {
  return tree.nodes.get(id)?.parent ?? null;
}

/** Parent, grandparent, … (nearest first). Empty for a level-1 or unknown node. */
export function ancestorsOf(tree: TopicTree, id: number): number[] {
  const out: number[] = [];
  let p = parentOf(tree, id);
  while (p !== null && out.length < MAX_TOPIC_DEPTH) {
    out.push(p);
    p = parentOf(tree, p);
  }
  return out;
}

/** 1 for a domain, 2 for a topic, 3 for a niche; null for an unknown id. */
export function depthOf(tree: TopicTree, id: number): number | null {
  return tree.nodes.has(id) ? ancestorsOf(tree, id).length + 1 : null;
}

/** The level-1 node above (or at) `id`; null for an unknown id. */
export function level1Of(tree: TopicTree, id: number): number | null {
  if (!tree.nodes.has(id)) return null;
  const a = ancestorsOf(tree, id);
  return a.length === 0 ? id : a[a.length - 1];
}

export function childrenOf(tree: TopicTree, id: number): readonly number[] {
  return tree.children.get(id) ?? [];
}

/** Nodes with the same parent (level-1 nodes have no siblings: domains are not "adjacent"). */
export function siblingsOf(tree: TopicTree, id: number): number[] {
  const p = parentOf(tree, id);
  return p === null ? [] : childrenOf(tree, p).filter((c) => c !== id);
}

/** True when `id` is strictly below `ancestor`. */
export function isDescendant(tree: TopicTree, id: number, ancestor: number): boolean {
  return ancestorsOf(tree, id).includes(ancestor);
}

/** Every node below `id` (children first, then grandchildren). */
export function descendantsOf(tree: TopicTree, id: number): number[] {
  const out: number[] = [];
  const queue = [...childrenOf(tree, id)];
  while (queue.length > 0) {
    const c = queue.shift()!;
    out.push(c);
    queue.push(...childrenOf(tree, c));
  }
  return out;
}

/** Sensitive when the node or any ancestor is flagged. */
export function isSensitive(tree: TopicTree, id: number): boolean {
  return [id, ...ancestorsOf(tree, id)].some((n) => tree.nodes.get(n)?.sensitive === true);
}

/** A node media may be tagged with (known, and a taste: not Okiri's practice node). */
export function isTasteNode(tree: TopicTree, id: number): boolean {
  if (!tree.nodes.has(id)) return false;
  return [id, ...ancestorsOf(tree, id)].every((n) => tree.nodes.get(n)?.taste !== false);
}

/** The FeedTopic raw value of the node's domain (the wire field `topic`); null for an unknown id. */
export function feedTopicOf(tree: TopicTree, id: number): FeedTopic | null {
  const root = level1Of(tree, id);
  return root === null ? null : tree.nodes.get(root)?.feedTopic ?? null;
}

/** The level-1 node for a legacy FeedTopic raw value (`videos.topic`, `channels.topics`). */
export function level1ForFeedTopic(tree: TopicTree, topic: string): number | null {
  const id = tree.bySlug.get(topic);
  return id !== undefined && parentOf(tree, id) === null ? id : null;
}

// ---------------------------------------------------------------------------
// Sources

/** Rounds weights to 3 decimals so they still sum to exactly 1 (the largest absorbs the rest). */
function roundToOne(tags: TopicTag[]): TopicTag[] {
  if (tags.length === 0) return [];
  const rounded = tags.map((t) => ({ id: t.id, w: Math.round(t.w * 1000) / 1000 }));
  const rest = Math.round((1 - rounded.reduce((s, t) => s + t.w, 0)) * 1000) / 1000;
  let top = 0;
  rounded.forEach((t, i) => { if (t.w > rounded[top].w) top = i; });
  rounded[top].w = Math.round((rounded[top].w + rest) * 1000) / 1000;
  return rounded;
}

/** Weights normalised to sum to 1, order kept. Non-positive weights are dropped. */
export function normaliseTags(tags: TopicTag[]): TopicTag[] {
  const kept = tags.filter((t) => Number.isFinite(t.w) && t.w > 0);
  const sum = kept.reduce((s, t) => s + t.w, 0);
  return sum > 0 ? roundToOne(kept.map((t) => ({ id: t.id, w: t.w / sum }))) : [];
}

/** Drops ancestors of other listed nodes: the specific node already implies them. */
function mostSpecific(tree: TopicTree, ids: number[]): number[] {
  const unique = [...new Set(ids)];
  return unique.filter((a) => !unique.some((d) => d !== a && isDescendant(tree, d, a)));
}

/** Equal-weight tags, the most specific nodes only, at most `max`. */
function equalTags(tree: TopicTree, ids: number[], max: number): TopicTag[] {
  const kept = mostSpecific(tree, ids.filter((id) => isTasteNode(tree, id))).slice(0, max);
  return normaliseTags(kept.map((id) => ({ id, w: 1 })));
}

/** Tags from YouTube's topicDetails.topicCategories (Wikipedia URLs); unknown URLs are ignored. */
export function tagsForWikipediaUrls(tree: TopicTree, urls: readonly string[], cfg: TopicsConfig = CONFIG.topics): TopicTag[] {
  const ids: number[] = [];
  for (const url of urls) {
    const key = wikipediaKey(url);
    const id = key === null ? undefined : tree.byWikipedia.get(key);
    if (id !== undefined) ids.push(id);
  }
  return equalTags(tree, ids, cfg.maxPerItem);
}

/** The node for a YouTube videoCategoryId (null for an unmapped id). */
export function nodeForYouTubeCategory(tree: TopicTree, categoryId: string | null | undefined): number | null {
  return tree.youtubeCategories.get((categoryId ?? "").trim()) ?? null;
}

/** Tags from a YouTube videoCategoryId (the least trusted machine source). */
export function tagsForYouTubeCategory(tree: TopicTree, categoryId: string | null | undefined): TopicTag[] {
  const id = nodeForYouTubeCategory(tree, categoryId);
  return id === null ? [] : [{ id, w: 1 }];
}

/** The node for a news category (the app's NewsCategory raw value; FE-14 maps outlet sections onto these). */
export function nodeForNewsCategory(tree: TopicTree, category: string): number | null {
  return tree.newsCategories.get(category) ?? null;
}

/** Tags from a channel's defaults (`channels.topic_ids`); unknown or non-taste ids are ignored. */
export function tagsForChannelDefaults(tree: TopicTree, topicIds: readonly number[], cfg: TopicsConfig = CONFIG.topics): TopicTag[] {
  return equalTags(tree, topicIds.filter((id) => tree.nodes.has(id)), cfg.maxPerItem);
}

/**
 * A channel's default nodes from its tagged items: every node (or an ancestor of
 * one) that carries at least `channelDefaultMinShare` of the channel's tag weight,
 * most specific first, at most `maxPerItem`. Needs `channelDefaultMinItems` items.
 */
export function deriveChannelDefaults(tree: TopicTree, items: readonly TopicTag[][], cfg: TopicsConfig = CONFIG.topics): number[] {
  if (items.length < cfg.channelDefaultMinItems) return [];
  const mass = new Map<number, number>();
  for (const tags of items) {
    for (const t of tags) {
      if (!tree.nodes.has(t.id)) continue;
      for (const n of [t.id, ...ancestorsOf(tree, t.id)]) mass.set(n, (mass.get(n) ?? 0) + t.w);
    }
  }
  const qualifying = [...mass.entries()]
    .filter(([, m]) => m / items.length >= cfg.channelDefaultMinShare)
    .map(([id]) => id);
  const specific = mostSpecific(tree, qualifying);
  specific.sort((a, b) => (mass.get(b)! - mass.get(a)!) || (a - b));
  return specific.slice(0, cfg.maxPerItem);
}

// ---------------------------------------------------------------------------
// The constrained classifier's output

/** What a classifier answer becomes, and why parts of it were refused. */
export interface ClassifierOutput {
  tags: TopicTag[];
  problems: string[];
}

/**
 * Validates a classifier answer, which must be `{"topics": [{"id": <node id>, "w": <weight>}]}`.
 * Refuses invented ids, non-taste nodes, duplicates and bad weights; keeps at most
 * `maxPerItem` (heaviest first) and normalises the weights to sum to 1.
 */
export function parseClassifierOutput(tree: TopicTree, raw: unknown, cfg: TopicsConfig = CONFIG.topics): ClassifierOutput {
  const problems: string[] = [];
  let value = raw;
  if (typeof value === "string") {
    try {
      value = JSON.parse(value);
    } catch {
      return { tags: [], problems: ["output: not JSON"] };
    }
  }
  if (!isObject(value) || !Array.isArray(value.topics)) return { tags: [], problems: ["output: expected {topics: [{id, w}]}"] };
  const seen = new Set<number>();
  const kept: TopicTag[] = [];
  value.topics.forEach((t, i) => {
    if (!isObject(t) || !Number.isInteger(t.id)) { problems.push(`topics[${i}]: expected {id: integer, w: number}`); return; }
    const id = t.id as number;
    const w = typeof t.w === "number" ? t.w : NaN;
    if (!tree.nodes.has(id)) { problems.push(`topics[${i}]: ${id} is not a node (invented id refused)`); return; }
    if (!isTasteNode(tree, id)) { problems.push(`topics[${i}]: ${id} is not a taste node`); return; }
    if (seen.has(id)) { problems.push(`topics[${i}]: ${id} repeated`); return; }
    if (!Number.isFinite(w) || w <= 0) { problems.push(`topics[${i}]: weight must be a positive number`); return; }
    seen.add(id);
    kept.push({ id, w });
  });
  kept.sort((a, b) => (b.w - a.w) || (a.id - b.id));
  if (kept.length > cfg.maxPerItem) problems.push(`topics: ${kept.length} nodes, kept the ${cfg.maxPerItem} heaviest`);
  return { tags: normaliseTags(kept.slice(0, cfg.maxPerItem)), problems };
}

// ---------------------------------------------------------------------------
// Merging every source

/** Each source's tags for one item (a source may be missing or empty). */
export type TopicSourceTags = Partial<Record<TopicSource, readonly TopicTag[]>>;

/**
 * One item's tags from every source, by trust: owner > channel > YouTube topics >
 * LLM > category > legacy (build plan FE-4). Owner tags, when present, are the answer.
 * Otherwise each source's normalised weights count at its trust weight
 * (`CONFIG.topics.trust`); a node's support then flows down to the more specific
 * nodes below it that some source named (a channel's "sports" and the
 * classifier's "basketball" become "basketball"), the strongest `maxPerItem`
 * nodes are kept, any below `minWeight` dropped, and the weights normalised.
 * Unknown and non-taste ids are ignored. Each tag names the most trusted
 * source that asserted that exact node.
 */
export function mergeTopicSources(tree: TopicTree, sources: TopicSourceTags, cfg: TopicsConfig = CONFIG.topics): SourcedTopicTag[] {
  const clean = (tags: readonly TopicTag[] | undefined) =>
    normaliseTags((tags ?? []).filter((t) => isTasteNode(tree, t.id) && Number.isFinite(t.w) && t.w > 0).map((t) => ({ ...t })));
  const owner = clean(sources.owner);
  if (owner.length > 0) {
    const top = owner.sort((a, b) => (b.w - a.w) || (a.id - b.id)).slice(0, cfg.maxPerItem);
    return normaliseTags(top).map((t) => ({ ...t, source: "owner" as const }));
  }
  const score = new Map<number, number>();
  const best = new Map<number, TopicSource>();
  for (const source of TOPIC_SOURCES) {
    if (source === "owner") continue;
    const trust = cfg.trust[source];
    for (const t of clean(sources[source])) {
      score.set(t.id, (score.get(t.id) ?? 0) + trust * t.w);
      if (!best.has(t.id)) best.set(t.id, source);
    }
  }
  // Support flows down to named descendants, shallowest ancestors first.
  const byDepth = [...score.keys()].sort((a, b) => (depthOf(tree, a)! - depthOf(tree, b)!) || (a - b));
  for (const a of byDepth) {
    const below = [...score.keys()].filter((d) => isDescendant(tree, d, a));
    if (below.length === 0) continue;
    const mass = score.get(a)!;
    const total = below.reduce((s, d) => s + score.get(d)!, 0);
    for (const d of below) score.set(d, score.get(d)! + mass * (score.get(d)! / total));
    score.delete(a);
  }
  const rank = (id: number) => TOPIC_SOURCES.indexOf(best.get(id)!);
  const ranked = [...score.entries()]
    .sort(([a, x], [b, y]) => (y - x) || (rank(a) - rank(b)) || (a - b))
    .slice(0, cfg.maxPerItem);
  const first = normaliseTags(ranked.map(([id, s]) => ({ id, w: s })));
  const kept = first.filter((t, i) => i === 0 || t.w >= cfg.minWeight);
  return normaliseTags(kept).map((t) => ({ ...t, source: best.get(t.id)! }));
}

/** The wire field `topic` for an item: the domain of its heaviest tag (null with no tags). */
export function legacyTopicFor(tree: TopicTree, tags: readonly TopicTag[]): FeedTopic | null {
  if (tags.length === 0) return null;
  const top = [...tags].sort((a, b) => (b.w - a.w) || (a.id - b.id))[0];
  return feedTopicOf(tree, top.id);
}

// ---------------------------------------------------------------------------
// Affinity spread (mirrors FeedTopicSpread in the app; used by the profile sync)

/**
 * The write rule (§2.4): a signal's delta on a node adds the delta to that node
 * and `parentShare` of it to its parent. Siblings are never written: they gain
 * only through the parent in the back-off read ("generalise up quickly, go
 * sideways only by exploration").
 */
export function spreadDelta(tree: TopicTree, id: number, delta: number, cfg: TopicsConfig = CONFIG.topics): Map<number, number> {
  const out = new Map<number, number>();
  if (!tree.nodes.has(id) || !Number.isFinite(delta)) return out;
  out.set(id, delta);
  const p = parentOf(tree, id);
  if (p !== null && cfg.parentShare !== 0) out.set(p, delta * cfg.parentShare);
  return out;
}

/** The back-off read: A(t) = a[t] + parentShare·a[parent] + grandShare·a[grandparent]. */
export function backOffAffinity(tree: TopicTree, id: number, affinity: (id: number) => number, cfg: TopicsConfig = CONFIG.topics): number {
  if (!tree.nodes.has(id)) return 0;
  const [parent, grand] = ancestorsOf(tree, id);
  let a = affinity(id);
  if (parent !== undefined) a += cfg.parentShare * affinity(parent);
  if (grand !== undefined) a += cfg.grandShare * affinity(grand);
  return a;
}
