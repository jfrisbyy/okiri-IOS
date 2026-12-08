#!/usr/bin/env node
// One full marketing day, end to end, in dry-run, for every active language plus fixture languages.
//
//   node pipeline/daily.mjs [--day YYYY-MM-DD] [--langs fr,es] [--examples DIR] [--workroot DIR]
//                           [--out DIR] [--fast] [--keep-state]
//
//   D-1 17:00  scout -> pitch (two reviews, mock) -> evening board         (ideas)
//   D-1 17:30  engagement digest: posts by other accounts (owner links, Instagram hashtag
//              fixture, the Scout's finds) -> 3 checked comment drafts each   (engage)
//   D-1 20:00  simulated owner picks on the board                           (ideas)
//   D-1 23:00  cutoff: auto-fill, spares, trial plan -> production order    (ideas)
//   D-1 23:30  Studio: rendered examples stand in for new renders; variants (trial plan) and
//              carousels; every item through its type's gates               (variants, checks)
//   D   06:30  simulated approval -> publish requests -> scheduled jobs     (publish, mock Upload-Post)
//              the review page also carries the comments to post by hand; a simulated owner
//              picks, edits, marks posted and skips -> comment history + taste models (engage)
//   D   09:00  site: gate + quota (dry run), build, pins (+ their checks), newsletter preview
//   D   12:00  fast lane: news and trends board, simulated pick -> same-day order
//   D+1 08:00  jobs run -> status sync -> published log (every account's local day is over)
//   D+2 12:00  analytics: metrics -> winners -> routing -> trial capacity -> best times ->
//              post performance back into the taste model; weekly report, promotion
//              proposals, format rows and the format-retirement review; the engage attribution
//              hook (not connected yet: no per-comment analytics)
//
// Dry-run only. It never posts, sends or spends, and it makes no network calls: an offline guard
// blocks and counts every attempt (this process, child processes and headless Chromium), and the run
// fails if anything tried. Secrets are removed from the environment for the run. State goes to
// <out>/state (outside git), wiped at the start unless --keep-state. Live days run step by step
// through the package CLIs: docs/marketing-pipeline-runbook.md.
//
// --examples: the engine's output folder with review-queue.json and the rendered MP4s
//             (default env OKIRI_EXAMPLES_DIR); --workroot: their render workdirs (OKIRI_RENDER_WORKROOT).
// --fast:     skip media work (re-finishing, carousel and pin rendering, OG images); tests use it.

import fs from "node:fs";
import path from "node:path";
import { spawnSync } from "node:child_process";
import { fileURLToPath } from "node:url";

import { installOfflineGuard, offlineEnv, secretEnvNames, startTrapProxy } from "./offline.mjs";
import { loadExamples, matchOrder, refinish } from "./produce.mjs";
import { pinRequest } from "./requests.mjs";
import { buildBatch, entryFrom, writeBatch } from "../review/batch.mjs";
import { writeReviewPage } from "../review/page.mjs";
import { applyApprovals, requestsFromDecisions, summarize as summarizeReview } from "../review/approvals.mjs";

import * as ideas from "../ideas/pipeline.mjs";
import * as engage from "../engage/pipeline.mjs";
import { writeDigestPage } from "../engage/page.mjs";
import { writeBoardFiles } from "../ideas/board.mjs";
import { validateAgainst } from "../ideas/schema.mjs";
import { makeContext as makePublishContext } from "../publish/context.mjs";
import { loadLanguages as loadPublishLanguages, isoWeek } from "../publish/config.mjs";
import { enqueue, publishDay, syncStatus, ensureProfiles } from "../publish/publisher.mjs";
import { collectMetrics } from "../analytics/collect.mjs";
import { computeWinners, routeWinners } from "../analytics/winners.mjs";
import { trialCapacity, bestTimes } from "../analytics/tuning.mjs";
import { formatWeekly, writePostPerformance } from "../analytics/formats.mjs";
import { proposePromotions } from "../analytics/promotion.mjs";
import { scoredRows } from "../analytics/metrics.mjs";
import { weeklyReport } from "../analytics/report.mjs";
import { loadConfig as loadSiteConfig, loadLanguages as loadSiteLanguages, baseUrl } from "../site/lib/config.mjs";
import { loadPages } from "../site/lib/model.mjs";
import { publishDay as sitePublishDay } from "../site/lib/publish.mjs";
import { build as buildSite } from "../site/lib/build.mjs";
import { pinFromDeck, pinFromPage, writePins } from "../site/lib/pins.mjs";
import { Raster } from "../site/lib/raster.mjs";
import { FileStore, MemoryStore } from "../ideas/store.mjs";
import { prepare as prepareIssue, send as sendIssue } from "../newsletter/cli.mjs";

export const MARKETING_DIR = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const HOUR = 3_600_000;

function readJson(f) { return JSON.parse(fs.readFileSync(f, "utf8")); }
function writeJson(f, v) { fs.mkdirSync(path.dirname(f), { recursive: true }); fs.writeFileSync(f, JSON.stringify(v, null, 1) + "\n"); }
function addDays(day, n) { const d = new Date(`${day}T00:00:00Z`); d.setUTCDate(d.getUTCDate() + n); return d.toISOString().slice(0, 10); }
function at(day, hhmm) { return Date.parse(`${day}T${hhmm}:00Z`); }
const count = (xs, f) => xs.reduce((m, x) => { const k = f(x); m[k] = (m[k] ?? 0) + 1; return m; }, {});

