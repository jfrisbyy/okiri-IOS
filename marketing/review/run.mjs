#!/usr/bin/env node
// The owner's morning review: produced items -> review page -> approvals -> publish requests.
//
//   node review/run.mjs build --day D --entries <entries.json> [--live]
//        entries.json: [{report: <check report .json>, kind: video|variant|carousel, media: {video} | {photos},
//                        platforms?, duration?, idea?, variant?, music_bed?, stand_in?}]
//        -> out/review/batch-D.json and out/review/review-D.html (static; open it, or serve it)
//        The day's engagement digest (out/engage/digest-D.json, or --engage <file>) adds the
//        "Comments to post by hand" section per account.
//   node review/run.mjs serve [--port N] [--host H] [--live]
//        the page at /review/D, previews at /media/..., POST /approvals; each POST rewrites
//        out/review/requests-D.json (approved entries only); /engage/D and POST /engage for the
//        engagement digest (picks, edits, posted, skipped -> marketing/engage)
//   node review/run.mjs import-approvals <approvals.json> [--live]   the page's download fallback
//   node review/run.mjs requests --day D [--out file] [--live]        requests for publish/run.mjs enqueue
//   node review/run.mjs status --day D [--live]
//
// Without --live everything is a dry run: the batch is marked dry-run, decisions are kept in
// out/review/state, and requests are order_mode dry-run, which the live publisher refuses. With
// --live, decisions go to marketing/state/review/ (committed) and only live, publishable reports can
// be approved. Nothing here posts.

import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { buildBatch, entryFrom, readBatch, writeBatch } from "./batch.mjs";
import { writeReviewPage } from "./page.mjs";
import { applyApprovals, decisionsDocName, requestsFromDecisions, summarize } from "./approvals.mjs";
import { createReviewServer } from "./server.mjs";
import { FileStore } from "../ideas/store.mjs";
import { applyDecisions, makeContext as makeEngageContext, readDigestFile } from "../engage/pipeline.mjs";

const MARKETING_DIR = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");

export function reviewConfig() {
  return JSON.parse(fs.readFileSync(path.join(MARKETING_DIR, "config", "pipeline.json"), "utf8")).review;
}

function parseArgs(argv) {
  const a = { _: [] };
  for (let i = 0; i < argv.length; i++) {
    const k = argv[i];
    if (k.startsWith("--")) {
      const key = k.slice(2);
      const v = argv[i + 1] && !argv[i + 1].startsWith("--") ? argv[++i] : true;
      a[key] = v;
    } else a._.push(k);
  }
  return a;
}

function readJson(f) { return JSON.parse(fs.readFileSync(f === "-" ? 0 : f, "utf8")); }

function languages() {
  const dir = process.env.OKIRI_LANGUAGES_DIR ?? path.join(MARKETING_DIR, "languages");
  const out = {};
  for (const f of fs.readdirSync(dir).filter((x) => x.endsWith(".json"))) {
    const l = JSON.parse(fs.readFileSync(path.join(dir, f), "utf8"));
    out[l.lang ?? f.replace(/\.json$/, "")] = { handle: l.handle ?? null, name: l.name ?? null };
  }
  return out;
}

function engageOut() {
  const all = JSON.parse(fs.readFileSync(path.join(MARKETING_DIR, "config", "pipeline.json"), "utf8"));
  return path.resolve(MARKETING_DIR, all.engage.out_dir);
}

export function paths(cfg, live) {
  const out = path.resolve(MARKETING_DIR, cfg.out_dir);
  return { out, state: path.resolve(MARKETING_DIR, live ? cfg.state_dir_live : cfg.state_dir_dry) };
}

export function writeRequests(outDir, batch, result) {
  fs.mkdirSync(outDir, { recursive: true });
  const f = path.join(outDir, `requests-${batch.id}.json`);
  fs.writeFileSync(f, JSON.stringify(result.requests, null, 1) + "\n");
  return f;
}

