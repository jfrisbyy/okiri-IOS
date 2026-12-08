// The engagement digest: gather (sources -> picker) -> draft (drafter -> checker -> two language
// reviews) -> digest + review-page section -> the owner's decisions (picks, edits, posted, skipped)
// -> comment history + taste models -> attribution (when analytics can credit a comment).
// Every step goes through the store, so a run can stop and resume in another session.
// Nothing here posts: there is no posting code, no browser automation and no unofficial API.

import fs from "node:fs";
import path from "node:path";
import { MARKETING_DIR, addDays, dayInZone, loadLanguages } from "../ideas/config.mjs";
import { FileStore } from "../ideas/store.mjs";
import { makeHttp } from "../ideas/http.mjs";
import { shortHash } from "../ideas/card.mjs";
import { validateAgainst } from "../ideas/schema.mjs";
import { SOURCES } from "./sources/index.mjs";
import { postKey } from "./sources/common.mjs";
import { pickTargets, sensitivityKeywords } from "./picker.mjs";
import { checkOption } from "./checker.mjs";
import { makeDrafter, normaliseDraft, targetForPrompt } from "./llm.mjs";
import { makeReviews } from "./langcheck.mjs";
import { loadVoice } from "./voice.mjs";
import { attributionLabel, learnAttribution, learnDecision, loadModels, optionFeatures, saveModels, scoreOption } from "./learn.mjs";
import { charCount } from "./text.mjs";

const DAY = 86_400_000;
export const DIGEST_SCHEMA = "okiri.engage-digest/1";

function readAll(file) {
  return JSON.parse(fs.readFileSync(file, "utf8"));
}

/**
 * The run context. Safe defaults: dry-run (no network), mock drafter, bridge reviews in the checks
 * package's mode (mock unless OKIRI_JUDGE_MODE=live), and state outside git.
 */
export function makeContext(opts = {}) {
  const marketingDir = opts.marketingDir ?? MARKETING_DIR;
  const allCfg = opts.allCfg ?? readAll(path.join(marketingDir, "config", "pipeline.json"));
  const cfg = allCfg.engage;
  const mode = opts.mode ?? cfg.mode ?? "dry-run";
  const langs = opts.langs ?? loadLanguages(opts.languagesDir ?? path.join(marketingDir, "languages"), opts.only ?? null);
  const stateDir = opts.stateDir ?? path.join(marketingDir, mode === "live" ? cfg.state_dir_live : cfg.state_dir_dry);
  const outDir = opts.outDir ?? path.join(marketingDir, cfg.out_dir);
  const env = opts.env ?? process.env;
  const now = opts.now ?? Date.now();
  const llmDir = opts.llmDir ?? path.join(outDir, "llm");
  const drafterName = opts.drafter ?? (mode === "live" ? cfg.llm.adapter : "mock");
  if (mode === "live" && drafterName === "mock" && !opts.drafterImpl) throw new Error("live digests need real drafts: use --llm file or --llm anthropic, never mock");
  const ideasState = mode === "live" ? path.join(marketingDir, "state", "ideas") : path.join(marketingDir, "out", "ideas-dry-run", "state");
  return {
    allCfg, cfg, mode, langs, marketingDir, outDir, env, now, stateDir, llmDir,
    voiceDir: opts.voiceDir ?? path.join(marketingDir, cfg.voice_dir),
    store: opts.store ?? new FileStore(stateDir),
    ideasStore: opts.ideasStore === undefined ? new FileStore(ideasState) : opts.ideasStore,
    http: opts.http ?? makeHttp({ mode, fetchImpl: opts.fetchImpl, env }),
    drafter: opts.drafterImpl ?? makeDrafter(drafterName, { ideasCfg: allCfg.ideas, langCfgs: langs, dir: llmDir, env }),
    reviews: opts.reviewsImpl ?? makeReviews(opts.reviews ?? cfg.language_check.adapter, { dir: llmDir, required: cfg.language_check.reviews_required, mode: opts.judgeMode, where: cfg.language_check.where }),
    today: opts.today ?? dayInZone(new Date(now), allCfg.ideas.schedule.timezone),
    log: opts.log ?? (() => {}),
  };
}

