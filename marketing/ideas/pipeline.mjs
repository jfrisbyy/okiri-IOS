// The daily idea pipeline: scout -> pitch (+ two reviews) -> board -> picks -> cutoff (auto-fill,
// production order, trial plan) -> fast lane -> performance feedback -> prune.
// Every step reads and writes through the store, so a run can stop and resume in another session.

import fs from "node:fs";
import path from "node:path";
import { MARKETING_DIR, addDays, dayInZone, dayStart, languageMode, loadLanguages, loadPipelineConfig, slotsFor } from "./config.mjs";
import { FileStore } from "./store.mjs";
import { makeHttp } from "./http.mjs";
import { languageCheck, makeLlm } from "./llm.mjs";
import { SCOUT_REGISTRY } from "./scouts/index.mjs";
import { autofillAllowed, buildCard, dedupeKey, isExpired, isLowRisk, normaliseUrl, shortHash, validateCard } from "./card.mjs";
import { TasteModel, featurize, performanceLabel, scoreCards } from "./taste.mjs";
import { planTrials, updateTrialStats } from "./trials.mjs";

const IDEAS = "ideas";
const FINDS = "finds";
const SEEN = "seen";
const HOUR = 3_600_000;

/**
 * Builds the run context. Defaults are safe: dry-run (no network), mock LLM, and a state dir
 * outside git (out/ideas-dry-run/state) so mock cards never land in committed state.
 */
export function makeContext(opts = {}) {
  const marketingDir = opts.marketingDir ?? MARKETING_DIR;
  const cfg = opts.cfg ?? loadPipelineConfig(path.join(marketingDir, "config", "pipeline.json"));
  const mode = opts.mode ?? cfg.mode ?? "dry-run";
  const langs = opts.langs ?? loadLanguages(opts.languagesDir ?? path.join(marketingDir, "languages"), opts.only ?? null);
  const stateDir = opts.stateDir ?? (mode === "live" ? path.join(marketingDir, "state", "ideas") : path.join(marketingDir, "out", "ideas-dry-run", "state"));
  const outDir = opts.outDir ?? path.join(marketingDir, "out", "ideas");
  const env = opts.env ?? process.env;
  const now = opts.now ?? Date.now();
  const llmName = opts.llm ?? (mode === "live" ? cfg.llm.adapter : "mock");
  if (mode === "live" && llmName === "mock" && !opts.llmImpl) throw new Error("live runs need real pitches: use --llm file or --llm anthropic, never mock");
  return {
    cfg, mode, langs, marketingDir, outDir, env,
    contentDir: opts.contentDir ?? path.join(marketingDir, "content"),
    store: opts.store ?? new FileStore(stateDir),
    stateDir,
    http: opts.http ?? makeHttp({ mode, fetchImpl: opts.fetchImpl, env }),
    llm: opts.llmImpl ?? makeLlm(llmName, { cfg, langCfgs: langs, dir: opts.llmDir ?? path.join(outDir, "llm"), env }),
    now,
    today: opts.today ?? dayInZone(new Date(now), cfg.schedule.timezone),
    log: opts.log ?? (() => {}),
  };
}

export async function loadTaste(ctx) {
  return new TasteModel(ctx.cfg.taste, await ctx.store.getDoc("taste"));
}

async function saveTaste(ctx, model) {
  await ctx.store.setDoc("taste", model.toJSON());
}

export function findId(find) {
  return `${find.lang}-${find.scout}-${shortHash(dedupeKey(find))}`;
}

/** Source URLs of videos already made (content/<lang>/<nn-type>/script.json). */
export function madeKeys(contentDir, lang) {
  const keys = new Set();
  const dir = path.join(contentDir, lang);
  if (!fs.existsSync(dir)) return keys;
  for (const sub of fs.readdirSync(dir)) {
    const f = path.join(dir, sub, "script.json");
    if (!fs.existsSync(f)) continue;
    try {
      const s = JSON.parse(fs.readFileSync(f, "utf8"));
      for (const src of Object.values(s.sources ?? {})) if (src?.url) keys.add(normaliseUrl(src.url));
      if (s.article?.url) keys.add(normaliseUrl(s.article.url));
    } catch { /* a broken script is not ours to fix */ }
  }
  return keys;
}

