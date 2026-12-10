// kids — the Okiri Kids backend (docs/okiri-kids-v1-build.md §4; migration 0044). The routes are in handler.ts.
//
// Parents sign in as adults (a verified, non-anonymous session token: the same check as callerUserId). Devices pair
// with a short-lived code the parent creates and then send their own random token (X-Kids-Device). Only the service
// role reaches the `kids` schema, through the public.kids_* functions. No third-party API is called from here.
//
// Secrets: KIDS_PAIRING_KEY (HMAC key for pairing codes; falls back to the service-role key when unset),
// CLIP_POOL_CRON_SECRET (publish_pack only, via isScheduler). Weekly pack files are read from the private
// `kids-packs` bucket (migration 0045) with the service role; see backend/tools/kids/publish_kids_pack.ts.

import { handleKids, importPairingKey, json } from "./handler.ts";
import { KIDS_CONFIG } from "../_shared/config.ts";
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

/** A pack file from our own private bucket (migration 0045); nothing outside the project is read. */
async function readAsset(assetRef: string): Promise<{ bytes: ArrayBuffer; mediaType: string } | null> {
  if (!assetRef.startsWith(KIDS_CONFIG.packs.assetPrefix)) return null;
  const { data, error } = await db.storage.from(KIDS_CONFIG.packs.bucket).download(assetRef);
  if (error || !data) return null;
  if (data.size > KIDS_CONFIG.packs.maxBytes) return null;
  return { bytes: await data.arrayBuffer(), mediaType: data.type || "application/json" };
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
    return await handleKids(req, { repo, verifySession, pairingKey: await pairingKey, isTrusted: isScheduler, readAsset, now: Date.now });
  } catch (error) {
    pairingKey = null;
    console.error(`kids failed: ${error instanceof Error ? error.message : String(error)}`);
    return json({ v: 1, error: "unavailable" }, 503);
  }
});
