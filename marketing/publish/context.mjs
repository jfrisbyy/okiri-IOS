// One context object for the publisher, guard and analytics: config, languages, store, clock,
// mode, the Upload-Post client and the alert notifier.
//
// Storage: the shared async store interface of marketing/ideas/store.mjs (FileStore / MemoryStore),
// rooted at marketing/state in live mode (committed, so state survives ephemeral sessions) and at
// out/publish-dry-run/state in dry-run (gitignored, so mock posts never reach committed state).
// Store names (see contracts/publish.md):
//   publisher/queue (coll)  publisher/posts (coll)  publisher/published (log)  publisher/accounts (doc)
//   guard/kill (doc)  guard/alerts (log)  guard/deliveries (log)  guard/comments (log)
//   analytics/post_metrics (coll)  analytics/format_weekly (log)  analytics/winners (doc)
//   analytics/trial_capacity (doc)  analytics/best_times (doc)  analytics/promotion/<week> (doc)
//   analytics/funnel/<week> (doc, written later by the app's analytics)

import path from "node:path";
import { FileStore, MemoryStore } from "../ideas/store.mjs";
import { MARKETING_DIR, loadConfig, loadLanguages } from "./config.mjs";
import { UploadPostClient, DryRunTransport, LiveTransport, MockUploadPost } from "./uploadpost.mjs";
import { makeNotifier } from "./notify.mjs";

export function defaultStore(mode) {
  return new FileStore(mode === "live" ? path.join(MARKETING_DIR, "state") : path.join(MARKETING_DIR, "out", "publish-dry-run", "state"));
}

export function makeContext(opts = {}) {
  const mode = opts.mode ?? "dry-run";
  if (mode !== "dry-run" && mode !== "live") throw new Error(`bad mode ${mode}`);
  const cfg = opts.cfg ?? loadConfig();
  const env = opts.env ?? process.env;
  const nowFn = typeof opts.now === "function" ? opts.now : opts.now != null ? () => opts.now : () => Date.now();
  const store = opts.store ?? defaultStore(mode);
  let transport = opts.transport;
  if (!transport) transport = mode === "live" ? new LiveTransport(cfg.publish, env) : new DryRunTransport(new MockUploadPost({ now: nowFn }));
  if (mode === "dry-run" && transport.live) throw new Error("a live transport needs mode live");
  const outDir = opts.outDir ?? path.join(MARKETING_DIR, "out", mode === "live" ? "publish" : "publish-dry-run");
  const ctx = {
    cfg,
    pcfg: cfg.publish,
    acfg: cfg.analytics,
    langs: opts.langs ?? loadLanguages(),
    store,
    mode,
    env,
    get now() { return nowFn(); },
    client: new UploadPostClient(cfg.publish, transport),
    transport,
    outDir,
    log: opts.log ?? (() => {}),
  };
  ctx.notifier = opts.notifier ?? makeNotifier(ctx);
  return ctx;
}

export { MemoryStore };
