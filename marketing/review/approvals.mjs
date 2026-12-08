// Owner approvals -> publish requests. The review page sends contracts/approvals.schema.json (or the
// owner downloads it and runs `node review/run.mjs import-approvals`); decisions are kept per batch
// in the store (doc review/decisions-<day>, last decision per entry wins), and every approved,
// approvable entry becomes publish requests through the pipeline/requests.mjs builders.
//
// Guarantees:
// - an entry that is not approvable (failed checks, not publishable in a live batch, no reviewed
//   caption, no media, expired) is never turned into a request, whatever the page sent;
// - the caption comes from the check item, and the request is refused if the item's caption no
//   longer matches the one that was checked (caption_sha);
// - a dry-run batch only makes dry-run requests; a live batch makes live requests only from live,
//   publishable reports (requests.mjs enforces it again).

import { allEntries, captionSha, readItemCaption } from "./batch.mjs";
import { carouselRequest, variantRequests, videoRequests } from "../pipeline/requests.mjs";
import { validateAgainst } from "../ideas/schema.mjs";

export const APPROVALS_SCHEMA = "okiri.approvals/1";

export function decisionsDocName(batchId) {
  return `review/decisions-${batchId}`;
}

/** Applies a payload to the stored decisions. Returns {applied, ignored: [{id, why}], decisions}. */
export async function applyApprovals(store, batch, payload, { now = Date.now() } = {}) {
  const errs = validateAgainst("approvals.schema.json", payload);
  if (errs.length) throw new Error(`approvals payload: ${errs.slice(0, 3).join("; ")}`);
  if (payload.batch_id !== batch.id) throw new Error(`approvals for batch ${payload.batch_id}, not ${batch.id}`);
  const byId = new Map(allEntries(batch).map((e) => [e.id, e]));
  const doc = (await store.getDoc(decisionsDocName(batch.id))) ?? { batch_id: batch.id, decisions: {} };
  let applied = 0;
  const ignored = [];
  const last = new Map();
  for (const d of payload.decisions) { last.delete(d.id); last.set(d.id, d); } // last decision per entry wins
  for (const d of last.values()) {
    const e = byId.get(d.id);
    if (!e) { ignored.push({ id: d.id, why: "not in this batch" }); continue; }
    if (d.action === "approve" && !e.approvable) { ignored.push({ id: d.id, why: `not approvable: ${e.not_approvable_because.join("; ")}` }); continue; }
    const prev = doc.decisions[d.id];
    const at = d.at ?? new Date(now).toISOString();
    if (prev && prev.action === d.action && (prev.note ?? null) === (d.note ?? null)) continue;
    doc.decisions[d.id] = { action: d.action, at, ...(d.note ? { note: String(d.note).slice(0, 500) } : {}) };
    applied++;
  }
  doc.updated_at = new Date(now).toISOString();
  await store.setDoc(decisionsDocName(batch.id), doc);
  return { applied, ignored, decisions: doc };
}

function repOf(e) {
  return { ...e.report, id: e.id };
}

/**
 * Publish requests for every approved entry. Returns {requests, skipped: [{id, why}]}.
 * verifyCaption: re-read the check item and compare its caption with the one that was checked.
 */
export function requestsFromDecisions(batch, decisionsDoc, { now = Date.now(), verifyCaption = true } = {}) {
  const requests = [];
  const skipped = [];
  const live = batch.mode === "live";
  for (const e of allEntries(batch)) {
    const d = decisionsDoc?.decisions?.[e.id];
    if (!d || d.action !== "approve") continue;
    if (!e.approvable) { skipped.push({ id: e.id, why: `not approvable: ${e.not_approvable_because.join("; ")}` }); continue; }
    let caption = e.caption;
    if (verifyCaption && e.item) {
      const cur = readItemCaption(e.item);
      if (captionSha(cur) !== e.caption_sha) { skipped.push({ id: e.id, why: "the check item's caption changed after it was checked: re-check it" }); continue; }
      caption = cur;
    }
    const approval = { by: "owner", at: d.at };
    const common = { caption, day: batch.day, now, simulate: !live, approval, orderMode: live ? "live" : "dry-run" };
    const idea = e.idea ? { idea_id: e.idea.idea_id, rank: e.idea.rank ?? 99, card: { expires_at: e.idea.expires_at ?? null } } : null;
    try {
      if (e.kind === "video") {
        requests.push(...videoRequests(repOf(e), { ...common, video: e.media.video, duration: e.duration_s, channels: e.platforms, idea, musicBed: e.music_bed }));
      } else if (e.kind === "variant") {
        requests.push(...variantRequests(repOf(e), { ...common, video: e.media.video, duration: e.duration_s, idea, variant: e.variant, musicBed: e.music_bed }));
      } else {
        for (const platform of e.platforms) requests.push(carouselRequest(repOf(e), { ...common, platform, photos: e.media.photos, idea }));
      }
    } catch (err) {
      skipped.push({ id: e.id, why: err.message });
    }
  }
  for (const r of requests) {
    const v = validateAgainst("publish-request.schema.json", r);
    if (v.length) throw new Error(`request ${r.id} breaks contracts/publish-request.schema.json: ${v.slice(0, 3).join("; ")}`);
  }
  return { requests, skipped };
}

/** Counts for the page and the CLI. */
export function summarize(batch, decisionsDoc) {
  const out = { entries: 0, approvable: 0, approved: 0, rejected: 0, undecided: 0 };
  for (const e of allEntries(batch)) {
    out.entries++;
    if (e.approvable) out.approvable++;
    const a = decisionsDoc?.decisions?.[e.id]?.action;
    if (a === "approve") out.approved++;
    else if (a === "reject") out.rejected++;
    else out.undecided++;
  }
  return out;
}
