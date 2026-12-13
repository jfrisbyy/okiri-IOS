// gemini-live-token — mints a short-lived Gemini Live ephemeral token for a signed-in user.
// Disabled for the adult French release. Replaces the old function that returned the raw GEMINI_API_KEY to any holder of the public anon key.
// POST (empty body or { "model": "<allow-listed model>" }) → { token, model, expireTime, newSessionExpireTime }.
// The client opens the Live WebSocket with the token as its `access_token` (docs: ai.google.dev ephemeral tokens).
import { handleGeminiLiveToken } from "../_shared/proxy.ts";
import { withAiConsent } from "../_shared/ai_consent_runtime.ts";
import { proxyDeps } from "../_shared/proxy_runtime.ts";

Deno.serve((req) => handleGeminiLiveToken(req, withAiConsent(proxyDeps())));
