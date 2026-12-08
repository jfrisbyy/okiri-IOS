// follows.ts — Okiri's own follow list (FE-22, build plan §2.13). Pure: no I/O.
//
// Learners follow YouTube channels (which covers artists), news outlets (by domain)
// and topic nodes. A follow is private: it is never shown to anyone and never sent
// to YouTube (nothing is subscribed there). Follows are keyed by user and target
// language. An unfollow is kept as a tombstone for `CONFIG.follows.tombstoneDays`,
// so every device of the account learns of it; the newest change to a follow wins,
// and an unfollow wins a tie (the database applies the same rule,
// `apply_user_follows`, migration 0018).
//
// The `follows` function (POST, signed-in learners only):
//   {"v": 1, "language": "fr", "action": "sync", "entries": [FollowEntry, …]}
//     → {"v": 1, "language": "fr", "entries": [every follow and live tombstone], "rejected": [...], "max": 200}
//   {"v": 1, "language": "fr", "action": "check", "channelId": "UC…"}
//     → {"v": 1, "language": "fr", "check": ChannelCheck}
// `check` is the follow sheet's question about a channel: does it serve this target
// language, or is it another language's creator (then the owner-curated linked
// channel, if any, and the channel's topics are offered instead)?
//
// The feed merges a signed-in learner's stored follows into every v2 request
// (`withStoredFollows`), so a follow made on another device counts at once.

import { CONFIG } from "./config.ts";
import type { LanguageConfig } from "./config.ts";
import type { FeedV2Follows, FeedV2Request } from "./feed_v2_contract.ts";
import { isTasteNode } from "./topics.ts";
import type { TopicTree } from "./topics.ts";

/** Widens `as const` literals so tests may pass other values of the same shape. */
type Widened<T> = T extends number ? number : T extends string ? string : T extends boolean ? boolean
  : { readonly [K in keyof T]: Widened<T[K]> };
export type FollowsConfig = Widened<typeof CONFIG.follows>;

export const FOLLOW_KINDS = ["channel", "outlet", "topic"] as const;
export type FollowKind = typeof FOLLOW_KINDS[number];

/** One follow (or unfollow tombstone) as the wire carries it. */
export interface FollowEntry {
  kind: FollowKind;
  /** A channel id ("UC…"), an outlet's domain ("cnn.com"), or a topic node id as a decimal string. */
  ref: string;
  /** The display name the learner saw (channel or outlet name, node label); may be empty. */
  label: string;
  /** ISO 8601. */
  createdAt: string;
  /** ISO 8601: when this follow was last changed (followed or unfollowed). */
  updatedAt: string;
  /** True for an unfollow (a tombstone). */
  removed: boolean;
}

export interface FollowsSyncRequest {
  v: 1;
  language: string;
  action: "sync";
  entries: FollowEntry[];
  /** Entries dropped while parsing, with the reason. */
  dropped: Rejected[];
}

export interface FollowsCheckRequest {
  v: 1;
  language: string;
  action: "check";
  channelId: string;
}

export type FollowsRequest = FollowsSyncRequest | FollowsCheckRequest;

export interface Rejected {
  kind: string;
  ref: string;
  reason: "malformed" | "unknown_topic" | "limit";
}

export const CHANNEL_REF = /^UC[A-Za-z0-9_-]{22}$/;
export const OUTLET_REF = /^[a-z0-9][a-z0-9.-]{0,98}[a-z0-9]$/;
const TOPIC_REF = /^[1-9][0-9]{0,8}$/;
const REQUEST_KEYS = new Set(["v", "language", "action", "entries", "channelId"]);
const ENTRY_KEYS = new Set(["kind", "ref", "label", "createdAt", "updatedAt", "removed"]);

const isObj = (v: unknown): v is Record<string, unknown> => typeof v === "object" && v !== null && !Array.isArray(v);

/** The key one follow is merged under. */
export function followKey(kind: string, ref: string): string {
  return `${kind}:${ref}`;
}

/** Is `ref` well-formed for `kind` (and, for a topic, a taste node of the tree)? */
export function refProblem(kind: FollowKind, ref: string, tree: TopicTree): Rejected["reason"] | null {
  switch (kind) {
    case "channel":
      return CHANNEL_REF.test(ref) ? null : "malformed";
    case "outlet":
      return OUTLET_REF.test(ref) && ref.includes(".") ? null : "malformed";
    case "topic":
      if (!TOPIC_REF.test(ref)) return "malformed";
      return isTasteNode(tree, Number(ref)) ? null : "unknown_topic";
  }
}