// ---------------------------------------------------------------- scout

export async function runScouts(ctx, { scouts = null } = {}) {
  const enabled = scouts ?? ctx.cfg.scouts.enabled;
  const seen = new Set((await ctx.store.all(SEEN)).map((s) => s.key));
  const existing = new Set([...(await ctx.store.all(IDEAS)), ...(await ctx.store.all(FINDS))].map((c) => c.dedupe_key ?? dedupeKey(c)));
  const summary = { added: 0, duplicates: 0, errors: [] };
  const fresh = [];
  for (const [code, langCfg] of Object.entries(ctx.langs)) {
    const made = madeKeys(ctx.contentDir, code);
    for (const name of enabled) {
      const scout = SCOUT_REGISTRY[name];
      if (!scout) continue;
      let finds = [];
      try {
        finds = await scout.find({ ...ctx, lang: code, langCfg, day: ctx.today });
      } catch (err) {
        summary.errors.push({ lang: code, scout: name, error: err.message });
        continue;
      }
      for (const f of finds) {
        const key = dedupeKey(f);
        const url = f.source?.url ? normaliseUrl(f.source.url) : null;
        if (seen.has(key) || existing.has(key) || (url && made.has(url))) {
          summary.duplicates += 1;
          continue;
        }
        existing.add(key);
        fresh.push({ ...f, id: findId(f), dedupe_key: key, found_at: new Date(ctx.now).toISOString(), status: "pending" });
      }
    }
  }
  await ctx.store.putMany(FINDS, fresh);
  summary.added = fresh.length;
  return summary;
}

// ---------------------------------------------------------------- pitch + language check

export async function pitchFinds(ctx) {
  const finds = await ctx.store.all(FINDS);
  const taste = await loadTaste(ctx);
  const required = ctx.cfg.language_check.reviews_required;
  const cards = [];
  const done = [];
  const rejected = [];
  let pending = 0;
  for (const find of finds) {
    let pitch = find.pitch ?? null;
    let check = find.check ?? null;
    if (!(pitch && check?.status === "reviewed")) {
      pitch = await ctx.llm.pitch(find);
      if (!pitch) { pending += 1; continue; }
      if (pitch.skip) { rejected.push({ id: find.id, key: find.dedupe_key, reason: `pitcher skipped: ${pitch.skip}` }); continue; }
      check = await languageCheck(find, pitch, ctx.llm, required);
      if (check.status === "pending") { pending += 1; continue; }
      if (check.status === "failed") {
        rejected.push({ id: find.id, key: find.dedupe_key, reason: check.reviews.filter((r) => r.verdict === "fail").map((r) => `${r.reviewer}: ${r.notes}`).join("; ") });
        continue;
      }
    }
    const card = buildCard(find, pitch, check, ctx.cfg, ctx.now);
    const errors = validateCard(card, ctx.cfg);
    if (errors.length) {
      rejected.push({ id: find.id, key: find.dedupe_key, reason: `invalid card: ${errors.join(", ")}` });
      continue;
    }
    cards.push(card);
    done.push(find.id);
  }
  scoreCards(cards, taste);
  await ctx.store.putMany(IDEAS, cards);
  await ctx.store.remove(FINDS, [...done, ...rejected.map((r) => r.id)]);
  await markSeen(ctx, rejected.map((r) => ({ key: r.key, reason: r.reason })));
  return { cards: cards.length, pending, rejected };
}

async function markSeen(ctx, entries) {
  const at = new Date(ctx.now).toISOString();
  await ctx.store.putMany(SEEN, entries.filter((e) => e.key).map((e) => ({ id: shortHash(e.key), key: e.key, at, reason: e.reason ?? null })));
}

// ---------------------------------------------------------------- board

