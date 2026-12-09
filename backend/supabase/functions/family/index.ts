// Family V1 entry point. Fails closed until the production stores exist.
//
// `handleFamily` (handler.ts) runs against injected Main, Kids and adult-auth
// ports. No production adapter exists yet: there are no family tables, no Kids
// project connection, and no Kids consent grant writer (see README.md and
// docs/okiri-kids-spec.md §6.4, owner decision K1). Until session-6 Kids work
// wires real adapters, every request gets a non-retryable 503 so nothing can
// provision a child, link a device or read a summary against a stand-in store.
// The handler and its synthetic-store tests (tests/family_*_test.ts,
// tests/kids_revocation_test.ts, tools/family-local-check) stay the contract.
import type { FamilyHandlerDeps } from "./handler.ts";

/** The production ports. Null until the Main and Kids stores are wired. */
export const productionFamilyDeps: FamilyHandlerDeps | null = null;

export function familyNotConfigured(): Response {
  return Response.json({ v: 1, error: "family_not_configured", retryable: false }, {
    status: 503,
    headers: { "cache-control": "no-store" },
  });
}

if (import.meta.main) {
  Deno.serve(async (req) => {
    if (!productionFamilyDeps) return familyNotConfigured();
    const { handleFamily } = await import("./handler.ts");
    return handleFamily(req, productionFamilyDeps);
  });
}
