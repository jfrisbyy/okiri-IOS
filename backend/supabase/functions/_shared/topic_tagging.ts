// topic_tagging.ts — tags one pool item with topic nodes (FE-4).
//
// Sources, by trust: the channel's defaults (`channels.topic_ids`), YouTube's
// own topicDetails (Wikipedia URLs), the constrained classifier (only when one
// is configured, within its daily budget) and the YouTube category id. They are
// merged by mergeTopicSources; an item no source tags falls back to the level-1
// node of its legacy `videos.topic`, so every item gets at least a domain
// (acceptance: 100% of ready items carry a level-1 node).
//
// Pure apart from the classifier call it is handed: no database, no Deno APIs.

import { CONFIG } from "./config.ts";
import type { LanguageConfig } from "./config.ts";
import { classifierInput, isTransientClassifierError } from "./topic_classifier.ts";
import type { TopicClassifier } from "./topic_classifier.ts";
import {
  ancestorsOf, legacyTopicFor, level1ForFeedTopic, mergeTopicSources, parseClassifierOutput, tagsForChannelDefaults,
  tagsForWikipediaUrls, tagsForYouTubeCategory,
} from "./topics.ts";
import type { SourcedTopicTag, TopicSourceTags, TopicTree, TopicsConfig } from "./topics.ts";
import type { FeedTopic } from "./types.ts";

/** The columns of a pool item the tagger reads. */
export interface TaggableItem {
  id: string;
  channel_id: string | null;
  title: string | null;
  description: string | null;
  category_id: string | null;
  topic_categories: string[] | null;
  /** Legacy FeedTopic raw value (`videos.topic`). */
  topic: string | null;
  /** YouTube snippet tags, when the caller has them (not stored in the pool today). */
  tags?: string[] | null;
}

/** A classifier and what is left of its daily budget (decremented per billable call). */
export interface ClassifierBudget {
  classifier: TopicClassifier | null;
  callsLeft: number;
}

export interface TagContext {
  tree: TopicTree;
  lang: Pick<LanguageConfig, "code" | "displayName">;
  /** The channel's default nodes (empty when uncurated). */
  channelTopicIds: readonly number[];
  /** The first transcript words, when this run has them. */
  transcriptHead?: string;
  budget: ClassifierBudget;
  cfg?: TopicsConfig;
  /**
   * Engine v3 item 8: when the classifier answered, YouTube's labels and category keep only nodes on
   * the path of one of its nodes (ENGINE_V3_CONFIG.tagger.classifierLeads). Off by default.
   */
  classifierLeads?: boolean;
}

export interface TagResult {
  tags: SourcedTopicTag[];
  /** The domain of the heaviest tag: the wire field `topic` for this item. */
  legacyTopic: FeedTopic | null;
  /** True when the classifier was asked. */
  classified: boolean;
  /** Why parts of the classifier's answer were refused, or why the call failed. */
  classifierProblems: string[];
  /**
   * How a classifier call failed, when it did: "transient" (budget, provider down: ask again later)
   * or "permanent" (this item gets no answer). Null when it answered or was not asked.
   */
  classifierFailure: "transient" | "permanent" | null;
}

/** Tags one item. Never throws for a classifier failure: the other sources still tag it. */
export async function tagItem(item: TaggableItem, ctx: TagContext): Promise<TagResult> {
  const cfg = ctx.cfg ?? CONFIG.topics;
  const sources: TopicSourceTags = {
    channel: tagsForChannelDefaults(ctx.tree, ctx.channelTopicIds, cfg),
    youtube_topics: tagsForWikipediaUrls(ctx.tree, item.topic_categories ?? [], cfg),
    category: tagsForYouTubeCategory(ctx.tree, item.category_id),
  };
  let classified = false;
  let classifierFailure: TagResult["classifierFailure"] = null;
  const classifierProblems: string[] = [];
  const { classifier } = ctx.budget;
  if (classifier && (!classifier.billable || ctx.budget.callsLeft > 0)) {
    classified = true;
    if (classifier.billable) ctx.budget.callsLeft -= 1;
    try {
      const raw = await classifier.classify(classifierInput(item, ctx.lang, ctx.transcriptHead ?? "", cfg), ctx.tree);
      const parsed = parseClassifierOutput(ctx.tree, raw, cfg);
      sources.llm = parsed.tags;
      classifierProblems.push(...parsed.problems);
    } catch (e) {
      classifierProblems.push(`classifier failed: ${e instanceof Error ? e.message : String(e)}`);
      classifierFailure = isTransientClassifierError(e) ? "transient" : "permanent";
    }
  }
  // Engine v3 item 8: the classifier read the item itself; YouTube's generic labels may only agree with it.
  if (ctx.classifierLeads && (sources.llm?.length ?? 0) > 0) {
    const named = sources.llm!.map((t) => t.id);
    const onPath = (id: number) => named.some((n) => n === id || ancestorsOf(ctx.tree, n).includes(id) || ancestorsOf(ctx.tree, id).includes(n));
    sources.youtube_topics = (sources.youtube_topics ?? []).filter((t) => onPath(t.id));
    sources.category = (sources.category ?? []).filter((t) => onPath(t.id));
  }
  let tags = mergeTopicSources(ctx.tree, sources, cfg);
  if (tags.length === 0 && item.topic) {
    const root = level1ForFeedTopic(ctx.tree, item.topic);
    if (root !== null) tags = mergeTopicSources(ctx.tree, { legacy: [{ id: root, w: 1 }] }, cfg);
  }
  return { tags, legacyTopic: legacyTopicFor(ctx.tree, tags), classified, classifierProblems, classifierFailure };
}
