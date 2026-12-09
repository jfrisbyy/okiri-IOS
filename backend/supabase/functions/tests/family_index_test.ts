import { deepStrictEqual as assertEquals } from "node:assert/strict";
import { familyNotConfigured } from "../family/index.ts";

// The endpoint is wired to the Kids Postgres stores (0044); a deployment that cannot build them fails closed.
Deno.test("the family endpoint fails closed when its stores cannot be reached", async () => {
  const res = familyNotConfigured();
  assertEquals(res.status, 503);
  assertEquals(res.headers.get("cache-control"), "no-store");
  assertEquals(await res.json(), { v: 1, error: "family_not_configured", retryable: false });
});
