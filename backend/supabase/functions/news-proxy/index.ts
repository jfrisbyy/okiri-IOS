// news-proxy — see _shared/proxy.ts (handleNews): JWT, allow-lists, per-user rate limit, secret-held key.
import { handleNews } from "../_shared/proxy.ts";
import { proxyDeps } from "../_shared/proxy_runtime.ts";

Deno.serve((req) => handleNews(req, proxyDeps()));
