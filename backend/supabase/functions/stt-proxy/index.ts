// stt-proxy — see _shared/proxy.ts (handleStt): JWT, allow-lists, per-user rate limit, secret-held key.
import { handleStt } from "../_shared/proxy.ts";
import { proxyDeps } from "../_shared/proxy_runtime.ts";

Deno.serve((req) => handleStt(req, proxyDeps()));
