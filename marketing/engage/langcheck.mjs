// The two independent language reviews for comment options with target-language text, reusing what
// already exists:
//   bridge  the checks package's reviewers through site/gate/language_bridge.py (reviewer A with the
//           drafter's review note as the author's review, reviewer B cold), mock or live per
//           checks.judges.mode (OKIRI_JUDGE_MODE). Mock reviewers never count as live.
//   file    two reviewer subagents, as in the ideas run: out/engage/llm/review-<name>.json
//           {"reviewer": "<name>", "verdicts": {"<option id>": {"verdict": "pass"|"fail", "notes": ""}}}
// Passed only when `reviews_required` distinct reviewers pass and none fails. A live digest also
// needs the reviews to be live; a dry run accepts mock reviews and labels them.

import fs from "node:fs";
import path from "node:path";
import { spawnSync } from "node:child_process";
import { MARKETING_DIR } from "../ideas/config.mjs";

export function bundleFor(option, target, langCfg, where) {
  return {
    lang: target.lang, type: "engage-comment", direction: "target", level: null,
    texts: [{ text: option.text, lang: option.lang === "en" ? "target" : option.lang, where }],
    claims: option.gloss_en ? [`Means: ${option.gloss_en}`] : [],
    author_review: option.review_note ? `| line | verdict | why |\n|---|---|---|\n| ${option.text} | ✅ | ${option.review_note} |` : "",
    lang_cfg: langCfg,
  };
}

export class BridgeReviews {
  name = "bridge";
  constructor({ mode = null, runner = null, python = "python3", where = "caption:comment" } = {}) {
    this.mode = mode;
    this.runner = runner;
    this.python = python;
    this.where = where;
  }
  async review(option, target, langCfg) {
    const bundle = bundleFor(option, target, langCfg, this.where);
    let r;
    if (this.runner) r = await this.runner(bundle, this.mode);
    else {
      const args = ["-I", path.join(MARKETING_DIR, "site", "gate", "language_bridge.py")];
      if (this.mode) args.push("--mode", this.mode);
      const p = spawnSync(this.python, args, { input: JSON.stringify(bundle), encoding: "utf8", maxBuffer: 16 << 20 });
      r = p.status === 0 ? JSON.parse(p.stdout) : { mode: this.mode ?? "unknown", live: false, verdict: "fail", reviews: [], error: (p.stderr || p.error?.message || "bridge failed").slice(-400) };
    }
    const reviews = (r.reviews ?? []).map((x) => ({ reviewer: x.reviewer, verdict: x.verdict, live: !!x.live, issues: (x.issues ?? []).slice(0, 3).map((i) => i.problem ?? String(i)) }));
    return { status: r.verdict === "pass" ? "passed" : "failed", live: !!r.live, mode: r.mode ?? "unknown", reviews, error: r.error ?? null };
  }
}

export class FileReviews {
  name = "file";
  constructor({ dir, required = 2 }) {
    this.required = required;
    this.files = {};
    if (fs.existsSync(dir)) {
      for (const f of fs.readdirSync(dir).sort()) {
        const m = /^review-(.+)\.json$/.exec(f);
        if (m) this.files[m[1]] = JSON.parse(fs.readFileSync(path.join(dir, f), "utf8"));
      }
    }
  }
  async review(option) {
    const reviews = [];
    for (const [name, doc] of Object.entries(this.files)) {
      const v = doc?.verdicts?.[option.id];
      if (v) reviews.push({ reviewer: doc.reviewer ?? name, verdict: v.verdict === "pass" ? "pass" : "fail", live: true, issues: v.notes ? [v.notes] : [] });
    }
    if (reviews.some((r) => r.verdict === "fail")) return { status: "failed", live: true, mode: "file", reviews };
    const passes = new Set(reviews.filter((r) => r.verdict === "pass").map((r) => r.reviewer));
    return { status: passes.size >= this.required ? "passed" : "pending", live: true, mode: "file", reviews };
  }
}

export function makeReviews(name, { dir, required, mode, runner, where } = {}) {
  if (name === "bridge") return new BridgeReviews({ mode, runner, where });
  if (name === "file") return new FileReviews({ dir, required });
  throw new Error(`unknown language review adapter ${name}`);
}
