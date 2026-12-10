// Family V1 entry point (s08's family handler over the Kids tables of migration 0044).
//
// `handleFamily` (handler.ts) runs against the Main and Kids ports. With owner decision K1 provisionally "Kids-only
// schemas in the main project" (docs/okiri-kids-v1-build.md), both ports are the Postgres Kids family repo
// (`_shared/kids_store_pg.ts`), and the adult is the caller's verified Supabase account. Not deployed until the
// owner says so; 0044 must be applied first. The synthetic-store tests (tests/family_*_test.ts,
// tests/kids_revocation_test.ts, tools/family-local-check) remain the contract.
import { handleFamily } from "./handler.ts";
import { postgresFamilyDeps } from "../_shared/kids_store_pg.ts";
import { adminClient, callerUserId } from "../_shared/runtime.ts";

/** A non-retryable 503 for a deployment that cannot reach its stores (kept for callers and tests). */
export function familyNotConfigured(): Response {
  return Response.json({ v: 1, error: "family_not_configured", retryable: false }, {
    status: 503,
    headers: { "cache-control": "no-store" },
  });
}

if (import.meta.main) {
  Deno.serve((req) => {
    let deps;
    try {
      const db = adminClient();
      deps = postgresFamilyDeps(db, (r) => callerUserId(r, db));
    } catch {
      return familyNotConfigured();
    }
    return handleFamily(req, deps);
  });
}