/** A label as stored: control characters removed, whitespace collapsed, clipped. */
export function cleanLabel(raw: unknown, maxChars: number): string {
  if (typeof raw !== "string") return "";
  // deno-lint-ignore no-control-regex
  const flat = raw.replace(/[\u0000-\u001f\u007f]/g, " ").replace(/\s+/g, " ").trim();
  return [...flat].slice(0, Math.max(0, maxChars)).join("");
}

function isoOrNull(raw: unknown): number | null {
  if (typeof raw !== "string" || raw.length > 40) return null;
  const t = Date.parse(raw);
  return Number.isFinite(t) ? t : null;
}

/**
 * Parse a request to the `follows` function. Unknown top-level fields are refused (as the feed
 * refuses them); a malformed entry is dropped on its own and reported. A change dated in the
 * future beyond `maxClockSkewSeconds` is clamped to now; a duplicate keeps its newest change.
 */
export function parseFollowsRequest(
  body: unknown,
  languages: Readonly<Record<string, LanguageConfig>>,
  tree: TopicTree,
  now: Date,
  cfg: FollowsConfig = CONFIG.follows,
): { ok: true; value: FollowsRequest } | { ok: false; error: string } {
  if (!isObj(body)) return { ok: false, error: "body must be an object" };
  for (const k of Object.keys(body)) if (!REQUEST_KEYS.has(k)) return { ok: false, error: `unknown field: ${k}` };
  if (body.v !== cfg.wireVersion) return { ok: false, error: `v must be ${cfg.wireVersion}` };
  const language = body.language;
  if (typeof language !== "string" || !Object.prototype.hasOwnProperty.call(languages, language)) {
    return { ok: false, error: "language is not configured" };
  }
  if (body.action === "check") {
    const id = body.channelId;
    if (typeof id !== "string" || !CHANNEL_REF.test(id)) return { ok: false, error: "channelId must be a YouTube channel id" };
    return { ok: true, value: { v: 1, language, action: "check", channelId: id } };
  }
  if (body.action !== "sync") return { ok: false, error: "action must be sync or check" };
  const raw = body.entries === undefined ? [] : body.entries;
  if (!Array.isArray(raw)) return { ok: false, error: "entries must be an array" };
  if (raw.length > cfg.maxEntriesPerSync) return { ok: false, error: `at most ${cfg.maxEntriesPerSync} entries` };

  const nowMs = now.getTime();
  const latest = nowMs + cfg.maxClockSkewSeconds * 1000;
  const byKey = new Map<string, FollowEntry>();
  const dropped: Rejected[] = [];
  for (const e of raw) {
    const kind = isObj(e) ? e.kind : undefined;
    const ref = isObj(e) && typeof e.ref === "string" ? e.ref : "";
    if (!isObj(e) || Object.keys(e).some((k) => !ENTRY_KEYS.has(k))
      || typeof kind !== "string" || !(FOLLOW_KINDS as readonly string[]).includes(kind)) {
      dropped.push({ kind: typeof kind === "string" ? kind.slice(0, 20) : "", ref: ref.slice(0, 100), reason: "malformed" });
      continue;
    }
    const k = kind as FollowKind;
    const problem = refProblem(k, ref, tree);
    let updated = isoOrNull(e.updatedAt);
    let created = isoOrNull(e.createdAt);
    if (problem || updated === null || typeof e.removed !== "boolean") {
      dropped.push({ kind: k, ref: ref.slice(0, 100), reason: problem ?? "malformed" });
      continue;
    }
    if (updated > latest) updated = nowMs;
    if (created === null || created > updated) created = updated;
    const entry: FollowEntry = {
      kind: k, ref, label: cleanLabel(e.label, cfg.maxLabelChars),
      createdAt: new Date(created).toISOString(), updatedAt: new Date(updated).toISOString(), removed: e.removed,
    };
    const key = followKey(k, ref);
    const prior = byKey.get(key);
    if (!prior || wins(entry, prior)) byKey.set(key, entry);
  }
  return { ok: true, value: { v: 1, language, action: "sync", entries: [...byKey.values()], dropped } };
}

