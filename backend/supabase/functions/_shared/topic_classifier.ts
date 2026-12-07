// topic_classifier.ts — the constrained topic classifier's interface (FE-4).
//
// A classifier reads an item's title, description, YouTube tags and the first
// ~150 transcript words and answers ONLY with existing node ids:
// `{"topics": [{"id": 1203, "w": 0.7}, …]}`. Whatever it answers goes through
// parseClassifierOutput (topics.ts), which refuses invented ids, keeps at most
// three nodes and normalises the weights; the merge then ranks it below the
// channel's defaults and YouTube's own topics (build plan FE-4).
//
// No live model is wired: the planned implementation calls OpenRouter
// server-side (secret OPENROUTER_API_KEY), behind owner decision 11 and the
// derived-data review (build plan §5.1). Until then `configuredTopicClassifier`
// returns null, and tests use StubTopicClassifier. No user data ever goes into
// the input: it is the item's public metadata only.
//
// Pure module: no Deno APIs, no network.

import { CONFIG } from "./config.ts";
import type { LanguageConfig } from "./config.ts";
import { childrenOf, isTasteNode } from "./topics.ts";
import type { TopicTree, TopicsConfig } from "./topics.ts";
import type { TranscriptSegment } from "./types.ts";

/** What the classifier reads about one item: public metadata only. */
export interface TopicClassifierInput {
  itemId: string;
  /** Target-language code of the item ("fr", "xx"). */
  language: string;
  /** English name of that language, for the prompt (from the language config). */
  languageName: string;
  title: string;
  description: string;
  tags: string[];
  /** The first `classifierTranscriptWords` words of the transcript ("" without one). */
  transcriptHead: string;
}

/** A constrained classifier. `classify` returns the raw answer; the caller validates it. */
export interface TopicClassifier {
  /** Logged with each run ("stub", "openrouter:<model>"). */
  readonly id: string;
  /** True when a call costs money and counts against `classifierDailyCap`. */
  readonly billable: boolean;
  classify(input: TopicClassifierInput, tree: TopicTree): Promise<unknown>;
}

/** A classifier for tests: answers with whatever `answer` returns (no topics by default). Never billable. */
export class StubTopicClassifier implements TopicClassifier {
  readonly id = "stub";
  readonly billable = false;
  readonly calls: TopicClassifierInput[] = [];
  private readonly answer: (input: TopicClassifierInput) => unknown;
  constructor(answer: (input: TopicClassifierInput) => unknown = () => ({ topics: [] })) {
    this.answer = answer;
  }

  classify(input: TopicClassifierInput): Promise<unknown> {
    this.calls.push(input);
    return Promise.resolve(this.answer(input));
  }
}

/**
 * The classifier the scheduled jobs use. None is wired yet (owner decision 11):
 * it returns null, and tagging runs on the channel, YouTube-topic and category
 * sources only. The OpenRouter implementation plugs in here, reading its key
 * through `getEnv`.
 */
export function configuredTopicClassifier(_getEnv: (name: string) => string | undefined): TopicClassifier | null {
  return null;
}

/** The first `words` words of a transcript, as one line. */
export function transcriptHead(segments: readonly TranscriptSegment[], words: number): string {
  const out: string[] = [];
  for (const s of segments) {
    for (const w of s.text.split(/\s+/)) {
      if (w === "") continue;
      out.push(w);
      if (out.length >= words) return out.join(" ");
    }
  }
  return out.join(" ");
}

/** The classifier input for one item, trimmed to the configured budget. */
export function classifierInput(
  item: { id: string; title: string | null; description: string | null; tags?: readonly string[] | null },
  lang: Pick<LanguageConfig, "code" | "displayName">,
  head: string,
  cfg: TopicsConfig = CONFIG.topics,
): TopicClassifierInput {
  return {
    itemId: item.id,
    language: lang.code,
    languageName: lang.displayName,
    title: (item.title ?? "").trim(),
    description: (item.description ?? "").trim().slice(0, cfg.classifierDescriptionChars),
    tags: (item.tags ?? []).slice(0, cfg.classifierMaxTags),
    transcriptHead: head,
  };
}

/**
 * The constrained prompt a model-backed classifier sends: English instructions
 * and the allowed nodes (id, path of English labels), never invented ids. The
 * item's own text is data inside the user message.
 */
export function classifierPrompt(tree: TopicTree, input: TopicClassifierInput, cfg: TopicsConfig = CONFIG.topics): { system: string; user: string } {
  const lines: string[] = [];
  const walk = (id: number, path: string) => {
    if (!isTasteNode(tree, id)) return;
    const n = tree.nodes.get(id)!;
    const label = path === "" ? n.label : `${path} > ${n.label}`;
    lines.push(`${id}\t${label}`);
    for (const c of childrenOf(tree, id)) walk(c, label);
  };
  for (const root of tree.roots) walk(root, "");
  const system = [
    "You tag short videos with topics from a fixed list.",
    `Answer with JSON only: {"topics": [{"id": <id>, "w": <weight>}]}, at most ${cfg.maxPerItem} entries, weights summing to 1.`,
    "Use only ids from the list. Prefer the most specific node that is clearly right; use a broader node when unsure.",
    "Topics (id, then path):",
    ...lines,
  ].join("\n");
  const user = JSON.stringify({
    language: input.languageName,
    title: input.title,
    description: input.description,
    tags: input.tags,
    transcript: input.transcriptHead,
  });
  return { system, user };
}
