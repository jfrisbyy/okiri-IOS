// tts-proxy — see _shared/proxy.ts (handleTts): JWT, allow-lists, per-user rate limit, secret-held key.
import { handleTts } from "../_shared/proxy.ts";
import { proxyDeps } from "../_shared/proxy_runtime.ts";

Deno.serve((req) => handleTts(req, proxyDeps()));
