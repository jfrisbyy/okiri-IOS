import postgres from "npm:postgres@3.4.7";
import {
  CLASS_MEDIA_MAX_UPLOAD_BYTES,
  type ClassMediaInput,
  type ClassMediaSchoolProcessor,
  type ClassMediaScope,
  ClassMediaService,
  type ClassMediaStorage,
  type ClassMediaVariant,
} from "../_shared/class_media.ts";
import { classMediaDeliveryResponse } from "../_shared/class_media_delivery.ts";
import { classMediaStorage } from "../_shared/class_media_storage.ts";
import { adminClient, callerUserId, isScheduler, requireSecret } from "../_shared/runtime.ts";
import {
  approveClassMedia,
  cancelClassMedia,
  listClassMedia,
  mayViewClassMedia,
  resolveMediaOrigin,
  type VerifiedMediaActor,
} from "./authorization.ts";
import { lockMediaClass, PgClassMediaRepository } from "./repository.ts";

export const CLASS_MEDIA_BUCKET = "class-media-private";
const MAX_CONTROL_BYTES = 64 * 1_024;
const variants = new Set<ClassMediaVariant>(["display", "playback", "preview", "captions"]);
const cors = {
  "access-control-allow-origin": "*",
  "access-control-allow-headers": "authorization, apikey, content-type, range, x-client-info",
  "access-control-allow-methods": "POST, PUT, GET, OPTIONS",
  "access-control-expose-headers": "accept-ranges, content-length, content-range",
};

function uuid(value: unknown): value is string {
  return typeof value === "string" && /^[a-f0-9]{8}(?:-[a-f0-9]{4}){3}-[a-f0-9]{12}$/.test(value);
}

function scopeOf(classId: unknown, threadId: unknown): ClassMediaScope | null {
  return uuid(classId) && uuid(threadId) ? { classId, threadId } : null;
}

function response(body: object | null, status: number): Response {
  const headers = {
    ...cors,
    "cache-control": "private, no-store",
    "content-type": "application/json; charset=utf-8",
    vary: "Authorization",
  };
  return new Response(body === null ? null : JSON.stringify({ v: 1, ...body }), { status, headers });
}

function result(body: { status: string }, success: number): Response {
  const statuses: Record<string, number> = { denied: 404, held: 202, rejected: 422, unsupported: 415, invalid: 400, conflict: 409 };
  const status = statuses[body.status] ?? success;
  return response(body.status === "denied" ? null : body, status);
}

async function bodyBytes(req: Request, max: number): Promise<Uint8Array | null> {
  if (Number(req.headers.get("content-length")) > max) return null;
  const reader = req.body?.getReader();
  if (!reader) return new Uint8Array();
  const chunks: Uint8Array[] = [];
  let length = 0;
  try {
    for (;;) {
      const { value, done } = await reader.read();
      if (done) break;
      length += value.length;
      if (length > max) {
        void reader.cancel().catch(() => {});
        return null;
      }
      chunks.push(value);
    }
  } finally {
    reader.releaseLock();
  }
  const bytes = new Uint8Array(length);
  let offset = 0;
  for (const chunk of chunks) {
    bytes.set(chunk, offset);
    offset += chunk.length;
  }
  return bytes;
}

async function control(req: Request): Promise<Record<string, unknown> | Response> {
  try {
    const bytes = await bodyBytes(req, MAX_CONTROL_BYTES);
    if (!bytes) return response({ error: "body_too_large" }, 413);
    const input = JSON.parse(new TextDecoder("utf-8", { fatal: true }).decode(bytes));
    if (input && typeof input === "object" && !Array.isArray(input) && input.v === 1) return input;
  } catch {
    // Invalid JSON and invalid UTF-8 get the same bounded request error.
  }
  return response({ error: "invalid_request" }, 400);
}

async function verifiedActor(req: Request): Promise<VerifiedMediaActor | null> {
  if (!req.headers.has("authorization")) return null;
  const accountId = await callerUserId(req, adminClient());
  if (!accountId || !uuid(accountId)) return null;
  let aal2 = false;
  try {
    // Read assurance only from the same already-verified token.
    const part = req.headers.get("authorization")!.trim().split(".")[1];
    const encoded = part.replaceAll("-", "+").replaceAll("_", "/");
    const claims = JSON.parse(atob(encoded.padEnd(Math.ceil(encoded.length / 4) * 4, "=")));
    aal2 = claims.sub === accountId && claims.aal === "aal2";
  } catch {
    // Staff routes require a verified AAL2 claim.
  }
  return { accountId, aal2 };
}

function defaultStorage(): ClassMediaStorage {
  let serverKey: string | undefined;
  try {
    const secretKeys = Deno.env.get("SUPABASE_SECRET_KEYS");
    if (secretKeys) serverKey = JSON.parse(secretKeys).default;
  } catch { /* fall through to the legacy service key */ }
  return classMediaStorage(
    `${requireSecret("SUPABASE_URL").replace(/\/$/, "")}/storage/v1`,
    CLASS_MEDIA_BUCKET,
    serverKey || requireSecret("SUPABASE_SERVICE_ROLE_KEY"),
  );
}