async function main(argv) {
  const a = parseArgs(argv);
  const cfg = reviewConfig();
  const live = a.live === true;
  const p = paths(cfg, live);
  const store = new FileStore(p.state);
  const cmd = a._[0];
  if (cmd === "build") {
    if (!a.day || !a.entries) throw new Error("build needs --day and --entries");
    const raw = readJson(a.entries);
    const base = path.dirname(path.resolve(a.entries));
    const entries = raw.map((x) => {
      const report = typeof x.report === "string" ? readJson(path.resolve(base, x.report)) : x.report;
      return entryFrom({ report, kind: x.kind, platforms: x.platforms ?? cfg.platforms[x.kind], media: x.media, duration: x.duration ?? null, idea: x.idea ?? null, variant: x.variant ?? null, musicBed: x.music_bed ?? null, standIn: !!x.stand_in, mode: live ? "live" : "dry-run" });
    });
    const batch = buildBatch({ day: a.day, mode: live ? "live" : "dry-run", entries, accounts: languages() });
    const bf = writeBatch(p.out, batch);
    const engage = typeof a.engage === "string" ? readJson(a.engage) : readDigestFile(engageOut(), a.day);
    const page = writeReviewPage(p.out, batch, { endpoint: typeof a.endpoint === "string" ? a.endpoint : "", engage, engageEndpoint: typeof a["engage-endpoint"] === "string" ? a["engage-endpoint"] : "" });
    const n = entries.filter((e) => e.approvable).length;
    console.log(`${bf}\n${page}\n${entries.length} entries, ${n} approvable`);
    return 0;
  }
  if (cmd === "serve") {
    const token = process.env[cfg.token_env] || null;
    const port = Number(a.port ?? cfg.server_port);
    const host = typeof a.host === "string" ? a.host : cfg.server_host;
    const engageCtx = () => makeEngageContext({ mode: live ? "live" : "dry-run", drafterImpl: { name: "none", draft: async () => null } });
    const server = createReviewServer({
      loadBatch: (id) => readBatch(p.out, id), makeStore: () => store, token,
      onRequests: (batch, r) => writeRequests(p.out, batch, r),
      engage: { loadDigest: (id) => readDigestFile(engageOut(), id), apply: async (payload) => { const ctx = engageCtx(); return applyDecisions(ctx, payload, { digest: readDigestFile(engageOut(), payload?.digest_id) }); } },
    });
    server.listen(port, host, () => console.log(`review page on http://${host}:${port}/review/<day> (${token ? "token required" : "no token"}; state ${p.state})`));
    return null;
  }
  if (cmd === "import-approvals") {
    const payload = readJson(a._[1] ?? "-");
    const batch = readBatch(p.out, payload.batch_id);
    if (!batch) throw new Error(`no batch ${payload.batch_id} in ${p.out}`);
    const r = await applyApprovals(store, batch, payload);
    const out = requestsFromDecisions(batch, r.decisions);
    const f = writeRequests(p.out, batch, out);
    console.log(JSON.stringify({ applied: r.applied, ignored: r.ignored, ...summarize(batch, r.decisions), requests: out.requests.length, skipped: out.skipped, file: f }, null, 1));
    return 0;
  }
  if (cmd === "requests" || cmd === "status") {
    const batch = readBatch(p.out, String(a.day ?? ""));
    if (!batch) throw new Error(`no batch for --day ${a.day} in ${p.out}`);
    const doc = await store.getDoc(decisionsDocName(batch.id));
    if (cmd === "status") { console.log(JSON.stringify(summarize(batch, doc), null, 1)); return 0; }
    const out = requestsFromDecisions(batch, doc);
    const f = typeof a.out === "string" ? a.out : writeRequests(p.out, batch, out);
    if (typeof a.out === "string") fs.writeFileSync(f, JSON.stringify(out.requests, null, 1) + "\n");
    console.log(`${out.requests.length} requests -> ${f}${out.skipped.length ? `; skipped: ${out.skipped.map((s) => `${s.id} (${s.why})`).join(", ")}` : ""}`);
    return 0;
  }
  console.error(fs.readFileSync(fileURLToPath(import.meta.url), "utf8").split("\n").filter((l) => l.startsWith("//")).map((l) => l.slice(3)).join("\n"));
  return 2;
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  main(process.argv.slice(2)).then((code) => { if (code != null) process.exitCode = code; }).catch((e) => { console.error(e.message); process.exitCode = 1; });
}
