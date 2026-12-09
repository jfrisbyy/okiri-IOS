import { evaluateKidsEligibility, type KidsEligibilityRequest, type KidsEligibilityScope } from "./kids_eligibility.ts";
import { type KidsCatalogueStore, readKidsCatalogue } from "./kids_catalogue.ts";
import { KIDS_OFFLINE_LEASE_MS, type KidsDeviceProgress, type KidsDeviceSnapshot } from "./kids_device.ts";
import type { KidsParentControlsService, KidsParentControlsSnapshot } from "./kids_parent_controls.ts";

type KidsChannel = "kids_home" | "kids_class";
type ChildScope = Omit<KidsEligibilityScope, "actorId" | "channel"> & { channel: KidsChannel };

// The caller supplies a verified identity, consent and effective workspace policy.
// A provider must resolve these together from the selected Kids deployment.
export interface KidsChildAuthority {
  scope: KidsEligibilityScope;
  ageBand: KidsEligibilityRequest["ageBand"];
  policy: KidsEligibilityRequest["policy"];
  grantVersion: string;
  policyVersion: string;
  grantExpiresAt: number;
  policyExpiresAt: number;
  timeZone: string;
  deviceControls: KidsParentControlsSnapshot | null;
  /** Items assigned to this learner in the resolved class. */
  assignedItemIds?: readonly string[];
}

export interface KidsServiceDeps {
  parents: Pick<KidsParentControlsService, "read" | "update" | "summary">;
  catalogue: KidsCatalogueStore;
  authorizeChild(token: string, scope: ChildScope): Promise<KidsChildAuthority | null>;
  /** Origin store commits aggregate usage and its idempotency key atomically. */
  recordProgress?(event: KidsDeviceProgress): Promise<"recorded" | "duplicate" | "conflict">;
  now?: () => number;
}

function reply(value: unknown, status = 200): Response {
  return Response.json(value, { status, headers: { "Cache-Control": "no-store" } });
}

function object(value: unknown): Record<string, unknown> | null {
  return value && typeof value === "object" && !Array.isArray(value) ? value as Record<string, unknown> : null;
}

function identifier(value: unknown): value is string {
  return typeof value === "string" && value.length > 0 && value.length <= 160 && value.trim() === value;
}

