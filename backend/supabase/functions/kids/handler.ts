// kids/handler.ts — the Okiri Kids backend request handler (docs/okiri-kids-v1-build.md §4), testable with an
// in-memory repo. index.ts wires the Postgres repo and the real session check.
//
// POST /functions/v1/kids, JSON body {"v": 1, "action": "...", ...}. Never calls a third-party API.
//
// Parent actions (Authorization: Bearer <a signed-in adult's session token>):
//   list_profiles                                  → {familyId, timeZone, profiles: [{id, nickname, avatar, band, language}]}
//   create_profile {profileId?, nickname, avatar, band, language, noticeVersion}
//                                                  → {profile}  (s08 provisionChild; the parent's notice acceptance is
//                                                     recorded first as a consent receipt, owner decision K3)
//   update_profile {profileId, nickname?, avatar?, band?, language?}
//   delete_profile {profileId}                     → {status: "deleted" | "finishing"}  (s08 withdrawKidsConsent)
//   get_controls {profileId}                       → {snapshot, authorityVersion}  (s09 KidsParentControlsService)
//   set_controls {profileId, expectedVersion, authorityVersion, changes}
//   get_summary {profileId}                        → {summary}  (the one KidsParentProgressSummary contract)
//   set_time_zone {timeZone}
//   create_pairing_code                            → {code, expiresAt}
//   list_devices / revoke_device {deviceId}
//   delete_family                                  → everything of the family is deleted
// Device actions (X-Kids-Device: <device token>; claim_pairing_code needs none):
//   claim_pairing_code {code}                      → {deviceToken, familyId, profiles, leaseDays}
//   device_profiles                                → {familyId, profiles}
//   device_sync {profileId}                        → s09 KidsDeviceSnapshot: controls + the current pack manifest,
//                                                     filtered by the server gate (parent toggles enforced here)
//   device_open {profileId, itemId, revision, microphone?}   → s09 open decision (mic toggle enforced here)
//   device_progress {profileId, days: [{day, minutes, wordsProven, songsLearned, storiesFinished}]}
//                                                  → counts only; any other field refuses the post
//   device_asset {profileId, itemId, revision}     → the item's bytes (a weekly pack JSON, later audio) from our own
//                                                     private store, through the same gate as device_open
// Trusted (x-okiri-cron-secret): publish_pack {manifest}  → stage and activate a weekly pack manifest (s09).

import { KIDS_CONFIG } from "../_shared/config.ts";
import { activateKidsCatalogue, importKidsCatalogue, type KidsCatalogueManifest } from "../_shared/kids_catalogue.ts";
import { KIDS_OFFLINE_LEASE_MS } from "../_shared/kids_device.ts";
import { defaultKidsControls, KidsParentControlsService } from "../_shared/kids_parent_controls.ts";
import { isKidsTimeZone, kidsLocalDay, parseKidsProgressDays } from "../_shared/kids_progress.ts";
import { type KidsChildAuthority, handleKidsRequest } from "../_shared/kids_service.ts";
import {
  type KidsBand,
  kidsCatalogueStore,
  kidsControlsStore,
  type KidsFamilyRepo,
  kidsFamilyStore,
  kidsMainFamilyStore,
  kidsParentAuthority,
  KIDS_PARENT_NOTICE_VERSION,
  type KidsProfileRow,
} from "../_shared/kids_store.ts";
import { withdrawKidsConsent } from "../family/revocation.ts";
import { FamilyError, type FamilyDeps, provisionChild } from "../family/service.ts";

export interface KidsHandlerDeps {
  repo: KidsFamilyRepo;
  /** Verify a signed-in adult's session token (never the anon key, never an anonymous user). */
  verifySession(token: string): Promise<{ userId: string; expiresAt: string } | null>;
  /** Server-only HMAC key for pairing codes. */
  pairingKey: CryptoKey;
  /** The scheduler / owner secret check, for publish_pack. */
  isTrusted(req: Request): boolean;
  /** Read an immutable asset (a pack file) from our own private store; absent → device_asset answers 503. */
  readAsset?(assetRef: string): Promise<{ bytes: ArrayBuffer; mediaType: string } | null>;
  now(): number;
}

