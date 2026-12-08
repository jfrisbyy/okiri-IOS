#!/usr/bin/env node
// Analytics CLI. Dry-run unless --live (the same store and adapter as the publisher).
//
//   node analytics/run.mjs daily          collect -> winners -> route winners -> trial capacity -> best times -> perf file
//   node analytics/run.mjs collect        pull per-post metrics (Upload-Post analytics API)
//   node analytics/run.mjs winners        per-idea winners + Shorts candidates (analytics/winners)
//   node analytics/run.mjs route          enqueue trial winners for the main grid and TikTok
//   node analytics/run.mjs capacity       trial Reels per account per day (analytics/trial_capacity)
//   node analytics/run.mjs best-times     best posting hours per account (analytics/best_times)
//   node analytics/run.mjs perf           write the post-performance file for the ideas package
//   node analytics/run.mjs formats [week] format performance rows (analytics/format_weekly)
//   node analytics/run.mjs promote [week] promotion proposals (analytics/promotion/<week>)
//   node analytics/run.mjs weekly [week]  the Monday report (Markdown + HTML), last full week by default
//   node analytics/run.mjs monthly [YYYY-MM]  the strategy one-pager, last full month by default

import path from "node:path";
import { makeContext } from "../publish/context.mjs";
import { iso, isoWeek, addDays } from "../publish/config.mjs";
import { parseArgs } from "../publish/run.mjs";
import { collectMetrics, pruneMetrics } from "./collect.mjs";
import { computeWinners, routeWinners } from "./winners.mjs";
import { trialCapacity, bestTimes } from "./tuning.mjs";
import { formatWeekly, writePostPerformance } from "./formats.mjs";
import { proposePromotions } from "./promotion.mjs";
import { scoredRows } from "./metrics.mjs";
import { weeklyReport, monthlyReport } from "./report.mjs";

export async function main(argv, opts = {}) {
  const args = parseArgs(argv);
  const ctx = opts.ctx ?? makeContext({ mode: args.live ? "live" : "dry-run", log: (m) => console.error(m) });
  const [cmd, arg] = args._;
  const today = iso(ctx.now).slice(0, 10);
  const lastWeek = isoWeek(addDays(today, -7));
  const perfDir = path.join(ctx.outDir, "perf");
  switch (cmd) {
    case "collect": return collectMetrics(ctx);
    case "winners": { const r = await computeWinners(ctx); return { decided: r.decided, shorts: r.doc.shorts }; }
    case "route": return routeWinners(ctx);
    case "capacity": return trialCapacity(ctx);
    case "best-times": return bestTimes(ctx);
    case "perf": return writePostPerformance(ctx, perfDir);
    case "formats": return { rows: (await formatWeekly(ctx, arg ?? lastWeek)).length };
    case "promote": return proposePromotions(ctx, arg ?? isoWeek(today), await scoredRows(ctx));
    case "weekly": { const r = await weeklyReport(ctx, arg ?? lastWeek); await formatWeekly(ctx, arg ?? lastWeek); return { files: r.files }; }
    case "monthly": {
      const d = new Date(`${today}T00:00:00Z`);
      d.setUTCDate(0);
      return { files: (await monthlyReport(ctx, arg ?? d.toISOString().slice(0, 7))).files };
    }
    case "daily": {
      const collected = await collectMetrics(ctx);
      const winners = await computeWinners(ctx);
      const routed = await routeWinners(ctx);
      const capacity = await trialCapacity(ctx);
      const times = await bestTimes(ctx);
      const perf = await writePostPerformance(ctx, perfDir);
      const pruned = await pruneMetrics(ctx);
      return { collected, decided: winners.decided, shorts: winners.doc.shorts, routed, capacity: capacity.languages, best_times: times.languages, perf, pruned };
    }
    default:
      throw new Error(`unknown command ${cmd ?? ""}; see the header of analytics/run.mjs`);
  }
}

if (import.meta.url === `file://${process.argv[1]}`) {
  main(process.argv.slice(2)).then((r) => console.log(JSON.stringify(r, null, 1))).catch((e) => { console.error(e.message); process.exit(1); });
}
