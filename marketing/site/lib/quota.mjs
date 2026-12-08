// The daily page quota per language: a new domain ramps from `start` (5–10) to `target` (20)
// pages a day over `ramp_days`, split into the plan's mix (section 10). The weekly
// teacher-or-data slot runs on `weekly_day`, alternating teacher and data by ISO week; on other
// days it goes to `fallback_type`. Largest-remainder rounding, with per-type minimums.
import { daysBetween, isoWeek, isoWeekday } from "./util.mjs";

export function dailyTotal(q, firstDay, day) {
  if (!firstDay || day < firstDay) return q.start;
  const d = daysBetween(firstDay, day);
  return Math.round(q.start + (q.target - q.start) * Math.min(1, d / q.ramp_days));
}

/** {type: n} for one language and day. Sums to `total` unless the minimums alone exceed it. */
export function allocate(q, total, day) {
  const mix = { ...q.mix };
  const td = mix.teacher_or_data ?? 0;
  delete mix.teacher_or_data;
  if (td) {
    if (isoWeekday(day) === q.weekly_day) {
      const t = isoWeek(day) % 2 === 0 ? "teacher" : "data";
      mix[t] = (mix[t] ?? 0) + td;
    } else mix[q.fallback_type] = (mix[q.fallback_type] ?? 0) + td;
  }
  const weight = Object.values(mix).reduce((a, b) => a + b, 0);
  const out = {};
  let used = 0;
  for (const [t, n] of Object.entries(q.min ?? {})) if (mix[t]) { out[t] = n; used += n; }
  const left = Math.max(0, total - used);
  const free = Object.fromEntries(Object.entries(mix).map(([t, w]) => [t, Math.max(0, (w / weight) * total - (out[t] ?? 0))]));
  const freeSum = Object.values(free).reduce((a, b) => a + b, 0) || 1;
  const exact = Object.entries(free).map(([t, f]) => [t, (f / freeSum) * left]);
  for (const [t, x] of exact) out[t] = (out[t] ?? 0) + Math.floor(x);
  let rest = total - Object.values(out).reduce((a, b) => a + b, 0);
  for (const [t] of [...exact].sort((a, b) => (b[1] % 1) - (a[1] % 1) || (mix[b[0]] - mix[a[0]]))) {
    if (rest <= 0) break;
    out[t]++;
    rest--;
  }
  return Object.fromEntries(Object.entries(out).filter(([, n]) => n > 0));
}

export function quotaFor(q, firstDay, day) {
  const total = dailyTotal(q, firstDay, day);
  return { day, total, mix: allocate(q, total, day) };
}