const CORS = {
  "access-control-allow-origin": "*",
  "access-control-allow-headers": "authorization, apikey, content-type, x-client-info, x-kids-device",
  "access-control-allow-methods": "POST, OPTIONS",
};

const UUID_V4 = /^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/;
const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/;
const LANGUAGE = /^[a-z]{2,3}$/;
const TOKEN = /^[A-Za-z0-9_-]{32,128}$/;
// Letters (any script), marks, digits, spaces and a few joiners: a first name or nickname, nothing else.
const NICKNAME = /^[\p{L}\p{M}\p{Nd}][\p{L}\p{M}\p{Nd} '’.-]*$/u;

export function json(body: unknown, status = 200): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", ...CORS },
  });
}

const fail = (status: number, error: string) => json({ v: 1, error }, status);

function object(value: unknown): Record<string, unknown> | null {
  return value && typeof value === "object" && !Array.isArray(value) ? value as Record<string, unknown> : null;
}

function bearer(req: Request): string | null {
  return /^Bearer\s+(\S+)$/i.exec(req.headers.get("authorization") ?? "")?.[1] ?? null;
}

function hex(bytes: ArrayBuffer): string {
  return Array.from(new Uint8Array(bytes), (b) => b.toString(16).padStart(2, "0")).join("");
}

export async function sha256Hex(value: string): Promise<string> {
  return hex(await crypto.subtle.digest("SHA-256", new TextEncoder().encode(value)));
}

export function importPairingKey(secret: string): Promise<CryptoKey> {
  return crypto.subtle.importKey("raw", new TextEncoder().encode(secret), { name: "HMAC", hash: "SHA-256" }, false, ["sign"]);
}

/** Upper-case, without spaces or dashes: what the parent reads out and the child's device types. */
export function normalizePairingCode(value: unknown): string | null {
  if (typeof value !== "string" || value.length > 32) return null;
  const code = value.toUpperCase().replace(/[\s-]/g, "");
  const alphabet = KIDS_CONFIG.pairing.codeAlphabet;
  return code.length === KIDS_CONFIG.pairing.codeLength && [...code].every((c) => alphabet.includes(c)) ? code : null;
}

async function pairingHash(key: CryptoKey, code: string): Promise<string> {
  return hex(await crypto.subtle.sign("HMAC", key, new TextEncoder().encode(`kids-pairing:${code}`)));
}

function randomCode(): string {
  const { codeAlphabet: alphabet, codeLength } = KIDS_CONFIG.pairing;
  const limit = 256 - (256 % alphabet.length); // reject the biased tail
  let code = "";
  while (code.length < codeLength) {
    for (const byte of crypto.getRandomValues(new Uint8Array(codeLength * 2))) {
      if (byte < limit && code.length < codeLength) code += alphabet[byte % alphabet.length];
    }
  }
  return code;
}

