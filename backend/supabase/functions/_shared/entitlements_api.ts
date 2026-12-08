// entitlements_api.ts — the `entitlements` function (monetization MZ-4, docs/monetization-spec.md §7.4). Pure: the unit
// tests import it with a memory store; store_runtime.ts wires the database.
//
// POST /functions/v1/entitlements   (signed-in learners only; callerUserId refuses the anon key and anonymous users)
//   {"v": 1, "op": "get"}
//   → 200 {"v": 1, "tier", "plan", "status", "expiresAt", "willRenew", "inIntroOffer", "storefront", "allowances"}
//
// Wave 4 ships `get` and the beta's all-open grant: while MONETIZATION_CONFIG.entitlements.betaAllOpen is on (and the
// OKIRI_BETA_ALL_OPEN secret is not "off"), a `get` adds the learner's open-ended `beta` grant once
// (`ensure_beta_grant`, which recomputes). Otherwise `get` reads the derived row, recomputing first when there is none
// or its expiry has passed. `sync` and `startOpenWeek` (wave 5, MZ-2/MZ-4) answer 501 `not_implemented`.
//
// Every write goes through `recompute_user_entitlement`, the one writer of `user_entitlements` (AC2). On any database
// failure the function answers 503 and the app keeps its last row (offline rule, §6.2); it never answers "paid" on an
// error.

import { MONETIZATION_CONFIG } from "./config.ts";
import { entitlementWire, rowIsLive } from "./entitlement_derive.ts";
import type { EntitlementStore } from "./store_ports.ts";

export interface EntitlementsDeps {
  userId(req: Request): Promise<string | null>;
  now(): Date;
  secret(name: string): string | undefined;
  /** Per-user fixed-window counter (consume_proxy_allowance). Throws when the limiter fails. */
  consume(userId: string, service: string, windowStartIso: string, windowSeconds: number, cap: number): Promise<boolean>;
  store: EntitlementStore;
}

const CORS = {
  "access-control-allow-origin": "*",
  "access-control-allow-headers": "authorization, apikey, content-type, x-client-info",
  "access-control-allow-methods": "POST, OPTIONS",
};

function respond(body: unknown, status = 200, extra: Record<string, string> = {}): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", ...CORS, ...extra },
  });
}

/** Whether the beta's all-open grant is on (config, overridden by the OKIRI_BETA_ALL_OPEN secret). */
export function betaAllOpen(deps: Pick<EntitlementsDeps, "secret">): boolean {
  const c = MONETIZATION_CONFIG.entitlements;
  const flag = deps.secret(c.betaAllOpenSecret)?.trim().toLowerCase();
  if (flag === "off" || flag === "false" || flag === "0") return false;
  if (flag === "on" || flag === "true" || flag === "1") return true;
  return c.betaAllOpen;
}

export type EntitlementsRequest = { op: "get" } | { op: "sync" } | { op: "startOpenWeek" };

/** Validates a request body. An empty body is `get`. */
export function parseEntitlementsRequest(body: unknown): { ok: true; value: EntitlementsRequest } | { ok: false; error: string } {
  if (!body || typeof body !== "object" || Array.isArray(body)) return { ok: false, error: "body must be a JSON object" };
  const b = body as Record<string, unknown>;
  if (b.v !== undefined && b.v !== MONETIZATION_CONFIG.entitlements.version) return { ok: false, error: "unsupported version" };
  const op = b.op ?? "get";
  if (typeof op !== "string" || !MONETIZATION_CONFIG.entitlements.ops.includes(op)) return { ok: false, error: "bad op" };
  return { ok: true, value: { op } as EntitlementsRequest };
}

/** POST /functions/v1/entitlements. */
export async function handleEntitlements(req: Request, deps: EntitlementsDeps): Promise<Response> {
  const c = MONETIZATION_CONFIG.entitlements;
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: CORS });
  if (req.method !== "POST") return respond({ error: "method not allowed" }, 405);
  const declared = Number(req.headers.get("content-length") ?? 0);
  if (declared > c.maxBodyBytes) return respond({ error: "body too large" }, 413);
  let text: string;
  try {
    text = await req.text();
  } catch {
    return respond({ error: "body must be JSON" }, 400);
  }
  if (new TextEncoder().encode(text).length > c.maxBodyBytes) return respond({ error: "body too large" }, 413);
  let body: unknown;
  try {
    body = text.trim() === "" ? {} : JSON.parse(text);
  } catch {
    return respond({ error: "body must be JSON" }, 400);
  }
  const parsed = parseEntitlementsRequest(body);
  if (!parsed.ok) return respond({ error: parsed.error }, 400);

  const userId = await deps.userId(req);
  if (!userId) return respond({ error: "sign in required" }, 401);

  const now = deps.now();
  const windowStart = new Date(Math.floor(now.getTime() / 3_600_000) * 3_600_000).toISOString();
  try {
    if (!(await deps.consume(userId, "entitlements", windowStart, 3600, c.perUserHourly))) {
      return respond({ error: "rate limited" }, 429, { "retry-after": "3600" });
    }
  } catch (e) {
    console.error(`entitlements: limiter failed: ${e instanceof Error ? e.message : String(e)}`);
    return respond({ error: "entitlements unavailable" }, 503);
  }

  if (!c.liveOps.includes(parsed.value.op)) return respond({ error: "not_implemented", op: parsed.value.op }, 501);

  try {
    let row = await deps.store.read(userId);
    if (betaAllOpen(deps) && !(row !== null && rowIsLive(row, now) && (row.plan === "beta" || row.plan === "owner"))) {
      await deps.store.ensureBetaGrant(userId);
      row = await deps.store.read(userId);
    } else if (row === null || (row.tier === "paid" && !rowIsLive(row, now))) {
      // No row yet, or a row whose access end has passed (an open week or a grant ended): derive it afresh.
      await deps.store.recompute(userId);
      row = await deps.store.read(userId);
    }
    return respond(entitlementWire(row, now));
  } catch (e) {
    console.error(`entitlements: ${e instanceof Error ? e.message : String(e)}`);
    return respond({ error: "entitlements unavailable" }, 503);
  }
}
