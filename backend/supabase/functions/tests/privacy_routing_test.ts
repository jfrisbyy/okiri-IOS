// The privacy policy in code (wave 5, privacy package; docs/legal/privacy-policy.md):
//   • every OpenRouter call path (the metered client used by web-search and the jobs, llm-proxy, its moderation
//     pass) carries the no-retention routing `provider: { data_collection: "deny" }`, with a config switch and a
//     run-time override, and a client can never set or weaken it;
//   • migration 0035: the cleanup jobs that existed but never ran are scheduled, every prune_/purge_ function in
//     any migration has a cron job, and the SQL retention defaults equal PRIVACY_CONFIG.retention.
// Messages are placeholder tokens, not learner text.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG, PRIVACY_CONFIG } from "../_shared/config.ts";
import { OpenRouterClient } from "../_shared/llm.ts";
import { MeteredLlm } from "../_shared/metered_llm.ts";
import { MemoryCaps } from "../_shared/originals_memory.ts";
import { openRouterProvider, withPrivacyRouting } from "../_shared/openrouter_privacy.ts";
import type { ProviderPreferences } from "../_shared/openrouter_privacy.ts";
import { handleLlm } from "../_shared/proxy.ts";
import type { ProxyDeps } from "../_shared/proxy.ts";
import { moderationSystemPrompt } from "../_shared/guardrails.ts";
import { budgetStub } from "./support/budget_stub.ts";

const DENY: ProviderPreferences = { data_collection: "deny" };
const none = () => undefined;

// MARK: The routing preferences

Deno.test("routing: the config denies data collection by default; ZDR is off unless asked for", () => {
  assertEquals(PRIVACY_CONFIG.openRouter.dataCollection, "deny");
  assertEquals(openRouterProvider(none), DENY);
  assertEquals(openRouterProvider(none, { dataCollection: "deny", zdr: true }), { data_collection: "deny", zdr: true });
  assertEquals(openRouterProvider(none, { dataCollection: "allow", zdr: false }), null, "nothing restricts: no provider field");
});

Deno.test("routing: the run-time override secrets switch it without a deploy; junk values keep the config", () => {
  const secrets = (m: Record<string, string>) => (n: string) => m[n];
  const dc = PRIVACY_CONFIG.overrideSecrets.dataCollection;
  const zdr = PRIVACY_CONFIG.overrideSecrets.zdr;
  assertEquals(openRouterProvider(secrets({ [dc]: "allow" })), null);
  assertEquals(openRouterProvider(secrets({ [dc]: " DENY " }), { dataCollection: "allow", zdr: false }), DENY);
  assertEquals(openRouterProvider(secrets({ [zdr]: "1" })), { data_collection: "deny", zdr: true });
  assertEquals(openRouterProvider(secrets({ [zdr]: "0" }), { dataCollection: "deny", zdr: true }), DENY);
  assertEquals(openRouterProvider(secrets({ [dc]: "maybe", [zdr]: "yes" })), DENY);
  assertEquals(openRouterProvider(() => { throw new Error("no env access"); }), DENY, "an unreadable secret keeps the config");
});

Deno.test("routing: withPrivacyRouting replaces whatever provider the body carried", () => {
  const out = withPrivacyRouting({ model: "m", provider: { data_collection: "allow", order: ["x"] } }, { data_collection: "deny" });
  assertEquals(out.provider, DENY);
  assertEquals(withPrivacyRouting({ model: "m", provider: { data_collection: "allow" } }, null), { model: "m" });
});

// MARK: The metered client (web-search, news, discover, lessons, rewrite, level versions)

function capture() {
  const bodies: Record<string, unknown>[] = [];
  const fetchFn = (_url: string, init?: RequestInit) => {
    bodies.push(JSON.parse(String(init?.body)));
    return Promise.resolve(new Response(JSON.stringify({ choices: [{ message: { content: "{}" } }], usage: { prompt_tokens: 1, completion_tokens: 1 } })));
  };
  return { bodies, fetchFn };
}

