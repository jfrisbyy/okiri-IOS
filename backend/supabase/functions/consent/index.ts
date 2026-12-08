// consent — a signed-in learner records or withdraws a consent (third-party AI; audio training, 18+), or
// reads them. The key proxies check the third-party AI consent (_shared/ai_consent.ts, App Store 5.1.2(i),
// docs/app-store-submission-kit.md §4.6).
import { handleConsent } from "../_shared/ai_consent.ts";
import { consentDeps } from "../_shared/app_store_runtime.ts";

Deno.serve((req) => handleConsent(req, consentDeps()));
