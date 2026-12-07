// transcript-proxy — see _shared/proxy.ts (handleTranscript): JWT, allow-lists, per-user rate limit, secret-held key.
import { handleTranscript } from "../_shared/proxy.ts";
import { proxyDeps } from "../_shared/proxy_runtime.ts";

Deno.serve((req) => handleTranscript(req, proxyDeps()));