Deno.test("metered client: every task, search calls included, carries the routing; the default comes from the config", async () => {
  const c = capture();
  const llm = new MeteredLlm(new OpenRouterClient("k", "https://okiri.example.test", c.fetchFn), new MemoryCaps(), () => "2026-12-08");
  for (const task of ["rewrite", "piece", "story", "ideate", "judge", "classify"] as const) {
    await llm.complete({ task, system: "<s>", user: "<u>", json: true });
  }
  // The web-search source: a Perplexity search-model call with its search options.
  await llm.complete({ task: "research", system: "<s>", user: "<q>", search: { domains: ["example.test"], recency: "week", images: true } });
  assertEquals(c.bodies.length, 7);
  for (const b of c.bodies) assertEquals(b.provider, DENY, `task with model ${b.model}`);
  assertEquals(c.bodies[6].model, CONFIG.llm.researchModel);
  assertEquals(c.bodies[6].search_domain_filter, ["example.test"], "search options still pass through");
});

Deno.test("metered client: an explicit null (the switch off) sends no provider field", async () => {
  const c = capture();
  await new OpenRouterClient("k", "r", c.fetchFn, null).complete({ task: "rewrite", system: "<s>", user: "<u>" });
  assertEquals("provider" in c.bodies[0], false);
});

// MARK: llm-proxy and its moderation pass

function proxyHarness(secrets: Record<string, string> = {}) {
  const sent: Record<string, unknown>[] = [];
  const deps: ProxyDeps = {
    aiConsent: () => Promise.resolve(true),
    userId: () => Promise.resolve("user-1"),
    consume: () => Promise.resolve(true),
    secret: (n) => (n === "OPENROUTER_API_KEY" ? "sk-or-SECRET" : secrets[n]),
    fetch: ((_url: string, init: RequestInit) => {
      const body = JSON.parse(String(init.body));
      sent.push(body);
      const isModeration = body.messages?.[0]?.content === moderationSystemPrompt();
      const content = isModeration ? JSON.stringify({ input: "none", output: "none" }) : "<reply>";
      return Promise.resolve(new Response(JSON.stringify({ choices: [{ message: { content } }], usage: { cost: 0.00001 } }), { status: 200 }));
    }) as typeof fetch,
    now: () => new Date("2026-12-08T22:00:00Z"),
    ...budgetStub().deps,
  };
  return { deps, sent };
}

const proxyPost = (body: unknown) =>
  new Request("https://x/fn", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(body) });

const learnerRoute = { data_collection: "deny", zdr: true, only: ["openai"], allow_fallbacks: false };
const messages = [{ role: "system", content: "<surface prompt>" }, { role: "user", content: "<learner turn>" }];

Deno.test("llm-proxy: the completion carries the routing, and a client cannot set or weaken it", async () => {
  const h = proxyHarness();
  const res = await handleLlm(proxyPost({ model: CONFIG.proxy.llm.allowedModels[0], messages, provider: { data_collection: "allow" }, zdr: false }), h.deps);
  assertEquals(res.status, 200);
  assertEquals(h.sent.length, 1);
  assertEquals(h.sent[0].provider, learnerRoute);
  assertEquals("zdr" in h.sent[0], false, "a client field outside the allow-list is dropped");
});

Deno.test("llm-proxy: a guarded call's moderation pass is routed the same way", async () => {
  const h = proxyHarness();
  const res = await handleLlm(proxyPost({ model: CONFIG.proxy.llm.allowedModels[0], messages, guard: "coach" }), h.deps);
  assertEquals(res.status, 200);
  if (CONFIG.guardrails.moderation.enabled) {
    assertEquals(h.sent.length, 2, "the reply and its moderation call");
    assertEquals(h.sent[1].messages && (h.sent[1].messages as { content: string }[])[0].content, moderationSystemPrompt());
  }
  for (const b of h.sent) assertEquals(b.provider, learnerRoute);
});

Deno.test("llm-proxy: shared-job overrides cannot remove the learner routing restrictions", async () => {
  const h = proxyHarness({ [PRIVACY_CONFIG.overrideSecrets.zdr]: "0" });
  await handleLlm(proxyPost({ model: CONFIG.proxy.llm.allowedModels[0], messages, guard: "coach" }), h.deps);
  for (const b of h.sent) assertEquals(b.provider, learnerRoute);
  const off = proxyHarness({ [PRIVACY_CONFIG.overrideSecrets.dataCollection]: "allow" });
  await handleLlm(proxyPost({ model: CONFIG.proxy.llm.allowedModels[0], messages }), off.deps);
  assertEquals(off.sent[0].provider, learnerRoute);
});

