#!/usr/bin/env node
// CLI for the daily idea run. Dry-run by default (no network, mock LLM, state outside git).
//
//   node ideas/run.mjs evening        scout + pitch + tomorrow's board   (add --live for real scouting)
//   node ideas/run.mjs scout | pitch | board [--day D] | fastlane | cutoff [--day D] | prune | status
//   node ideas/run.mjs export-pending writes pending finds for the agent session (llm adapter "file")
//   node ideas/run.mjs import-picks <file|->      picks exported from the board page
//   node ideas/run.mjs perf <file>                post performance (contracts/post-performance.schema.json)
//   node ideas/run.mjs serve [--port N]           local picks endpoint + board pages
//
// Flags: --live, --lang fr,es, --scouts viral,news, --llm mock|file|anthropic, --llm-dir DIR,
//        --state DIR, --out DIR, --now ISO, --day YYYY-MM-DD, --endpoint URL

import fs from "node:fs";
import path from "node:path";
import { addDays } from "./config.mjs";
import { applyPicks, buildBoard, importPerformance, makeContext, pitchFinds, prune, runCutoff, runScouts } from "./pipeline.mjs";
import { writeBoardFiles } from "./board.mjs";
import { createPicksServer } from "./server.mjs";

function parseArgs(argv) {
  const args = { _: [] };
  for (let i = 0; i < argv.length; i++) {
    const a = argv[i];
    if (!a.startsWith("--")) { args._.push(a); continue; }
    const key = a.slice(2);
    const next = argv[i + 1];
    if (next === undefined || next.startsWith("--")) args[key] = true;
    else { args[key] = next; i++; }
  }
  return args;
}

function ctxFrom(args) {
  return makeContext({
    mode: args.live ? "live" : undefined,
    only: typeof args.lang === "string" ? args.lang.split(",") : null,
    llm: typeof args.llm === "string" ? args.llm : undefined,
    llmDir: args["llm-dir"],
    stateDir: args.state,
    outDir: args.out,
    now: args.now ? Date.parse(args.now) : undefined,
    log: (m) => console.error(m),
  });
}

function readJsonArg(file) {
  const text = file === "-" ? fs.readFileSync(0, "utf8") : fs.readFileSync(file, "utf8");
  return JSON.parse(text);
}

async function board(ctx, args, { fast = false } = {}) {
  const day = args.day ?? (fast ? ctx.today : addDays(ctx.today, 1));
  const { board: b, cards } = await buildBoard(ctx, { day, fast });
  const endpoint = typeof args.endpoint === "string" ? args.endpoint : ctx.cfg.board.picks_endpoint;
  const langNames = Object.fromEntries(Object.entries(ctx.langs).map(([k, v]) => [k, v.name ?? k]));
  const file = writeBoardFiles(ctx.outDir, b, cards, { endpoint, langNames });
  const counts = Object.fromEntries(Object.entries(b.languages).map(([k, l]) => [k, `${l.card_ids.length} cards for ${l.slots} slots (${l.mode})`]));
  return { board: b.id, file, counts };
}

async function main() {
  const args = parseArgs(process.argv.slice(2));
  const cmd = args._[0];
  const ctx = ctxFrom(args);
  const scouts = typeof args.scouts === "string" ? args.scouts.split(",") : null;
  let out;
  switch (cmd) {
    case "scout": out = await runScouts(ctx, { scouts }); break;
    case "pitch": out = await pitchFinds(ctx); break;
    case "board": out = await board(ctx, args); break;
    case "fastlane": out = { scout: await runScouts(ctx, { scouts: scouts ?? ["news", "viral", "comments"] }), pitch: await pitchFinds(ctx), board: await board(ctx, args, { fast: true }) }; break;
    case "evening": out = { scout: await runScouts(ctx, { scouts }), pitch: await pitchFinds(ctx), board: await board(ctx, args) }; break;
    case "cutoff": {
      const order = await runCutoff(ctx, { day: args.day ?? addDays(ctx.today, 1) });
      fs.mkdirSync(ctx.outDir, { recursive: true });
      const file = path.join(ctx.outDir, `production-order-${order.day}.json`);
      fs.writeFileSync(file, JSON.stringify(order, null, 1));
      out = { day: order.day, file, languages: Object.fromEntries(Object.entries(order.languages).map(([k, l]) => [k, { mode: l.mode, slots: l.slots, filled: l.filled, short_by: l.short_by, ideas: l.ideas.length, lanes: l.ideas.reduce((m, e) => ({ ...m, [e.lane]: (m[e.lane] ?? 0) + 1 }), {}) }])) };
      break;
    }
    case "import-picks": out = await applyPicks(ctx, readJsonArg(args._[1] ?? "-")); break;
    case "perf": out = await importPerformance(ctx, readJsonArg(args._[1] ?? "-")); break;
    case "prune": out = await prune(ctx); break;
    case "export-pending": {
      const finds = await ctx.store.all("finds");
      const dir = typeof args["llm-dir"] === "string" ? args["llm-dir"] : path.join(ctx.outDir, "llm");
      fs.mkdirSync(dir, { recursive: true });
      const file = path.join(dir, "finds.json");
      fs.writeFileSync(file, JSON.stringify(finds.map(({ pitch, check, ...f }) => f), null, 1));
      out = { pending: finds.length, file };
      break;
    }
    case "status": {
      const ideas = await ctx.store.all("ideas");
      const by = {};
      for (const c of ideas) by[`${c.lang}:${c.status}`] = (by[`${c.lang}:${c.status}`] ?? 0) + 1;
      out = { mode: ctx.mode, state: ctx.stateDir, today: ctx.today, ideas: by, pending_finds: (await ctx.store.all("finds")).length, taste: (await ctx.store.getDoc("taste"))?.n ?? 0 };
      break;
    }
    case "serve": {
      const port = Number(args.port ?? ctx.cfg.board.server_port);
      const host = typeof args.host === "string" ? args.host : ctx.cfg.board.server_host;
      const token = process.env[ctx.cfg.board.picks_token_env] || null;
      const server = createPicksServer({ makeCtx: () => ctxFrom(args), token, outDir: ctx.outDir });
      server.listen(port, host, () => console.log(`picks endpoint on http://${host}:${port}/picks (${token ? "token required" : "no token"}; state ${ctx.stateDir})`));
      return;
    }
    default:
      console.log(fs.readFileSync(new URL(import.meta.url), "utf8").split("\n").slice(1, 15).map((l) => l.replace(/^\/\/ ?/, "")).join("\n"));
      process.exitCode = cmd ? 1 : 0;
      return;
  }
  console.log(JSON.stringify(out, null, 1));
}

main().catch((err) => {
  console.error(err.stack ?? err.message);
  process.exitCode = 1;
});
