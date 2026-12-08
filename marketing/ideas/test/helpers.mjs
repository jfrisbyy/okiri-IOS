// Test helpers: a context on the real pipeline config, French (languages/fr.json) plus a fixture
// Spanish config, an in-memory store, the mock LLM, and dry-run HTTP (any network call throws).
import fs from "node:fs";
import path from "node:path";
import os from "node:os";
import { fileURLToPath } from "node:url";
import { MARKETING_DIR, loadPipelineConfig } from "../config.mjs";
import { MemoryStore } from "../store.mjs";
import { makeContext } from "../pipeline.mjs";

export const HERE = path.dirname(fileURLToPath(import.meta.url));
export const FIXTURES = path.join(HERE, "fixtures");

export function cfg(overrides = {}) {
  const c = structuredClone(loadPipelineConfig());
  return deepMerge(c, overrides);
}

function deepMerge(a, b) {
  for (const [k, v] of Object.entries(b)) {
    if (v && typeof v === "object" && !Array.isArray(v) && a[k] && typeof a[k] === "object") deepMerge(a[k], v);
    else a[k] = v;
  }
  return a;
}

export function langs() {
  return {
    fr: JSON.parse(fs.readFileSync(path.join(MARKETING_DIR, "languages", "fr.json"), "utf8")),
    es: JSON.parse(fs.readFileSync(path.join(FIXTURES, "languages", "es.json"), "utf8")),
  };
}

export const NOW = Date.parse("2026-12-08T18:00:00Z");

export function testCtx(opts = {}) {
  const c = opts.cfg ?? cfg(opts.cfgOverrides ?? {});
  return makeContext({
    cfg: c,
    langs: opts.langs ?? langs(),
    store: opts.store ?? new MemoryStore(),
    now: opts.now ?? NOW,
    mode: opts.mode ?? "dry-run",
    llmImpl: opts.llmImpl,
    http: opts.http,
    outDir: opts.outDir ?? tmpDir("out"),
    contentDir: opts.contentDir,
    env: opts.env ?? {},
    ...(opts.extra ?? {}),
  });
}

export function tmpDir(name) {
  return fs.mkdtempSync(path.join(os.tmpdir(), `okiri-ideas-${name}-`));
}

/** A fixture config whose scout files point at test fixtures (frequency, calendar). */
export function fixtureScoutCfg() {
  return cfg({
    scouts: {
      frequency: { file: path.join(FIXTURES, "data", "frequency", "{lang}.json") },
      calendar: { file: path.join(FIXTURES, "data", "calendar", "{lang}.json") },
    },
  });
}