export function createClassMediaService(
  sql: postgres.Sql,
  storage: ClassMediaStorage,
  actor: VerifiedMediaActor | null,
  scope?: ClassMediaScope,
  school?: ClassMediaSchoolProcessor,
) {
  const repository = new PgClassMediaRepository(sql, scope);
  const service = new ClassMediaService({
    repository,
    storage,
    school,
    authorization: {
      async origin(media, transaction, purpose) {
        if (!actor) return null;
        if (transaction) {
          // Viewers are authenticated separately. A different origin is checked against its
          // committed reservation grant for continuing roster authority, not to act as them.
          const origin = actor.accountId === media.accountId ? actor : { accountId: media.accountId, aal2: true };
          return await resolveMediaOrigin(repository.database(transaction), origin, media, true, purpose);
        }
        if (actor.accountId !== media.accountId) return null;
        return await sql.begin(async (tx) => {
          await tx`set local lock_timeout = '3s'`;
          await lockMediaClass(tx, media.classId);
          return await resolveMediaOrigin(tx, actor, media, false);
        });
      },
      async mayView(viewerId, media, transaction) {
        return !!transaction && actor?.accountId === viewerId && await mayViewClassMedia(repository.database(transaction), actor, media);
      },
    },
  });
  return { service, repository };
}

export function createClassMediaEndpoint(options: { school?: ClassMediaSchoolProcessor; storage?: ClassMediaStorage } = {}) {
  let db: postgres.Sql | undefined;
  let storage: ClassMediaStorage | undefined;
  const connections = () => ({
    sql: db ??= postgres(requireSecret("SUPABASE_DB_URL"), { max: 4, prepare: false, connect_timeout: 5, idle_timeout: 20 }),
    storage: storage ??= options.storage ?? defaultStorage(),
  });

  return async (request: Request): Promise<Response> => {
    try {
      if (request.method === "OPTIONS") return response(null, 204);
      if (request.method === "POST" && isScheduler(request)) {
        const input = await control(request);
        if (input instanceof Response) return input;
        if (input.action !== "cleanup" || typeof input.limit !== "number") return response({ error: "invalid_request" }, 400);
        const { sql, storage } = connections();
        const { service } = createClassMediaService(sql, storage, null);
        return response({ removed: await service.cleanupAbandoned(input.limit) }, 200);
      }
      if (request.method !== "POST" && request.method !== "PUT" && request.method !== "GET") {
        return response({ error: "method_not_allowed" }, 405);
      }
      const actor = await verifiedActor(request);
      if (!actor) return response(null, 401);

      if (request.method === "POST") {
        const input = await control(request);
        if (input instanceof Response) return input;
        if (input.action === "queue" || input.action === "mine") {
          const { action, classId, cursor } = input;
          if (!uuid(classId) || (cursor !== undefined && !uuid(cursor))) return response({ error: "invalid_request" }, 400);
          const { sql } = connections();
          const page = await sql.begin(async (tx) => await listClassMedia(tx, actor, classId, action, cursor, options.school));
          return page ? response(page, 200) : response(null, 404);
        }
        const scope = scopeOf(input.classId, input.threadId);
        if (!scope || (input.action !== "reserve" && !uuid(input.mediaId))) return response({ error: "invalid_request" }, 400);
        const { sql, storage } = connections();
        const { service, repository } = createClassMediaService(sql, storage, actor, scope, options.school);
        switch (input.action) {
          case "reserve": {
            const manifest = (input.input && typeof input.input === "object" && !Array.isArray(input.input))
              ? input.input as ClassMediaInput
              : null;
            return manifest
              ? result(await service.reserve(actor.accountId, scope, manifest), 201)
              : response({ error: "invalid_request" }, 400);
          }
          case "finalize":
            return result(await service.finalize(actor.accountId, scope, input.mediaId as string), 200);
          case "attachment":
            return result(await service.attachment(actor.accountId, scope, input.mediaId as string), 200);
          case "cancel":
            return (await cancelClassMedia(repository, actor, scope, input.mediaId as string))
              ? response({ status: "cancelled" }, 200)
              : response(null, 404);
          case "approve":
            return (await approveClassMedia(repository, actor, scope, input.mediaId as string, options.school))
              ? response({ status: "approved" }, 200)
              : response(null, 404);
          default:
            return response({ error: "invalid_request" }, 400);
        }
      }

      const params = new URL(request.url).searchParams;
      const scope = scopeOf(params.get("classId"), params.get("threadId"));
      const mediaId = params.get("mediaId");
      if (!scope || !uuid(mediaId)) return response({ error: "invalid_request" }, 400);
      const { sql, storage } = connections();
      const { service } = createClassMediaService(sql, storage, actor, scope, options.school);
      if (request.method === "PUT") {
        const type = request.headers.get("content-type");
        if (type !== "image/png" && type !== "video/mp4") return response({ status: "unsupported" }, 415);
        const bytes = await bodyBytes(request, CLASS_MEDIA_MAX_UPLOAD_BYTES);
        if (!bytes) return response({ error: "body_too_large" }, 413);
        return result(await service.upload(actor.accountId, scope, mediaId, bytes, type), 200);
      }
      const variant = params.get("variant") as ClassMediaVariant;
      if (!variants.has(variant)) return response({ error: "invalid_request" }, 400);
      const delivered = await classMediaDeliveryResponse(request, service, actor.accountId, scope, mediaId, variant);
      for (const [name, value] of Object.entries(cors)) delivered.headers.set(name, value);
      return delivered;
    } catch {
      return response(null, 503);
    }
  };
}
