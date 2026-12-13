// tts-proxy — see _shared/proxy.ts (handleTts): JWT, allow-lists, per-user rate limit, secret-held key.
// Wave 5 (task #41): a body with `tier` is routed text-to-speech with the shared audio cache (_shared/tts_routing.ts);
// a body without it is the legacy request, handled exactly as before.
import { withAiConsent } from "../_shared/ai_consent_runtime.ts";
import { handleTtsRouted } from "../_shared/tts_routing.ts";
import { ttsRoutingDeps } from "../_shared/tts_routing_runtime.ts";

Deno.serve((req) => handleTtsRouted(req, withAiConsent(ttsRoutingDeps())));