function randomToken(): string {
  const bytes = crypto.getRandomValues(new Uint8Array(KIDS_CONFIG.pairing.tokenBytes));
  return btoa(String.fromCharCode(...bytes)).replace(/\+/g, "-").replace(/\//g, "_").replace(/=+$/, "");
}

type ProfileFields = Omit<KidsProfileRow, "id">;

/** Validates the child-profile fields present in `body` (all of them when `complete`). */
function readProfileFields(body: Record<string, unknown>, complete: boolean): Partial<ProfileFields> | null {
  const { profiles } = KIDS_CONFIG;
  const out: Partial<ProfileFields> = {};
  if (body.nickname !== undefined || complete) {
    const nickname = typeof body.nickname === "string" ? body.nickname.trim().normalize("NFC") : "";
    if ([...nickname].length < 1 || [...nickname].length > profiles.nicknameMaxChars || !NICKNAME.test(nickname)) return null;
    out.nickname = nickname;
  }
  if (body.avatar !== undefined || complete) {
    if (typeof body.avatar !== "string" || !profiles.avatars.includes(body.avatar)) return null;
    out.avatar = body.avatar;
  }
  if (body.band !== undefined || complete) {
    if (typeof body.band !== "string" || !profiles.bands.includes(body.band)) return null;
    out.band = body.band as KidsBand;
  }
  if (body.language !== undefined || complete) {
    if (typeof body.language !== "string" || !LANGUAGE.test(body.language)) return null;
    out.language = body.language;
  }
  return out;
}

const PARENT_ACTIONS = new Set([
  "list_profiles",
  "create_profile",
  "update_profile",
  "delete_profile",
  "get_controls",
  "set_controls",
  "get_summary",
  "set_time_zone",
  "create_pairing_code",
  "list_devices",
  "revoke_device",
  "delete_family",
]);
const DEVICE_ACTIONS = new Set(["device_profiles", "device_sync", "device_open", "device_progress", "device_asset"]);

function familyStatus(error: unknown): Response {
  if (error instanceof FamilyError && error.code !== "retry") {
    return fail(error.code === "forbidden" ? 403 : 409, error.code);
  }
  return fail(503, "retry");
}

function controlsStatus(result: { ok: boolean; code?: string }): number {
  return result.ok ? 200 : result.code === "version_conflict" ? 409 : result.code === "invalid_edit" ? 400 : result.code === "unavailable" ? 503 : 403;
}

export async function handleKids(req: Request, deps: KidsHandlerDeps): Promise<Response> {
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: CORS });
  if (req.method !== "POST") return fail(405, "method_not_allowed");
  const maxBytes = KIDS_CONFIG.http.maxBodyBytes;
  if (Number(req.headers.get("content-length") ?? 0) > maxBytes) return fail(413, "body_too_large");
  let body: Record<string, unknown> | null;
  try {
    const bytes = new Uint8Array(await req.arrayBuffer());
    if (bytes.length > maxBytes) return fail(413, "body_too_large");
    body = object(JSON.parse(new TextDecoder().decode(bytes)));
  } catch {
    return fail(400, "invalid_request");
  }
  if (!body || body.v !== 1 || typeof body.action !== "string") return fail(400, "invalid_request");
  const action = body.action;

  try {
    if (action === "publish_pack") return await publishPack(req, body, deps);
    if (action === "claim_pairing_code") return await claimPairing(body, deps);
    if (DEVICE_ACTIONS.has(action)) return await deviceAction(req, action, body, deps);
    if (PARENT_ACTIONS.has(action)) return await parentAction(req, action, body, deps);
    return fail(400, "invalid_action");
  } catch (error) {
    console.error(`kids ${action} failed: ${error instanceof Error ? error.message : String(error)}`);
    return fail(503, "unavailable");
  }
}

// ---------------------------------------------------------------------------
// Parent routes

function familyDeps(deps: KidsHandlerDeps): FamilyDeps & { kids: ReturnType<typeof kidsFamilyStore> } {
  return { main: kidsMainFamilyStore(deps.repo), kids: kidsFamilyStore(deps.repo, deps.now), now: deps.now };
}

function controlsService(deps: KidsHandlerDeps): KidsParentControlsService {
  return new KidsParentControlsService(
    kidsParentAuthority(deps.repo, deps.verifySession),
    kidsControlsStore(deps.repo, deps.now),
    deps.now,
  );
}

async function activeProfile(repo: KidsFamilyRepo, familyId: string, userId: string, profileId: unknown) {
  if (typeof profileId !== "string" || !UUID.test(profileId)) return null;
  const family = await repo.readFamily(familyId);
  const seat = family?.children.find((c) => c.childRef === profileId);
  if (!family || family.ownerUserId !== userId || seat?.state !== "active" || seat.parentUserId !== userId) return null;
  return (await repo.listProfiles(familyId)).find((p) => p.id === profileId) ?? null;
}

