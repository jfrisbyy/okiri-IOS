#!/usr/bin/env node
// Okiri daily phrase newsletter, one list per language.
//
//   node newsletter/cli.mjs build --lang fr [--day YYYY-MM-DD] [--include-unpublished]
//        → out/newsletter/<lang>/<day>.html, .txt, .json and the compliance checklist
//   node newsletter/cli.mjs send --lang fr [--day D] [--live]
//        dry run by default (writes the outbox, sends nothing); --live sends through the provider
//        in config newsletter.provider, once per list per day, only if the checklist passes
//
// Postal address: env var named in newsletter.postal_address_env (never in code).
import fs from "node:fs";
import path from "node:path";
import { baseUrl, loadConfig, loadLanguages, resolvePath, MARKETING_DIR } from "../site/lib/config.mjs";
import { loadPages } from "../site/lib/model.mjs";
import { FileStore, MemoryStore } from "../site/lib/store.mjs";
import { today } from "../site/lib/util.mjs";
import { buildIssue } from "./lib/issue.mjs";
import { renderHtml, renderText } from "./lib/template.mjs";
import { checklist } from "./lib/compliance.mjs";
import { makeProvider } from "./lib/provider.mjs";

function parse(argv) {
  const a = { _: [] };
  for (let i = 0; i < argv.length; i++) {
    if (argv[i].startsWith("--")) a[argv[i].slice(2)] = argv[i + 1] && !argv[i + 1].startsWith("--") ? argv[++i] : true;
    else a._.push(argv[i]);
  }
  return a;
}

/** Builds and checks one issue. Returns {issue, html, text, check, files} or {issue: null}. */
export async function prepare({ cfg, lang, day, pages, store, base, env = process.env, includeUnpublished = false, outDir }) {
  const issue = buildIssue({ cfg, lang, day, pages, base, includeUnpublished });
  if (!issue) return { issue: null };
  const provider = cfg.newsletter.providers[cfg.newsletter.provider];
  const postalAddress = env[cfg.newsletter.postal_address_env] ?? "";
  const html = renderHtml(issue, { cfg, provider, postalAddress });
  const text = renderText(issue, { cfg, provider, postalAddress });
  const sentToday = Boolean(await store.get("issues", issue.id));
  const check = checklist(issue, { html, text, cfg, provider, postalAddress, pages, sentToday });
  let files = null;
  if (outDir) {
    fs.mkdirSync(outDir, { recursive: true });
    files = { html: path.join(outDir, `${day}.html`), text: path.join(outDir, `${day}.txt`), json: path.join(outDir, `${day}.json`) };
    fs.writeFileSync(files.html, html);
    fs.writeFileSync(files.text, text);
    fs.writeFileSync(files.json, JSON.stringify({ issue, check }, null, 1));
  }
  return { issue, html, text, check, files };
}

export async function send({ cfg, prepared, store, live = false, env, fetchImpl, outbox, now = new Date() }) {
  const { issue, html, text, check } = prepared;
  if (!check.ok) return { sent: false, why: `checklist failed: ${check.items.filter((i) => i.required && !i.ok).map((i) => i.id).join(", ")}` };
  const provider = makeProvider(cfg.newsletter, { live, env, fetchImpl, outbox });
  const res = await provider.send(issue, { html, text });
  if (res.ok && live) await store.put("issues", { id: issue.id, lang: issue.lang, day: issue.day, subject: issue.subject, provider: res.provider, provider_id: res.provider_id, sent_at: now.toISOString(), pages: issue.pages });
  return { sent: res.ok, ...res };
}

export async function main(argv = process.argv.slice(2), { log = console.log, env = process.env } = {}) {
  const args = parse(argv);
  const cfg = loadConfig();
  const langs = loadLanguages(args["languages-dir"] ? path.resolve(args["languages-dir"]) : undefined);
  const lang = langs[args.lang];
  if (!lang) throw new Error("--lang <code> of an active language is required");
  const day = args.day ?? today();
  const live = Boolean(args.live);
  const store = live ? new FileStore(resolvePath(cfg.newsletter.state_dir)) : new MemoryStore();
  if (!live) for (const d of await new FileStore(resolvePath(cfg.newsletter.state_dir)).all("issues")) await store.put("issues", d);
  const pages = loadPages(resolvePath(cfg.site.pages_dir, lang.lang));
  const outDir = path.join(resolvePath(cfg.newsletter.out_dir), lang.lang);
  const prepared = await prepare({ cfg, lang, day, pages, store, base: baseUrl(cfg.site, { env }), env, includeUnpublished: Boolean(args["include-unpublished"]), outDir });
  if (!prepared.issue) { log(`${lang.lang} ${day}: no published page to build an issue from`); return 1; }
  log(`${prepared.issue.id}: "${prepared.issue.subject}" → ${path.relative(MARKETING_DIR, prepared.files.html)}`);
  for (const i of prepared.check.items) log(`  ${i.ok ? "✓" : i.required ? "✗" : "!"} ${i.label}${i.detail ? ` (${i.detail})` : ""}`);
  if (args._[0] === "send") {
    const r = await send({ cfg, prepared, store, live, env, outbox: path.join(outDir, "outbox") });
    log(r.sent ? `sent via ${r.provider}${r.dry_run ? " (dry run: written to the outbox, nothing sent)" : ""}` : `not sent: ${r.why ?? r.status}`);
    return r.sent ? 0 : 1;
  }
  return prepared.check.ok ? 0 : 1;
}

if (import.meta.url === `file://${process.argv[1]}`) {
  main().then((c) => process.exit(c ?? 0), (e) => { console.error(`error: ${e.message}`); process.exit(2); });
}
