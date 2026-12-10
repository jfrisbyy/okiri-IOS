import { evaluateKidsEligibility, type KidsEligibilityRequest, type KidsEligibilityScope } from "./kids_eligibility.ts";
import { type KidsCatalogueStore, readKidsCatalogue } from "./kids_catalogue.ts";
import { KIDS_MAX_PLAYBACK_MS, type KidsDeviceProgress, type KidsDeviceSnapshot } from "./kids_device.ts";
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
  /** Read an immutable asset from the private Kids store using the server-selected key. */
  readAsset?(assetRef: string): Promise<{ bytes: ArrayBuffer; mediaType: string } | null>;
  /** Origin store commits aggregate usage and its idempotency key atomically. */
  recordProgress?(event: KidsDeviceProgress): Promise<"recorded" | "duplicate" | "conflict">;
  now?: () => number;
}

const KIDS_ASSET_MEDIA_TYPES = new Set([
  "application/json",
  "audio/mp4",
  "audio/mpeg",
  "audio/ogg",
  "audio/opus",
  "audio/wav",
  "audio/webm",
  "image/jpeg",
  "image/png",
  "image/webp",
  "video/mp4",
  "video/webm",
]);

function authorityIsCurrent(authority: KidsChildAuthority, now: number): boolean {
  return Number.isFinite(now) && Number.isFinite(authority.grantExpiresAt) && authority.grantExpiresAt > now &&
    Number.isFinite(authority.policyExpiresAt) && authority.policyExpiresAt > now;
}

function sameAuthority(previous: KidsChildAuthority, current: KidsChildAuthority): boolean {
  return previous.scope.actorId === current.scope.actorId && previous.grantVersion === current.grantVersion &&
    previous.policyVersion === current.policyVersion;
}

/**
 * The parent's toggles are enforced here, in the server gate, not only on the device: at home the news and
 * guided-talk switches narrow the resolved policy, and missing controls mean the defaults (every toggle off).
 */
function effectivePolicy(authority: KidsChildAuthority): KidsEligibilityRequest["policy"] {
  const { policy } = authority;
  if (policy.channel !== "kids_home") return policy;
  const settings = authority.deviceControls?.settings;
  return {
    ...policy,
    newsEnabled: policy.newsEnabled && settings?.news === true,
    guidedTalkEnabled: policy.guidedTalkEnabled && settings?.guidedTalk === true,
  };
}

