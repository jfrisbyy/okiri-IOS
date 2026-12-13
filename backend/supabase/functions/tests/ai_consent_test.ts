// The third-party AI consent (AS-2): the proxies' gate, the consent function, and the hook in handleLlm/handleStt.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { APP_STORE_CONFIG } from "../_shared/config.ts";
import { aiConsentGate, handleConsent, hasLiveConsent, parseConsentRequest } from "../_shared/ai_consent.ts";
import type { ConsentDeps, ConsentRow } from "../_shared/ai_consent.ts";
import { handleLlm, handleStt } from "../_shared/proxy.ts";
import type { ProxyDeps } from "../_shared/proxy.ts";

const USER = "11111111-2222-4333-8444-555555555555";

function req(headers: Record<string, string> = {}): Request {
  return new Request("https://x.test/functions/v1/llm-proxy", { method: "POST", headers });
}

Deno.test("gate: missing wiring and lookup errors fail closed, including with the old bypass flag", async () => {
  const off = { secret: (n: string) => n === "AI_CONSENT_ENFORCE" ? "off" : undefined };
  assertEquals((await aiConsentGate(off, USER, req()))?.status, 503);
  const denied = { ...off, aiConsent: () => Promise.resolve(false) };
  assertEquals((await aiConsentGate(denied, USER, req()))?.status, 403);
  const broken = { ...off, aiConsent: () => Promise.reject(new Error("db down")) };
  assertEquals((await aiConsentGate(broken, USER, req()))?.status, 503);
});

Deno.test("gate: a v1 receipt cannot authorize a request under the named-processor terms", async () => {
  const old = { secret: () => undefined, aiConsent: (user: string, min: number) => Promise.resolve(user === USER && min <= 1) };
  const refused = await aiConsentGate(old, USER, req());
  assertEquals(refused?.status, 403);
  assertEquals(await refused?.json(), { error: "consent_required", kind: "third_party_ai", version: 2 });
});

/** Minimal proxy deps: the consent refusal comes before validation-free costs, so nothing else is reached. */
function proxyDeps(consent: boolean | undefined, log: string[]): ProxyDeps & { aiConsent?: (u: string, m: number) => Promise<boolean> } {
  const deps: ProxyDeps & { aiConsent?: (u: string, m: number) => Promise<boolean> } = {
    userId: () => Promise.resolve(USER),
    consume: () => { log.push("limit"); return Promise.resolve(false); },
    secret: () => undefined,
    fetch: () => { log.push("upstream"); return Promise.reject(new Error("no network in tests")); },
    now: () => new Date("2026-12-08T12:00:00Z"),
  };
  if (consent !== undefined) deps.aiConsent = () => Promise.resolve(consent);
  return deps;
}

function llmRequest(body: Record<string, unknown>, headers: Record<string, string> = {}): Request {
  return new Request("https://x.test/functions/v1/llm-proxy", {
    method: "POST", headers: { "content-type": "application/json", authorization: "Bearer t", ...headers }, body: JSON.stringify(body),
  });
}

Deno.test("hook: handleLlm refuses a guarded call without consent before any allowance or upstream call", async () => {
  const body = { model: "openai/gpt-4o-mini", messages: [{ role: "user", content: "Bonjour" }], guard: "coach" };
  const log: string[] = [];
  const res = await handleLlm(llmRequest(body), proxyDeps(false, log));
  assertEquals(res.status, 403);
  assertEquals((await res.json()).error, "consent_required");
  assertEquals(log, [], "no allowance counted, nothing sent upstream");
  // With consent, the call goes on to the rate limiter (the fake one refuses: 429).
  const log2: string[] = [];
  assertEquals((await handleLlm(llmRequest(body), proxyDeps(true, log2))).status, 429);
  assertEquals(log2, ["limit"]);
  // Arbitrary client text cannot establish public provenance by omitting the marker.
  const plain = { model: "openai/gpt-4o-mini", messages: [{ role: "user", content: "translate" }] };
  assertEquals((await handleLlm(llmRequest(plain), proxyDeps(false, []))).status, 403);
  // The header marks a learner-content call (journal recap, typed answers).
  const marked = await handleLlm(llmRequest(plain, { [APP_STORE_CONFIG.aiConsent.learnerContentHeader]: "1" }), proxyDeps(false, []));
  assertEquals(marked.status, 403);
});

