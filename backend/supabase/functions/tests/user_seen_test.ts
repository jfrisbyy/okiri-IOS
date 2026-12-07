// FE-3: user_seen updates from a batch's impressions and exits (signed-in learners).

import { assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import type { EventRow } from "../_shared/events_validation.ts";
import { seenUpdates } from "../_shared/user_seen.ts";

const T = CONFIG.stats.completionThreshold;
let n = 0;
function row(name: string, properties: Record<string, unknown>, ts: string, v2 = true): EventRow {
  n += 1;
  return {
    event_id: v2 ? `d0000000-0000-4000-8000-${String(n).padStart(12, "0")}` : null,
    event_name: name, install_id: "11111111-2222-4333-8444-555555555555", session_id: "session-0001",
    client_ts: ts, properties, app_version: null, platform: null,
  };
}

Deno.test("impressions count views, an exit at the threshold completes, per language and item", () => {
  for (const language of ["fr", "xx"]) {
    const rows = [
      row("feed_card_view", { targetLanguage: language, itemId: "yt:AAAAAAAAA01", kind: "clip", position: 1 }, "2026-12-07T10:00:02.000Z"),
      row("feed_card_exit", { targetLanguage: language, itemId: "yt:AAAAAAAAA01", completion: T, dwellMs: 1, watchedMs: 1 }, "2026-12-07T10:00:40.000Z"),
      row("feed_card_view", { targetLanguage: language, itemId: "yt:AAAAAAAAA01", kind: "clip", position: 9 }, "2026-12-07T09:59:00.000Z"),
      row("feed_card_view", { targetLanguage: language, itemId: "yt:AAAAAAAAA02", kind: "short", position: 2 }, "2026-12-07T10:01:00.000Z"),
      row("feed_card_exit", { targetLanguage: language, itemId: "yt:AAAAAAAAA02", completion: T - 0.01, dwellMs: 1, watchedMs: 1 }, "2026-12-07T10:01:10.000Z"),
    ];
    assertEquals(seenUpdates(rows, T), [
      { language, item_id: "yt:AAAAAAAAA01", views: 2, completed: true, first_seen: "2026-12-07T09:59:00.000Z", last_seen: "2026-12-07T10:00:40.000Z" },
      { language, item_id: "yt:AAAAAAAAA02", views: 1, completed: false, first_seen: "2026-12-07T10:01:00.000Z", last_seen: "2026-12-07T10:01:10.000Z" },
    ], language);
  }
});

Deno.test("v1 rows, other events and rows without a language or item are ignored", () => {
  const rows = [
    row("feed_card_view", { kind: "clip", itemId: "yt:AAAAAAAAA01", position: 1 }, "2026-12-07T10:00:00.000Z", false),
    row("feed_card_view", { targetLanguage: "fr", kind: "clip", position: 1 }, "2026-12-07T10:00:00.000Z"),
    row("feed_card_action", { targetLanguage: "fr", itemId: "yt:AAAAAAAAA01", action: "like" }, "2026-12-07T10:00:00.000Z"),
  ];
  assertEquals(seenUpdates(rows, T), []);
});

Deno.test("the same item in two languages is two rows", () => {
  const rows = ["fr", "xx"].map((l) =>
    row("feed_card_view", { targetLanguage: l, itemId: "yt:AAAAAAAAA01", kind: "clip", position: 1 }, "2026-12-07T10:00:00.000Z")
  );
  assertEquals(seenUpdates(rows, T).map((u) => u.language), ["fr", "xx"]);
});