/** languages/*.json plus fixture languages asked for with --langs, in one folder for every package. */
export function assembleLanguages({ marketingDir, cfg, outDir, codes }) {
  const dir = path.join(outDir, "languages");
  fs.rmSync(dir, { recursive: true, force: true });
  fs.mkdirSync(dir, { recursive: true });
  const real = path.join(marketingDir, "languages");
  const fixtures = path.join(marketingDir, cfg.fixture_languages_dir);
  const have = new Set();
  for (const f of fs.readdirSync(real).filter((x) => x.endsWith(".json"))) {
    const code = f.replace(/\.json$/, "");
    if (codes && !codes.includes(code)) continue;
    fs.copyFileSync(path.join(real, f), path.join(dir, f));
    have.add(code);
  }
  const fixtureCodes = [];
  for (const code of codes ?? []) {
    if (have.has(code)) continue;
    const f = path.join(fixtures, `${code}.json`);
    if (!fs.existsSync(f)) throw new Error(`no languages/${code}.json and no fixture ${path.relative(marketingDir, f)}`);
    fs.copyFileSync(f, path.join(dir, `${code}.json`));
    fixtureCodes.push(code);
  }
  return { dir, fixtureCodes };
}

/** Runs a python CLI of the checks/variants packages. Returns {status, stdout, stderr}. */
function py(args, { cwd = MARKETING_DIR } = {}) {
  const r = spawnSync("python3", ["-I", ...args], { cwd, encoding: "utf8", maxBuffer: 64 << 20, env: process.env });
  return { status: r.status, stdout: r.stdout ?? "", stderr: r.stderr ?? (r.error?.message ?? "") };
}

/** checks/cli.py check <item> ... --json; returns the report, or a synthetic fail on a crash. */
function runCheck(item, { outFile, extra = [] }) {
  fs.mkdirSync(path.dirname(outFile), { recursive: true });
  fs.rmSync(outFile, { force: true });
  const r = py(["checks/cli.py", "check", item, ...extra, "--json", outFile]);
  if (r.status === 2 || !fs.existsSync(outFile)) {
    return { id: path.basename(item), status: "fail", publishable: false, crashed: true, reasons: [`checks crashed: ${(r.stderr || r.stdout).trim().split("\n").slice(-3).join(" | ")}`], gates: [] };
  }
  return readJson(outFile);
}

/**
 * The caption for a produced item: the hook line on screen, which the language gate already
 * reviewed with the item. Nothing new is written here (real captions come from the review page and
 * are reviewed as part of the item: contracts/check-item.schema.json caption).
 */
export function reviewedCaption(scriptFile) {
  const s = readJson(scriptFile);
  const hook = (s.events ?? []).find((e) => e.type === "hook" && typeof e.text === "string");
  return hook ? hook.text.replace(/\*\*/g, "").trim() : null;
}

/**
 * The post caption for a produced item: the copy sidecar's reviewed caption
 * (content/<lang>/<nn-type>/variants.json, checked by variants/cli.py copy-check), else the hook
 * line on screen. It is written into the check item so both language reviewers see it.
 */
export function itemCaption(scriptFile) {
  const side = path.join(path.dirname(scriptFile), "variants.json");
  if (fs.existsSync(side)) {
    const c = readJson(side).caption;
    if (c && (c.title || c.text)) return c;
  }
  const t = reviewedCaption(scriptFile);
  return t ? { title: t, text: t } : null;
}

/** A check-item descriptor (contracts/check-item.schema.json) with the caption inside. */
function writeItem(file, fields) {
  writeJson(file, Object.fromEntries(Object.entries(fields).filter(([, v]) => v != null)));
  return file;
}

/** The music bed a rendered example used (from its spec), or null. */
function specMusic(workdir) {
  try { return readJson(path.join(workdir, "spec.json")).music?.bed ?? null; } catch { return null; }
}

function brief(rep) {
  return { id: rep.id, type: rep.type, status: rep.status, publishable: rep.publishable, owner_review_required: !!rep.owner_review_required, promotable: !!rep.promotable, mode: rep.mode, reasons: (rep.reasons ?? []).slice(0, 4) };
}

