// kids — the Okiri Kids backend (docs/okiri-kids-v1-build.md §4; migration 0044). The routes are in handler.ts.
//
// Parents sign in as adults (a verified, non-anonymous session token: the same check as callerUserId). Devices pair
// with a short-lived code the parent creates and then send their own random token (X-Kids-Device). Only the service
// role reaches the `kids` schema, through the public.kids_* functions. No third-party API is called from here.
//
// Secrets: KIDS_PAIRING_KEY (HMAC key for pairing codes; falls back to the service-role key when unset),
// CLIP_POOL_CRON_SECRET (publish_pack only, via isScheduler).

import { handleKids, importPairingKey, json } from "./handler.ts";
import { PostgresKidsFamilyRepo } from "../_shared/kids_store_pg.ts";
import { adminClient, isScheduler, requireSecret } from "../_shared/runtime.ts";

const db = adminClient();
const repo = new PostgresKidsFamilyRepo(db);
let pairingKey: Promise<CryptoKey> | null = null;

function pairingSecret(): string {
  return Deno.env.get("KIDS_PAIRING_KEY")?.trim() || Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")?.trim() ||
    requireSecret("KIDS_PAIRING_KEY");
}

/** The JWT's `exp`, read after Auth has verified the token. */
function tokenExpiry(token: string): string | null {
  try {
    const payload = JSON.parse(atob(token.split(".")[1].replace(/-/g, "+").replace(/_/g, "/")));
    return typeof payload.exp === "number" ? new Date(payload.exp * 1000).toISOString() : null;
  } catch {
    return null;
  }
}

async function verifySession(token: string): Promise<{ userId: string; expiresAt: string } | null> {
  const { data, error } = await db.auth.getUser(token);
  if (error || !data?.user || data.user.is_anonymous) return null;
  const expiresAt = tokenExpiry(token);
  return expiresAt ? { userId: data.user.id, expiresAt } : null;
}

Deno.serve(async (req) => {
  try {
    pairingKey ??= importPairingKey(pairingSecret());
    return await handleKids(req, { repo, verifySession, pairingKey: await pairingKey, isTrusted: isScheduler, now: Date.now });
  } catch (error) {
    pairingKey = null;
    console.error(`kids failed: ${error instanceof Error ? error.message : String(error)}`);
    return json({ v: 1, error: "unavailable" }, 503);
  }
});
