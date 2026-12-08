#!/usr/bin/env node
// Publisher and Guard CLI. Dry-run unless --live (live needs UPLOAD_POST_API_KEY; see README).
//
//   node publish/run.mjs enqueue <requests.json|->      add approved publish requests to the queue
//   node publish/run.mjs schedule [--day YYYY-MM-DD]     gate, cap, plan and schedule the queue
//   node publish/run.mjs sync                            poll Upload-Post for scheduled posts
//   node publish/run.mjs status                          queue, accounts, kill switch, today's caps
//   node publish/run.mjs kill on "<reason>" [--cancel-scheduled] | kill off
//   node publish/run.mjs pause <lang> <platform|*> "<reason>" | resume <lang> <platform>
//   node publish/run.mjs incident <takedown|copyright> <post_id> "<reason>"
//   node publish/run.mjs comments                        poll recent posts' comments (spike detector)
//   node publish/run.mjs profiles                        one Upload-Post profile per language + connect links
//   node publish/run.mjs serve                           the guard webhook server
//   node publish/run.mjs official <post_id>               (re)write a published post to the app as an official item
//   node publish/run.mjs prune

import fs from "node:fs";
import path from "node:path";
import { makeContext } from "./context.mjs";
import { dayInZone } from "./config.mjs";
import { enqueue, publishDay, syncStatus, prune, ensureProfiles, QUEUE, POSTS } from "./publisher.mjs";
import { loadAccounts, killState, setKill, pauseAccount, resumeAccount } from "./accounts.mjs";
import { killAll, scanComments, incident, raiseAlert } from "./guard.mjs";
import { recordOfficial, withdrawOfficial } from "./official.mjs";
import { capacity } from "./caps.mjs";
import { serve } from "./server.mjs";

export function parseArgs(argv) {
  const out = { _: [] };
  for (let i = 0; i < argv.length; i++) {
    const a = argv[i];
    if (a.startsWith("--")) {
      const k = a.slice(2);
      const next = argv[i + 1];
      if (next != null && !next.startsWith("--") && ["day"].includes(k)) { out[k] = next; i++; } else out[k] = true;
    } else out._.push(a);
  }
  return out;
}

function readJson(arg) {
  const text = arg === "-" ? fs.readFileSync(0, "utf8") : fs.readFileSync(path.resolve(arg), "utf8");
  return JSON.parse(text);
}

export async function main(argv, opts = {}) {
  const args = parseArgs(argv);
  const ctx = opts.ctx ?? makeContext({ mode: args.live ? "live" : "dry-run", log: (m) => console.error(m) });
  const [cmd, ...rest] = args._;
  const today = args.day ?? dayInZone(ctx.now, ctx.pcfg.schedule.timezone);
  switch (cmd) {
    case "enqueue": {
      const j = readJson(rest[0] ?? "-");
      return enqueue(ctx, Array.isArray(j) ? j : j.requests ?? [j]);
    }
    case "schedule": {
      const r = await publishDay(ctx, today);
      fs.mkdirSync(ctx.outDir, { recursive: true });
      fs.writeFileSync(path.join(ctx.outDir, `schedule-${today}.json`), JSON.stringify(r, null, 1) + "\n");
      return r;
    }
    case "sync": return syncStatus(ctx);
    case "status": {
      const queue = await ctx.store.all(QUEUE);
      const posts = await ctx.store.all(POSTS);
      const caps = {};
      for (const lang of Object.values(ctx.langs)) for (const p of Object.keys(ctx.pcfg.platforms)) caps[`${lang.lang}/${p}`] = await capacity(ctx, posts, lang, p, today);
      const count = (xs, k) => xs.reduce((a, x) => ({ ...a, [x[k]]: (a[x[k]] ?? 0) + 1 }), {});
      return { mode: ctx.mode, day: today, kill: await killState(ctx), queue: count(queue, "status"), posts: count(posts, "status"), accounts: (await loadAccounts(ctx)).accounts, caps };
    }
    case "kill": {
      if (rest[0] === "off") {
        const d = await setKill(ctx, false, rest[1] ?? null);
        await raiseAlert(ctx, { kind: "kill_switch", severity: "info", message: "kill switch off" });
        return d;
      }
      if (rest[0] === "on") return killAll(ctx, rest[1] ?? "owner", { cancelScheduled: !!args["cancel-scheduled"] });
      throw new Error("kill on|off");
    }
    case "pause": {
      const [lang, platform, reason = "owner"] = rest;
      const keys = await pauseAccount(ctx, lang, platform, reason);
      await raiseAlert(ctx, { kind: "paused", severity: "info", lang, platform, account: `${lang}/${platform}`, message: `paused by hand: ${reason}`, paused: keys });
      return { paused: keys };
    }
    case "resume": {
      const [lang, platform] = rest;
      const keys = await resumeAccount(ctx, lang, platform);
      await raiseAlert(ctx, { kind: "resumed", severity: "info", lang, platform, account: `${lang}/${platform}`, message: `resumed ${keys.join(", ") || "(was not paused)"}` });
      return { resumed: keys };
    }
    case "incident": {
      const [kind, postId, reason = "reported"] = rest;
      if (!["takedown", "copyright"].includes(kind)) throw new Error("incident takedown|copyright <post_id> <reason>");
      const post = await ctx.store.get(POSTS, postId);
      if (!post) throw new Error(`no post ${postId}`);
      if (kind === "takedown") post.status = "removed";
      post.incident = kind;
      if (kind === "takedown") await withdrawOfficial(ctx, post);
      await ctx.store.put(POSTS, post);
      return incident(ctx, { kind, lang: post.lang, platform: post.platform, post_id: post.id, message: `${kind}: ${reason}` });
    }
    case "official": {
      const post = await ctx.store.get(POSTS, rest[0]);
      if (!post) throw new Error(`no post ${rest[0]}`);
      if (post.status !== "published") throw new Error(`post ${post.id} is ${post.status}, not published`);
      const r = await recordOfficial(ctx, post);
      await ctx.store.put(POSTS, post);
      return r;
    }
    case "comments": return scanComments(ctx);
    case "profiles": return ensureProfiles(ctx);
    case "prune": return prune(ctx);
    case "serve": {
      const server = await serve(ctx);
      const a = server.address();
      console.error(`guard webhook on http://${a.address}:${a.port}${ctx.pcfg.guard.server.path} (${ctx.mode})`);
      return new Promise(() => {});
    }
    default:
      throw new Error(`unknown command ${cmd ?? ""}; see the header of publish/run.mjs`);
  }
}

if (import.meta.url === `file://${process.argv[1]}`) {
  main(process.argv.slice(2)).then((r) => { if (r !== undefined) console.log(JSON.stringify(r, null, 1)); }).catch((e) => { console.error(e.message); process.exit(1); });
}