export async function runDay(opts = {}) {
  const t0 = Date.now();
  const marketingDir = opts.marketingDir ?? MARKETING_DIR;
  const allCfg = readJson(path.join(marketingDir, "config", "pipeline.json"));
  const cfg = allCfg.pipeline;
  const D = opts.day ?? new Date().toISOString().slice(0, 10);
  const prev = addDays(D, -1);
  const fast = !!opts.fast;
  const outDir = path.resolve(opts.out ?? path.join(marketingDir, cfg.out_dir, D));
  const stateDir = path.join(outDir, "state");
  if (!opts.keepState) fs.rmSync(stateDir, { recursive: true, force: true });
  fs.mkdirSync(stateDir, { recursive: true });
  const log = opts.log ?? ((m) => console.error(m));
  const summary = { day: D, mode: "dry-run", out: outDir, stages: {}, errors: [], network: {} };

  // ---- offline guard + environment. The examples and workroot env vars end in _env in config, so the
  // secret scrubber would remove them: read them first.
  const examplesDir = opts.examples ?? process.env[cfg.examples_dir_env] ?? null;
  const workroot = opts.workroot ?? process.env[cfg.render_workroot_env] ?? null;
  const guard = installOfflineGuard();
  const trap = await startTrapProxy();
  const langs0 = assembleLanguages({ marketingDir, cfg, outDir, codes: opts.langs ?? null });
  const restoreEnv = offlineEnv({
    proxyUrl: trap.url,
    secrets: secretEnvNames(allCfg),
    extra: { OKIRI_STATE_DIR: stateDir, OKIRI_LANGUAGES_DIR: langs0.dir, OKIRI_JUDGE_MODE: "mock" },
  });
  Raster.blocked.length = 0;
  const env = { ...process.env };
  const stage = async (name, fn) => {
    const s0 = Date.now();
    try {
      const r = await fn();
      summary.stages[name] = { ...(r ?? {}), ms: Date.now() - s0 };
      log(`[${name}] ok (${((Date.now() - s0) / 1000).toFixed(1)} s)`);
      return r;
    } catch (e) {
      summary.errors.push({ stage: name, error: e.message });
      summary.stages[name] = { error: e.message, ms: Date.now() - s0 };
      log(`[${name}] FAILED: ${e.message}`);
      return null;
    }
  };

  try {
    const langCodes = Object.keys(loadPublishLanguages(langs0.dir));
    summary.languages = langCodes;
    summary.fixture_languages = langs0.fixtureCodes;
    const ideasCtx = (now) => ideas.makeContext({ marketingDir, languagesDir: langs0.dir, stateDir: path.join(stateDir, "ideas"), outDir: path.join(outDir, "ideas"), now, env, log: () => {} });

    // ---------------------------------------------------------------- D-1 evening: scout, pitch, board
    await stage("evening", async () => {
      const ctx = ideasCtx(at(prev, cfg.timeline_utc.evening));
      const scout = await ideas.runScouts(ctx);
      const pitch = await ideas.pitchFinds(ctx);
      const { board, cards } = await ideas.buildBoard(ctx, { day: D });
      const langNames = Object.fromEntries(Object.entries(ctx.langs).map(([k, v]) => [k, v.name ?? k]));
      const file = writeBoardFiles(ctx.outDir, board, cards, { endpoint: ctx.cfg.board.picks_endpoint, langNames });
      return { scouted: scout.added, scout_errors: scout.errors.length, pitched: pitch.cards, rejected: pitch.rejected.length, board: path.relative(outDir, file), board_cards: Object.fromEntries(Object.entries(board.languages).map(([k, l]) => [k, `${l.card_ids.length} cards for ${l.slots} slots (${l.mode})`])) };
    });

    // ---------------------------------------------------------------- D-1 17:30: engagement digest
    // Comments for the owner to post BY HAND on other accounts' posts. No posting code exists; the
    // Instagram source reads its dry-run fixture through the hashtag budget, the Scout source reads
    // the evening's finds, and the drafter is the mock (English only, so no language review is needed).
    const engageCtx = (now) => engage.makeContext({ marketingDir, languagesDir: langs0.dir, stateDir: path.join(stateDir, "engage"), outDir: path.join(outDir, "engage"), ideasStore: new FileStore(path.join(stateDir, "ideas")), mode: "dry-run", now, env, log: () => {} });
    let engageDigest = null;
    await stage("engage", async () => {
      const ctx = engageCtx(at(prev, allCfg.engage.schedule.digest_at));
      const g = await engage.gather(ctx, { day: D });
      engageDigest = await engage.buildDigest(ctx, { day: D });
      engage.writeDigestFile(ctx.outDir, engageDigest);
      const page = writeDigestPage(ctx.outDir, engageDigest, { endpoint: "" });
      return { gathered: g, digest: engage.summarizeDigest(engageDigest), page: path.relative(outDir, page) };
    });

    // ---------------------------------------------------------------- D-1 20:00: simulated picks
    await stage("picks", async () => {
      const ctx = ideasCtx(at(prev, cfg.timeline_utc.picks));
      const board = await ctx.store.getDoc(`boards/${D}`);
      const when = new Date(ctx.now).toISOString();
      const picks = [];
      for (const l of Object.values(board.languages)) {
        l.card_ids.forEach((id, i) => picks.push({ idea_id: id, action: i < l.slots ? "post" : i < l.slots + cfg.simulated_picks.star ? "star" : "skip", at: when }));
      }
      const payload = { schema: "okiri.picks/1", board_id: board.id, picks };
      const v = validateAgainst("picks.schema.json", payload);
      if (v.length) throw new Error(`picks payload breaks contracts/picks.schema.json: ${v.slice(0, 3).join("; ")}`);
      const r = await ideas.applyPicks(ctx, payload);
      return { applied: r.applied, ignored: r.ignored.length, actions: count(picks, (p) => p.action) };
    });

    // ---------------------------------------------------------------- D-1 23:00: cutoff -> production order
    const order = await stage("cutoff", async () => {
      const ctx = ideasCtx(at(prev, cfg.timeline_utc.cutoff));
      const o = await ideas.runCutoff(ctx, { day: D });
      const v = validateAgainst("production-order.schema.json", o);
      if (v.length) throw new Error(`order breaks contracts/production-order.schema.json: ${v.slice(0, 3).join("; ")}`);
      writeJson(path.join(outDir, "ideas", `production-order-${D}.json`), o);
      return { languages: Object.fromEntries(Object.entries(o.languages).map(([k, l]) => [k, { mode: l.mode, slots: l.slots, filled: l.filled, ideas: l.ideas.length, lanes: count(l.ideas, (e) => e.lane), trial_variants: l.ideas.reduce((n, e) => n + (e.trial?.variants?.length ?? 0), 0) }])), _order: o };
    });
    const orderDoc = order?._order;
    if (summary.stages.cutoff) delete summary.stages.cutoff._order;

    // ---------------------------------------------------------------- D-1 23:30: Studio + variants + checks
    const produced = [];
    const reports = [];
    await stage("studio", async () => {
      if (!orderDoc) throw new Error("no production order");
      const ex = loadExamples({ examplesDir, workroot, marketingDir });
      const out = { examples: Object.fromEntries(Object.entries(ex.byLang).map(([k, v]) => [k, v.length])), note: ex.why, languages: {} };
      const cacheDir = path.join(path.dirname(outDir), "media-cache");
      for (const code of langCodes) {
        const m = matchOrder(orderDoc.languages[code], ex.byLang[code] ?? []);
        const items = [];
        for (const p of m.produced) {
          const it = { lang: code, idea: p.entry, example: p.example, stand_in: p.stand_in, video: null, duration: p.example.duration };
          if (p.example.video) {
            if (fast) it.video = p.example.video;
            else {
              const f = refinish(p.example.video, cacheDir, { preset: cfg.studio.refinish_preset, crf: cfg.studio.refinish_crf });
              it.video = f.file;
              it.refinished = f.refinished;
              it.duration = f.duration ?? it.duration;
            }
          }
          items.push(it);
          produced.push(it);
        }
        out.languages[code] = { produced: items.map((i) => `${i.idea.idea_id} -> ${i.example.id}${i.stand_in ? " (stand-in)" : ""}`), not_produced: m.unproduced.length, why: [...new Set(m.unproduced.map((u) => u.why))] };
      }
      return out;
    });

    await stage("checks:videos", async () => {
      const dir = path.join(outDir, "checks");
      for (const it of produced) {
        const extra = [];
        const fullCheck = it.video && it.example.workdir && !fast;
        if (it.video && !fast) extra.push("--video", it.video);
        if (it.example.workdir) extra.push("--workdir", it.example.workdir, "--spec", path.join(it.example.workdir, "spec.json"));
        if (!fullCheck) extra.push("--pre-render");
        const s = readJson(it.example.script);
        it.caption = itemCaption(it.example.script);
        it.itemFile = writeItem(path.join(outDir, "items", `${it.example.id}.item.json`), {
          id: it.example.id, lang: it.lang, type: s.type, format: "video", group: s.group ?? s.id, idea_id: it.idea.idea_id,
          script: it.example.script, review: path.join(path.dirname(it.example.script), "REVIEW.md"), caption: it.caption,
        });
        it.report = runCheck(it.itemFile, { outFile: path.join(dir, `${it.example.id}.json`), extra });
        it.pre_render = !fullCheck;
        reports.push(it.report);
      }
      return { checked: produced.length, results: produced.map((i) => brief(i.report)) };
    });

    const variantItems = [];
    await stage("variants", async () => {
      const res = { derived: 0, built: 0, skipped: [] };
      for (const it of produced) {
        if (!it.idea.trial?.variants?.length) continue;
        if (it.report.status !== "pass") { res.skipped.push(`${it.example.id}: parent failed its checks`); continue; }
        if (!it.example.workdir) { res.skipped.push(`${it.example.id}: no render workdir to build variants from`); continue; }
        const vdir = path.join(outDir, "variants", it.example.id);
        const entryFile = path.join(vdir, "order-entry.json");
        writeJson(entryFile, it.idea);
        const d = py(["variants/cli.py", "derive", it.example.script, "--out", vdir, "--trial", entryFile]);
        if (d.status !== 0) throw new Error(`variants derive ${it.example.id}: ${d.stderr.slice(-400)}`);
        const manifest = readJson(path.join(vdir, "variants.json"));
        for (const s of manifest.skipped) res.skipped.push(`${it.example.id}: ${s.why}`);
        for (const v of manifest.variants) {
          res.derived++;
          if (v.kind !== "video") { res.skipped.push(`${v.id}: ${v.kind} variants are made by the carousel step`); continue; }
          const work = path.join(outDir, "variants-work", v.id);
          const b = py(["variants/cli.py", "build", path.join(vdir, v.id), "--parent-workdir", it.example.workdir, "--out-workdir", work]);
          if (b.status !== 0) { res.skipped.push(`${v.id}: build failed: ${b.stderr.trim().split("\n").pop()}`); continue; }
          res.built++;
          // Variant renders are skipped in the dry run (minutes of Remotion each): checked pre-render,
          // and their trial Reels use the parent's video as stand-in media.
          const rep = runCheck(path.join(work, "item.json"), { outFile: path.join(outDir, "checks", `${v.id}.json`), extra: ["--pre-render"] });
          reports.push(rep);
          variantItems.push({ parent: it, variant: v, report: rep });
        }
      }
      res.results = variantItems.map((v) => brief(v.report));
      return res;
    });

    const decks = [];
    await stage("carousels", async () => {
      const res = { decks: 0, rendered: 0, skipped: [] };
      const byLang = {};
      for (const it of produced) {
        if (it.report.status !== "pass") continue;
        byLang[it.lang] ??= 0;
        if (byLang[it.lang] >= cfg.studio.carousels_per_language) continue;
        const dir = path.join(outDir, "carousels", it.example.id);
        const sizes = Object.entries(cfg.studio.carousel_sizes);
        const r = py(["variants/cli.py", "carousel", it.example.script, "--out", dir, "--size", ...sizes.map(([, s]) => s.join("x"))]);
        if (r.status !== 0) { res.skipped.push(`${it.example.id}: ${r.stdout.trim() || r.stderr.trim().split("\n").pop()}`); continue; }
        byLang[it.lang]++;
        for (const [platform, [w, h]] of sizes) {
          const deckFile = fs.readdirSync(dir).map((f) => path.join(dir, f)).find((f) => f.endsWith(`-${w}x${h}.json`));
          if (!deckFile) continue;
          res.decks++;
          const deck = readJson(deckFile);
          let slides = [];
          if (!fast && it.example.workdir) {
            const sdir = path.join(dir, `slides-${w}x${h}`);
            const rr = spawnSync("node", ["variants/carousel/render.mjs", deckFile, sdir, it.example.workdir], { cwd: marketingDir, encoding: "utf8", env: process.env, maxBuffer: 16 << 20 });
            if (rr.status === 0) { slides = readJson(path.join(sdir, "slides.json")).slides; res.rendered++; } else res.skipped.push(`${deck.id}: render failed: ${(rr.stderr || "").trim().split("\n").pop()}`);
          }
          const deckItem = writeItem(path.join(outDir, "items", `${deck.id}.item.json`), {
            id: deck.id, lang: it.lang, type: "carousel", format: "carousel", group: deck.group ?? it.example.id, parent: it.example.id,
            deck: deckFile, review: deck.review ?? path.join(path.dirname(it.example.script), "REVIEW.md"),
            caption: it.caption ? { ...it.caption, alt: it.caption.alt ?? it.caption.title } : null,
          });
          const rep = runCheck(deckItem, { outFile: path.join(outDir, "checks", `${deck.id}.json`), extra: slides.length ? ["--slides", ...slides] : ["--pre-render"] });
          reports.push(rep);
          decks.push({ parent: it, platform, deck, deckFile, slides, report: rep });
        }
      }
      res.results = decks.map((d) => brief(d.report));
      return res;
    });

    // ---------------------------------------------------------------- D 06:30: approval -> schedule
    let clock = at(D, cfg.timeline_utc.schedule);
    const pctx = makePublishContext({ mode: "dry-run", store: new FileStore(stateDir), langs: loadPublishLanguages(langs0.dir), now: () => clock, env, outDir: path.join(outDir, "publish"), log: () => {} });
    pctx.reportsDir = path.join(outDir, "analytics", "reports");
    const allRequests = [];
    let reviewInfo = null;
    await stage("schedule", async () => {
      const profiles = await ensureProfiles(pctx);
      const reqs = [];
      const noCaption = [];
      const now = clock;
      // The owner's review page (marketing/review): every produced item with its preview, caption and
      // check results; a simulated owner approves everything approvable; approvals -> requests.
      const rcfg = allCfg.review;
      const entries = [];
      for (const it of produced) {
        if (!it.video || (it.pre_render && !fast)) { if (it.report.status === "pass") noCaption.push(`${it.example.id}: not rendered/checked on the render`); continue; }
        entries.push(entryFrom({ report: it.report, kind: "video", platforms: cfg.channels.video, media: { video: it.video }, duration: it.duration, idea: { ...it.idea, expires_at: it.idea.card?.expires_at ?? null }, musicBed: it.example.workdir ? specMusic(it.example.workdir) : null, standIn: it.stand_in, now }));
      }
      for (const v of variantItems) {
        if (!v.parent.video) continue;
        entries.push(entryFrom({ report: v.report, kind: "variant", platforms: rcfg.platforms.variant, media: { video: v.parent.video }, duration: v.parent.duration, idea: { ...v.parent.idea, expires_at: v.parent.idea.card?.expires_at ?? null }, variant: v.variant, standIn: true, now }));
      }
      for (const d of decks) {
        if (!d.slides.length) continue;
        entries.push(entryFrom({ report: d.report, kind: "carousel", platforms: [d.platform], media: { photos: d.slides }, idea: d.parent.idea, now }));
      }
      const accounts = Object.fromEntries(Object.entries(pctx.langs).map(([k, l]) => [k, { handle: l.handle ?? null, name: l.name ?? k }]));
      const batch = buildBatch({ day: D, mode: "dry-run", entries, accounts, now });
      const reviewDir = path.join(outDir, "review");
      writeBatch(reviewDir, batch);
      const page = writeReviewPage(reviewDir, batch, { endpoint: "", engage: engageDigest, engageEndpoint: "" });
      const approvals = { schema: "okiri.approvals/1", batch_id: D, client: "dry-run simulated owner", decisions: entries.filter((e) => e.approvable).map((e) => ({ id: e.id, action: "approve", at: new Date(now).toISOString() })) };
      const reviewStore = new FileStore(path.join(stateDir, "review-state"));
      const applied = await applyApprovals(reviewStore, batch, approvals, { now });
      const fromReview = requestsFromDecisions(batch, applied.decisions, { now });
      reqs.push(...fromReview.requests);
      for (const e of entries.filter((x) => !x.approvable && x.report.status === "pass")) noCaption.push(`${e.id}: ${e.not_approvable_because.join("; ")}`);
      reviewInfo = { page: path.relative(outDir, page), ...summarizeReview(batch, applied.decisions), skipped: fromReview.skipped };
      for (const r of reqs) {
        const v = validateAgainst("publish-request.schema.json", r);
        if (v.length) throw new Error(`request ${r.id} breaks contracts/publish-request.schema.json: ${v.slice(0, 3).join("; ")}`);
      }
      allRequests.push(...reqs);
      const q = await enqueue(pctx, reqs);
      const r = await publishDay(pctx, D);
      return {
        profiles: profiles.map((p) => `${p.lang}: ${p.username}${p.error ? ` (${p.error})` : ""}`),
        review: reviewInfo, requests: reqs.length, not_approvable: noCaption, queued: q.added.length, rejected: q.rejected,
        scheduled: r.scheduled.length, by_account: count(r.scheduled, (s) => s.account),
        held: r.held.map((h) => `${h.id}: ${h.reason}`), blocked: r.blocked.map((b) => `${b.id}: ${b.reason}`),
        deferred: r.deferred.map((x) => `${x.id}: ${x.reason}`), errors: r.errors,
        first_slots: r.scheduled.slice(0, 6).map((s) => `${s.account} ${s.kind} ${s.at}`),
      };
    });

    // ---------------------------------------------------------------- D 06:30: the owner's comments, by hand
    await stage("engage:decisions", async () => {
      if (!engageDigest) throw new Error("no engagement digest");
      const ctx = engageCtx(at(D, cfg.timeline_utc.schedule) + 3_600_000);
      const sim = allCfg.engage.dry_run;
      const when = new Date(ctx.now).toISOString();
      const decisions = [];
      for (const a of Object.values(engageDigest.accounts)) {
        a.targets.forEach((t, i) => {
          if (i < sim.posted) {
            const o = t.options[0];
            const text = (i + 1) % sim.edit_every === 0 ? `${o.text} (edited)` : o.text;
            decisions.push({ target_id: t.id, action: "pick", option_id: o.id, text, at: when });
            decisions.push({ target_id: t.id, action: "posted", option_id: o.id, text, at: when });
          } else if (i < sim.posted + sim.skipped) decisions.push({ target_id: t.id, action: "skip", at: when });
        });
      }
      const payload = { schema: "okiri.engage-decisions/1", digest_id: engageDigest.id, client: "dry-run simulated owner", decisions };
      // the page sends the latest state per target; the pick is applied first so it is learned too
      const picks = await engage.applyDecisions(ctx, { ...payload, decisions: decisions.filter((x) => x.action === "pick") });
      const final = await engage.applyDecisions(ctx, { ...payload, decisions: decisions.filter((x) => x.action !== "pick") });
      const history = Object.fromEntries(await Promise.all(Object.keys(engageDigest.accounts).map(async (l) => [l, (await ctx.store.readLog(`engage/history-${l}`)).length])));
      return { totals: final.totals, learned: picks.learned + final.learned, edit_warnings: [...picks.warnings, ...final.warnings].length, comment_history: history, note: "the owner posts every comment by hand; nothing was posted" };
    });

    // ---------------------------------------------------------------- D 09:00: site, pins, newsletter
    const siteCfg = loadSiteConfig();
    const siteLangs = loadSiteLanguages(langs0.dir);
    const pagesDir = (code) => {
      const real = path.join(marketingDir, siteCfg.site.pages_dir.replaceAll("{lang}", code));
      if (fs.existsSync(real)) return real;
      if (langs0.fixtureCodes.includes(code)) return path.join(marketingDir, cfg.fixture_site_pages_dir.replaceAll("{lang}", code));
      return real;
    };
    const base = baseUrl(siteCfg.site, { env });
    const siteStore = new FileStore(path.join(stateDir, "site"));
    await stage("site", async () => {
      const res = { languages: {} };
      for (const [code, lang] of Object.entries(siteLangs)) {
        const r = await sitePublishDay({ cfg: siteCfg, lang: code, langCfg: lang, day: D, dir: pagesDir(code), store: siteStore, mode: "mock", dryRun: true, now: new Date(at(D, cfg.timeline_utc.site)) });
        res.languages[code] = { pages: count(loadPages(pagesDir(code)), (p) => p.status), quota: r.quota.total, candidates: r.results.length, would_publish: r.published.length, actions: count(r.results, (x) => x.action), first_reasons: [...new Set(r.results.flatMap((x) => (x.reasons ?? []).slice(0, 1)))].slice(0, 4) };
      }
      const m = await buildSite({ cfg: siteCfg, langs: siteLangs, out: path.join(outDir, "site"), mode: "preview", base, pagesDir, raster: !fast, log: () => {} });
      res.build = { pages: m.pages.length, indexable: m.pages.filter((p) => p.indexable).length, og_images: m.og_images, pdfs: m.pdfs, warnings: (m.warnings ?? []).slice(0, 3) };
      return res;
    });

    await stage("pins", async () => {
      const res = { languages: {} };
      const raster = fast ? null : await Raster.open();
      const pinReqs = [];
      try {
        for (const [code, lang] of Object.entries(siteLangs)) {
          const pages = loadPages(pagesDir(code));
          const specs = [];
          for (const d of decks.filter((x) => x.parent.lang === code && x.platform === "instagram" && x.report.status === "pass")) {
            specs.push(pinFromDeck(d.deck, { cfg: siteCfg, lang, base, pageForGroup: pages.find((p) => p.group === d.deck.group && p.status === "published") }));
          }
          for (const p of pages.filter((x) => x.status === "published" && x.published_on === D && x.type !== "game")) specs.push(pinFromPage(p, { cfg: siteCfg, lang, base }));
          const items = await writePins(specs.filter(Boolean), { cfg: siteCfg, lang, outDir: path.join(outDir, "pins", code), raster });
          const reps = [];
          for (const it of items) {
            const rep = runCheck(it.file, { outFile: path.join(outDir, "checks", `${it.id.replace(/[^a-z0-9~_-]/gi, "_")}.json`), extra: it.rendered ? [] : ["--pre-render"] });
            reports.push(rep);
            reps.push(rep);
            if (rep.status === "pass" && it.rendered) pinReqs.push(pinRequest(rep, { pin: it.pin, day: D, now: clock }));
          }
          res.languages[code] = { pins: items.length, rendered: items.filter((i) => i.rendered).length, results: reps.map(brief) };
        }
      } finally { await raster?.close(); }
      clock = at(D, "09:30");
      for (const r of pinReqs) {
        const v = validateAgainst("publish-request.schema.json", r);
        if (v.length) throw new Error(`pin request ${r.id} breaks contracts/publish-request.schema.json: ${v.slice(0, 3).join("; ")}`);
      }
      allRequests.push(...pinReqs);
      await enqueue(pctx, pinReqs);
      const s = await publishDay(pctx, D);
      res.requests = pinReqs.length;
      res.scheduled = s.scheduled.length;
      res.blocked = s.blocked.map((b) => `${b.id}: ${b.reason}`);
      return res;
    });

    await stage("newsletter", async () => {
      const res = { languages: {} };
      for (const [code, lang] of Object.entries(siteLangs)) {
        const pages = loadPages(pagesDir(code));
        const store = new MemoryStore();
        const prepared = await prepareIssue({ cfg: siteCfg, lang, day: D, pages, store, base, env, includeUnpublished: true, outDir: path.join(outDir, "newsletter", code) });
        if (!prepared.issue) { res.languages[code] = { issue: null, why: "no page with a headline phrase to build from" }; continue; }
        const sent = await sendIssue({ cfg: siteCfg, prepared, store, live: false, env, outbox: path.join(outDir, "newsletter", code, "outbox") });
        res.languages[code] = {
          subject: prepared.issue.subject, preview: path.relative(outDir, prepared.files.html),
          checklist_failed: prepared.check.items.filter((i) => i.required && !i.ok).map((i) => i.id),
          sent: sent.sent, why: sent.why ?? null, note: "preview built from unpublished pages; a real issue needs published pages",
        };
      }
      return res;
    });

    // ---------------------------------------------------------------- D 12:00: fast lane
    await stage("fastlane", async () => {
      const ctx = ideasCtx(at(D, cfg.timeline_utc.fastlane));
      await ideas.runScouts(ctx, { scouts: ["news", "viral", "comments"] });
      await ideas.pitchFinds(ctx);
      const { board, cards } = await ideas.buildBoard(ctx, { day: D, fast: true });
      writeBoardFiles(ctx.outDir, board, cards, { endpoint: ctx.cfg.board.picks_endpoint, langNames: Object.fromEntries(Object.entries(ctx.langs).map(([k, v]) => [k, v.name ?? k])) });
      const picks = [];
      for (const l of Object.values(board.languages)) l.card_ids.forEach((id, i) => picks.push({ idea_id: id, action: i < cfg.simulated_picks.fast_lane_posts ? "post" : "skip", at: new Date(ctx.now).toISOString() }));
      const r = await ideas.applyPicks(ctx, { schema: "okiri.picks/1", board_id: board.id, picks });
      const o = await ctx.store.getDoc(`orders/${D}`);
      return { board_cards: Object.fromEntries(Object.entries(board.languages).map(([k, l]) => [k, l.card_ids.length])), picked: r.applied, fast_entries_in_order: Object.values(o?.languages ?? {}).reduce((n, l) => n + l.ideas.filter((e) => e.lane === "fast").length, 0), note: "fast-lane picks go to the next Studio run" };
    });

    // ---------------------------------------------------------------- D 23:59: jobs run, status sync
    await stage("posts", async () => {
      clock = at(D, "00:00") + cfg.posts_due_after_hours * HOUR;
      pctx.transport.mock.runDue();
      const s = await syncStatus(pctx);
      const posts = await pctx.store.all("publisher/posts");
      return { sync: s, posts: count(posts, (p) => `${p.lang}/${p.platform}:${p.status}`) };
    });

    // ---------------------------------------------------------------- D+2: analytics, taste model, weekly
    await stage("analytics", async () => {
      clock = at(D, "00:00") + (cfg.posts_due_after_hours + cfg.analytics_after_hours) * HOUR;
      const collected = await collectMetrics(pctx);
      const winners = await computeWinners(pctx);
      const routed = await routeWinners(pctx);
      const capacity = await trialCapacity(pctx);
      const times = await bestTimes(pctx);
      const perf = await writePostPerformance(pctx, path.join(outDir, "analytics"));
      const ictx = ideasCtx(clock);
      const learned = await ideas.importPerformance(ictx, readJson(perf.file));
      return { collected, winners_decided: winners.decided, shorts_candidates: winners.doc.shorts ?? null, routed, trial_capacity: capacity.languages, best_times_learned: Object.keys(times.languages ?? {}).length, post_performance: perf.records, taste_model: learned };
    });

    await stage("engage:attribution", async () => {
      const ctx = engageCtx(clock);
      return engage.collectAttribution(ctx, { analyticsStore: pctx.store, day: D });
    });

    await stage("weekly", async () => {
      const week = isoWeek(D);
      const rows = await scoredRows(pctx);
      const formats = await formatWeekly(pctx, week);
      const promo = await proposePromotions(pctx, week, rows);
      const rep = await weeklyReport(pctx, week);
      const retire = py(["checks/cli.py", "retire"]);
      return {
        week, format_rows: formats.length, promotion: { proposals: promo.proposals?.length ?? null, excluded: promo.excluded?.length ?? null },
        report: (rep.files ?? []).map((f) => path.relative(outDir, f)),
        format_review: retire.status === 0 ? retire.stdout.trim().split("\n").slice(0, 6) : `failed: ${retire.stderr.slice(-300)}`,
      };
    });

    summary.totals = {
      checked: reports.length,
      passed: reports.filter((r) => r.status === "pass").length,
      failed: reports.filter((r) => r.status !== "pass").map((r) => `${r.id}: ${(r.reasons ?? [])[0] ?? "fail"}`),
      requests: allRequests.length,
    };
  } finally {
    restoreEnv();
    guard.restore();
    await trap.close();
  }

  summary.network = { blocked_in_process: guard.blocked, blocked_children: trap.blocked, blocked_chromium: [...Raster.blocked] };
  summary.network.attempts = guard.blocked.length + trap.blocked.length + Raster.blocked.length;
  summary.seconds = Math.round((Date.now() - t0) / 1000);
  summary.ok = summary.errors.length === 0 && summary.network.attempts === 0;
  writeJson(path.join(outDir, "summary.json"), summary);
  return summary;
}

