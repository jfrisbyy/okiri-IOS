// MZ-1: the entitlement derivation (docs/monetization-spec.md §7.2). Every case in the shared fixture
// fixtures/entitlements/cases_v1.json (also run through the SQL by backend/tools/pg-check/run_entitlements_check.sh
// and read by the iOS EntitlementResolverTests), plus the rules the fixture cannot show.

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { MONETIZATION_CONFIG } from "../_shared/config.ts";
import {
  allowancesFor, deriveEntitlement, ENTITLEMENT_PLANS, entitlementWire, planForProduct, rowIsLive,
} from "../_shared/entitlement_derive.ts";
import type { GrantRow, SubscriptionRow } from "../_shared/entitlement_derive.ts";
import { fixtureBytes, fixtureJson, IOS_FIXTURES_DIR } from "./support/fixtures.ts";

const NAME = "entitlements/cases_v1.json";

interface Case {
  name: string;
  grants: GrantRow[];
  subscriptions: SubscriptionRow[];
  expect: { tier: string; plan: string; status: string; source: string; expires_at: string | null };
}

function norm(iso: string | null): string | null {
  return iso === null ? null : new Date(iso).toISOString();
}

Deno.test("derive: every shared fixture case", () => {
  const doc = fixtureJson(NAME) as { v: number; now: string; liteStorefronts: string[]; cases: Case[] };
  assertEquals(doc.v, 1);
  assert(doc.cases.length >= 15, "the fixture covers the §13.1 list");
  for (const c of doc.cases) {
    const got = deriveEntitlement({ grants: c.grants, subscriptions: c.subscriptions }, new Date(doc.now), { liteStorefronts: doc.liteStorefronts });
    assertEquals(
      { tier: got.tier, plan: got.plan, status: got.status, source: got.source, expires_at: norm(got.expires_at) },
      { ...c.expect, expires_at: norm(c.expect.expires_at) },
      c.name,
    );
  }
});

Deno.test("derive: the iOS copy of the fixture is byte-identical", () => {
  assertEquals(fixtureBytes(NAME, IOS_FIXTURES_DIR), fixtureBytes(NAME));
});

Deno.test("derive: product ids map to plans; unknown grants nothing", () => {
  assertEquals(planForProduct("app.okiri.plus.annual"), "plus");
  assertEquals(planForProduct("app.okiri.plus.annual.p2"), "plus");
  assertEquals(planForProduct("app.okiri.max.monthly"), "max");
  assertEquals(planForProduct("app.okiri.family.annual"), "family");
  assertEquals(planForProduct("app.okiri.annual"), null);
});

Deno.test("derive: the ranking is the spec's (owner > beta > max > family > plus > lite > open_week > free)", () => {
  const r = MONETIZATION_CONFIG.planRank;
  const order = ["owner", "beta", "max", "family", "plus", "lite", "open_week", "free"];
  for (let i = 1; i < order.length; i++) assert(r[order[i - 1]] > r[order[i]], `${order[i - 1]} > ${order[i]}`);
  for (const p of ENTITLEMENT_PLANS) assert(p in r, `rank for ${p}`);
});

Deno.test("derive: a live row expires on its own clock; the wire reads it as free after", () => {
  const now = new Date("2026-12-10T12:00:00Z");
  const row = deriveEntitlement({ grants: [{ kind: "open_week", plan: "open_week", starts_at: "2026-12-05T00:00:00Z", ends_at: "2026-12-12T00:00:00Z" }], subscriptions: [] }, now);
  assert(rowIsLive(row, now));
  const later = new Date("2026-12-12T00:00:01Z");
  assert(!rowIsLive(row, later));
  const wire = entitlementWire(row, later);
  assertEquals([wire.tier, wire.plan, wire.status, wire.expiresAt], ["free", "free", "expired", null]);
  assertEquals(wire.allowances, allowancesFor("free"));
  assertEquals(entitlementWire(null, now).status, "none");
});

Deno.test("derive: allowances are numbers for every plan, free is all zero, never 'unlimited'", () => {
  for (const p of ENTITLEMENT_PLANS) {
    const a = allowancesFor(p);
    for (const [k, v] of Object.entries(a)) assert(typeof v === "number" && Number.isFinite(v), `${p}.${k}`);
  }
  assert(Object.values(allowancesFor("free")).every((v) => v === 0));
  assertEquals(allowancesFor("plus").voiceMinutes, 4);
  assertEquals(allowancesFor("max").voiceMinutes, 15);
  assert(!JSON.stringify(MONETIZATION_CONFIG.allowances).toLowerCase().includes("unlimited"));
});

Deno.test("derive: the language-neutral rule (one subscription covers every target language)", () => {
  // Nothing in a grant, a subscription or the derived row names a target language: the same row serves "fr" and "xx".
  const row = deriveEntitlement({ grants: [{ kind: "beta", plan: "beta", starts_at: "2026-12-01T00:00:00Z", ends_at: null }], subscriptions: [] }, new Date("2026-12-10T00:00:00Z"));
  for (const key of Object.keys(row)) assert(!/lang/i.test(key), key);
  for (const key of Object.keys(entitlementWire(row, new Date()))) assert(!/lang/i.test(key), key);
});
