// llm-proxy — see _shared/proxy.ts (handleLlm): JWT, allow-lists, per-user rate limit, secret-held key.
import { handleLlm } from "../_shared/proxy.ts";
import { proxyDeps } from "../_shared/proxy_runtime.ts";

Deno.serve((req) => handleLlm(req, proxyDeps()));