/** Board candidates for one language and posting day, best first, with a cap per type. */
export function selectBoard(cards, { count, day, cfg, lang }) {
  const tz = cfg.schedule.timezone;
  const liveUntil = dayStart(day, tz).getTime() + cfg.board.min_live_hours * HOUR;
  const pool = cards
    .filter((c) => c.lang === lang && ["new", "kept"].includes(c.status))
    .filter((c) => c.expires_at == null || Date.parse(c.expires_at) > liveUntil)
    .sort((a, b) => b.predicted_score - a.predicted_score || a.id.localeCompare(b.id));
  const maxPerType = Math.max(1, Math.ceil(count * cfg.board.max_type_share));
  const perType = {};
  const out = [];
  const overflow = [];
  for (const c of pool) {
    if (out.length >= count) break;
    if ((perType[c.type] ?? 0) >= maxPerType) { overflow.push(c); continue; }
    perType[c.type] = (perType[c.type] ?? 0) + 1;
    out.push(c);
  }
  for (const c of overflow) if (out.length < count) out.push(c);
  return out;
}

/**
 * Builds (or rebuilds) a board. A rebuild keeps every card the previous version of the same board
 * showed, so picks from a page opened earlier still apply, and tops it up with new cards.
 */
export async function buildBoard(ctx, { day = addDays(ctx.today, 1), fast = false } = {}) {
  const all = await ctx.store.all(IDEAS);
  const taste = await loadTaste(ctx);
  scoreCards(all.filter((c) => ["new", "kept"].includes(c.status)), taste);
  const boardId = fast ? `${day}-fast` : day;
  const prev = await ctx.store.getDoc(`boards/${boardId}`);
  const byId = new Map(all.map((c) => [c.id, c]));
  const board = { id: boardId, kind: fast ? "fast" : "evening", day, created_at: new Date(ctx.now).toISOString(), mode: ctx.mode, languages: {} };
  const touched = [];
  for (const [code, langCfg] of Object.entries(ctx.langs)) {
    const mode = languageMode(ctx.cfg, langCfg);
    const slots = slotsFor(ctx.cfg, langCfg, day);
    if (mode !== "curated") {
      board.languages[code] = { mode, slots, card_ids: [] };
      continue;
    }
    const kept = (prev?.languages?.[code]?.card_ids ?? []).filter((id) => byId.has(id));
    const keptSet = new Set(kept);
    const open = all.filter((c) => !keptSet.has(c.id));
    const count = fast ? ctx.cfg.fastlane.max_cards : Math.round(slots * ctx.cfg.board.multiplier);
    const room = Math.max(0, count - kept.length);
    let chosen;
    if (fast) {
      const f = ctx.cfg.fastlane;
      chosen = open
        .filter((c) => c.lang === code && ["new", "kept"].includes(c.status) && f.freshness.includes(c.freshness) && !isExpired(c, ctx.now) && c.predicted_score >= f.min_score)
        .sort((a, b) => b.predicted_score - a.predicted_score)
        .slice(0, room);
    } else {
      chosen = selectBoard(open, { count: room, day, cfg: ctx.cfg, lang: code });
    }
    board.languages[code] = { mode, slots, card_ids: [...kept, ...chosen.map((c) => c.id)] };
    for (const c of chosen) {
      c.status = "boarded";
      c.board_id = boardId;
      c.status_at = board.created_at;
      touched.push(c);
    }
  }
  // the newly boarded cards, plus refreshed scores on the rest of the open pool
  await ctx.store.putMany(IDEAS, [...touched, ...all.filter((c) => !touched.includes(c) && ["new", "kept"].includes(c.status))]);
  await ctx.store.setDoc(`boards/${boardId}`, board);
  const ids = Object.values(board.languages).flatMap((l) => l.card_ids);
  const cards = Object.fromEntries(ids.map((id) => [id, byId.get(id)]).filter(([, c]) => c));
  return { board, cards };
}

// ---------------------------------------------------------------- picks

/**
 * Applies a picks payload (contracts/picks.schema.json) from the board endpoint or an exported file.
 * Each action updates the idea's status and teaches the taste model. Picks on a fast-lane board go
 * straight into that day's production order.
 */