Deno.test("withdrawal after the completion stops the follow-up moderation request and withholds the reply", async () => {
  const h = proxyHarness();
  h.deps.aiConsent = () => Promise.resolve(h.sent.length === 0);
  const res = await handleLlm(proxyPost({ model: "openai/gpt-4o-mini", messages, guard: "coach" }), h.deps);
  assertEquals(res.status, 403);
  assertEquals(h.sent.length, 1);
  assertEquals((await res.json()).error, "consent_required");
});

// MARK: Migration 0035: retention and the cleanup jobs

const MIGRATIONS = new URL("../../../migrations/", import.meta.url);

function migrations(): { name: string; text: string }[] {
  return [...Deno.readDirSync(MIGRATIONS)].filter((e) => e.isFile && e.name.endsWith(".sql") && !e.name.includes("OWNER_APPROVAL"))
    .map((e) => e.name).sort().map((name) => ({ name, text: Deno.readTextFileSync(new URL(name, MIGRATIONS)).replace(/--[^\n]*/g, "") }));
}

/** The command of every cron.schedule(name, schedule, command) call in a migration (any quoting). */
function cronCommands(sql: string): { name: string; command: string }[] {
  const out: { name: string; command: string }[] = [];
  const re = /cron\.schedule\(\s*'([^']+)'\s*,\s*'[^']+'\s*,\s*(\$([a-z_]*)\$([\s\S]*?)\$\3\$|'((?:[^']|'')*)')\s*\)/g;
  let m: RegExpExecArray | null;
  while ((m = re.exec(sql)) !== null) out.push({ name: m[1], command: m[4] ?? m[5] ?? "" });
  return out;
}

Deno.test("0035: every prune_/purge_ function in the migrations has a cron job that calls it", () => {
  const all = migrations();
  const functions = new Set<string>();
  for (const f of all) for (const m of f.text.matchAll(/create or replace function public\.((?:prune|purge)_[a-z_]+)\(/g)) functions.add(m[1]);
  const commands = all.flatMap((f) => cronCommands(f.text));
  assert(functions.has("prune_speak_transcribe") && functions.has("prune_proxy_usage") && functions.has("prune_account_deletions"));
  const unscheduled = [...functions].filter((fn) => !commands.some((c) => c.command.includes(`public.${fn}(`)));
  assertEquals(unscheduled, [], "a cleanup function nothing runs keeps data the policy says is cleared");
});

Deno.test("0035: the jobs and SQL defaults use PRIVACY_CONFIG.retention", () => {
  const sql = migrations().find((f) => f.name.startsWith("0035_"))?.text ?? "";
  assert(sql, "0035 exists");
  const r = PRIVACY_CONFIG.retention;
  const jobs = new Map(cronCommands(sql).map((c) => [c.name, c.command]));
  assertEquals(jobs.get("okiri-prune-speak-transcribe")?.trim(), `select public.prune_speak_transcribe(interval '${r.speakTranscribeHours} hours')`);
  assertEquals(jobs.get("okiri-prune-proxy-usage")?.trim(), `select public.prune_proxy_usage(interval '${r.proxyUsageDays} days')`);
  assertEquals(jobs.get("okiri-prune-account-deletions")?.trim(), `select public.prune_account_deletions(${r.accountDeletionsDays})`);
  assert(sql.includes(`prune_account_deletions(p_older_than_days integer default ${r.accountDeletionsDays})`), "the function default");
  assertEquals(jobs.get("okiri-prune-unplayable-reports")?.trim(), `select public.prune_unplayable_reports(${r.unplayableReportsDays})`);
  assert(sql.includes(`prune_unplayable_reports(p_older_than_days integer default ${r.unplayableReportsDays})`));
  assertEquals(r.unplayableReportsDays, CONFIG.availability.reportWindowDays, "a report is kept exactly as long as it counts");
  // Only closed audit rows go: an open one still holds the id the daily retry needs.
  assert(/status in \('done', 'failed'\)/.test(sql));
});