async function parentAction(req: Request, action: string, body: Record<string, unknown>, deps: KidsHandlerDeps): Promise<Response> {
  const token = bearer(req);
  const session = token ? await deps.verifySession(token) : null;
  if (!token || !session) return fail(401, "sign_in_required");
  const userId = session.userId;
  const { repo } = deps;

  if (action === "delete_family") {
    const family = await repo.familyForUser(userId, false);
    if (family) await repo.deleteFamily(family.id);
    return json({ v: 1, status: "deleted" });
  }

  const family = await repo.familyForUser(userId, true);
  if (!family) return fail(503, "retry");
  const familyId = family.id;
  const scope = (profileId: string) => ({ workspaceId: familyId, profileId });

  switch (action) {
    case "list_profiles": {
      const main = await repo.readFamily(familyId);
      const active = new Set(main?.children.filter((c) => c.state === "active").map((c) => c.childRef));
      const profiles = (await repo.listProfiles(familyId)).filter((p) => active.has(p.id));
      return json({ v: 1, familyId, timeZone: family.timeZone, profiles });
    }
    case "create_profile": {
      const fields = readProfileFields(body, true) as ProfileFields | null;
      if (!fields) return fail(400, "invalid_profile");
      if (body.noticeVersion !== KIDS_PARENT_NOTICE_VERSION) return fail(400, "notice_required");
      const profileId = body.profileId === undefined ? crypto.randomUUID() : body.profileId;
      if (typeof profileId !== "string" || !UUID_V4.test(profileId)) return fail(400, "invalid_profile");
      // A removed child's id stays retired (s08): refuse it before recording any consent for it.
      const seat = (await repo.readFamily(familyId))?.children.find((c) => c.childRef === profileId);
      if (seat && seat.state !== "pending" && seat.state !== "active") return fail(409, "child_ref_retired");
      if (!await repo.recordConsent(familyId, profileId, userId, KIDS_PARENT_NOTICE_VERSION)) return fail(403, "forbidden");
      try {
        await provisionChild({ userId, role: "parent" }, familyId, profileId, { ...fields, languages: [fields.language] }, familyDeps(deps));
      } catch (error) {
        return familyStatus(error);
      }
      const profile = (await repo.listProfiles(familyId)).find((p) => p.id === profileId);
      return profile ? json({ v: 1, familyId, profile }) : fail(503, "retry");
    }
    case "update_profile": {
      const profile = await activeProfile(repo, familyId, userId, body.profileId);
      if (!profile) return fail(403, "forbidden");
      const patch = readProfileFields(body, false);
      if (!patch || Object.keys(patch).length === 0) return fail(400, "invalid_profile");
      if (!await repo.updateProfile(familyId, profile.id, patch)) return fail(403, "forbidden");
      return json({ v: 1, familyId, profile: { ...profile, ...patch } });
    }
    case "delete_profile": {
      if (typeof body.profileId !== "string" || !UUID.test(body.profileId)) return fail(400, "invalid_profile");
      try {
        const status = await withdrawKidsConsent({ userId, role: "parent" }, familyId, body.profileId, familyDeps(deps));
        return json({ v: 1, familyId, profileId: body.profileId, status }, status === "deleted" ? 200 : 202);
      } catch (error) {
        return familyStatus(error);
      }
    }
    case "get_controls":
    case "get_summary":
    case "set_controls": {
      if (typeof body.profileId !== "string" || !UUID.test(body.profileId)) return fail(400, "invalid_profile");
      const service = controlsService(deps);
      if (action === "get_summary") {
        const result = await service.summary(token, scope(body.profileId));
        return json({ v: 1, ...result }, controlsStatus(result));
      }
      const result = action === "get_controls"
        ? await service.read(token, scope(body.profileId))
        : await service.update(token, scope(body.profileId), {
          scope: scope(body.profileId),
          expectedVersion: body.expectedVersion,
          authorityVersion: body.authorityVersion,
          changes: body.changes,
        });
      return json({ v: 1, ...result }, controlsStatus(result));
    }
    case "set_time_zone": {
      if (!isKidsTimeZone(body.timeZone)) return fail(400, "invalid_time_zone");
      await repo.setTimeZone(familyId, body.timeZone);
      return json({ v: 1, familyId, timeZone: body.timeZone });
    }
    case "create_pairing_code": {
      const code = randomCode();
      const expiresAt = await repo.createPairing(familyId, await pairingHash(deps.pairingKey, code), KIDS_CONFIG.pairing.codeTtlMinutes);
      return json({ v: 1, familyId, code, expiresAt });
    }
    case "list_devices":
      return json({ v: 1, familyId, devices: await repo.listDevices(familyId) });
    case "revoke_device": {
      if (typeof body.deviceId !== "string" || !UUID.test(body.deviceId)) return fail(400, "invalid_device");
      return await repo.revokeDevice(familyId, body.deviceId) ? json({ v: 1, familyId, revoked: body.deviceId }) : fail(404, "device_not_found");
    }
  }
  return fail(400, "invalid_action");
}