const targetsDoc = (day) => `engage/targets/${day}`;
const digestDoc = (day) => `engage/digests/${day}`;
const decisionsDoc = (day) => `engage/decisions-${day}`;
const historyLog = (lang) => `engage/history-${lang}`;

// ---------------------------------------------------------------- gather: sources -> picker

export async function gather(ctx, { day = ctx.today, sources = null } = {}) {
  const enabled = sources ?? ctx.cfg.sources.enabled;
  const models = await loadModels(ctx.store, ctx.allCfg.ideas.taste);
  const seen = new Set((await ctx.store.all("engage/seen")).map((s) => s.key));
  const doc = { day, created_at: new Date(ctx.now).toISOString(), mode: ctx.mode, languages: {} };
  for (const [lang, langCfg] of Object.entries(ctx.langs)) {
    const posts = [];
    const src = {};
    for (const name of enabled) {
      const s = SOURCES[name];
      if (!s) continue;
      try {
        const r = await s.find(ctx, { lang, langCfg });
        posts.push(...r.posts);
        const { posts: _p, ...rest } = r;
        src[name] = { found: r.posts.length, ...rest };
      } catch (err) {
        src[name] = { found: 0, error: err.message };
      }
    }
    const picked = pickTargets(posts, { cfg: ctx.cfg, allCfg: ctx.allCfg, lang, model: models.targets, seen, now: ctx.now });
    doc.languages[lang] = { ...picked, sources: src };
  }
  await ctx.store.setDoc(targetsDoc(day), doc);
  return summarizeGather(doc);
}

export function summarizeGather(doc) {
  return Object.fromEntries(Object.entries(doc.languages).map(([k, l]) => [k, {
    candidates: l.candidates, safe: l.pool, primary: l.primary.length, reserve: l.reserve.length, quota: l.quota, skipped: l.skipped_counts,
    sources: Object.fromEntries(Object.entries(l.sources).map(([s, v]) => [s, v.error ? `error: ${v.error}` : v.note ?? `${v.found}`])),
  }]));
}

/** The targets waiting for drafts, for the session that writes drafts.json (llm adapter "file"). */
export async function exportPending(ctx, { day = ctx.today } = {}) {
  const doc = await ctx.store.getDoc(targetsDoc(day));
  if (!doc) throw new Error(`no targets for ${day}: run gather first`);
  const out = [];
  for (const [lang, l] of Object.entries(doc.languages)) {
    const voice = loadVoice(ctx.voiceDir, lang);
    for (const t of [...l.primary, ...l.reserve]) out.push({ ...targetForPrompt(t), lang, reserve: !!t.reserve, max_chars: ctx.cfg.checker.max_chars[t.platform], voice_file: `config/voice/${fs.existsSync(path.join(ctx.voiceDir, `${lang}.json`)) ? lang : "_default"}.json`, voice_status: voice.status });
  }
  fs.mkdirSync(ctx.llmDir, { recursive: true });
  const file = path.join(ctx.llmDir, "targets.json");
  fs.writeFileSync(file, JSON.stringify(out, null, 1));
  return { targets: out.length, file, prompt: "engage/prompts/draft.md", drafts: path.join(ctx.llmDir, "drafts.json") };
}

// ---------------------------------------------------------------- draft: drafter -> checker -> reviews

async function historyFor(ctx, lang) {
  const since = ctx.now - ctx.cfg.checker.history_days * DAY;
  return (await ctx.store.readLog(historyLog(lang))).filter((r) => Date.parse(r.at) >= since);
}

