// One page through every gate: quality (substance, placeholders, duplicates, sensitive
// topics, traceability) and the two-review language gate. Report shape:
// contracts/site-gate-report.schema.json. A compact row goes to the store log site/reports.
import { languageGate } from "./langgate.mjs";
import { qualityGate } from "./quality.mjs";

export async function runGate(page, { cfg, langCfg, siblings = [], store = null, mode, runner, now = new Date(), base } = {}) {
  const quality = qualityGate(page, { cfg, siblings, langCfg, base });
  const language = languageGate(page, langCfg, { mode, runner, base });
  const reasons = [...quality.reasons.map((r) => `quality: ${r}`)];
  const warnings = [...quality.warnings.map((w) => `quality: ${w}`)];
  if (language.error) reasons.push(`language: bridge error: ${language.error}`);
  for (const r of language.reviews ?? []) {
    if (r.verdict !== "pass") reasons.push(`language: review ${r.reviewer} failed${r.issues?.length ? `: ${r.issues.slice(0, 3).map((i) => `${i.problem} [${i.where}]`).join("; ")}` : ""}`);
  }
  const verdicts = new Set((language.reviews ?? []).map((r) => r.verdict));
  if (verdicts.size > 1) reasons.push("language: reviewers disagree");
  if (!language.live) {
    warnings.push("language: reviews were offline stand-ins (mock): not publishable until two live reviews pass");
    for (const u of quality.untraced.slice(0, 8)) reasons.push(`language: untraced target text [${u.where}] ${u.text.slice(0, 60)}`);
  }
  const topics = [...new Set([...(quality.topics ?? []), ...(language.topics ?? [])])];
  const ownerTopics = topics.filter((t) => (cfg.sensitivity.never_auto ?? []).includes(t));
  if (topics.some((t) => (cfg.sensitivity.block ?? []).includes(t)) && !reasons.some((r) => r.includes("blocked topic"))) reasons.push("quality: blocked topic (language bridge)");
  const status = reasons.length ? "fail" : "pass";
  const requireLive = cfg.site.quality.require_live_language !== false;
  const report = {
    id: page.id, lang: page.lang, type: page.type, checked_at: now.toISOString(),
    mode: language.mode ?? "unknown", status,
    publishable: status === "pass" && (Boolean(language.live) || !requireLive),
    owner_review_required: quality.owner_review_required || ownerTopics.length > 0,
    topics, reasons, warnings, metrics: quality.metrics, fingerprint: quality.fingerprint,
    language: { live: Boolean(language.live), verdict: language.verdict, reviews: language.reviews ?? [] },
  };
  if (store) await store.append("reports", { id: report.id, lang: report.lang, type: report.type, at: report.checked_at, status, publishable: report.publishable, owner: report.owner_review_required, mode: report.mode, n_reasons: reasons.length });
  return report;
}
