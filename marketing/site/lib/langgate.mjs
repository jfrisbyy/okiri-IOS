// The language gate for pages and newsletter issues: the checks package's two independent
// reviewers (marketing/checks, reviewer A with the author's review, reviewer B cold), through
// gate/language_bridge.py, with the bundle in contracts/language-review-bundle.schema.json.
// Both must pass, and both must be live for the page to publish (mock reviewers never publish).
import { spawnSync } from "node:child_process";
import fs from "node:fs";
import path from "node:path";
import { MARKETING_DIR, SITE_DIR } from "./config.mjs";
import { pageClaims, pageTexts } from "./model.mjs";

export function bundleFor(page, langCfg, base = MARKETING_DIR) {
  const review = (page.review ?? []).filter((r) => r.endsWith(".md")).map((r) => path.resolve(base, r)).filter((f) => f.startsWith(base) && fs.existsSync(f)).map((f) => fs.readFileSync(f, "utf8")).join("\n\n");
  return {
    lang: page.lang, type: `site-${page.type}`, direction: "target", level: page.level ?? null,
    texts: pageTexts(page), claims: pageClaims(page), author_review: review, lang_cfg: langCfg,
  };
}

/** Runs the bridge. `runner(bundle, mode)` can replace the subprocess (tests). */
export function languageGate(page, langCfg, { mode, runner, python = "python3", base } = {}) {
  const bundle = bundleFor(page, langCfg, base);
  if (runner) return runner(bundle, mode);
  const args = ["-I", path.join(SITE_DIR, "gate", "language_bridge.py")];
  if (mode) args.push("--mode", mode);
  const r = spawnSync(python, args, { input: JSON.stringify(bundle), encoding: "utf8", maxBuffer: 16 << 20 });
  if (r.status !== 0) return { mode: mode ?? "unknown", live: false, verdict: "fail", topics: [], reviews: [], error: (r.stderr || r.error?.message || "bridge failed").slice(-600) };
  return JSON.parse(r.stdout);
}
