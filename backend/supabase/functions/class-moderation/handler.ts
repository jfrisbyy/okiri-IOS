import {
  type ClassModerationDeps,
  type ClassModerationReport,
  type ClassReviewReason,
  createClassModeration,
} from "../_shared/class_moderation.ts";

const RESPONSE_HEADERS = {
  "access-control-allow-origin": "*",
  "access-control-allow-headers": "authorization, apikey, content-type, x-client-info, x-okiri-cron-secret",
  "access-control-allow-methods": "POST, OPTIONS",
  "cache-control": "no-store",
  "content-type": "application/json; charset=utf-8",
};
const REPORT_REASONS: readonly ClassModerationReport["reason"][] = ["bullying", "unsafe", "privacy", "other"];
const REVIEW_REASONS: readonly ClassReviewReason[] = ["consistent_with_class_rules", "violates_class_rules", "safety", "privacy", "other"];

export function moderationUuid(value: unknown): value is string {
  return typeof value === "string" && /^[\da-f]{8}-[\da-f]{4}-[\da-f]{4}-[\da-f]{4}-[\da-f]{12}$/.test(value);
}

function choice<T extends string>(value: unknown, choices: readonly T[]): value is T {
  return typeof value === "string" && (choices as readonly string[]).includes(value);
}

function response(status: number, body: object) {
  return new Response(JSON.stringify({ v: 1, ...body }), { status, headers: RESPONSE_HEADERS });
}

async function readBody(req: Request): Promise<Record<string, unknown> | null> {
  const reader = req.body?.getReader();
  if (!reader) return null;
  try {
    const decoder = new TextDecoder();
    let length = 0;
    let text = "";
    for (let chunk = await reader.read(); !chunk.done; chunk = await reader.read()) {
      length += chunk.value.length;
      if (length > 4096) {
        await reader.cancel();
        return null;
      }
      text += decoder.decode(chunk.value, { stream: true });
    }
    const value: unknown = JSON.parse(text + decoder.decode());
    if (value === null || typeof value !== "object" || Array.isArray(value)) return null;
    return value as Record<string, unknown>;
  } catch {
    return null;
  } finally {
    reader.releaseLock();
  }
}

export interface ClassModerationEndpointDeps extends ClassModerationDeps {
  userId(req: Request): Promise<string | null>;
  retentionAuthorized(req: Request): boolean;
  /** Server-only cleanup of empty tombstones after the shared retention transition. */
  purgeEmpty?(classId: string): Promise<number>;
}

export function createClassModerationHandler(deps: ClassModerationEndpointDeps) {
  const service = createClassModeration(deps);
  return async (req: Request): Promise<Response> => {
    if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: RESPONSE_HEADERS });
    if (req.method !== "POST") return response(405, { error: "method_not_allowed" });
    try {
      const candidate = await readBody(req);
      if (!candidate || candidate.v !== 1 || !moderationUuid(candidate.classId)) return response(400, { error: "invalid_request" });
      const { classId, action, postId, reason } = candidate;
      if (action === "retain") {
        if (!deps.retentionAuthorized(req)) return response(401, { error: "retention_authority_required" });
        const result = await service.retain("retention-worker", classId);
        if (!result) return response(404, { error: "class_not_found" });
        const removedRows = await deps.purgeEmpty?.(classId) ?? 0;
        return response(200, { derivativeCleanupScheduled: result.purged, pending: result.pending.length, removedRows });
      }
      const accountId = await deps.userId(req);
      if (!accountId) return response(401, { error: "sign_in_required" });
      const result = await (async () => {
        if (action === "queue") return await service.queue(accountId, classId);
        if (action === "block" || action === "unblock") {
          if (!moderationUuid(candidate.memberId)) return undefined;
          return await service.block(accountId, classId, candidate.memberId, action === "block");
        }
        if (!moderationUuid(postId)) return undefined;
        if (action === "preview") return await service.preview(accountId, classId, postId);
        if (action === "delete") return await service.deleteOwn(accountId, classId, postId);
        if (action === "report" && choice(reason, REPORT_REASONS)) return await service.report(accountId, classId, postId, reason);
        if ((action === "approve" || action === "remove") && choice(reason, REVIEW_REASONS)) {
          return await service.review(accountId, classId, postId, action, reason);
        }
        return undefined;
      })();
      if (result === undefined) return response(400, { error: "invalid_request" });
      if (result === null) return response(404, { error: "record_unavailable" });
      return response(200, { result });
    } catch {
      return response(503, { error: "moderation_unavailable" });
    }
  };
}