// The same gate serves lists, assignments and direct opens. Returned URLs are
// Kids-local references. Actual asset delivery must enforce this gate too.
export async function handleKidsRequest(req: Request, deps: KidsServiceDeps): Promise<Response> {
  if (req.method !== "POST") return reply({ code: "method_not_allowed" }, 405);
  const token = req.headers.get("Authorization")?.match(/^Bearer ([^\s]+)$/i)?.[1];
  if (!token) return reply({ code: "unauthorized" }, 401);

  const body = object(await req.json().catch(() => null));
  const scope = object(body?.scope);
  if (!scope || !identifier(scope.profileId) || !identifier(scope.workspaceId)) {
    return reply({ code: "invalid_scope" }, 400);
  }
  const parentScope = { profileId: scope.profileId, workspaceId: scope.workspaceId };

  try {
    switch (body?.action) {
      case "parent_read":
      case "parent_update":
      case "parent_summary": {
        if (scope.channel !== undefined && scope.channel !== "kids_home") {
          return reply({ code: "forbidden" }, 403);
        }
        const result = body.action === "parent_read"
          ? await deps.parents.read(token, parentScope)
          : body.action === "parent_update"
          ? await deps.parents.update(token, parentScope, body.edit)
          : await deps.parents.summary(token, parentScope);
        const status = result.ok
          ? 200
          : result.code === "version_conflict"
          ? 409
          : result.code === "invalid_edit"
          ? 400
          : result.code === "unavailable"
          ? 503
          : 403;
        return reply(result, status);
      }
      case "feed":
      case "discovery":
      case "open":
      case "assignment":
      case "device_snapshot":
      case "progress":
        break;
      default:
        return reply({ code: "invalid_action" }, 400);
    }

    if (!identifier(scope.language) || (scope.channel !== "kids_home" && scope.channel !== "kids_class")) {
      return reply({ code: "invalid_scope" }, 400);
    }
    if ((body.action === "open" || body.action === "assignment") && !identifier(body.itemId)) {
      return reply({ code: "invalid_item" }, 400);
    }
    if (body.action === "assignment" && scope.channel !== "kids_class") {
      return reply({ code: "forbidden" }, 403);
    }

    const selection: ChildScope = { ...parentScope, language: scope.language, channel: scope.channel };
    const clock = deps.now ?? Date.now;
    const authority = await deps.authorizeChild(token, selection);
    const authorizedAt = clock();
    if (
      !authority || !identifier(authority.scope.actorId) || authority.scope.profileId !== selection.profileId ||
      authority.scope.workspaceId !== selection.workspaceId || authority.scope.language !== selection.language ||
      authority.scope.channel !== selection.channel || authority.policy.channel !== selection.channel ||
      authority.ageBand === "18+" || !identifier(authority.grantVersion) || !identifier(authority.policyVersion) ||
      !Number.isFinite(authority.grantExpiresAt) || authority.grantExpiresAt <= authorizedAt ||
      !Number.isFinite(authority.policyExpiresAt) || authority.policyExpiresAt <= authorizedAt
    ) {
      return reply({ code: "forbidden" }, 403);
    }
    if (body.action === "progress") {
      const progress = object(body.event);
      const origin = object(progress?.scope);
      if (
        !origin || origin.actorId !== authority.scope.actorId || origin.profileId !== authority.scope.profileId ||
        origin.workspaceId !== authority.scope.workspaceId || origin.channel !== authority.scope.channel ||
        origin.language !== authority.scope.language
      ) {
        return reply({ code: "forbidden" }, 403);
      }
      if (
        !progress || !identifier(progress.id) ||
        typeof progress.localDay !== "string" || !/^\d{4}-\d{2}-\d{2}$/.test(progress.localDay) ||
        typeof progress.activeMs !== "number" || !Number.isSafeInteger(progress.activeMs) ||
        progress.activeMs <= 0 || progress.activeMs > KIDS_OFFLINE_LEASE_MS
      ) {
        return reply({ code: "invalid_progress" }, 400);
      }
      const day = new Date(progress.localDay);
      if (!Number.isFinite(day.getTime()) || day.toISOString().slice(0, 10) !== progress.localDay) {
        return reply({ code: "invalid_progress" }, 400);
      }
      if (!deps.recordProgress) return reply({ code: "progress_unavailable" }, 503);
      const result = await deps.recordProgress({
        id: progress.id,
        scope: authority.scope,
        localDay: progress.localDay,
        activeMs: progress.activeMs,
      });
      return result === "conflict" ? reply({ code: "progress_conflict" }, 409) : reply({ result });
    }
    const catalogue = await readKidsCatalogue(deps.catalogue, authorizedAt);
    const now = clock();
    if (authority.grantExpiresAt <= now || authority.policyExpiresAt <= now) {
      return reply({ code: "forbidden" }, 403);
    }
    if (body.action === "assignment" && !authority.assignedItemIds?.some((id) => id === body.itemId)) {
      return reply({ code: "item_unavailable" }, 404);
    }
    if (!catalogue || catalogue.validUntil <= now) return reply({ code: "catalogue_unavailable" }, 503);

    const operation = body.action === "device_snapshot" ? "cached_replay" : body.action;
    const eligible = catalogue.rows.filter(({ item }) =>
      evaluateKidsEligibility(item, {
        now,
        operation,
        scope: authority.scope,
        policy: authority.policy,
        ageBand: authority.ageBand,
      }).allowed
    );
    if (body.action === "device_snapshot") {
      const controls = authority.deviceControls;
      if (!controls || controls.profileId !== selection.profileId || controls.workspaceId !== selection.workspaceId) {
        return reply({ code: "device_policy_unavailable" }, 503);
      }
      const snapshot: KidsDeviceSnapshot = {
        scope: authority.scope,
        issuedAt: now,
        grantVersion: authority.grantVersion,
        policyVersion: authority.policyVersion,
        grantExpiresAt: authority.grantExpiresAt,
        policyExpiresAt: authority.policyExpiresAt,
        timeZone: authority.timeZone,
        controls,
        pack: {
          version: `${catalogue.version}:${catalogue.safetyVersion}`,
          expiresAt: catalogue.validUntil,
          items: eligible.map(({ item, assetRef }) => ({
            id: item.id,
            revision: item.revision,
            kind: item.kind,
            assetRef,
            expiresAt: item.rights.expiresAt,
          })),
        },
      };
      return reply(snapshot);
    }

    const versions = { version: catalogue.version, safetyVersion: catalogue.safetyVersion };
    if (body.action === "open" || body.action === "assignment") {
      const row = eligible.find(({ item }) => item.id === body.itemId);
      return row ? reply({ ...versions, row }) : reply({ code: "item_unavailable" }, 404);
    }

    return reply({ ...versions, rows: eligible });
  } catch {
    return reply({ code: "unavailable" }, 503);
  }
}