async function draftTarget(ctx, t, { voice, langCfg, history, today, sensitive }) {
  const count = ctx.cfg.llm.options_per_post;
  const maxChars = ctx.cfg.checker.max_chars[t.platform];
  const raw = await ctx.drafter.draft(t, voice, { count, maxChars });
  if (!raw) return { status: "pending" };
  const d = normaliseDraft(raw, count);
  if (!d) return { status: "dropped", why: "drafter answer was not usable" };
  if (d.skip) return { status: "dropped", why: `drafter skipped: ${d.skip}` };
  const kept = [];
  const droppedOptions = [];
  for (const [i, o0] of d.options.entries()) {
    const o = { ...o0, id: `${t.id}~o${i + 1}` };
    const c = checkOption(o, { target: t, voice, cfg: ctx.cfg, sensitive, history, today: [...today, ...kept] });
    if (!c.ok) { droppedOptions.push({ text: o.text, reasons: c.reasons }); continue; }
    let review = { status: "skipped", live: false, mode: "english-only", reviews: [] };
    if (c.needs_language_review) {
      review = await ctx.reviews.review(o, t, langCfg);
      if (review.status === "passed" && ctx.mode === "live" && !review.live) review = { ...review, status: "failed", error: "reviews were not live: a live digest needs two live reviews" };
      if (review.status !== "passed") {
        droppedOptions.push({ text: o.text, reasons: [`language_review: ${review.status}${review.error ? ` (${review.error})` : ""}${review.reviews?.length ? `: ${review.reviews.map((r) => `${r.reviewer} ${r.verdict}${r.issues?.length ? ` (${r.issues[0]})` : ""}`).join("; ")}` : ""}`] });
        continue;
      }
    }
    kept.push({ ...o, chars: c.chars, language_review: review, warnings: c.warnings });
  }
  if (!kept.length) return { status: "dropped", why: `no option passed: ${droppedOptions.map((x) => x.reasons[0]).join(" | ")}`, dropped_options: droppedOptions };
  return { status: "kept", options: kept, dropped_options: droppedOptions, max_chars: maxChars };
}

function publicTarget(t) {
  const keep = ["id", "lang", "platform", "source", "url", "open_url", "link_kind", "thumbnail", "title", "text", "published_at", "category", "why", "score", "asks_for_app_recs", "hashtag", "scout", "rank", "reserve", "mock", "features"];
  return Object.fromEntries(keep.filter((k) => t[k] !== undefined).map((k) => [k, t[k]]));
}

/** Drafts and checks the day's targets, then writes the digest. Pending drafts (file adapter) stay pending. */
export async function buildDigest(ctx, { day = ctx.today } = {}) {
  const doc = await ctx.store.getDoc(targetsDoc(day));
  if (!doc) throw new Error(`no targets for ${day}: run gather first`);
  const models = await loadModels(ctx.store, ctx.allCfg.ideas.taste);
  const sensitive = sensitivityKeywords(ctx.allCfg);
  const per = ctx.cfg.per_day;
  const digest = { schema: DIGEST_SCHEMA, id: day, day, mode: ctx.mode, created_at: new Date(ctx.now).toISOString(), accounts: {} };
  const seenAdd = [];
  let pendingTotal = 0;
  for (const [lang, l] of Object.entries(doc.languages)) {
    const langCfg = ctx.langs[lang] ?? {};
    const voice = loadVoice(ctx.voiceDir, lang);
    const history = await historyFor(ctx, lang);
    const kept = [];
    const dropped = [];
    let pending = 0;
    const accepted = [];
    for (const t of [...l.primary, ...l.reserve]) {
      if (kept.length >= Math.min(per.target, per.max)) break;
      const r = await draftTarget(ctx, t, { voice, langCfg, history, today: accepted, sensitive });
      if (r.status === "pending") { pending += 1; continue; }
      seenAdd.push({ key: postKey(t), reason: r.status });
      if (r.status === "dropped") { dropped.push({ id: t.id, why: r.why }); continue; }
      const options = r.options.map((o, i) => {
        const features = optionFeatures(o, t, i + 1);
        return { ...o, features, score: scoreOption(models.options, features) };
      }).sort((a, b) => b.score - a.score || a.id.localeCompare(b.id));
      accepted.push(...options.map((o) => ({ id: o.id, text: o.text })));
      kept.push({ ...publicTarget(t), max_chars: r.max_chars, options, dropped_options: r.dropped_options });
    }
    for (const s of l.skipped) if (s.reason !== "seen" && s.url) seenAdd.push({ key: postKey({ lang, url: s.url }), reason: s.reason });
    pendingTotal += pending;
    digest.accounts[lang] = {
      handle: langCfg.handle ?? voice.account ?? null, name: langCfg.name ?? lang, voice_status: voice.status,
      quota: l.quota, candidates: l.candidates, short_by: Math.max(0, per.min - kept.length), pending,
      skipped: l.skipped_counts, sources: l.sources, dropped, targets: kept,
    };
  }
  const errs = validateAgainst("engage-digest.schema.json", digest);
  if (errs.length) throw new Error(`digest breaks contracts/engage-digest.schema.json: ${errs.slice(0, 3).join("; ")}`);
  if (pendingTotal === 0) await markSeen(ctx, seenAdd);
  await ctx.store.setDoc(digestDoc(day), digest);
  return digest;
}