Deno.test("hook: handleStt always needs consent (a recording is the learner's voice)", async () => {
  const form = new FormData();
  form.append("file", new Blob([new Uint8Array([1, 2, 3])], { type: "audio/m4a" }), "a.m4a");
  const sttReq = () => new Request("https://x.test/functions/v1/stt-proxy", { method: "POST", headers: { authorization: "Bearer t" }, body: form });
  const log: string[] = [];
  assertEquals((await handleStt(sttReq(), proxyDeps(false, log))).status, 403);
  assertEquals(log, []);
  assertEquals((await handleStt(sttReq(), proxyDeps(undefined, []))).status, 503, "unwired STT must refuse before reading the recording");
});

function consentDeps(rows: ConsentRow[], log: string[], user: string | null = USER): ConsentDeps {
  return {
    userId: () => Promise.resolve(user),
    now: () => new Date("2026-12-08T12:00:00Z"),
    consume: () => Promise.resolve(true),
    listConsents: () => Promise.resolve(rows),
    grantConsent: (_u, kind, version) => {
      log.push(`grant:${kind}:${version}`);
      rows.push({ kind, version, granted_at: "2026-12-08T12:00:00Z", withdrawn_at: null });
      return Promise.resolve();
    },
    withdrawConsent: (_u, kind) => {
      log.push(`withdraw:${kind}`);
      for (const r of rows) if (r.kind === kind) r.withdrawn_at = "2026-12-08T13:00:00Z";
      return Promise.resolve();
    },
  };
}

function consentReq(body: unknown): Request {
  return new Request("https://x.test/functions/v1/consent", { method: "POST", headers: { authorization: "Bearer t" }, body: JSON.stringify(body) });
}

Deno.test("consent function: grant, status, withdraw; training needs the 18+ box; 401 without a session", async () => {
  const rows: ConsentRow[] = [];
  const log: string[] = [];
  const obsolete = await handleConsent(consentReq({ v: 1, action: "grant", kind: "third_party_ai", version: 1 }), consentDeps(rows, log));
  assertEquals(obsolete.status, 400);
  assertEquals(log, []);
  const granted = await handleConsent(consentReq({ v: 1, action: "grant", kind: "third_party_ai", version: 2 }), consentDeps(rows, log));
  assertEquals(granted.status, 200);
  const body = await granted.json();
  assertEquals(body.consents, [{ kind: "third_party_ai", version: 2, grantedAt: "2026-12-08T12:00:00Z", withdrawnAt: null }]);
  assertEquals(body.currentVersion, APP_STORE_CONFIG.aiConsent.currentVersion);
  assert(hasLiveConsent(rows, "third_party_ai", 1));

  const training = await handleConsent(consentReq({ action: "grant", kind: "audio_training", version: 1 }), consentDeps(rows, log));
  assertEquals(training.status, 400);
  assertEquals((await training.json()).error, "adults only");

  await handleConsent(consentReq({ action: "withdraw", kind: "third_party_ai" }), consentDeps(rows, log));
  assert(!hasLiveConsent(rows, "third_party_ai", 1));
  assertEquals(log, ["grant:third_party_ai:2", "withdraw:third_party_ai"]);

  assertEquals((await handleConsent(consentReq({ action: "status" }), consentDeps([], [], null))).status, 401);
  assertEquals((await handleConsent(new Request("https://x.test", { method: "GET" }), consentDeps([], []))).status, 405);
});

