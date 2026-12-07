// query_rotation.ts — which query-bank queries a run searches (pure).
//
// Owner decision: searches rotate through a large topic × level query bank,
// each query refreshed every couple of weeks (CONFIG.ingest.queryRefreshDays).
//
// Rules:
//  • only 'active' queries in the feed language are eligible;
//  • a query is due when it never ran, or ran at least its refresh period ago
//    (its own `refresh_days` when set, else the default);
//  • due queries are ordered never-run first, then by priority (high first),
//    then by staleness (oldest run first), then by id for determinism;
//  • the order is then interleaved across levels, so one run never spends its
//    whole budget on one band (A1, A2, …, then "any level" last in each round).

export interface QueryBankRow {
  id: number;
  query: string;
  topic: string | null;
  level: string | null;
  language: string;
  priority: number;
  last_run_at: string | null;
  refresh_days: number | null;
  status: "active" | "paused" | "proposed" | "retired";
  video_duration?: "any" | "short" | "medium" | "long";
  run_count?: number;
}

const DAY_MS = 24 * 60 * 60 * 1000;

/** True when the query should run again at `now`. */
export function isDue(row: QueryBankRow, now: Date, defaultRefreshDays: number): boolean {
  if (row.last_run_at === null) return true;
  const last = Date.parse(row.last_run_at);
  if (!Number.isFinite(last)) return true;
  const days = row.refresh_days && row.refresh_days > 0 ? row.refresh_days : defaultRefreshDays;
  return now.getTime() - last >= days * DAY_MS;
}

function compareDue(a: QueryBankRow, b: QueryBankRow): number {
  const aNever = a.last_run_at === null ? 0 : 1;
  const bNever = b.last_run_at === null ? 0 : 1;
  if (aNever !== bNever) return aNever - bNever;
  if (a.priority !== b.priority) return b.priority - a.priority;
  const aLast = a.last_run_at ? Date.parse(a.last_run_at) : 0;
  const bLast = b.last_run_at ? Date.parse(b.last_run_at) : 0;
  if (aLast !== bLast) return aLast - bLast;
  return a.id - b.id;
}

/** Round-robin across level buckets, keeping each bucket's order. */
export function interleaveByLevel(rows: QueryBankRow[]): QueryBankRow[] {
  const buckets = new Map<string, QueryBankRow[]>();
  for (const row of rows) {
    const key = row.level ?? "~any"; // "~" sorts after the CEFR codes
    if (!buckets.has(key)) buckets.set(key, []);
    buckets.get(key)!.push(row);
  }
  const keys = [...buckets.keys()].sort();
  const out: QueryBankRow[] = [];
  let round = 0;
  while (out.length < rows.length) {
    for (const key of keys) {
      const bucket = buckets.get(key)!;
      if (round < bucket.length) out.push(bucket[round]);
    }
    round++;
  }
  return out;
}

/** Up to `count` queries to search now, in the order to search them. */
export function pickQueries(
  rows: QueryBankRow[],
  now: Date,
  count: number,
  language: string,
  defaultRefreshDays: number,
): QueryBankRow[] {
  if (count <= 0) return [];
  const due = rows
    .filter((r) => r.status === "active" && r.language === language && r.query.trim() !== "")
    .filter((r) => isDue(r, now, defaultRefreshDays))
    .sort(compareDue);
  return interleaveByLevel(due).slice(0, count);
}
