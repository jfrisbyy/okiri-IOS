// Test helpers: the real pipeline config, French (languages/fr.json) plus a fixture Spanish config,
// an in-memory store, the dry-run transport over the mock Upload-Post API (no network), a movable
// clock and a notifier that keeps alerts in memory.
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { MARKETING_DIR, loadConfig } from "../config.mjs";
import { makeContext, MemoryStore } from "../context.mjs";
import { DryRunTransport, MockUploadPost } from "../uploadpost.mjs";

export const HERE = path.dirname(fileURLToPath(import.meta.url));

export function langs() {
  return {
    fr: JSON.parse(fs.readFileSync(path.join(MARKETING_DIR, "languages", "fr.json"), "utf8")),
    es: JSON.parse(fs.readFileSync(path.join(HERE, "fixtures", "languages", "es.json"), "utf8")),
  };
}

export function deepMerge(a, b) {
  for (const [k, v] of Object.entries(b)) {
    if (v && typeof v === "object" && !Array.isArray(v) && a[k] && typeof a[k] === "object") deepMerge(a[k], v);
    else a[k] = v;
  }
  return a;
}

// 2026-12-09 06:00 New York: before the posting window opens.
export const T0 = Date.parse("2026-12-09T11:00:00Z");
export const DAY = "2026-12-09";

export function testCtx(opts = {}) {
  const clock = { t: opts.t ?? T0 };
  const cfg = structuredClone(loadConfig());
  if (opts.cfg) deepMerge(cfg, opts.cfg);
  const mock = new MockUploadPost({ now: () => clock.t });
  const transport = new DryRunTransport(mock);
  const alerts = [];
  const ctx = makeContext({
    cfg, langs: opts.langs ?? langs(), store: opts.store ?? new MemoryStore(), mode: opts.mode ?? "dry-run",
    now: () => clock.t, env: opts.env ?? {}, transport, outDir: tmpDir("out"),
    notifier: { async send(a) { alerts.push(a); } },
  });
  ctx.reportsDir = tmpDir("reports");
  return { ctx, clock, mock, transport, alerts };
}

export function tmpDir(name) {
  return fs.mkdtempSync(path.join(os.tmpdir(), `okiri-publish-${name}-`));
}

let seq = 0;
/** A publish request with English placeholder captions (no target-language text). */
export function req(over = {}) {
  seq++;
  const platform = over.platform ?? "tiktok";
  const format = over.format ?? (platform === "pinterest" ? "pin" : "video");
  const photos = format === "video" ? undefined : ["https://media.example.invalid/s1.jpg", "https://media.example.invalid/s2.jpg"];
  return {
    id: over.id ?? `rq${seq}`,
    item_id: over.item_id ?? `item${seq}`,
    lang: "fr",
    platform,
    format,
    type: "phrase",
    idea_id: `idea${seq}`,
    variant_id: null,
    item: `content/fr/04-phrase/script.json`,
    report: { status: "pass", publishable: true, owner_review_required: false, promotable: true, rights_tier: "original", mode: "live" },
    approved_by: "owner",
    media: format === "video" ? { video: "https://media.example.invalid/v.mp4" } : { photos },
    caption: { title: "Placeholder title", text: "Placeholder caption for tests", hashtags: ["okiri"], link: platform === "pinterest" ? "https://okiri.app/go/test" : undefined, alt: platform === "pinterest" ? "placeholder alt" : undefined },
    music: "original",
    duration_s: 28,
    ...over,
  };
}