Deno.test("consent requests: versions and kinds are validated", () => {
  assertEquals(parseConsentRequest({}), { ok: true, value: { action: "status" } });
  assertEquals(parseConsentRequest({ action: "grant", kind: "third_party_ai", version: 0 }).ok, false);
  assertEquals(parseConsentRequest({ action: "grant", kind: "third_party_ai", version: APP_STORE_CONFIG.aiConsent.currentVersion + 1 }).ok, false);
  assertEquals(parseConsentRequest({ action: "grant", kind: "marketing_email", version: 1 }).ok, false);
  assertEquals(parseConsentRequest({ action: "grant", kind: "audio_training", version: 1, adult: true }).ok, true);
  assertEquals(parseConsentRequest({ v: 2 }).ok, false);
  assertEquals(parseConsentRequest([]).ok, false);
  assertEquals(hasLiveConsent([{ kind: "third_party_ai", version: 1, granted_at: "x", withdrawn_at: null }], "third_party_ai", 2), false);
});

Deno.test("training is unavailable at launch, even with an adult declaration, but old grants can still be withdrawn", async () => {
  const rows: ConsentRow[] = [{ kind: "audio_training", version: 1, granted_at: "2026-12-01T00:00:00Z", withdrawn_at: null }];
  const log: string[] = [];
  const deps = consentDeps(rows, log);
  assertEquals(APP_STORE_CONFIG.aiConsent.trainingOffered, false);
  const denied = await handleConsent(consentReq({ action: "grant", kind: "audio_training", version: 1, adult: true }), deps);
  assertEquals(denied.status, 403);
  assertEquals(log, []);
  assertEquals((await handleConsent(consentReq({ action: "withdraw", kind: "audio_training" }), deps)).status, 200);
  assertEquals(log, ["withdraw:audio_training"]);
  assert(!hasLiveConsent(rows, "audio_training", 1));
});

Deno.test("device and server agree on the consent version, the learner-content header and the function names", () => {
  const tuning = Deno.readTextFileSync(new URL("../../../../ios/Okiri/Services/Tuning.swift", import.meta.url));
  const swiftInt = (name: string) => Number(new RegExp(`static let ${name}: Int = ([\\d_]+)`).exec(tuning)?.[1]?.replace(/_/g, ""));
  const swiftString = (name: string) => new RegExp(`static let ${name}: String = "([^"]+)"`).exec(tuning)?.[1];
  assertEquals(swiftInt("aiConsentVersion"), APP_STORE_CONFIG.aiConsent.currentVersion);
  assertEquals(/static let aiTrainingConsentOffered: Bool = (true|false)/.exec(tuning)?.[1], String(APP_STORE_CONFIG.aiConsent.trainingOffered));
  assertEquals(swiftString("aiConsentLearnerContentHeader"), APP_STORE_CONFIG.aiConsent.learnerContentHeader);
  assertEquals(swiftInt("deleteAccountFinishingDays"), APP_STORE_CONFIG.deletion.finishingWithinDays);
  assertEquals(swiftInt("aiReportMaxMessageChars"), APP_STORE_CONFIG.aiReports.maxMessageChars);
  for (const [name, dir] of [["aiConsentFunction", "consent"], ["aiReportFunction", "ai-report"],
    ["deleteAccountFunction", "delete-account"], ["deleteInstallDataFunction", "delete-install-data"]]) {
    assertEquals(swiftString(name), dir, `${name} names the ${dir} function`);
  }
});


Deno.test("consent: withdrawal can still stop future requests when the status and grant quota is full", async () => {
  const rows = [{ kind: "third_party_ai", version: 2, granted_at: "2026-12-01T00:00:00Z", withdrawn_at: null }];
  const deps = { ...consentDeps(rows, []), consume: () => Promise.resolve(false) };
  assertEquals((await handleConsent(consentReq({ action: "status" }), deps)).status, 429);
  assertEquals((await handleConsent(consentReq({ action: "withdraw", kind: "third_party_ai" }), deps)).status, 200);
  assert(!hasLiveConsent(rows, "third_party_ai", 2));
});


Deno.test("a mismatched account assertion cannot authorize a different learner's request", async () => {
  const log: string[] = [];
  const body = { model: "openai/gpt-4o-mini", messages: [{ role: "user", content: "private" }], guard: "coach" };
  const result = await handleLlm(llmRequest(body, { "x-okiri-account": "different" }), proxyDeps(true, log));
  assertEquals(result.status, 403);
  assertEquals(log, []);
});
