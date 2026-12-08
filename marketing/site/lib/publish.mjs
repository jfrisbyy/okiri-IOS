// The daily publish run per language: take candidate pages (draft, or owner-approved review
// pages), fill the day's quota by type, run every gate, and flip passing pages to published.
// Never-auto topics go to status "review" until the owner approves them (approve()). Mock
// language reviews never publish. A small random sample of what went live is flagged for the
// owner's optional spot check (plan section 2, 09:00).
import { loadPages, savePage } from "./model.mjs";
import { quotaFor } from "./quota.mjs";
import { runGate } from "./gate.mjs";
import { hash } from "./util.mjs";

export async function firstDay(store, lang) {
  return (await store.getDoc("languages"))?.[lang]?.first_day ?? null;
}

export async function publishDay({ cfg, lang, langCfg, day, dir, store, mode, runner, dryRun = false, now = new Date() }) {
  const pages = loadPages(dir);
  const fd = await firstDay(store, lang);
  const quota = quotaFor(cfg.site.quota, fd, day);
  const publishedToday = pages.filter((p) => p.status === "published" && p.published_on === day);
  const left = { ...quota.mix };
  for (const p of publishedToday) if (left[p.type]) left[p.type]--;
  const candidates = pages
    .filter((p) => p.status === "draft" || (p.status === "review" && p.approved_by))
    .filter((p) => p.type !== "game" || p.body?.day === day)
    .sort((a, b) => Number(Boolean(b.approved_by)) - Number(Boolean(a.approved_by)) || String(a.updated).localeCompare(String(b.updated)));
  const results = [];
  for (const page of candidates) {
    if (!(left[page.type] > 0)) { results.push({ id: page.id, action: "waiting", why: "quota for this type is full today" }); continue; }
    const siblings = pages.filter((p) => p.id !== page.id && ["published", "review", "draft"].includes(p.status));
    const report = await runGate(page, { cfg, langCfg, siblings, store, mode, runner, now });
    let action;
    if (!report.publishable) action = "failed";
    else if (report.owner_review_required && !page.approved_by) action = "needs_owner";
    else action = "published";
    if (!dryRun) {
      if (action === "published") {
        page.status = "published";
        page.published_on = day;
        page.updated = day;
        left[page.type]--;
        await store.put("published", { id: page.id, lang, type: page.type, slug: page.slug, day, fp: report.fingerprint });
        if (!fd) await store.setDoc("languages", { ...((await store.getDoc("languages")) ?? {}), [lang]: { first_day: day } });
      } else if (action === "needs_owner") page.status = "review";
      page.gate = { at: report.checked_at, status: report.status, publishable: report.publishable, owner_review_required: report.owner_review_required, reasons: report.reasons.slice(0, 12), warnings: report.warnings.slice(0, 12) };
      savePage(dir, page);
    }
    results.push({ id: page.id, action, reasons: report.reasons, warnings: report.warnings });
  }
  const live = results.filter((r) => r.action === "published").map((r) => r.id);
  const k = cfg.site.quota.sample_spot_check ?? 0;
  const spot = [...live].sort((a, b) => hash(`${day}${a}`).localeCompare(hash(`${day}${b}`))).slice(0, k);
  return { lang, day, quota, published: live, spot_check: spot, results };
}

/** Owner approval of a never-auto page: it publishes on the next run if it still passes. */
export function approve(dir, id, by = "owner", at = new Date()) {
  const page = loadPages(dir).find((p) => p.id === id);
  if (!page) throw new Error(`no page ${id}`);
  page.approved_by = by;
  page.approved_at = at.toISOString();
  if (page.status === "seed") page.status = "draft";
  return savePage(dir, page);
}
