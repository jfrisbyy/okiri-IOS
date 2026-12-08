// Accounts (one per language and platform) and the guard's switches.
//   publisher/accounts  {accounts: {"<lang>/<platform>": {status, reason, since, alert}}}
//   guard/kill          {on, reason, at, by}   plus the env var named by publish.guard.kill_env
// An account is paused by the guard (takedown, copyright claim, expired login, comment spike) and
// resumed by the owner (`node publish/run.mjs resume <lang> <platform>`), or automatically when
// Upload-Post reports the login reconnected and the pause was for the login.

import { accountKey, platformsFor, profileFor, iso } from "./config.mjs";

const ACCOUNTS = "publisher/accounts";
const KILL = "guard/kill";
const LOGIN_REASONS = new Set(["reauth", "disconnected"]);

export async function loadAccounts(ctx) {
  return (await ctx.store.getDoc(ACCOUNTS)) ?? { accounts: {} };
}

export async function accountState(ctx, lang, platform) {
  const doc = await loadAccounts(ctx);
  return doc.accounts[accountKey(lang, platform)] ?? { status: "active" };
}

/** Pauses one account, or every platform of the language when platform is "*". Returns the keys paused. */
export async function pauseAccount(ctx, lang, platform, reason, alertId = null) {
  const doc = await loadAccounts(ctx);
  const plats = platform === "*" ? platformsFor(ctx.langs[lang] ?? { lang }) : [platform];
  // Instagram trial Reels share the Instagram login and standing.
  if (platform === "instagram") plats.push("instagram_trial");
  const keys = [];
  for (const p of new Set(plats)) {
    const k = accountKey(lang, p);
    const cur = doc.accounts[k];
    if (cur?.status === "paused") continue;
    doc.accounts[k] = { status: "paused", reason, since: iso(ctx.now), alert: alertId };
    keys.push(k);
  }
  await ctx.store.setDoc(ACCOUNTS, doc);
  return keys;
}

export async function resumeAccount(ctx, lang, platform, { onlyLogin = false } = {}) {
  const doc = await loadAccounts(ctx);
  const plats = platform === "instagram" ? ["instagram", "instagram_trial"] : [platform];
  const keys = [];
  for (const p of plats) {
    const k = accountKey(lang, p);
    const cur = doc.accounts[k];
    if (!cur || cur.status !== "paused") continue;
    if (onlyLogin && !LOGIN_REASONS.has(cur.reason)) continue;
    doc.accounts[k] = { status: "active", since: iso(ctx.now), resumed_from: cur.reason };
    keys.push(k);
  }
  await ctx.store.setDoc(ACCOUNTS, doc);
  return keys;
}

export async function killState(ctx) {
  const envOn = ctx.env[ctx.pcfg.guard.kill_env];
  if (envOn && !["0", "false", "off", ""].includes(String(envOn).toLowerCase())) return { on: true, reason: `env ${ctx.pcfg.guard.kill_env}`, source: "env" };
  const doc = await ctx.store.getDoc(KILL);
  return doc?.on ? { ...doc, source: "store" } : { on: false };
}

export async function setKill(ctx, on, reason = null, by = "owner") {
  const doc = { on: !!on, reason, at: iso(ctx.now), by };
  await ctx.store.setDoc(KILL, doc);
  return doc;
}

/** Profile username -> language code. */
export function langForProfile(ctx, profile) {
  for (const [code, lang] of Object.entries(ctx.langs)) if (profileFor(ctx.pcfg, lang) === profile) return code;
  return null;
}
