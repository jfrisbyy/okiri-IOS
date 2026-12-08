// MZ-4 (wave 4): the `entitlements` function's `get` and the beta's all-open grant (docs/monetization-spec.md §7.4, D6, AC2, AC7).

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { MONETIZATION_CONFIG } from "../_shared/config.ts";
import { betaAllOpen, handleEntitlements, parseEntitlementsRequest } from "../_shared/entitlements_api.ts";
import type { EntitlementsDeps } from "../_shared/entitlements_api.ts";
import { MemoryEntitlementStore } from "../_shared/store_memory.ts";

const USER = "11111111-2222-4333-8444-555555555555";
const OTHER = "99999999-2222-4333-8444-555555555555";
const NOW = new Date("2026-12-10T12:00:00Z");

function deps(over: Partial<EntitlementsDeps> = {}, secrets: Record<string, string> = {}, store = new MemoryEntitlementStore(() => NOW)) {
  const calls: string[] = [];
  const d: EntitlementsDeps = {
    userId: () => Promise.resolve(USER),
    now: () => NOW,
    secret: (n) => secrets[n],
    consume: (_u, service) => { calls.push(service); return Promise.resolve(true); },
    store,
    ...over,
  };
  return { d, store, calls };
}

function post(body: unknown = { v: 1, op: "get" }, method = "POST"): Request {
  return new Request("https://x.test/functions/v1/entitlements", {
    method, headers: { "content-type": "application/json" }, body: method === "POST" ? JSON.stringify(body) : undefined,
  });
}

Deno.test("entitlements: parse", () => {
  assertEquals(parseEntitlementsRequest({}), { ok: true, value: { op: "get" } });
  assertEquals(parseEntitlementsRequest({ v: 1, op: "get" }), { ok: true, value: { op: "get" } });
  assertEquals(parseEntitlementsRequest({ v: 2 }).ok, false);
  assertEquals(parseEntitlementsRequest({ op: "grantMePaid" }).ok, false);
  assertEquals(parseEntitlementsRequest([]).ok, false);
});

Deno.test("entitlements: signed-in only; method, size and JSON checks", async () => {
  const { d } = deps({ userId: () => Promise.resolve(null) });
  assertEquals((await handleEntitlements(post(), d)).status, 401);
  const ok = deps().d;
  assertEquals((await handleEntitlements(post(undefined, "GET"), ok)).status, 405);
  assertEquals((await handleEntitlements(new Request("https://x.test", { method: "OPTIONS" }), ok)).status, 204);
  const big = new Request("https://x.test", { method: "POST", body: "x".repeat(MONETIZATION_CONFIG.entitlements.maxBodyBytes + 1) });
  assertEquals((await handleEntitlements(big, ok)).status, 413);
  assertEquals((await handleEntitlements(new Request("https://x.test", { method: "POST", body: "{nope" }), ok)).status, 400);
});

Deno.test("entitlements: the beta grants everyone signed in, once, and the row reads beta", async () => {
  const { d, store, calls } = deps();
  const res = await handleEntitlements(post(), d);
  assertEquals(res.status, 200);
  const body = await res.json();
  assertEquals([body.v, body.tier, body.plan, body.status, body.expiresAt], [1, "paid", "beta", "active", null]);
  assertEquals(body.allowances, MONETIZATION_CONFIG.allowances.beta);
  assertEquals(calls, ["entitlements"]);
  assertEquals(store.grants.get(USER)?.length, 1);
  // A second get adds no second grant and does not recompute again (the row is already beta).
  await handleEntitlements(post(), d);
  assertEquals(store.grants.get(USER)?.length, 1);
  assertEquals(store.recomputed, [USER]);
  assertEquals(store.rows.has(OTHER), false, "only the caller's row is touched");
});

Deno.test("entitlements: the kill switch stops new beta grants; the derived row is read (and derived when missing)", async () => {
  assertEquals(betaAllOpen({ secret: () => undefined }), MONETIZATION_CONFIG.entitlements.betaAllOpen);
  assertEquals(betaAllOpen({ secret: () => "off" }), false);
  assertEquals(betaAllOpen({ secret: () => "on" }), true);
  const { d, store } = deps({}, { [MONETIZATION_CONFIG.entitlements.betaAllOpenSecret]: "off" });
  const body = await (await handleEntitlements(post(), d)).json();
  assertEquals([body.tier, body.plan, body.status], ["free", "free", "none"]);
  assertEquals(store.grants.get(USER), undefined, "no grant while the switch is off");
  assertEquals(store.recomputed, [USER], "a missing row is derived, never invented");
});