// ---------------------------------------------------------------------------
// Device routes

async function activeProfiles(repo: KidsFamilyRepo, familyId: string): Promise<KidsProfileRow[]> {
  const family = await repo.readFamily(familyId);
  const active = new Set(family?.children.filter((c) => c.state === "active").map((c) => c.childRef));
  return (await repo.listProfiles(familyId)).filter((p) => active.has(p.id));
}

async function claimPairing(body: Record<string, unknown>, deps: KidsHandlerDeps): Promise<Response> {
  const code = normalizePairingCode(body.code);
  if (!code) return fail(400, "invalid_code");
  const token = randomToken();
  const claimed = await deps.repo.claimPairing(
    await pairingHash(deps.pairingKey, code),
    await sha256Hex(token),
    KIDS_CONFIG.pairing.maxDevicesPerFamily,
  );
  // Wrong, used, expired, and a family at its device limit all read the same.
  if (!claimed) return fail(403, "invalid_code");
  return json({
    v: 1,
    deviceToken: token,
    familyId: claimed.familyId,
    profiles: await activeProfiles(deps.repo, claimed.familyId),
    leaseDays: KIDS_CONFIG.offline.leaseDays,
  });
}

/** s09's authorizeChild over a device token: the family's own active profile, its controls (or the defaults). */
async function authorizeDevice(deps: KidsHandlerDeps, token: string, scope: { profileId: string; workspaceId: string; language: string; channel: string }) {
  if (scope.channel !== "kids_home") return null;
  const device = await deps.repo.resolveDevice(await sha256Hex(token));
  if (!device || device.familyId !== scope.workspaceId) return null;
  const profile = (await activeProfiles(deps.repo, device.familyId)).find((p) => p.id === scope.profileId);
  if (!profile || profile.language !== scope.language) return null;
  const now = deps.now();
  const stored = await deps.repo.readControls(profile.id);
  const controls = stored
    ? { workspaceId: device.familyId, profileId: profile.id, ...stored }
    : defaultKidsControls({ workspaceId: device.familyId, profileId: profile.id }, profile.band, new Date(now).toISOString());
  const authority: KidsChildAuthority = {
    scope: { actorId: device.deviceId, profileId: profile.id, workspaceId: device.familyId, language: profile.language, channel: "kids_home" },
    ageBand: profile.band,
    // The base home policy allows news and guided talk; the server gate narrows it by the parent's toggles.
    policy: { channel: "kids_home", newsEnabled: true, guidedTalkEnabled: true },
    grantVersion: JSON.stringify([device.deviceId, profile.band, profile.language]),
    policyVersion: `controls:${controls.version}`,
    grantExpiresAt: now + KIDS_OFFLINE_LEASE_MS,
    policyExpiresAt: now + KIDS_OFFLINE_LEASE_MS,
    timeZone: device.timeZone,
    deviceControls: controls,
  };
  return authority;
}

