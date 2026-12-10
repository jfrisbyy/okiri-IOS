// kids_progress.ts — Okiri Kids daily progress: the device's counts-only post (an allowlist; no free text, no audio,
// no transcripts, no item ids) and the one parent summary (KidsParentProgressSummary) computed from the stored
// per-day rows plus the totals folded in after retention (migration 0044, kids_prune_progress).

import { KIDS_CONFIG } from "./config.ts";
import type { KidsParentProgressSummary } from "./kids_parent_controls.ts";

export interface KidsProgressCounts {
  minutes: number;
  wordsProven: number;
  songsLearned: number;
  storiesFinished: number;
}

export interface KidsProgressDay extends KidsProgressCounts {
  /** The family's local calendar day, YYYY-MM-DD. */
  day: string;
}

export interface KidsProgressRead {
  totals: KidsProgressCounts | null;
  days: KidsProgressDay[];
}

/** Every key a day entry may carry. Anything else refuses the whole post. */
export const KIDS_PROGRESS_FIELDS = ["day", "minutes", "wordsProven", "songsLearned", "storiesFinished"] as const;
const COUNT_FIELDS = ["minutes", "wordsProven", "songsLearned", "storiesFinished"] as const;

const DAY = /^\d{4}-\d\d-\d\d$/;
const DAY_MS = 24 * 60 * 60_000;

function isRecord(value: unknown): value is Record<string, unknown> {
  return typeof value === "object" && value !== null && !Array.isArray(value);
}

function dayNumber(day: string): number {
  if (!DAY.test(day)) return NaN;
  const ms = Date.parse(`${day}T00:00:00Z`);
  return Number.isFinite(ms) && new Date(ms).toISOString().slice(0, 10) === day ? ms / DAY_MS : NaN;
}

function dayString(n: number): string {
  return new Date(n * DAY_MS).toISOString().slice(0, 10);
}

/** The local calendar day of `now` in `timeZone` (falls back to UTC for an unknown zone). */
export function kidsLocalDay(now: number, timeZone: string): string {
  try {
    return new Intl.DateTimeFormat("en-CA", { timeZone, year: "numeric", month: "2-digit", day: "2-digit" }).format(now);
  } catch {
    return new Date(now).toISOString().slice(0, 10);
  }
}

export function isKidsTimeZone(value: unknown): value is string {
  if (typeof value !== "string" || value.length === 0 || value.length > 64) return false;
  try {
    new Intl.DateTimeFormat("en-CA", { timeZone: value });
    return true;
  } catch {
    return false;
  }
}

export type KidsProgressParse = { ok: true; days: KidsProgressDay[] } | { ok: false; error: string };

/**
 * Parse the device's `days` array against the allowlist: each entry is exactly a day and the four counts, integers
 * within KIDS_CONFIG.progress.maxPerDay, for a day between `maxBackfillDays` ago and tomorrow (time zones).
 * One entry per day. Missing counts are 0.
 */
export function parseKidsProgressDays(value: unknown, today: string): KidsProgressParse {
  const cfg = KIDS_CONFIG.progress;
  if (!Array.isArray(value) || value.length === 0 || value.length > cfg.maxDaysPerPost) return { ok: false, error: "invalid_days" };
  const todayN = dayNumber(today);
  const seen = new Set<string>();
  const days: KidsProgressDay[] = [];
  for (const entry of value) {
    if (!isRecord(entry)) return { ok: false, error: "invalid_days" };
    for (const key of Object.keys(entry)) {
      if (!(KIDS_PROGRESS_FIELDS as readonly string[]).includes(key)) return { ok: false, error: "field_not_allowed" };
    }
    const day = entry.day;
    if (typeof day !== "string") return { ok: false, error: "invalid_day" };
    const n = dayNumber(day);
    if (!Number.isFinite(n) || n > todayN + 1 || n < todayN - cfg.maxBackfillDays || seen.has(day)) {
      return { ok: false, error: "invalid_day" };
    }
    seen.add(day);
    const counts = {} as KidsProgressCounts;
    for (const field of COUNT_FIELDS) {
      const raw = entry[field] ?? 0;
      if (typeof raw !== "number" || !Number.isSafeInteger(raw) || raw < 0 || raw > cfg.maxPerDay[field]) {
        return { ok: false, error: "invalid_count" };
      }
      counts[field] = raw;
    }
    days.push({ day, ...counts });
  }
  return { ok: true, days };
}

/** The parent summary for one profile on the family's local `today`. Weeks start on Monday. */
export function summarizeKidsProgress(read: KidsProgressRead, today: string): KidsParentProgressSummary {
  const todayN = dayNumber(today);
  const weekday = (new Date(todayN * DAY_MS).getUTCDay() + 6) % 7; // Monday = 0
  const byDay = new Map(read.days.map((d) => [d.day, d]));
  const sum = (field: keyof KidsProgressCounts) =>
    (read.totals?.[field] ?? 0) + read.days.reduce((total, d) => total + d[field], 0);
  let daysActiveThisWeek = 0;
  for (let n = todayN - weekday; n <= todayN; n++) if ((byDay.get(dayString(n))?.minutes ?? 0) > 0) daysActiveThisWeek++;
  const minutesByDay: { day: string; minutes: number }[] = [];
  for (let n = todayN - KIDS_CONFIG.progress.summaryDays + 1; n <= todayN; n++) {
    const day = dayString(n);
    minutesByDay.push({ day, minutes: byDay.get(day)?.minutes ?? 0 });
  }
  return {
    minutesToday: byDay.get(today)?.minutes ?? 0,
    daysActiveThisWeek,
    wordsProven: sum("wordsProven"),
    songsLearned: sum("songsLearned"),
    storiesFinished: sum("storiesFinished"),
    minutesByDay,
  };
}
