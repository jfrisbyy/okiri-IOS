// rewrite_service.ts — the per-learner rewrite. Takes an original (shared,
// stored once) and the learner's tailoring parameters and returns a version in
// the target language at the level: never word for word, source credit and
// link, images kept with credit. The result is NOT stored as shared content;
// only a short-lived, user-free cache (original + tailoring hash) avoids paying
// twice for a retry or a re-open.

import { CONFIG } from "./config.ts";
import { extractJson } from "./llm.ts";
import type { LlmClient } from "./llm.ts";
import { BudgetExceeded } from "./metered_llm.ts";
import type { CapStore, RewriteCache, OriginalsStore } from "./originals_ports.ts";
import type { OriginalImage, OriginalRow, Rewrite, Tailoring } from "./originals_types.ts";
import { judgePrompt, rewritePrompt } from "./prompts.ts";
import { blockingProblems, checkRewrite, simplifiedNote, stripCopiedQuotes, targetWordsIn, validateRewritePayload } from "./rewrite_checks.ts";
import type { RewriteProblem } from "./rewrite_checks.ts";
import { rewriteCacheKey } from "./tailoring.ts";
import { truncate, utcDayOf } from "./text_utils.ts";

export type RewriteFailure =
  | "not_found" | "expired" | "user_cap" | "global_cap" | "budget" | "too_close_to_source" | "unsupported" | "generation_failed";

export type RewriteOutcome =
  | { ok: true; rewrite: Rewrite; cached: boolean }
  | { ok: false; error: RewriteFailure; detail?: string };

export interface RewriteDeps {
  store: Pick<OriginalsStore, "get">;
  cache: RewriteCache;
  caps: CapStore;
  /** Already metered (BudgetExceeded surfaces as the "budget" failure). */
  llm: LlmClient;
  now: () => Date;
}

export interface RewriteRequest {
  originalId: string;
  tailoring: Tailoring;
  /** "u:<uuid>" (signed in) or "i:<install uuid>" (anonymous). Used only for the cap; never reaches a prompt or the cache. */
  subject: string;
  anonymous: boolean;
}

/** Maps inline-image positions from the original's paragraphs onto the rewrite's paragraphs, proportionally. */
export function remapImages(images: OriginalImage[], originalParagraphs: number, newParagraphs: number): OriginalImage[] {
  return images.map((img) => {
    if (img.lead || img.afterParagraph === null) return img;
    const ratio = originalParagraphs > 0 ? (img.afterParagraph + 1) / originalParagraphs : 1;
    const idx = Math.min(newParagraphs - 1, Math.max(0, Math.round(ratio * newParagraphs) - 1));
    return { ...img, afterParagraph: idx };
  });
}

function creditFor(row: OriginalRow, shareAlike: boolean): Rewrite["credit"] {
  return {
    kind: row.kind === "news" ? "okiri_summary" : row.kind === "story" ? "okiri_story" : "okiri_piece",
    outletName: row.provenance.outletName,
    url: row.provenance.url,
    sources: row.provenance.sources,
    shareAlikeNotice: shareAlike,
  };
}

/** The text a rewrite is written from: the full body, or the excerpt when the outlet did not allow extraction. */
export function sourceTextOf(row: OriginalRow): string {
  return row.body.trim() ? row.body : (row.excerpt ?? "");
}

export async function rewriteOriginal(deps: RewriteDeps, req: RewriteRequest): Promise<RewriteOutcome> {
  const now = deps.now();
  const row = await deps.store.get(req.originalId);
  if (!row) return { ok: false, error: "not_found" };
  if (row.expiresAt && Date.parse(row.expiresAt) < now.getTime()) return { ok: false, error: "expired" };

  const key = await rewriteCacheKey(row.id, req.tailoring);
  const hit = await deps.cache.get(key, now);
  if (hit) return { ok: true, rewrite: hit.payload as Rewrite, cached: true };

  const day = utcDayOf(now);
  const userLimit = req.anonymous ? CONFIG.costCaps.rewriteAnonymousDaily : CONFIG.costCaps.rewriteUserDaily;
  if (!(await deps.caps.consumeRewrite(req.subject, day, userLimit))) return { ok: false, error: "user_cap" };
  if (!(await deps.caps.consumeGlobal("rewrite_global", day, CONFIG.costCaps.rewriteGlobalDaily))) {
    await deps.caps.refundRewrite(req.subject, day);
    return { ok: false, error: "global_cap" };
  }

  try {
    const outcome = await generate(deps, row, req.tailoring, now);
    if (!outcome.ok) {
      await deps.caps.refundRewrite(req.subject, day);
      return outcome;
    }
    await deps.cache.put(key, outcome.rewrite, now, CONFIG.rewrite.cacheTtlHours);
    return { ok: true, rewrite: outcome.rewrite, cached: false };
  } catch (e) {
    await deps.caps.refundRewrite(req.subject, day);
    if (e instanceof BudgetExceeded) return { ok: false, error: "budget" };
    return { ok: false, error: "generation_failed", detail: e instanceof Error ? e.message : String(e) };
  }
}

async function generate(deps: RewriteDeps, row: OriginalRow, t: Tailoring, now: Date): Promise<RewriteOutcome> {
  const source = sourceTextOf(row);
  let lastProblems: RewriteProblem[] = [];
  for (let attempt = 1; attempt <= CONFIG.rewrite.maxAttempts; attempt++) {
    const p = rewritePrompt({ headline: row.headline, body: source, sourceLanguage: row.language, kind: row.kind, tailoring: t, attempt });
    const res = await deps.llm.complete({ task: "rewrite", system: p.system, user: p.user, json: true });
    const payload = validateRewritePayload(extractJson(res.text));
    if (!payload) {
      lastProblems = ["empty"];
      continue;
    }
    let paragraphs = payload.paragraphs;
    if (row.kind === "news") paragraphs = paragraphs.map((x) => stripCopiedQuotes(x, source)).filter(Boolean);
    const headline = row.kind === "news" ? stripCopiedQuotes(payload.headline, source) : payload.headline;
    const check = checkRewrite({ headline, paragraphs }, source, t.level);
    const blocking = blockingProblems(check.problems);
    if (blocking.length > 0) {
      lastProblems = blocking;
      continue;
    }
    if (CONFIG.rewrite.judgeFaithfulness && source.trim()) {
      const jp = judgePrompt(source, `${headline}\n${paragraphs.join("\n")}`);
      const verdict = extractJson((await deps.llm.complete({ task: "judge", system: jp.system, user: jp.user, json: true })).text);
      if (verdict?.supported !== true) return { ok: false, error: "unsupported", detail: truncate(JSON.stringify(verdict?.issues ?? []), 300) };
    }
    const origParas = row.body.split(/\n{2,}/).filter((s) => s.trim()).length;
    const shareAlike = row.provenance.sources.some((s) => s.shareAlike);
    return {
      ok: true,
      cached: false,
      rewrite: {
        originalId: row.id,
        targetLanguage: t.targetLanguage,
        nativeLanguage: t.nativeLanguage,
        level: t.level,
        headline,
        paragraphs,
        images: remapImages(row.images, origParas, paragraphs.length),
        credit: creditFor(row, shareAlike),
        notes: simplifiedNote(t.level),
        targetWordsUsed: targetWordsIn(paragraphs, t.targetWords),
        generatedAt: now.toISOString(),
      },
    };
  }
  const copyish = lastProblems.some((p) => p === "too_close_to_source" || p === "copied_run");
  return { ok: false, error: copyish ? "too_close_to_source" : "generation_failed", detail: lastProblems.join(",") };
}