async function deviceAction(req: Request, action: string, body: Record<string, unknown>, deps: KidsHandlerDeps): Promise<Response> {
  const token = req.headers.get("x-kids-device")?.trim() ?? "";
  if (!TOKEN.test(token)) return fail(401, "device_required");
  const device = await deps.repo.resolveDevice(await sha256Hex(token));
  if (!device) return fail(401, "device_required");

  if (action === "device_profiles") {
    return json({ v: 1, familyId: device.familyId, profiles: await activeProfiles(deps.repo, device.familyId) });
  }
  if (typeof body.profileId !== "string" || !UUID.test(body.profileId)) return fail(400, "invalid_profile");
  const profile = (await activeProfiles(deps.repo, device.familyId)).find((p) => p.id === body.profileId);
  if (!profile) return fail(403, "forbidden");

  if (action === "device_progress") {
    for (const key of Object.keys(body)) {
      if (!["v", "action", "profileId", "days"].includes(key)) return fail(400, "field_not_allowed");
    }
    const parsed = parseKidsProgressDays(body.days, kidsLocalDay(deps.now(), device.timeZone));
    if (!parsed.ok) return fail(400, parsed.error);
    await deps.repo.upsertProgress(profile.id, parsed.days);
    return json({ v: 1, profileId: profile.id, accepted: parsed.days.length });
  }

  // device_sync, device_open and device_asset go through s09's gate (handleKidsRequest) with this device's authority.
  const scope = { profileId: profile.id, workspaceId: device.familyId, language: profile.language, channel: "kids_home" };
  const inner = action === "device_sync"
    ? { action: "device_snapshot", scope }
    : action === "device_asset"
    ? { action: "asset", scope, itemId: body.itemId, revision: body.revision }
    : { action: "open", scope, itemId: body.itemId, revision: body.revision, microphone: body.microphone };
  const response = await handleKidsRequest(
    new Request("https://kids.internal/", {
      method: "POST",
      headers: { authorization: `Bearer ${token}`, "content-type": "application/json" },
      body: JSON.stringify(inner),
    }),
    {
      parents: controlsService(deps),
      catalogue: kidsCatalogueStore(deps.repo),
      authorizeChild: (childToken, childScope) => authorizeDevice(deps, childToken, childScope),
      readAsset: deps.readAsset,
      now: deps.now,
    },
  );
  if (action === "device_asset" && response.ok) {
    // The bytes as they are, never cached, with the store's media type.
    return new Response(response.body, {
      status: 200,
      headers: {
        "content-type": response.headers.get("content-type") ?? "application/octet-stream",
        "cache-control": "no-store",
        "x-content-type-options": "nosniff",
        ...CORS,
      },
    });
  }
  return json({ v: 1, ...await response.json() }, response.status);
}

// ---------------------------------------------------------------------------
// Trusted: publish a weekly pack manifest

async function publishPack(req: Request, body: Record<string, unknown>, deps: KidsHandlerDeps): Promise<Response> {
  if (!deps.isTrusted(req)) return fail(403, "forbidden");
  const manifest = object(body.manifest) as KidsCatalogueManifest | null;
  if (!manifest || manifest.schemaVersion !== 1) return fail(400, "invalid_manifest");
  const store = kidsCatalogueStore(deps.repo);
  const now = deps.now();
  try {
    await importKidsCatalogue(store, manifest, now);
    await activateKidsCatalogue(store, manifest.version, now);
  } catch (error) {
    return fail(409, error instanceof Error ? error.message : "pack_rejected");
  }
  return json({ v: 1, version: manifest.version });
}