export async function applyPicks(ctx, payload) {
  if (payload?.schema !== "okiri.picks/1") throw new Error("not an okiri.picks/1 payload");
  const board = await ctx.store.getDoc(`boards/${payload.board_id}`);
  if (!board) throw new Error(`unknown board ${payload.board_id}`);
  const onBoard = new Set(Object.values(board.languages).flatMap((l) => l.card_ids));
  const taste = await loadTaste(ctx);
  const updated = [];
  const ignored = [];
  const log = [];
  const latest = new Map();
  for (const p of payload.picks ?? []) latest.set(p.idea_id, p);
  for (const p of latest.values()) {
    if (!onBoard.has(p.idea_id) || !["post", "star", "skip"].includes(p.action)) { ignored.push(p.idea_id); continue; }
    const card = await ctx.store.get(IDEAS, p.idea_id);
    if (!card || ["ordered", "posted"].includes(card.status)) { ignored.push(p.idea_id); continue; }
    const status = { post: "picked", star: "starred", skip: "skipped" }[p.action];
    if (card.status === status && card.board_id === payload.board_id) continue;
    taste.learnPick(card, p.action, p.at ?? new Date(ctx.now).toISOString());
    card.status = status;
    card.status_at = p.at ?? new Date(ctx.now).toISOString();
    card.board_id = payload.board_id;
    updated.push(card);
    log.push({ at: card.status_at, board: payload.board_id, idea: card.id, lang: card.lang, action: p.action, score: card.predicted_score, features: featurize(card, ctx.cfg.taste) });
  }
  await ctx.store.putMany(IDEAS, updated);
  await ctx.store.append("picks", log);
  await saveTaste(ctx, taste);
  if (board.kind === "fast") await addFastToOrder(ctx, board.day, updated.filter((c) => c.status === "picked"));
  return { applied: updated.length, ignored };
}

// ---------------------------------------------------------------- cutoff: auto-fill + production order

function orderEntry(card, lane, rank, cfg) {
  return {
    idea_id: card.id,
    lane,
    rank,
    channels: ["tiktok", "instagram", "youtube_shorts"],
    card: { ...card, features: featurize(card, cfg.taste) },
    trial: null,
  };
}

/**
 * At the cutoff: picked ideas first; then, if short of slots, the backlog (starred, then top
 * evergreen low-risk). News and sensitive ideas are never auto-filled. Autopilot languages take
 * evergreen low-risk ideas only. Adds ~30% spares, plans the trial Reels and writes the order.
 */