function eligibleItem(
  item: Parameters<typeof evaluateKidsEligibility>[0],
  authority: KidsChildAuthority,
  operation: KidsEligibilityRequest["operation"],
  now: number,
): boolean {
  const controls = authority.deviceControls;
  if (authority.scope.channel === "kids_home" && controls?.settings.blockedItems?.includes(item.id)) return false;
  return evaluateKidsEligibility(item, { now, operation, scope: authority.scope, policy: effectivePolicy(authority), ageBand: authority.ageBand })
    .allowed;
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

// The same gate serves lists, assignments, direct opens and protected asset bytes.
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
      case "asset":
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
    if ((body.action === "open" || body.action === "assignment" || body.action === "asset") && !identifier(body.itemId)) {
      return reply({ code: "invalid_item" }, 400);
    }
    if ((body.action === "open" || body.action === "assignment" || body.action === "asset") && !identifier(body.revision)) {
      return reply({ code: "invalid_revision" }, 400);
    }
    if (body.action === "assignment" && scope.channel !== "kids_class") {
      return reply({ code: "forbidden" }, 403);
    }

    const selection: ChildScope = { ...parentScope, language: scope.language, channel: scope.channel };
    const clock = deps.now ?? Date.now;
    const authorize = async () => {
      const authority = await deps.authorizeChild(token, selection);
      const now = clock();
      if (
        !authority || !identifier(authority.scope.actorId) || authority.scope.profileId !== selection.profileId ||
        authority.scope.workspaceId !== selection.workspaceId || authority.scope.language !== selection.language ||
        authority.scope.channel !== selection.channel || authority.policy.channel !== selection.channel ||
        authority.ageBand === "18+" || !identifier(authority.grantVersion) || !identifier(authority.policyVersion) ||
        !authorityIsCurrent(authority, now) ||
        (authority.deviceControls !== null && (authority.deviceControls.profileId !== selection.profileId ||
          authority.deviceControls.workspaceId !== selection.workspaceId))
      ) return null;
      return { authority, now };
    };
    const verified = await authorize();
    if (!verified) return reply({ code: "forbidden" }, 403);
    if (body.action === "progress") {
      const { authority } = verified;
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
        progress.activeMs <= 0 || progress.activeMs > KIDS_MAX_PLAYBACK_MS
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
    const catalogue = await readKidsCatalogue(deps.catalogue, verified.now);
    const currentAuthority = await authorize();
    if (!currentAuthority || !sameAuthority(verified.authority, currentAuthority.authority)) {
      return reply({ code: "forbidden" }, 403);
    }
    const { authority, now } = currentAuthority;
    if (body.action === "assignment" && !authority.assignedItemIds?.some((id) => id === body.itemId)) {
      return reply({ code: "item_unavailable" }, 404);
    }
    if (!catalogue || catalogue.validUntil <= now) return reply({ code: "catalogue_unavailable" }, 503);

    const operation = body.action === "device_snapshot" ? "cached_replay" : body.action === "asset" ? "open" : body.action;
    const eligible = catalogue.rows.filter(({ item }) => eligibleItem(item, authority, operation, now));
    if (body.action === "device_snapshot") {
      const controls = authority.deviceControls;
      if (!controls) {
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
          items: eligible.map(({ item, assetRef, title }) => ({
            id: item.id,
            revision: item.revision,
            kind: item.kind,
            assetRef,
            title,
            expiresAt: item.rights.expiresAt,
          })),
        },
      };
      return reply(snapshot);
    }

    if (body.action === "asset") {
      const row = eligible.find(({ item }) => item.id === body.itemId && item.revision === body.revision);
      if (!row) return reply({ code: "item_unavailable" }, 404);
      if (!deps.readAsset) return reply({ code: "asset_unavailable" }, 503);
      const asset = await deps.readAsset(row.assetRef);
      if (!asset || asset.bytes.byteLength === 0 || !KIDS_ASSET_MEDIA_TYPES.has(asset.mediaType)) {
        return reply({ code: "asset_unavailable" }, 503);
      }

      // Bytes can arrive after a source refresh or authority update.
      const latest = await readKidsCatalogue(deps.catalogue, clock());
      const renewed = await authorize();
      if (!renewed || !sameAuthority(authority, renewed.authority)) return reply({ code: "forbidden" }, 403);
      const deliveredAt = renewed.now;
      if (!latest || latest.validUntil <= deliveredAt) return reply({ code: "catalogue_unavailable" }, 503);
      const current = latest.rows.find(({ item, assetRef }) =>
        item.id === row.item.id && item.revision === row.item.revision && assetRef === row.assetRef
      );
      if (!current || !eligibleItem(current.item, renewed.authority, "open", deliveredAt)) {
        return reply({ code: "item_unavailable" }, 404);
      }

      return new Response(asset.bytes, {
        headers: { "Cache-Control": "no-store", "Content-Type": asset.mediaType, "X-Content-Type-Options": "nosniff" },
      });
    }
    const versions = { version: catalogue.version, safetyVersion: catalogue.safetyVersion };
    if (body.action === "open" || body.action === "assignment") {
      // The microphone switch is also enforced here: an open that asks for on-device speech needs it on at home.
      if (body.microphone !== undefined && body.microphone !== "on_device" && body.microphone !== "off") {
        return reply({ code: "invalid_request" }, 400);
      }
      if (
        body.microphone === "on_device" && authority.scope.channel === "kids_home" &&
        authority.deviceControls?.settings.microphone !== true
      ) return reply({ code: "microphone_disabled" }, 403);
      const row = eligible.find(({ item }) => item.id === body.itemId && item.revision === body.revision);
      return row ? reply({ ...versions, row }) : reply({ code: "item_unavailable" }, 404);
    }

    return reply({ ...versions, rows: eligible });
  } catch {
    return reply({ code: "unavailable" }, 503);
  }
}
