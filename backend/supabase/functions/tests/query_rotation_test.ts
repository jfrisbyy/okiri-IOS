// Query-bank rotation: what is due, in which order, spread across levels.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { interleaveByLevel, isDue, pickQueries } from "../_shared/query_rotation.ts";
import type { QueryBankRow } from "../_shared/query_rotation.ts";

const NOW = new Date("2026-12-07T12:00:00Z");
const daysAgo = (d: number) => new Date(NOW.getTime() - d * 86_400_000).toISOString();

function row(id: number, over: Partial<QueryBankRow> = {}): QueryBankRow {
  return {
    id, query: `q${id}`, topic: null, level: null, language: "fr", priority: 0,
    last_run_at: null, refresh_days: null, status: "active", ...over,
  };
}

Deno.test("a query is due when never run or older than its refresh period", () => {
  assert(isDue(row(1), NOW, 14));
  assert(!isDue(row(1, { last_run_at: daysAgo(13) }), NOW, 14));
  assert(isDue(row(1, { last_run_at: daysAgo(14) }), NOW, 14));
  assert(isDue(row(1, { last_run_at: daysAgo(3), refresh_days: 3 }), NOW, 14), "its own period wins");
  assert(isDue(row(1, { last_run_at: "not a date" }), NOW, 14));
});

Deno.test("never-run first, then priority, then the stalest", () => {
  const rows = [
    row(1, { last_run_at: daysAgo(20), priority: 0 }),
    row(2, { last_run_at: daysAgo(30), priority: 0 }),
    row(3, { last_run_at: daysAgo(15), priority: 5 }),
    row(4),
    row(5, { last_run_at: daysAgo(1) }),              // not due
    row(6, { status: "paused" }),                       // not active
    row(7, { language: "es" }),                         // another language
  ];
  assertEquals(pickQueries(rows, NOW, 10, "fr", 14).map((r) => r.id), [4, 3, 2, 1]);
  assertEquals(pickQueries(rows, NOW, 2, "fr", 14).map((r) => r.id), [4, 3]);
  assertEquals(pickQueries(rows, NOW, 0, "fr", 14), []);
});

Deno.test("one run spreads its searches across levels", () => {
  const rows = [
    row(1, { level: "A1" }), row(2, { level: "A1" }), row(3, { level: "A1" }),
    row(4, { level: "B1" }), row(5, { level: "B1" }),
    row(6, { level: null }),
  ];
  assertEquals(pickQueries(rows, NOW, 4, "fr", 14).map((r) => r.id), [1, 4, 6, 2]);
  assertEquals(interleaveByLevel(rows).map((r) => r.id), [1, 4, 6, 2, 5, 3]);
});