async function markSeen(ctx, entries) {
  const at = new Date(ctx.now).toISOString();
  await ctx.store.putMany("engage/seen", entries.map((e) => ({ id: shortHash(e.key), key: e.key, at, reason: e.reason })));
}

export function summarizeDigest(d) {
  return Object.fromEntries(Object.entries(d.accounts).map(([k, a]) => [k, {
    targets: a.targets.length, short_by: a.short_by, pending: a.pending, dropped: a.dropped.length,
    by_category: a.targets.reduce((m, t) => ({ ...m, [t.category]: (m[t.category] ?? 0) + 1 }), {}),
    options: a.targets.reduce((n, t) => n + t.options.length, 0),
    language_reviewed: a.targets.reduce((n, t) => n + t.options.filter((o) => o.language_review.status === "passed").length, 0),
    skipped: a.skipped, voice: a.voice_status,
  }]));
}

export async function getDigest(ctx, day) {
  return ctx.store.getDoc(digestDoc(day));
}

export function writeDigestFile(outDir, digest) {
  fs.mkdirSync(outDir, { recursive: true });
  const f = path.join(outDir, `digest-${digest.id}.json`);
  fs.writeFileSync(f, JSON.stringify(digest, null, 1) + "\n");
  return f;
}

export function readDigestFile(outDir, id) {
  if (!/^[0-9]{4}-[0-9]{2}-[0-9]{2}$/.test(String(id))) return null;
  const f = path.join(outDir, `digest-${id}.json`);
  return fs.existsSync(f) ? readAll(f) : null;
}

// ---------------------------------------------------------------- decisions: picks, edits, posted, skips

/**
 * Applies contracts/engage-decisions.schema.json from the review page (or its download). Last decision
 * per target wins; resending is harmless. Picks, edits and skips train the taste models (each target
 * and action once); "posted" adds the final line to the account's comment history (no-reuse).
 */