export async function runCutoff(ctx, { day = addDays(ctx.today, 1) } = {}) {
  const cfg = ctx.cfg;
  const all = await ctx.store.all(IDEAS);
  const taste = await loadTaste(ctx);
  scoreCards(all.filter((c) => !["ordered", "posted"].includes(c.status)), taste);
  const dayStartMs = dayStart(day, cfg.schedule.timezone).getTime();
  const alive = (c) => c.expires_at == null || Date.parse(c.expires_at) > dayStartMs + cfg.board.min_live_hours * HOUR;
  const byScore = (a, b) => b.predicted_score - a.predicted_score || a.id.localeCompare(b.id);
  const order = { schema: "okiri.production-order/1", day, generated_at: new Date(ctx.now).toISOString(), mode: ctx.mode, revision: 1, languages: {} };
  const changed = [];
  const dropped = [];
  for (const [code, langCfg] of Object.entries(ctx.langs)) {
    const mode = languageMode(cfg, langCfg);
    const slots = slotsFor(cfg, langCfg, day);
    const spares = Math.ceil(slots * cfg.autofill.spare_ratio);
    const mine = all.filter((c) => c.lang === code && alive(c));
    const picked = mode === "curated" ? mine.filter((c) => c.status === "picked").sort(byScore) : [];
    const used = new Set(picked.map((c) => c.id));
    const eligible = (c) => !used.has(c.id) && autofillAllowed(c, cfg) && ["starred", "kept", "new", "boarded"].includes(c.status);
    const starred = mine.filter((c) => c.status === "starred" && eligible(c)).sort(byScore);
    const evergreen = mine.filter((c) => c.freshness === "evergreen" && isLowRisk(c, cfg) && c.status !== "starred" && eligible(c)).sort(byScore);
    const entries = picked.map((c, i) => orderEntry(c, "picked", i + 1, cfg));
    const take = (list, lane, n) => {
      for (const c of list) {
        if (n <= 0) break;
        if (used.has(c.id)) continue;
        if (mode === "autopilot" && !(c.freshness === "evergreen" && isLowRisk(c, cfg))) continue;
        used.add(c.id);
        entries.push(orderEntry(c, lane, entries.length + 1, cfg));
        n -= 1;
      }
    };
    take(starred, "autofill-starred", slots - entries.length);
    take(evergreen, "autofill-evergreen", slots - entries.length);
    const main = entries.length;
    take([...starred, ...evergreen].sort(byScore), "spare", spares);
    for (const e of entries) {
      const c = all.find((x) => x.id === e.idea_id);
      c.status = "ordered";
      c.order_day = day;
      c.status_at = order.generated_at;
      changed.push(c);
    }
    // unactioned board cards: keep the high scorers, drop the rest
    for (const c of mine) {
      if (c.status !== "boarded") continue;
      if (c.predicted_score >= cfg.backlog.keep_unpicked_min_score) {
        c.status = "kept";
        c.status_at = order.generated_at;
        changed.push(c);
      } else {
        dropped.push(c);
      }
    }
    order.languages[code] = { mode, slots, spares, filled: main, short_by: Math.max(0, slots - main), ideas: entries };
  }
  const stats = await ctx.store.getDoc("trial-stats");
  planTrials(order, stats, cfg, day);
  await ctx.store.putMany(IDEAS, changed);
  await ctx.store.remove(IDEAS, dropped.map((c) => c.id));
  await markSeen(ctx, dropped.map((c) => ({ key: c.dedupe_key, reason: "unpicked, low score" })));
  await ctx.store.setDoc(`orders/${day}`, order);
  return order;
}

async function addFastToOrder(ctx, day, cards) {
  if (!cards.length) return;
  const order = (await ctx.store.getDoc(`orders/${day}`)) ?? { schema: "okiri.production-order/1", day, generated_at: new Date(ctx.now).toISOString(), mode: ctx.mode, revision: 0, languages: {} };
  order.revision = (order.revision ?? 0) + 1;
  for (const c of cards) {
    const lang = (order.languages[c.lang] ??= { mode: "curated", slots: 0, spares: 0, filled: 0, short_by: 0, ideas: [] });
    if (lang.ideas.some((e) => e.idea_id === c.id)) continue;
    lang.ideas.push(orderEntry(c, "fast", lang.ideas.length + 1, ctx.cfg));
    c.status = "ordered";
    c.order_day = day;
  }
  await ctx.store.putMany(IDEAS, cards);
  await ctx.store.setDoc(`orders/${day}`, order);
}

// ---------------------------------------------------------------- performance feedback

/**
 * Records post performance (contracts/post-performance.schema.json) and trains the taste model
 * and the trial-variant stats. Unknown ideas are ignored.
 */
