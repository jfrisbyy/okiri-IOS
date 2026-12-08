// The review batch (contracts/review-batch.schema.json): the day's produced items per account, as
// the owner's review page shows them. Each entry is one checked item (a video, a trial variant or a
// carousel deck) with its preview media, the caption from its check item, its check results and
// the platforms it would go to.
//
// The caption shown is the one inside the check item (contracts/check-item.schema.json caption),
// so what the owner approves is exactly what both language reviewers saw. Its sha256 is kept, and
// review/approvals.mjs refuses a request when the item's caption has changed since.

import crypto from "node:crypto";
import fs from "node:fs";
import path from "node:path";

export const BATCH_SCHEMA = "okiri.review-batch/1";

export function captionSha(caption) {
  if (!caption) return null;
  const c = { title: caption.title ?? null, text: caption.text ?? null, hashtags: caption.hashtags ?? [], alt: caption.alt ?? null };
  return crypto.createHash("sha256").update(JSON.stringify(c)).digest("hex");
}

/** The caption of a check item file (descriptor or script.json), or null. */
export function readItemCaption(itemFile) {
  if (!itemFile || !fs.existsSync(itemFile)) return null;
  try {
    const it = JSON.parse(fs.readFileSync(itemFile, "utf8"));
    const c = it.caption;
    return c && (c.title || c.text) ? c : null;
  } catch {
    return null;
  }
}

function gatesOf(rep) {
  return (rep.gates ?? []).map((g) => ({ gate: g.gate, status: g.status, reasons: (g.reasons ?? []).slice(0, 3), warnings: (g.warnings ?? []).length }));
}

function reportView(rep) {
  return {
    id: rep.id, lang: rep.lang, type: rep.type, item: rep.item ?? null,
    status: rep.status, publishable: rep.publishable === true, owner_review_required: !!rep.owner_review_required,
    promotable: !!rep.promotable, rights_tier: rep.rights_tier ?? null, mode: rep.mode ?? "custom",
    pre_render: !!rep.pre_render, reasons: (rep.reasons ?? []).slice(0, 6), gates: gatesOf(rep),
  };
}

/**
 * One batch entry. `report` is the check report (its `item` names the checked item file). In a
 * live batch an entry is approvable only with a live, publishable report; in a dry-run batch a
 * report that passed every gate stands in (mock reviewers cannot make anything publishable).
 */
export function entryFrom({ report, kind, platforms, media, duration = null, idea = null, variant = null, title = null, musicBed = null, standIn = false, mode = "dry-run", now = Date.now(), caption = undefined }) {
  const rep = reportView(report);
  const cap = caption === undefined ? readItemCaption(report.item) : caption;
  const why = [];
  if (rep.status !== "pass") why.push("checks failed");
  else if (mode === "live" && (rep.mode !== "live" || !rep.publishable)) why.push("not publishable: needs two live language reviews and every gate");
  if (rep.pre_render && mode === "live") why.push("checked before render: re-check the rendered file");
  if (!cap) why.push("no reviewed caption in the check item");
  const hasMedia = kind === "carousel" ? (media?.photos?.length ?? 0) > 0 : !!media?.video;
  if (!hasMedia) why.push("no rendered media to preview");
  if (idea?.expires_at && Date.parse(idea.expires_at) <= now) why.push("expired");
  if (!platforms?.length) why.push("no platform");
  return {
    id: rep.id, kind, lang: rep.lang, type: kind === "carousel" ? "carousel" : rep.type,
    format: kind === "carousel" ? "carousel" : "video",
    title: title ?? cap?.title ?? null, group: report.group ?? null,
    item: rep.item, caption_sha: captionSha(cap),
    platforms: [...(platforms ?? [])], media: media ?? {}, duration_s: duration ?? null,
    caption: cap ?? null, report: rep,
    approvable: why.length === 0, not_approvable_because: why,
    idea: idea ? { idea_id: idea.idea_id ?? null, rank: idea.rank ?? null, lane: idea.lane ?? null, expires_at: idea.expires_at ?? idea.card?.expires_at ?? null } : null,
    variant: variant ? { id: variant.id, label: variant.label ?? null, dims: variant.dims ?? null, caption_credits: variant.caption_credits ?? [] } : null,
    music_bed: musicBed ?? null, stand_in: !!standIn,
  };
}

/** accounts: {lang: {handle, name}}. Entries are grouped per account, main videos first. */
export function buildBatch({ day, mode = "dry-run", entries, accounts = {}, now = Date.now() }) {
  const kindOrder = { video: 0, carousel: 1, variant: 2 };
  const out = {};
  for (const e of entries) {
    const acc = (out[e.lang] ??= { handle: accounts[e.lang]?.handle ?? null, name: accounts[e.lang]?.name ?? e.lang, entries: [] });
    if (acc.entries.some((x) => x.id === e.id)) throw new Error(`duplicate review entry ${e.id}`);
    acc.entries.push(e);
  }
  for (const acc of Object.values(out)) {
    acc.entries.sort((a, b) => (kindOrder[a.kind] - kindOrder[b.kind]) || ((a.idea?.rank ?? 99) - (b.idea?.rank ?? 99)) || a.id.localeCompare(b.id));
  }
  return { schema: BATCH_SCHEMA, id: day, day, mode, created_at: new Date(now).toISOString(), accounts: out };
}

export function allEntries(batch) {
  return Object.values(batch.accounts).flatMap((a) => a.entries);
}

/** Media files an entry may serve (index -> absolute path); nothing outside this list is served. */
export function entryMedia(entry) {
  return entry.kind === "carousel" ? [...(entry.media.photos ?? [])] : entry.media.video ? [entry.media.video] : [];
}

export function writeBatch(dir, batch) {
  fs.mkdirSync(dir, { recursive: true });
  const f = path.join(dir, `batch-${batch.id}.json`);
  fs.writeFileSync(f, JSON.stringify(batch, null, 1) + "\n");
  return f;
}

export function readBatch(dir, id) {
  if (!/^[0-9]{4}-[0-9]{2}-[0-9]{2}$/.test(id)) return null;
  const f = path.join(dir, `batch-${id}.json`);
  return fs.existsSync(f) ? JSON.parse(fs.readFileSync(f, "utf8")) : null;
}
