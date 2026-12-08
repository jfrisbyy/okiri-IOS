#!/usr/bin/env node
// Okiri site command line. Everything is per language (languages/<code>.json); dry-run is the
// default for anything that writes state or pages (add --live to keep the result).
//
//   node site/cli.mjs build [--lang fr,es] [--mode preview|production] [--base-url URL] [--out DIR] [--no-raster]
//   node site/cli.mjs gate <id|page.json> [--mode mock|live] [--json out.json]
//   node site/cli.mjs quota --lang fr [--day YYYY-MM-DD]
//   node site/cli.mjs plan --lang fr [--day D] [--out orders.json]             today's orders with prompts
//   node site/cli.mjs generate --lang fr [--day D] [--adapter mock|file|anthropic] [--dir drafts/] [--live]
//   node site/cli.mjs publish --lang fr [--day D] [--mode mock|live] [--live]   gate + quota → published
//   node site/cli.mjs approve <id> --lang fr                                   owner approval (never-auto pages)
//   node site/cli.mjs questions import <search.log.jsonl> [--live] | questions report --lang fr
//   node site/cli.mjs pins --lang fr [--deck deck.json ...] [--day D] [--out DIR]
//   node site/cli.mjs serve [--port 8790]                                       local preview + /api/ stubs
//   node site/cli.mjs shots <url> ... [--out DIR] [--width 390]                 phone-width screenshots + errors
import fs from "node:fs";
import path from "node:path";
import { baseUrl, loadConfig, loadLanguages, resolvePath, MARKETING_DIR } from "./lib/config.mjs";
import { build } from "./lib/build.mjs";
import { loadPages } from "./lib/model.mjs";
import { runGate } from "./lib/gate.mjs";
import { quotaFor } from "./lib/quota.mjs";
import { approve, firstDay, publishDay } from "./lib/publish.mjs";
import { draftOrders, makeAdapter, planDay } from "./lib/generate.mjs";
import { importSearchLog, unanswered } from "./lib/questions.mjs";
import { pinFromDeck, pinFromPage, writePins } from "./lib/pins.mjs";
import { Raster } from "./lib/raster.mjs";
import { startServer } from "./lib/serve.mjs";
import { screenshots } from "./lib/shots.mjs";
import { DryRunStore, siteStore } from "./lib/store.mjs";
import { appStoreUrl } from "./lib/render/hubs.mjs";
import { today } from "./lib/util.mjs";

function parse(argv) {
  const args = { _: [] };
  for (let i = 0; i < argv.length; i++) {
    const a = argv[i];
    if (a.startsWith("--")) {
      const k = a.slice(2);
      const v = argv[i + 1] && !argv[i + 1].startsWith("--") ? argv[++i] : true;
      if (args[k] === undefined) args[k] = v;
      else args[k] = [].concat(args[k], v);
    } else args._.push(a);
  }
  return args;
}

function oneLang(langs, code) {
  if (!code || code === true) throw new Error("--lang <code> is required");
  if (!langs[code]) throw new Error(`no active language ${code} in languages/`);
  return langs[code];
}