/** Does change `a` win over change `b` of the same follow? Newest wins; an unfollow wins a tie. */
export function wins(a: FollowEntry, b: FollowEntry): boolean {
  const ta = Date.parse(a.updatedAt);
  const tb = Date.parse(b.updatedAt);
  if (ta !== tb) return ta > tb;
  return a.removed && !b.removed;
}

/**
 * The merge `apply_user_follows` performs, in TypeScript: per follow the winning change
 * (`wins`), the earliest `createdAt`, a non-empty label kept. Order-independent (the database
 * keeps the stored `createdAt` when the stored change wins; only the list order reads it). Used
 * for the cap and by tests; the device's `FollowList.merged(with:)` follows the same rule.
 */
export function mergeFollows(stored: readonly FollowEntry[], incoming: readonly FollowEntry[]): FollowEntry[] {
  const out = new Map<string, FollowEntry>();
  for (const e of stored) out.set(followKey(e.kind, e.ref), { ...e });
  for (const e of incoming) {
    const key = followKey(e.kind, e.ref);
    const prior = out.get(key);
    if (!prior) {
      out.set(key, { ...e });
      continue;
    }
    const first = Date.parse(prior.createdAt) < Date.parse(e.createdAt) ? prior.createdAt : e.createdAt;
    const [winner, loser] = wins(e, prior) ? [e, prior] : [prior, e];
    out.set(key, { ...winner, label: winner.label !== "" ? winner.label : loser.label, createdAt: first });
  }
  return [...out.values()].sort((a, b) => Date.parse(a.createdAt) - Date.parse(b.createdAt)
    || a.kind.localeCompare(b.kind) || a.ref.localeCompare(b.ref));
}

/**
 * The incoming changes that may be written: a follow that would take the learner past
 * `maxPerLanguage` active follows is refused (the oldest follows are kept), every unfollow
 * is accepted.
 */
export function capIncoming(stored: readonly FollowEntry[], incoming: readonly FollowEntry[], maxPerLanguage: number): {
  accepted: FollowEntry[];
  rejected: Rejected[];
} {
  const merged = mergeFollows(stored, incoming);
  const active = merged.filter((e) => !e.removed);
  if (active.length <= maxPerLanguage) return { accepted: [...incoming], rejected: [] };
  const storedActive = new Set(stored.filter((e) => !e.removed).map((e) => followKey(e.kind, e.ref)));
  // Newly activated follows, newest first, are the ones over the cap.
  const fresh = active.filter((e) => !storedActive.has(followKey(e.kind, e.ref)))
    .sort((a, b) => Date.parse(b.updatedAt) - Date.parse(a.updatedAt) || b.ref.localeCompare(a.ref));
  const over = new Set(fresh.slice(0, active.length - maxPerLanguage).map((e) => followKey(e.kind, e.ref)));
  return {
    accepted: incoming.filter((e) => !over.has(followKey(e.kind, e.ref))),
    rejected: incoming.filter((e) => over.has(followKey(e.kind, e.ref))).map((e) => ({ kind: e.kind, ref: e.ref, reason: "limit" as const })),
  };
}

/** A row of `user_follows` as `apply_user_follows` returns it. */
export interface FollowRow {
  kind: string;
  ref: string;
  label: string | null;
  created_at: string;
  updated_at: string;
  removed_at: string | null;
}

/** Wire entries → `apply_user_follows`'s `p_rows`. */
export function toDbRows(entries: readonly FollowEntry[]): Array<Record<string, unknown>> {
  return entries.map((e) => ({
    kind: e.kind, ref: e.ref, label: e.label, created_at: e.createdAt, updated_at: e.updatedAt,
    removed_at: e.removed ? e.updatedAt : null,
  }));
}

/** Stored rows → wire entries (rows of an unknown kind are skipped). */
export function fromDbRows(rows: readonly FollowRow[]): FollowEntry[] {
  const out: FollowEntry[] = [];
  for (const r of rows) {
    if (!(FOLLOW_KINDS as readonly string[]).includes(r.kind)) continue;
    const created = Date.parse(r.created_at);
    const updated = Date.parse(r.updated_at);
    if (!Number.isFinite(created) || !Number.isFinite(updated)) continue;
    out.push({
      kind: r.kind as FollowKind, ref: r.ref, label: r.label ?? "",
      createdAt: new Date(created).toISOString(), updatedAt: new Date(updated).toISOString(), removed: r.removed_at !== null,
    });
  }
  return out;
}

