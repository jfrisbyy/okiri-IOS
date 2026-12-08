// speak-recap — record, then recap: the phone's recording → the speech worker's batch captioning → words in the
// session contract (see _shared/speak_recap.ts). Secrets: OKIRI_SPEECH_URL, OKIRI_SPEECH_TOKEN.
import { proxyDeps } from "../_shared/proxy_runtime.ts";
import { handleSpeakRecap } from "../_shared/speak_recap.ts";

Deno.serve((req) => handleSpeakRecap(req, proxyDeps()));
