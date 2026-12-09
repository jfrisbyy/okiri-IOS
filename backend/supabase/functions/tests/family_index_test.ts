import { deepStrictEqual as assertEquals } from "node:assert/strict";
import { familyNotConfigured, productionFamilyDeps } from "../family/index.ts";

Deno.test("the family endpoint fails closed until production stores are wired", async () => {
  assertEquals(productionFamilyDeps, null);
  const res = familyNotConfigured();
  assertEquals(res.status, 503);
  assertEquals(res.headers.get("cache-control"), "no-store");
  assertEquals(await res.json(), { v: 1, error: "family_not_configured", retryable: false });
});
