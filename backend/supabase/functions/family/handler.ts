import { type KidsRevocationDeps, withdrawKidsConsent } from "./revocation.ts";
import {
  acceptAdultInvite,
  changeAdultSeat,
  createFamily,
  FamilyError,
  inviteAdult,
  provisionChild,
  readChildSummary,
  revokeAdultInvite,
} from "./service.ts";
import type { ChildProfile, FamilyActor } from "./service.ts";

export interface FamilyHandlerDeps extends KidsRevocationDeps {
  /** Verify the account token and return the signed-in adult's ID. */
  authenticateAdult(req: Request): Promise<string | null>;
}

const UUID_V4 = /^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/;
const MAX_BODY_BYTES = 4096;

function isOpaqueId(id: unknown): id is string {
  return typeof id === "string" && UUID_V4.test(id);
}

function object(value: unknown): Record<string, unknown> | null {
  return value && typeof value === "object" && !Array.isArray(value) ? value as Record<string, unknown> : null;
}

function readProfile(value: unknown): ChildProfile | null {
  const profile = object(value);
  if (!profile) return null;
  const { nickname, avatar, band, languages } = profile;
  if (typeof nickname !== "string" || !nickname.trim() || nickname.length > 64) return null;
  if (typeof avatar !== "string" || !avatar.trim() || avatar.length > 64) return null;
  if (band !== "4-6" && band !== "7-9" && band !== "10-12" && band !== "13-17") return null;
  if (
    !Array.isArray(languages) || languages.length === 0 || languages.length > 8 ||
    !languages.every((language) => typeof language === "string" && /^[a-zA-Z0-9-]{2,35}$/.test(language))
  ) return null;
  return { nickname, avatar, band, languages };
}

function reply(status: number, body: Record<string, unknown>) {
  return Response.json({ v: 1, ...body }, { status, headers: { "cache-control": "no-store" } });
}

function error(status: number, code: string) {
  return reply(status, { error: code, retryable: status === 503 });
}

/** POST family V1. The requested role selects an operation scope. The stores verify current authority. */
export async function handleFamily(req: Request, deps: FamilyHandlerDeps): Promise<Response> {
  if (req.method !== "POST") return error(405, "method_not_allowed");
  if (Number(req.headers.get("content-length")) > MAX_BODY_BYTES) return error(413, "body_too_large");
  let b: Record<string, unknown> | null;
  try {
    const text = await req.text();
    if (new TextEncoder().encode(text).byteLength > MAX_BODY_BYTES) return error(413, "body_too_large");
    b = object(JSON.parse(text));
  } catch {
    return error(400, "invalid_request");
  }
  if (!b || b.v !== 1 || !isOpaqueId(b.familyId)) return error(400, "invalid_request");
  const { role, familyId, childRef, userId: targetUserId, code } = b;
  if (role !== "parent" && role !== "adult" && role !== "teacher") return error(400, "invalid_request");
  try {
    const userId = await deps.authenticateAdult(req);
    if (!userId) return error(401, "sign_in_required");
    const actor: FamilyActor = { userId, role };
    switch (b.action) {
      case "create":
        return reply(200, await createFamily(actor, familyId, deps));
      case "invite":
        return reply(200, await inviteAdult(actor, familyId, deps));
      case "accept":
        if (!isOpaqueId(code)) return error(400, "invalid_request");
        return reply(200, await acceptAdultInvite(actor, familyId, code, deps));
      case "revoke_invite":
        if (!isOpaqueId(code)) return error(400, "invalid_request");
        return reply(200, await revokeAdultInvite(actor, familyId, code, deps));
      case "transfer":
      case "remove_adult":
        if (typeof targetUserId !== "string" || !targetUserId || targetUserId.length > 128) return error(400, "invalid_request");
        return reply(200, await changeAdultSeat(actor, familyId, targetUserId, b.action === "transfer" ? "transfer" : "remove", deps));
      case "provision_child": {
        const profile = readProfile(b.profile);
        if (!isOpaqueId(childRef) || !profile) return error(400, "invalid_request");
        const child = await provisionChild(actor, familyId, childRef, profile, deps);
        return reply(200, { familyId, childRef, role: child.role });
      }
      case "child_summary":
        if (!isOpaqueId(childRef)) return error(400, "invalid_request");
        return reply(200, { familyId, childRef, role: "parent", aggregate: await readChildSummary(actor, familyId, childRef, deps) });
      case "remove_child": {
        if (!isOpaqueId(childRef)) return error(400, "invalid_request");
        const status = await withdrawKidsConsent(actor, familyId, childRef, deps);
        return reply(status === "deleted" ? 200 : 202, { familyId, childRef, status });
      }
      default:
        return error(400, "invalid_request");
    }
  } catch (cause) {
    if (!(cause instanceof FamilyError) || cause.code === "retry") return error(503, "retry");
    return error(cause.code === "forbidden" ? 403 : 409, cause.code);
  }
}