Deno.test("entitlements: AC7 — switching the beta off and ending the grants restores the real state", async () => {
  const store = new MemoryEntitlementStore(() => NOW);
  store.subscriptions.set(USER, [{
    original_transaction_id: "2000", product_id: "app.okiri.plus.annual", storefront: "FRA", expires_at: "2027-06-01T00:00:00Z",
    grace_expires_at: null, auto_renew: true, in_billing_retry: false, in_intro_offer: false, revoked_at: null, last_signed_at: "2026-12-01T00:00:00Z",
  }]);
  const on = deps({}, {}, store).d;
  assertEquals((await (await handleEntitlements(post(), on)).json()).plan, "beta");
  // The owner runs end_beta_grants(): the grant ends now, the row is recomputed.
  for (const g of store.grants.get(USER) ?? []) g.ends_at = new Date(NOW.getTime() - 1000).toISOString();
  await store.recompute(USER);
  const off = deps({}, { [MONETIZATION_CONFIG.entitlements.betaAllOpenSecret]: "off" }, store).d;
  const body = await (await handleEntitlements(post(), off)).json();
  assertEquals([body.tier, body.plan, body.status, body.storefront], ["paid", "plus", "active", "FRA"], "the real subscription, no data lost");
});

Deno.test("entitlements: an expired row is re-derived on get; an owner row is never downgraded to beta", async () => {
  const store = new MemoryEntitlementStore(() => NOW);
  store.grants.set(USER, [{ kind: "owner", plan: "owner", starts_at: "2026-11-01T00:00:00Z", ends_at: null }]);
  await store.recompute(USER);
  const { d } = deps({}, {}, store);
  const body = await (await handleEntitlements(post(), d)).json();
  assertEquals(body.plan, "owner");
  assertEquals(store.grants.get(USER)?.length, 1, "no beta grant for an owner");

  const s2 = new MemoryEntitlementStore(() => NOW);
  s2.rows.set(USER, { tier: "paid", plan: "open_week", status: "trial", source: "open_week", expires_at: "2026-12-09T00:00:00Z",
    will_renew: null, product_id: null, original_transaction_id: null, storefront: null, in_intro_offer: false });
  const off = deps({}, { [MONETIZATION_CONFIG.entitlements.betaAllOpenSecret]: "off" }, s2).d;
  const b2 = await (await handleEntitlements(post(), off)).json();
  assertEquals([b2.tier, b2.plan], ["free", "free"]);
  assertEquals(s2.recomputed, [USER]);
});

Deno.test("entitlements: rate limit, limiter failure and store failure never answer paid", async () => {
  const limited = deps({ consume: () => Promise.resolve(false) }).d;
  const r = await handleEntitlements(post(), limited);
  assertEquals(r.status, 429);
  assert(r.headers.get("retry-after"));
  assertEquals((await handleEntitlements(post(), deps({ consume: () => Promise.reject(new Error("x")) }).d)).status, 503);
  const broken = new MemoryEntitlementStore(() => NOW);
  broken.failing = true;
  const res = await handleEntitlements(post(), deps({}, {}, broken).d);
  assertEquals(res.status, 503);
  assert(!(await res.text()).includes("paid"));
  assertEquals(await broken.planOf(USER), "free", "planOf never grants on an error");
});

Deno.test("entitlements: sync and startOpenWeek are not live in wave 4", async () => {
  for (const op of ["sync", "startOpenWeek"]) {
    const res = await handleEntitlements(post({ v: 1, op }), deps().d);
    assertEquals(res.status, 501);
    assertEquals((await res.json()).error, "not_implemented");
  }
});

Deno.test("entitlements: the device contract (Tuning.swift) names this function and version", () => {
  const tuning = Deno.readTextFileSync(new URL("../../../../ios/Okiri/Services/Tuning.swift", import.meta.url));
  assert(tuning.includes(`static let entitlementsFunction: String = "entitlements"`));
  assert(tuning.includes(`static let entitlementsContractVersion: Int = ${MONETIZATION_CONFIG.entitlements.version}`));
});