export async function importPerformance(ctx, payload) {
  if (payload?.schema !== "okiri.post-performance/1") throw new Error("not an okiri.post-performance/1 payload");
  const taste = await loadTaste(ctx);
  const baselines = (await ctx.store.getDoc("perf-baseline")) ?? {};
  const orders = {};
  const findEntry = async (rec) => {
    if (rec.order_day) {
      orders[rec.order_day] ??= await ctx.store.getDoc(`orders/${rec.order_day}`);
      const o = orders[rec.order_day];
      for (const l of Object.values(o?.languages ?? {})) {
        const e = l.ideas.find((x) => x.idea_id === rec.idea_id);
        if (e) return e;
      }
    }
    const card = await ctx.store.get(IDEAS, rec.idea_id);
    return card ? { idea_id: card.id, card: { ...card, features: featurize(card, ctx.cfg.taste) }, trial: null } : null;
  };
  const seenPosts = new Set((await ctx.store.readLog("performance")).map((r) => `${r.idea}|${r.variant ?? ""}|${r.platform}`));
  const byIdeaTrial = new Map();
  let learned = 0;
  const log = [];
  const posted = [];
  for (const rec of payload.records ?? []) {
    const k = `${rec.idea_id}|${rec.variant_id ?? ""}|${rec.platform}`;
    if (seenPosts.has(k)) continue;
    const entry = await findEntry(rec);
    if (!entry) continue;
    seenPosts.add(k);
    const lang = entry.card.lang;
    baselines[lang] ??= {};
    const label = performanceLabel(rec.metrics ?? {}, baselines[lang], ctx.cfg.taste);
    if (rec.platform === "instagram_trial" && rec.variant_id) {
      const v = entry.trial?.variants?.find((x) => x.variant_id === rec.variant_id);
      if (v) {
        if (!byIdeaTrial.has(rec.idea_id)) byIdeaTrial.set(rec.idea_id, []);
        byIdeaTrial.get(rec.idea_id).push({ dims: v.dims, label });
      }
    } else {
      taste.learnPerformance(entry.card.features, label, rec.measured_at ?? null);
      learned += 1;
      posted.push(rec.idea_id);
    }
    log.push({ at: rec.measured_at ?? new Date(ctx.now).toISOString(), idea: rec.idea_id, variant: rec.variant_id ?? null, platform: rec.platform, label: Math.round(label * 1000) / 1000 });
  }
  const stats = (await ctx.store.getDoc("trial-stats")) ?? null;
  const newStats = updateTrialStats(stats, [...byIdeaTrial.values()], ctx.cfg);
  for (const id of posted) {
    const c = await ctx.store.get(IDEAS, id);
    if (c && c.status !== "posted") {
      c.status = "posted";
      c.status_at = new Date(ctx.now).toISOString();
      await ctx.store.put(IDEAS, c);
    }
  }
  await ctx.store.setDoc("trial-stats", newStats);
  await ctx.store.setDoc("perf-baseline", baselines);
  await ctx.store.append("performance", log);
  await saveTaste(ctx, taste);
  return { learned, trial_ideas: byIdeaTrial.size, records: log.length };
}

// ---------------------------------------------------------------- prune (keeps committed state small)

export async function prune(ctx) {
  const b = ctx.cfg.backlog;
  const day = 86_400_000;
  const all = await ctx.store.all(IDEAS);
  const remove = [];
  const seenAdd = [];
  for (const c of all) {
    const age = ctx.now - Date.parse(c.status_at ?? c.found_at);
    const expired = isExpired(c, ctx.now) && !["ordered", "posted"].includes(c.status);
    const oldSkip = c.status === "skipped" && age > b.skip_retention_days * day;
    const oldDone = ["ordered", "posted"].includes(c.status) && age > b.order_retention_days * day;
    if (expired || oldSkip || oldDone) {
      remove.push(c.id);
      seenAdd.push({ key: c.dedupe_key, reason: expired ? "expired" : c.status });
    }
  }
  await ctx.store.remove(IDEAS, remove);
  await markSeen(ctx, seenAdd);
  const seen = await ctx.store.all(SEEN);
  await ctx.store.remove(SEEN, seen.filter((s) => ctx.now - Date.parse(s.at) > b.seen_retention_days * day).map((s) => s.id));
  for (const name of [...(await ctx.store.listDocs("orders")), ...(await ctx.store.listDocs("boards"))]) {
    const d = name.split("/")[1].slice(0, 10);
    if (ctx.now - Date.parse(`${d}T00:00:00Z`) > b.order_retention_days * day) await ctx.store.removeDoc(name);
  }
  for (const log of ["picks", "performance"]) {
    const rows = await ctx.store.readLog(log);
    const keep = rows.filter((r) => ctx.now - Date.parse(r.at) <= b.log_retention_days * day);
    if (keep.length !== rows.length) await ctx.store.rewriteLog(log, keep);
  }
  return { removed: remove.length };
}
