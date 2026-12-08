#!/usr/bin/env node
// CLI for the engagement digest. Dry-run by default (fixture Instagram media, mock drafts, mock
// language reviews, no network, state in out/engage-dry-run/state). Nothing here posts a comment.
//
//   node engage/run.mjs digest [--day D]           gather + draft + check -> out/engage/digest-D.json + engage-D.html
//   node engage/run.mjs gather [--day D]           sources -> picker (targets per account)
//   node engage/run.mjs export-pending [--day D]   out/engage/llm/targets.json for the session (llm adapter "file")
//   node engage/run.mjs draft [--day D]            drafts -> checker -> two language reviews -> digest
//   node engage/run.mjs page [--day D] [--endpoint URL]   the standalone page again
//   node engage/run.mjs import-decisions <file|->  picks, edits, posted, skipped (the page's download fallback)
//   node engage/run.mjs paste <lang> <url> "<English note>" [--category complaint|meme|viral_clip|learner_win]
//   node engage/run.mjs attribution <file>         contracts/engage-attribution.schema.json records
//   node engage/run.mjs status [--day D] | prune
//
// Flags: --live, --lang fr,ht, --llm mock|file|anthropic, --llm-dir DIR, --reviews bridge|file,
//        --judge-mode mock|live, --state DIR, --out DIR, --now ISO, --day YYYY-MM-DD

import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { applyDecisions, buildDigest, exportPending, gather, getDecisions, getDigest, makeContext, prune, recordAttribution, summarizeDecisions, summarizeDigest, writeDigestFile } from "./pipeline.mjs";
import { writeDigestPage } from "./page.mjs";
import { formatLink, parseLinks } from "./sources/pasted.mjs";
import { resolvePath } from "../ideas/config.mjs";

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
    drafter: typeof args.llm === "string" ? args.llm : undefined,
    llmDir: typeof args["llm-dir"] === "string" ? args["llm-dir"] : undefined,
    reviews: typeof args.reviews === "string" ? args.reviews : undefined,
    judgeMode: typeof args["judge-mode"] === "string" ? args["judge-mode"] : undefined,
    stateDir: typeof args.state === "string" ? args.state : undefined,
    outDir: typeof args.out === "string" ? args.out : undefined,
    now: typeof args.now === "string" ? Date.parse(args.now) : undefined,
    log: (m) => console.error(m),
  });
}

function readJsonArg(file) {
  return JSON.parse(file === "-" ? fs.readFileSync(0, "utf8") : fs.readFileSync(file, "utf8"));
}

async function draft(ctx, day, args) {
  const d = await buildDigest(ctx, { day });
  const file = writeDigestFile(ctx.outDir, d);
  const page = writeDigestPage(ctx.outDir, d, { endpoint: typeof args.endpoint === "string" ? args.endpoint : "" });
  return { day, file, page, accounts: summarizeDigest(d) };
}

async function main() {
  const args = parseArgs(process.argv.slice(2));
  const cmd = args._[0];
  if (cmd === "paste") {
    const [, lang, url, ...note] = args._;
    if (!lang || !url) throw new Error("usage: paste <lang> <url> \"<English note>\"");
    const all = JSON.parse(fs.readFileSync(new URL("../config/pipeline.json", import.meta.url), "utf8"));
    const file = resolvePath(all.engage.sources.pasted.file, lang);
    const line = formatLink({ url, note: note.join(" ") || null, added: new Date().toISOString().slice(0, 10), category: typeof args.category === "string" ? args.category : null });
    const { errors } = parseLinks(line);
    if (errors.length) throw new Error(errors[0].why);
    fs.mkdirSync(path.dirname(file), { recursive: true });
    fs.appendFileSync(file, line + "\n");
    console.log(JSON.stringify({ added: line, file }, null, 1));
    return;
  }
  const ctx = ctxFrom(args);
  const day = typeof args.day === "string" ? args.day : ctx.today;
  let out;
  switch (cmd) {
    case "gather": out = await gather(ctx, { day, sources: typeof args.sources === "string" ? args.sources.split(",") : null }); break;
    case "export-pending": out = await exportPending(ctx, { day }); break;
    case "draft": out = await draft(ctx, day, args); break;
    case "digest": out = { gather: await gather(ctx, { day }), digest: await draft(ctx, day, args) }; break;
    case "page": {
      const d = await getDigest(ctx, day);
      if (!d) throw new Error(`no digest for ${day}`);
      out = { page: writeDigestPage(ctx.outDir, d, { endpoint: typeof args.endpoint === "string" ? args.endpoint : "" }) };
      break;
    }
    case "import-decisions": out = await applyDecisions(ctx, readJsonArg(args._[1] ?? "-")); break;
    case "attribution": out = await recordAttribution(ctx, readJsonArg(args._[1] ?? "-")); break;
    case "status": {
      const d = await getDigest(ctx, day);
      out = { mode: ctx.mode, state: ctx.stateDir, day, digest: d ? summarizeDigest(d) : null, decisions: d ? summarizeDecisions(d, await getDecisions(ctx, day)).totals : null };
      break;
    }
    case "prune": out = await prune(ctx); break;
    default:
      console.log(fs.readFileSync(fileURLToPath(import.meta.url), "utf8").split("\n").slice(1, 17).map((l) => l.replace(/^\/\/ ?/, "")).join("\n"));
      process.exitCode = cmd ? 1 : 0;
      return;
  }
  console.log(JSON.stringify(out, null, 1));
}

main().catch((err) => {
  console.error(err.stack ?? err.message);
  process.exitCode = 1;
});
