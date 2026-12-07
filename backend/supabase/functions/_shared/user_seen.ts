// user_seen.ts — what a signed-in learner has seen, from their events (FE-3, pure).
//
// The `events` function turns a batch's impressions (`feed_card_view`) and
// exits (`feed_card_exit`) into `user_seen` updates (build plan D8: "seen" moves
// to the server, so it survives a new device and `exclude` shrinks). Only v2
// events count: they name their target language, and `user_seen` is keyed by
// (user, language, item). The database applies the updates with
// `record_user_seen` (migration 0008), which adds `times`, widens the
// first/last-seen window and latches `completed`.
//
// Called only with the rows the database actually inserted, so a retried batch
// (same event ids, ignored as duplicates) never counts a view twice.

import type { EventRow } from "./events_validation.ts";

/** One (language, item) update for `record_user_seen`. */
export interface SeenUpdate {
  language: string;
  item_id: string;
  /** Impressions in this batch. */
  views: number;
  /** An exit in this batch reached the completion threshold. */
  completed: boolean;
  first_seen: string;
  last_seen: string;
}

const SEEN_EVENTS = new Set(["feed_card_view", "feed_card_exit"]);

/** The batch's seen updates, one per (language, item), in first-seen order. */
export function seenUpdates(rows: readonly EventRow[], completionThreshold: number): SeenUpdate[] {
  const byKey = new Map<string, SeenUpdate>();
  for (const row of rows) {
    if (row.event_id === null || !SEEN_EVENTS.has(row.event_name)) continue;
    const language = row.properties.targetLanguage;
    const itemId = row.properties.itemId;
    if (typeof language !== "string" || typeof itemId !== "string") continue;
    const key = `${language}\u0000${itemId}`;
    let update = byKey.get(key);
    if (!update) {
      update = { language, item_id: itemId, views: 0, completed: false, first_seen: row.client_ts, last_seen: row.client_ts };
      byKey.set(key, update);
    }
    if (row.client_ts < update.first_seen) update.first_seen = row.client_ts;
    if (row.client_ts > update.last_seen) update.last_seen = row.client_ts;
    if (row.event_name === "feed_card_view") update.views += 1;
    const completion = row.properties.completion;
    if (row.event_name === "feed_card_exit" && typeof completion === "number" && completion >= completionThreshold) {
      update.completed = true;
    }
  }
  return [...byKey.values()];
}
