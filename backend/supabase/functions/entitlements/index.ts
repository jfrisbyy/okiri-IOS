// entitlements — a signed-in learner's entitlement (monetization MZ-4, docs/monetization-spec.md §7.4). Wave 4: `get`
// and the beta's all-open grant; `sync` and `startOpenWeek` land in wave 5. The handler is _shared/entitlements_api.ts.
import { handleEntitlements } from "../_shared/entitlements_api.ts";
import { entitlementsDeps } from "../_shared/store_runtime.ts";

Deno.serve((req) => handleEntitlements(req, entitlementsDeps()));
