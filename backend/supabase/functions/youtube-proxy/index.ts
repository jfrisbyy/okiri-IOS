// youtube-proxy — see _shared/proxy.ts (handleYouTube): JWT, allow-lists, per-user rate limit, secret-held key.
import { handleYouTube } from "../_shared/proxy.ts";
import { proxyDeps } from "../_shared/proxy_runtime.ts";

Deno.serve((req) => handleYouTube(req, proxyDeps()));
