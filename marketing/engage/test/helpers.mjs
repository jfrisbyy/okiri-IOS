// Test helpers: the real pipeline config, the real voice configs, an in-memory store, the mock or a
// scripted drafter, scripted language reviews, and dry-run HTTP (any network call throws).
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { MARKETING_DIR } from "../../ideas/config.mjs";
import { MemoryStore } from "../../ideas/store.mjs";
import { makeContext } from "../pipeline.mjs";
import { loadVoice } from "../voice.mjs";
import { sensitivityKeywords } from "../picker.mjs";

export const NOW = Date.parse("2026-12-08T17:30:00Z");
export const DAY = "2026-12-08";

export function allCfg(mut = null) {
  const c = JSON.parse(fs.readFileSync(path.join(MARKETING_DIR, "config", "pipeline.json"), "utf8"));
  if (mut) mut(c);
  return c;
}

export function langs() {
  return {
    fr: JSON.parse(fs.readFileSync(path.join(MARKETING_DIR, "languages", "fr.json"), "utf8")),
    es: JSON.parse(fs.readFileSync(path.join(MARKETING_DIR, "pipeline", "fixtures", "languages", "es.json"), "utf8")),
  };
}

export const tmpDir = (p = "okiri-engage-") => fs.mkdtempSync(path.join(os.tmpdir(), p));

export function voice(lang = "fr") {
  return loadVoice(path.join(MARKETING_DIR, "config", "voice"), lang);
}

export function sensitive() {
  return sensitivityKeywords(allCfg());
}

/** A drafter that answers from a function (target) -> {options} | {skip} | null. */
export function scriptedDrafter(fn) {
  return { name: "scripted", calls: [], async draft(t, v, o) { this.calls.push(t.id); return fn(t, v, o); } };
}

/** Reviews that pass or fail by option text, and record what they saw. */
export function scriptedReviews(verdict = () => "pass", live = true) {
  return { name: "scripted", seen: [], async review(o) { this.seen.push(o.text); const v = verdict(o); return { status: v === "pass" ? "passed" : "failed", live, mode: live ? "live" : "mock", reviews: [{ reviewer: "a", verdict: v, live }, { reviewer: "b", verdict: v, live }] }; } };
}

export function testCtx(opts = {}) {
  return makeContext({
    allCfg: opts.allCfg ?? allCfg(),
    langs: opts.langs ?? { fr: langs().fr },
    store: opts.store ?? new MemoryStore(),
    ideasStore: opts.ideasStore ?? null,
    now: opts.now ?? NOW,
    mode: opts.mode ?? "dry-run",
    outDir: opts.outDir ?? tmpDir(),
    env: opts.env ?? {},
    drafterImpl: opts.drafterImpl,
    reviewsImpl: opts.reviewsImpl,
    http: opts.http,
    marketingDir: opts.marketingDir,
  });
}
