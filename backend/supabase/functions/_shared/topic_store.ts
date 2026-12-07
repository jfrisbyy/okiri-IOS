// topic_store.ts — the database side of topic tagging (FE-4, migration 0009).
//
// The enrich job calls runTopicTagging once per run: it takes the items whose
// tags are older than CONFIG.topics.taggerVersion (newly enriched ones first, so
// the classifier can read the transcript head this run fetched), tags them with
// topic_tagging.ts and writes `item_topics` through set_item_topics (one
// transaction per item; owner-corrected items are left alone).
//
// Classifier calls are counted in quota_ledger as provider 'openrouter', kind
// 'topic_classifier' (0009 extends the provider check). No live classifier is
// wired yet (topic_classifier.ts), so today this tags from the channel's
// defaults, YouTube's topics and the category only.

import type { LanguageConfig } from "./config.ts";
import type { Db } from "./runtime.ts";
import type { TopicClassifier } from "./topic_classifier.ts";
import { tagItem } from "./topic_tagging.ts";
import type { TaggableItem } from "./topic_tagging.ts";
import type { SourcedTopicTag, TopicTree, TopicsConfig } from "./topics.ts";

/** quota_ledger provider and kind of a classifier call. */
export const CLASSIFIER_LEDGER = { provider: "openrouter", kind: "topic_classifier" } as const;

/** Items to (re)tag in `language`, preferred ids first. */
export async function topicTagQueue(db: Db, language: string, version: number, preferIds: string[], limit: number): Promise<TaggableItem[]> {
  const { data, error } = await db.rpc("topic_tag_queue", {
    p_language: language, p_version: version, p_prefer: preferIds, p_limit: limit,
  });
  if (error) throw new Error(`topic_tag_queue failed: ${error.message}`);
  return (data ?? []) as TaggableItem[];
}

/** Each channel's default nodes (`channels.topic_ids`). */
export async function channelTopicIds(db: Db, channelIds: string[]): Promise<Map<string, number[]>> {
  const out = new Map<string, number[]>();
  const ids = [...new Set(channelIds.filter((c) => c))];
  for (let i = 0; i < ids.length; i += 200) {
    const { data, error } = await db.from("channels").select("id, topic_ids").in("id", ids.slice(i, i + 200));
    if (error) throw new Error(`channels topic_ids read failed: ${error.message}`);
    for (const r of (data ?? []) as Array<{ id: string; topic_ids: number[] | null }>) out.set(r.id, r.topic_ids ?? []);
  }
  return out;
}

/** Replaces an item's machine tags (owner tags are kept) and stamps the tagger version. */
export async function writeItemTopics(db: Db, itemId: string, language: string, tags: SourcedTopicTag[], version: number): Promise<void> {
  const { error } = await db.rpc("set_item_topics", {
    p_item_id: itemId, p_language: language, p_tags: tags, p_version: version,
  });
  if (error) throw new Error(`set_item_topics ${itemId} failed: ${error.message}`);
}

/** Classifier calls already made on `day` (UTC). */
export async function classifierCallsToday(db: Db, day: string): Promise<number> {
  const { data, error } = await db.from("quota_ledger").select("units")
    .eq("day", day).eq("provider", CLASSIFIER_LEDGER.provider).eq("kind", CLASSIFIER_LEDGER.kind);
  if (error) throw new Error(`quota_ledger read failed: ${error.message}`);
  return ((data ?? []) as Array<{ units: number }>).reduce((s, r) => s + Number(r.units), 0);
}

export interface TaggingRunInput {
  tree: TopicTree;
  lang: LanguageConfig;
  cfg: TopicsConfig;
  day: string;
  classifier: TopicClassifier | null;
  /** Transcript heads fetched this run, by item id (tagged first). */
  heads: ReadonlyMap<string, string>;
  /** Milliseconds left in the run's wall-clock budget. */
  timeLeft: () => number;
}

/** Tags the next batch of items; returns stats for the run log. Errors on one item do not stop the batch. */
export async function runTopicTagging(db: Db, input: TaggingRunInput): Promise<Record<string, number | string>> {
  const { tree, lang, cfg, day, classifier } = input;
  const stats: Record<string, number | string> = { tagged: 0, classified: 0, refused: 0, failed: 0 };
  const queue = await topicTagQueue(db, lang.code, cfg.taggerVersion, [...input.heads.keys()], cfg.tagBatchPerRun);
  if (queue.length === 0) return stats;
  const channels = await channelTopicIds(db, queue.map((q) => q.channel_id ?? ""));
  const callsLeft = classifier?.billable ? Math.max(0, cfg.classifierDailyCap - await classifierCallsToday(db, day)) : 0;
  const budget = { classifier, callsLeft };
  let billed = 0;
  for (const item of queue) {
    if (input.timeLeft() <= 0) { stats.note = "time budget reached"; break; }
    try {
      const before = budget.callsLeft;
      const result = await tagItem(item, {
        tree, lang, cfg, budget,
        channelTopicIds: channels.get(item.channel_id ?? "") ?? [],
        transcriptHead: input.heads.get(item.id),
      });
      billed += before - budget.callsLeft;
      if (result.classified) stats.classified = Number(stats.classified) + 1;
      if (result.classifierProblems.length > 0) stats.refused = Number(stats.refused) + 1;
      await writeItemTopics(db, item.id, lang.code, result.tags, cfg.taggerVersion);
      stats.tagged = Number(stats.tagged) + 1;
    } catch (e) {
      stats.failed = Number(stats.failed) + 1;
      console.error(`topic tagging ${item.id}: ${e instanceof Error ? e.message : String(e)}`);
    }
  }
  if (billed > 0) {
    const { error } = await db.rpc("record_quota_usage", {
      p_day: day, p_provider: CLASSIFIER_LEDGER.provider, p_kind: CLASSIFIER_LEDGER.kind, p_units: billed, p_calls: billed,
    });
    if (error) console.error(`record_quota_usage failed for ${CLASSIFIER_LEDGER.provider}: ${error.message}`);
  }
  return stats;
}