export async function applyDecisions(ctx, payload, { digest = null } = {}) {
  const errs = validateAgainst("engage-decisions.schema.json", payload);
  if (errs.length) throw new Error(`engage decisions payload: ${errs.slice(0, 3).join("; ")}`);
  const d = digest ?? (await getDigest(ctx, payload.digest_id));
  if (!d) throw new Error(`unknown digest ${payload.digest_id}`);
  if (d.id !== payload.digest_id) throw new Error(`decisions for digest ${payload.digest_id}, not ${d.id}`);
  const targets = new Map(Object.values(d.accounts).flatMap((a) => a.targets).map((t) => [t.id, t]));
  const doc = (await ctx.store.getDoc(decisionsDoc(d.id))) ?? { digest_id: d.id, decisions: {}, learned: {}, logged: {} };
  const models = await loadModels(ctx.store, ctx.allCfg.ideas.taste);
  const sensitive = sensitivityKeywords(ctx.allCfg);
  const last = new Map();
  for (const x of payload.decisions) { last.delete(x.target_id); last.set(x.target_id, x); }
  const out = { applied: 0, ignored: [], learned: 0, posted: 0, warnings: [] };
  const logRows = [];
  const historyRows = {};
  for (const x of last.values()) {
    const t = targets.get(x.target_id);
    if (!t) { out.ignored.push({ id: x.target_id, why: "not in this digest" }); continue; }
    const at = x.at ?? new Date(ctx.now).toISOString();
    if (x.action === "clear") {
      if (doc.decisions[t.id]) { delete doc.decisions[t.id]; out.applied += 1; }
      continue;
    }
    let option = null;
    let text = null;
    let edited = false;
    if (x.action !== "skip") {
      option = t.options.find((o) => o.id === x.option_id);
      if (!option) { out.ignored.push({ id: t.id, why: `unknown option ${x.option_id ?? "(none)"}` }); continue; }
      text = (x.text ?? option.text).trim();
      edited = text !== option.text;
      if (charCount(text) === 0) { out.ignored.push({ id: t.id, why: "empty text" }); continue; }
    }
    const prev = doc.decisions[t.id];
    const same = prev && prev.action === x.action && (prev.option_id ?? null) === (option?.id ?? null) && (prev.text ?? null) === text;
    if (!same) {
      const rec = { action: x.action, at, ...(option ? { option_id: option.id, text, edited } : {}), ...(x.note ? { note: String(x.note).slice(0, 300) } : {}) };
      if (edited) {
        const history = await historyFor(ctx, t.lang);
        const c = checkOption({ text, lang: option.lang }, { target: t, voice: loadVoice(ctx.voiceDir, t.lang), cfg: ctx.cfg, sensitive, history });
        if (!c.ok || (c.needs_language_review && option.language_review.status !== "passed")) {
          rec.edit_check = [...c.reasons, ...(c.needs_language_review && option.language_review.status !== "passed" ? ["the edit adds target-language text that has not been reviewed"] : [])];
          out.warnings.push({ id: t.id, why: rec.edit_check });
        }
      }
      doc.decisions[t.id] = rec;
      out.applied += 1;
      logRows.push({ at, digest: d.id, target: t.id, lang: t.lang, action: x.action, option: option?.id ?? null, edited, category: t.category, source: t.source });
    }
    const already = doc.learned[t.id] ?? [];
    const learnedNow = learnDecision(models, { target: t, decision: { action: x.action, option_id: option?.id, edited }, already, cfg: ctx.cfg, tasteCfg: ctx.allCfg.ideas.taste, at });
    if (learnedNow.length) { doc.learned[t.id] = [...already, ...learnedNow]; out.learned += learnedNow.length; }
    if (x.action === "posted" && !doc.logged[t.id]) {
      (historyRows[t.lang] ??= []).push({ at, lang: t.lang, target_id: t.id, digest: d.id, platform: t.platform, url: t.url, text, option_id: option.id, edited, target_features: t.features, option_features: option.features });
      doc.logged[t.id] = at;
      out.posted += 1;
    }
  }
  doc.updated_at = new Date(ctx.now).toISOString();
  for (const [lang, rows] of Object.entries(historyRows)) await ctx.store.append(historyLog(lang), rows);
  await ctx.store.append("engage/decisions", logRows);
  await ctx.store.setDoc(decisionsDoc(d.id), doc);
  await saveModels(ctx.store, models);
  return { ...out, ...summarizeDecisions(d, doc) };
}

export function summarizeDecisions(digest, doc) {
  const s = { targets: 0, posted: 0, picked: 0, skipped: 0, edited: 0, open: 0 };
  for (const t of Object.values(digest.accounts).flatMap((a) => a.targets)) {
    s.targets += 1;
    const x = doc?.decisions?.[t.id];
    if (!x) s.open += 1;
    else if (x.action === "posted") s.posted += 1;
    else if (x.action === "pick") s.picked += 1;
    else if (x.action === "skip") s.skipped += 1;
    if (x?.edited) s.edited += 1;
  }
  return { totals: s };
}

export async function getDecisions(ctx, day) {
  return ctx.store.getDoc(decisionsDoc(day));
}

// ---------------------------------------------------------------- attribution

/**
 * Learns from profile visits / follows attributed to comments we posted
 * (contracts/engage-attribution.schema.json). Each target is learned once per source.
 */