/** The active follows as the feed request carries them, oldest first. */
export function activeFollows(entries: readonly FollowEntry[]): FeedV2Follows {
  const active = entries.filter((e) => !e.removed)
    .sort((a, b) => Date.parse(a.createdAt) - Date.parse(b.createdAt) || a.ref.localeCompare(b.ref));
  return {
    channels: active.filter((e) => e.kind === "channel").map((e) => e.ref),
    outlets: active.filter((e) => e.kind === "outlet").map((e) => e.ref),
    topics: active.filter((e) => e.kind === "topic").map((e) => Number(e.ref)),
  };
}

const uniq = <T>(xs: T[]): T[] => [...new Set(xs)];

/**
 * A v2 request with the learner's stored follows merged in (the request's own first: it
 * covers follows not yet synced), each list capped as the parser caps it. A stored follow the
 * request names as blocked (a creator, a topic) stays out.
 */
export function withStoredFollows(
  req: FeedV2Request,
  stored: readonly FollowEntry[],
  caps: { maxFollowChannels: number; maxFollowOutlets: number; maxFollowTopics: number } = CONFIG.feedV2,
): FeedV2Request {
  const s = activeFollows(stored);
  const blockedCreators = new Set(req.blocked.creators);
  const blockedTopics = new Set(req.blocked.topics);
  return {
    ...req,
    follows: {
      channels: uniq([...req.follows.channels, ...s.channels.filter((c) => !blockedCreators.has(c))]).slice(0, caps.maxFollowChannels),
      outlets: uniq([...req.follows.outlets, ...s.outlets.filter((o) => !blockedCreators.has(o))]).slice(0, caps.maxFollowOutlets),
      topics: uniq([...req.follows.topics, ...s.topics.filter((t) => !blockedTopics.has(t))]).slice(0, caps.maxFollowTopics),
    },
  };
}

/**
 * Pool rows with the `follows` source in its round-robin order (highest score first:
 * `feed_candidates_v2` scores round r as 1/r plus a little freshness); every other source's
 * rows keep their order. Grouping by source only reads the relative order within a source.
 */
export function orderFollowRows<R extends { source: string; source_score: number; id: string }>(rows: readonly R[]): R[] {
  const follows = rows.filter((r) => r.source === "follows")
    .sort((a, b) => b.source_score - a.source_score || a.id.localeCompare(b.id));
  return [...follows, ...rows.filter((r) => r.source !== "follows")];
}

/** What the follow sheet is told about a channel. */
export interface ChannelCheck {
  channelId: string;
  /**
   * target: the channel serves this target language (in the pool, approved or pending);
   * other_language: it serves another language (follow the linked channel or the topics instead);
   * unavailable: the owner turned it down; unknown: not in the pool yet (a follow polls it, and only
   * its videos in the target language are admitted).
   */
  status: "target" | "other_language" | "unavailable" | "unknown";
  /** The language the pool files the channel under, when known. */
  channelLanguage: string | null;
  /** The creator's channel in this target language (owner-curated), when one is linked. */
  linked: { channelId: string; title: string | null } | null;
  /** Topic nodes of the channel the learner may follow instead (taste nodes only). */
  topics: number[];
}

/** The answer to `check`, from the channel's pool row and its owner-curated link (either may be absent). */
export function channelCheck(
  channelId: string,
  language: string,
  channel: { language: string | null; status: string | null; topic_ids: number[] | null } | null,
  link: { linked_channel_id: string; linked_title: string | null } | null,
  tree: TopicTree,
  cfg: FollowsConfig = CONFIG.follows,
): ChannelCheck {
  const topics = (channel?.topic_ids ?? []).filter((id) => Number.isInteger(id) && isTasteNode(tree, id)).slice(0, cfg.maxSuggestedTopics);
  const linked = link && CHANNEL_REF.test(link.linked_channel_id) && link.linked_channel_id !== channelId
    ? { channelId: link.linked_channel_id, title: link.linked_title ?? null }
    : null;
  let status: ChannelCheck["status"];
  if (!channel) status = "unknown";
  else if (channel.status === "rejected") status = "unavailable";
  else if (channel.language !== null && channel.language !== language) status = "other_language";
  else status = "target";
  return { channelId, status, channelLanguage: channel?.language ?? null, linked: status === "target" ? null : linked, topics };
}
