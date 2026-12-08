// Format performance and the feedback files other packages read.
//   formatWeekly      rows per (ISO week, language, platform, format) -> store log analytics/format_weekly
//                     (contracts/format-weekly.schema.json; read by checks/retire.py). A format is the
//                     content type, plus each trial dimension value (hook:question, ending:loop ...).
//   postPerformance   per-post metrics for the ideas package (contracts/post-performance.schema.json);
//                     `node ideas/run.mjs perf <file>` trains the taste model and the trial-variant stats.

import fs from "node:fs";
import path from "node:path";
import { iso, isoWeek } from "../publish/config.mjs";
import { joined, localDay, mean, sum } from "./metrics.mjs";

export const FORMAT_WEEKLY = "analytics/format_weekly";

function formatsOf(r) {
  const out = [r.format === "carousel" ? "carousel" : r.type];
  if (r.platform === "instagram_trial" && r.dims) for (const [k, v] of Object.entries(r.dims)) if (v != null) out.push(`${k}:${v}`);
  return out;
}

export function formatRows(rows, week) {
  const groups = new Map();
  for (const r of rows) {
    if (isoWeek(localDay(r)) !== week) continue;
    for (const f of formatsOf(r)) {
      const k = `${r.lang}|${r.platform}|${f}`;
      if (!groups.has(k)) groups.set(k, []);
      groups.get(k).push(r);
    }
  }
  return [...groups].sort(([a], [b]) => a.localeCompare(b)).map(([k, rs]) => {
    const [lang, platform, format] = k.split("|");
    const comp = mean(rs.map((r) => r.m.completion_rate));
    const row = { week, lang, platform, format, posts: rs.length, views: sum(rs, "views"), shares: sum(rs, "shares"), saves: sum(rs, "saves"), follows: sum(rs, "follows") };
    if (comp != null) row.avg_completion = +comp.toFixed(4);
    return row;
  });
}

/** Writes one week's rows (replacing any earlier rows for that week). */
export async function formatWeekly(ctx, week, rows = null) {
  rows ??= await joined(ctx);
  const fresh = formatRows(rows, week).map((r) => ({ ...r, ts: iso(ctx.now) }));
  const log = (await ctx.store.readLog(FORMAT_WEEKLY)).filter((r) => r.week !== week);
  await ctx.store.rewriteLog(FORMAT_WEEKLY, [...log, ...fresh]);
  return fresh;
}

const PERF_PLATFORMS = new Set(["tiktok", "instagram", "instagram_trial", "youtube_shorts"]);

export function postPerformance(rows, measuredAfter = 0) {
  const records = [];
  for (const r of rows) {
    if (!r.idea_id || !PERF_PLATFORMS.has(r.platform) || Date.parse(r.measured_at) < measuredAfter) continue;
    const metrics = {};
    for (const k of ["views", "completion_rate", "shares", "saves", "follows", "comments", "likes"]) if (r.m[k] != null) metrics[k] = r.m[k];
    records.push({ idea_id: r.idea_id, variant_id: r.variant_id ?? null, ...(r.order_day ? { order_day: r.order_day } : {}), platform: r.platform, measured_at: r.measured_at, metrics });
  }
  return { schema: "okiri.post-performance/1", records };
}

/** Writes the post-performance file for posts old enough to judge. Returns its path. */
export async function writePostPerformance(ctx, outDir, { minAgeHours = ctx.acfg.winners.min_age_hours } = {}) {
  const rows = (await joined(ctx)).filter((r) => ctx.now - Date.parse(r.published_at) >= minAgeHours * 3_600_000);
  const payload = postPerformance(rows);
  fs.mkdirSync(outDir, { recursive: true });
  const file = path.join(outDir, `post-performance-${iso(ctx.now).slice(0, 10)}.json`);
  fs.writeFileSync(file, JSON.stringify(payload, null, 1) + "\n");
  return { file, records: payload.records.length };
}
