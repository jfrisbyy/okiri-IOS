import type { FamilyConsent } from "./family_consent.ts";

type Actor = { kind: "user"; userId: string } | { kind: "device"; deviceId: string };

export interface FamilyConsentHttpDeps {
  consent: FamilyConsent;
  // Verify account or pre-link device credentials. Never take actor IDs from a request body.
  authenticate(req: Request): Promise<Actor | null>;
  // Read the current Main pointer for this exact scope. A removing or retired seat returns null.
  activeChildSeat(scope: { profileId: string; workspaceId: string }): Promise<{ parentUserId: string } | null>;
}

function response(status: number, value: unknown): Response {
  return Response.json(value, { status, headers: { "cache-control": "no-store" } });
}

function error(status: number, reason: string): Response {
  return response(status, { v: 1, error: reason });
}

function validToken(value: unknown): value is string {
  return typeof value === "string" && value.length <= 128 && value.trim().length > 0;
}

function decision(result: { ok: true; value: unknown } | { ok: false; reason: string }): Response {
  return result.ok
    ? response(200, { v: 1, result: result.value })
    : error(result.reason === "invalid_device_link" ? 400 : 403, result.reason);
}

/** Request boundary for the Kids runtime. The runtime owns authenticated ports and serves this handler. */
export async function handleFamilyConsent(req: Request, deps: FamilyConsentHttpDeps): Promise<Response> {
  if (req.method !== "POST") return error(405, "method_not_allowed");
  const maxBytes = 4_096;
  if (Number(req.headers.get("content-length")) > maxBytes) return error(413, "body_too_large");
  let body: Record<string, unknown>;
  try {
    const raw = await req.text();
    if (new TextEncoder().encode(raw).length > maxBytes) return error(413, "body_too_large");
    const value: unknown = JSON.parse(raw);
    if (!value || typeof value !== "object" || Array.isArray(value)) return error(400, "invalid_request");
    body = value as Record<string, unknown>;
  } catch {
    return error(400, "invalid_request");
  }
  const { v, action, profileId, workspaceId, noticeVersion, proofId } = body;
  if (v !== 1 || !validToken(profileId) || !validToken(workspaceId)) return error(400, "invalid_request");

  try {
    const actor = await deps.authenticate(req);
    if (!actor) return error(401, "sign_in_required");
    if (action === "redeem_device_link") {
      const { deviceAction, credentialKind, credentialValue } = body;
      if (actor.kind !== "device") return error(403, "device_required");
      if (
        !validToken(deviceAction) || !validToken(proofId) || !validToken(credentialValue) ||
        (credentialKind !== "code" && credentialKind !== "qr") ||
        (credentialKind === "code" && !/^\d{6}$/.test(credentialValue))
      ) return error(400, "invalid_request");
      const scope = { profileId, workspaceId };
      const seat = await deps.activeChildSeat(scope);
      if (!seat) return error(403, "scope_not_found");
      const result = await deps.consent.redeemDeviceLink(
        { ...scope, deviceId: actor.deviceId, action: deviceAction },
        { kind: credentialKind, value: credentialValue },
        proofId,
        seat.parentUserId,
      );
      if (result.ok && (await deps.activeChildSeat(scope))?.parentUserId !== seat.parentUserId) {
        return error(403, "scope_not_found");
      }
      return decision(result);
    }

    if (actor.kind !== "user") return error(403, "user_required");
    const user = actor.userId;
    switch (action) {
      case "preview_teen_visibility":
        return decision(await deps.consent.previewTeenVisibility(profileId, workspaceId, user));
      case "accept_teen_visibility":
        if (typeof noticeVersion !== "number" || typeof body.accepted !== "boolean") return error(400, "invalid_request");
        return decision(await deps.consent.acceptTeenVisibility(profileId, workspaceId, user, noticeVersion, body.accepted));
      case "confirm_parent":
        if (typeof noticeVersion !== "number" || !validToken(proofId)) return error(400, "invalid_request");
        return decision(await deps.consent.confirmParent(profileId, workspaceId, user, noticeVersion, proofId));
      case "authorize_school":
        if (typeof noticeVersion !== "number") return error(400, "invalid_request");
        return decision(await deps.consent.authorizeSchool(profileId, workspaceId, user, noticeVersion));
      case "issue_device_link": {
        const scope = { profileId, workspaceId };
        if ((await deps.activeChildSeat(scope))?.parentUserId !== user) return error(403, "scope_not_found");
        const result = await deps.consent.issueDeviceLink(profileId, workspaceId, user);
        if (result.ok && (await deps.activeChildSeat(scope))?.parentUserId !== user) {
          return error(403, "scope_not_found");
        }
        return decision(result);
      }
      case "withdraw_teen_visibility":
        return decision(await deps.consent.withdrawTeenVisibility(profileId, workspaceId, user));
      case "withdraw_school":
        return decision(await deps.consent.withdrawSchool(profileId, workspaceId, user));
      default:
        return error(400, "invalid_request");
    }
  } catch {
    return error(503, "family_consent_unavailable");
  }
}