function parseArgs(argv) {
  const a = {};
  for (let i = 0; i < argv.length; i++) {
    if (!argv[i].startsWith("--")) continue;
    const k = argv[i].slice(2);
    const v = argv[i + 1] && !argv[i + 1].startsWith("--") ? argv[++i] : true;
    a[k] = v;
  }
  return a;
}

export function printSummary(s, out = console.log) {
  out(`dry-run day ${s.day} for ${s.languages?.join(", ")}${s.fixture_languages?.length ? ` (fixture: ${s.fixture_languages.join(", ")})` : ""} in ${s.seconds} s -> ${s.out}`);
  for (const [k, v] of Object.entries(s.stages)) {
    const { ms, ...rest } = v;
    out(`- ${k}: ${JSON.stringify(rest).slice(0, 600)}`);
  }
  out(`network attempts blocked: ${s.network.attempts}`);
  out(s.ok ? "OK" : `NOT OK: ${s.errors.map((e) => `${e.stage}: ${e.error}`).join("; ") || "network attempts"}`);
}

if (import.meta.url === `file://${process.argv[1]}`) {
  const a = parseArgs(process.argv.slice(2));
  if (a.live) { console.error("pipeline/daily.mjs is dry-run only. Live days run step by step: docs/marketing-pipeline-runbook.md"); process.exit(2); }
  runDay({
    day: typeof a.day === "string" ? a.day : undefined,
    langs: typeof a.langs === "string" ? a.langs.split(",") : undefined,
    examples: typeof a.examples === "string" ? path.resolve(a.examples) : undefined,
    workroot: typeof a.workroot === "string" ? path.resolve(a.workroot) : undefined,
    out: typeof a.out === "string" ? a.out : undefined,
    fast: !!a.fast,
    keepState: !!a["keep-state"],
  }).then((s) => { printSummary(s); process.exit(s.ok ? 0 : 1); }, (e) => { console.error(e.stack ?? e.message); process.exit(2); });
}
