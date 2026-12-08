// The only way scouts reach the network. In dry-run (the default) every call is refused, so
// nothing leaves the machine by accident. Live calls are read-only GETs.

export class DryRunError extends Error {
  constructor(url) {
    super(`dry-run: refusing network call to ${url}`);
    this.name = "DryRunError";
  }
}

/**
 * @param {{mode: "dry-run"|"live", fetchImpl?: typeof fetch, timeoutMs?: number, env?: object}} opts
 */
export function makeHttp({ mode = "dry-run", fetchImpl = globalThis.fetch, timeoutMs = 15_000, env = process.env } = {}) {
  const calls = [];
  return {
    mode,
    calls,
    env,
    /** GET JSON. `tokenEnv` names an env var whose value, if set, is sent as a Bearer token. */
    async getJson(url, { params = {}, tokenEnv = null, headers = {} } = {}) {
      const u = new URL(url);
      for (const [k, v] of Object.entries(params)) if (v != null && v !== "") u.searchParams.set(k, String(v));
      calls.push(u.toString());
      if (mode !== "live") throw new DryRunError(u.toString());
      const h = { accept: "application/json", "user-agent": "okiri-marketing-scout/0.1", ...headers };
      // optional: sent only when the named env var is set (the service decides whether it needs it)
      if (tokenEnv && env[tokenEnv]) h.authorization = `Bearer ${env[tokenEnv]}`;
      const ctrl = new AbortController();
      const timer = setTimeout(() => ctrl.abort(), timeoutMs);
      try {
        const res = await fetchImpl(u, { method: "GET", headers: h, signal: ctrl.signal });
        if (!res.ok) throw new Error(`GET ${u.host}${u.pathname} -> ${res.status}`);
        return await res.json();
      } finally {
        clearTimeout(timer);
      }
    },
  };
}