export async function main(argv = process.argv.slice(2), { log = console.log } = {}) {
  const args = parse(argv);
  const cmd = args._[0];
  const cfg = loadConfig();
  const langs = loadLanguages(args["languages-dir"] ? path.resolve(args["languages-dir"]) : undefined, args.lang && args.lang !== true ? String(args.lang).split(",") : null);
  const day = args.day ?? today();
  const live = Boolean(args.live);
  const store = live ? siteStore() : new DryRunStore(siteStore());
  const dirFor = (code) => resolvePath(cfg.site.pages_dir, code);

  switch (cmd) {
    case "build": {
      const m = await build({ cfg, langs, mode: args.mode ?? "preview", base: baseUrl(cfg.site, { flag: args["base-url"] }), out: args.out ? path.resolve(args.out) : undefined, raster: !args["no-raster"], log });
      log(`built ${m.pages.length} pages (${m.pages.filter((p) => p.indexable).length} indexable), ${m.og_images} OG images, ${m.pdfs} PDFs → ${args.out ?? cfg.site.out_dir}`);
      return 0;
    }
    case "gate": {
      const ref = args._[1];
      const page = fs.existsSync(ref ?? "") ? JSON.parse(fs.readFileSync(ref, "utf8")) : Object.keys(langs).flatMap((c) => loadPages(dirFor(c))).find((p) => p.id === ref);
      if (!page) throw new Error(`no page ${ref}`);
      const siblings = loadPages(dirFor(page.lang)).filter((p) => p.id !== page.id);
      const rep = await runGate(page, { cfg, langCfg: langs[page.lang], siblings, mode: args.mode });
      log(`${rep.id}: ${rep.status.toUpperCase()} (publishable: ${rep.publishable}, owner review: ${rep.owner_review_required}, judges: ${rep.mode})`);
      for (const r of rep.reasons) log(`  ✗ ${r}`);
      for (const w of rep.warnings) log(`  ! ${w}`);
      if (args.json) fs.writeFileSync(args.json, JSON.stringify(rep, null, 1));
      return rep.status === "pass" ? 0 : 1;
    }
    case "quota": {
      const lang = oneLang(langs, args.lang);
      log(JSON.stringify(quotaFor(cfg.site.quota, await firstDay(store, lang.lang), day)));
      return 0;
    }
    case "plan": {
      const lang = oneLang(langs, args.lang);
      const plan = await planDay({ cfg, lang: lang.lang, langCfg: lang, day, store, dir: dirFor(lang.lang) });
      const out = args.out ?? path.join(MARKETING_DIR, "out", "site-orders", `${lang.lang}-${day}.json`);
      fs.mkdirSync(path.dirname(out), { recursive: true });
      fs.writeFileSync(out, JSON.stringify(plan, null, 1));
      log(`${plan.orders.length} orders (${Object.entries(plan.quota.mix).map(([t, n]) => `${t} ${n}`).join(", ")}) → ${out}`);
      return 0;
    }
    case "generate": {
      const lang = oneLang(langs, args.lang);
      const plan = await planDay({ cfg, lang: lang.lang, langCfg: lang, day, store, dir: dirFor(lang.lang) });
      const adapter = makeAdapter(args.adapter ?? cfg.site.generation.adapter, cfg, { dir: args.dir ? path.resolve(args.dir) : undefined });
      const dir = live ? dirFor(lang.lang) : path.join(MARKETING_DIR, "out", "site-dry-run", "pages", lang.lang);
      if (!live) { fs.rmSync(dir, { recursive: true, force: true }); fs.mkdirSync(dir, { recursive: true }); for (const p of loadPages(dirFor(lang.lang))) fs.copyFileSync(p._file, path.join(dir, path.basename(p._file))); }
      const res = await draftOrders({ plan, adapter, dir, langCfg: lang });
      log(`${res.saved.length} drafts saved to ${path.relative(MARKETING_DIR, dir)}${live ? "" : " (dry run)"}; ${res.skipped.length} skipped`);
      for (const s of res.skipped.slice(0, 10)) log(`  - ${s.id}: ${s.why}`);
      return 0;
    }
    case "publish": {
      const lang = oneLang(langs, args.lang);
      const res = await publishDay({ cfg, lang: lang.lang, langCfg: lang, day, dir: dirFor(lang.lang), store, mode: args.mode, dryRun: !live });
      log(`${lang.lang} ${day}: quota ${res.quota.total} ${JSON.stringify(res.quota.mix)}; published ${res.published.length}${live ? "" : " (dry run: nothing written)"}; spot-check ${res.spot_check.join(", ") || "none"}`);
      for (const r of res.results) log(`  ${r.action.padEnd(11)} ${r.id}${r.reasons?.length ? `: ${r.reasons[0]}${r.reasons.length > 1 ? ` (+${r.reasons.length - 1})` : ""}` : r.why ? `: ${r.why}` : ""}`);
      return 0;
    }
    case "approve": {
      const lang = oneLang(langs, args.lang);
      log(`approved ${args._[1]} → ${approve(dirFor(lang.lang), args._[1], args.by ?? "owner")}`);
      return 0;
    }
    case "questions": {
      if (args._[1] === "import") {
        const events = fs.readFileSync(args._[2], "utf8").split("\n").filter(Boolean).map((l) => JSON.parse(l));
        const docs = await importSearchLog(store, events, { minLen: cfg.site.search.min_query_len, maxLen: cfg.site.search.max_query_len });
        log(`${docs.length} questions updated${live ? "" : " (dry run)"}`);
        return 0;
      }
      const lang = oneLang(langs, args.lang);
      for (const q of await unanswered(store, lang.lang, { limit: Number(args.limit ?? 25) })) log(`${String(q.count).padStart(4)}  ${q.q}`);
      return 0;
    }
    case "pins": {
      const lang = oneLang(langs, args.lang);
      const base = baseUrl(cfg.site, { flag: args["base-url"] });
      const pages = loadPages(dirFor(lang.lang));
      const pool = pages.filter((p) => p.status === "published" || args["include-unpublished"]);
      const specs = [];
      for (const d of [].concat(args.deck ?? [])) {
        const deck = JSON.parse(fs.readFileSync(d, "utf8"));
        specs.push(pinFromDeck(deck, { cfg, lang, base, pageForGroup: pages.find((p) => p.group === deck.group && p.status === "published") }));
      }
      for (const p of pool.filter((x) => x.type !== "game" && (args["include-unpublished"] || x.published_on === day))) specs.push(pinFromPage(p, { cfg, lang, base }));
      const out = args.out ? path.resolve(args.out) : path.join(resolvePath(cfg.site.pins.out_dir), lang.lang, day);
      const raster = await Raster.open();
      try {
        const items = await writePins(specs.filter(Boolean), { cfg, lang, outDir: out, raster });
        log(`${items.length} pins → ${out}${raster ? "" : " (HTML only: Playwright not found)"}`);
      } finally { await raster?.close(); }
      return 0;
    }
    case "serve": {
      const root = resolvePath(cfg.site.out_dir);
      const srv = await startServer(root, { port: Number(args.port ?? 8790), goTarget: (c) => appStoreUrl(cfg.site.app_store, c) });
      log(`serving ${root} at ${srv.url} (events → out/site-events/)`);
      return new Promise(() => {});
    }
    case "shots": {
      const root = resolvePath(cfg.site.out_dir);
      const out = args.out ? path.resolve(args.out) : path.join(MARKETING_DIR, "out", "site-shots");
      const res = await screenshots(root, args._.slice(1), out, { width: Number(args.width ?? 390) });
      for (const r of res) log(`${r.url} → ${r.file}${r.horizontal_overflow_px > 0 ? ` (overflows by ${r.horizontal_overflow_px}px)` : ""}${r.errors.length ? `\n  ${r.errors.join("\n  ")}` : ""}`);
      return res.some((r) => r.errors.length || r.horizontal_overflow_px > 0) ? 1 : 0;
    }
    default:
      log(fs.readFileSync(new URL(import.meta.url), "utf8").split("\n").filter((l) => l.startsWith("//   node")).map((l) => l.slice(3)).join("\n"));
      return cmd ? 2 : 0;
  }
}

if (import.meta.url === `file://${process.argv[1]}`) {
  main().then((code) => process.exit(code ?? 0), (e) => { console.error(`error: ${e.message}`); process.exit(2); });
}