export async function recordAttribution(ctx, payload) {
  const errs = validateAgainst("engage-attribution.schema.json", payload);
  if (errs.length) throw new Error(`engage attribution payload: ${errs.slice(0, 3).join("; ")}`);
  const models = await loadModels(ctx.store, ctx.allCfg.ideas.taste);
  const done = new Set((await ctx.store.readLog("engage/attribution")).map((r) => `${r.target}|${r.source}`));
  const baselines = (await ctx.store.getDoc("engage/attr-baseline")) ?? {};
  const history = {};
  const rows = [];
  const unknown = [];
  for (const rec of payload.records) {
    const k = `${rec.target_id}|${rec.source ?? "analytics"}`;
    if (done.has(k)) continue;
    const lang = rec.lang ?? rec.target_id.split("-")[0];
    history[lang] ??= await ctx.store.readLog(historyLog(lang));
    const row = history[lang].find((h) => h.target_id === rec.target_id);
    if (!row) { unknown.push(rec.target_id); continue; }
    baselines[lang] ??= [];
    const { label, value } = attributionLabel(rec, baselines[lang], ctx.cfg.attribution);
    learnAttribution(models, { row, label, cfg: ctx.cfg, at: rec.measured_at });
    done.add(k);
    rows.push({ at: rec.measured_at, target: rec.target_id, lang, source: rec.source ?? "analytics", follows: rec.follows ?? null, profile_visits: rec.profile_visits ?? null, value, label: Math.round(label * 1000) / 1000 });
  }
  await ctx.store.append("engage/attribution", rows);
  await ctx.store.setDoc("engage/attr-baseline", baselines);
  await saveModels(ctx.store, models);
  return { learned: rows.length, unknown, records: payload.records.length };
}

/**
 * The attribution hook the daily analytics step calls. The analytics package has no per-comment data
 * yet (the platforms do not report profile visits per comment), so this looks for store docs
 * analytics/engage-attribution/<day> written by a future estimator and otherwise says so.
 */
export async function collectAttribution(ctx, { analyticsStore, day = ctx.today, lookbackDays = 3 } = {}) {
  const prefix = ctx.cfg.attribution.doc_prefix;
  const records = [];
  const found = [];
  for (let i = 0; i <= lookbackDays; i++) {
    const d = addDays(day, -i);
    const doc = analyticsStore ? await analyticsStore.getDoc(`${prefix}/${d}`) : null;
    if (doc?.records?.length) { records.push(...doc.records); found.push(d); }
  }
  if (!records.length) return { connected: false, note: `no ${prefix}/<day> docs: analytics cannot attribute profile visits or follows to a comment yet`, learned: 0 };
  const r = await recordAttribution(ctx, { schema: "okiri.engage-attribution/1", records });
  return { connected: true, days: found, ...r };
}

// ---------------------------------------------------------------- housekeeping

export async function prune(ctx) {
  const r = ctx.cfg.retention;
  const old = (iso, days) => ctx.now - Date.parse(iso) > days * DAY;
  let removed = 0;
  for (const prefix of ["engage/targets", "engage/digests"]) {
    for (const name of await ctx.store.listDocs(prefix)) {
      const d = name.split("/").pop();
      if (old(`${d}T00:00:00Z`, r.digest_days)) { await ctx.store.removeDoc(name); await ctx.store.removeDoc(decisionsDoc(d)); removed += 1; }
    }
  }
  const seen = await ctx.store.all("engage/seen");
  await ctx.store.remove("engage/seen", seen.filter((s) => old(s.at, r.seen_days)).map((s) => s.id));
  for (const log of ["engage/decisions", "engage/attribution", ...Object.keys(ctx.langs).map((l) => `engage/hashtag-queries-${l}`)]) {
    const rows = await ctx.store.readLog(log);
    const keep = rows.filter((x) => !old(x.at, r.log_days));
    if (keep.length !== rows.length) await ctx.store.rewriteLog(log, keep);
  }
  for (const lang of Object.keys(ctx.langs)) {
    const rows = await ctx.store.readLog(historyLog(lang));
    const keep = rows.filter((x) => !old(x.at, ctx.cfg.checker.history_days));
    if (keep.length !== rows.length) await ctx.store.rewriteLog(historyLog(lang), keep);
  }
  return { removed_days: removed };
}
