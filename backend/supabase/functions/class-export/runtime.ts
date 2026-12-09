import postgres from "npm:postgres@3.4.7";
import { createClient } from "npm:@supabase/supabase-js@2.49.4";
import {
  ClassExportError,
  type ClassExportPorts,
  type ClassExportRequest,
  ClassExportService,
  type ClassExportSession,
} from "../_shared/class_export.ts";
import type { ClassMediaSchoolProcessor } from "../_shared/class_media.ts";
import { classMediaStorage } from "../_shared/class_media_storage.ts";
import { adminClient, callerUserId, json, preflight, requireSecret } from "../_shared/runtime.ts";
import { appendExportAudit, authorizeExport, exportJobs } from "./database.ts";
import { exportDataset } from "./dataset.ts";
import { createExportStorage } from "./storage.ts";
import type { DelegatedProgress } from "./delegated.ts";

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/;
const MAX_BODY = 8192;
const MFA_WINDOW_MS = 5 * 60_000; // Match the S08 signed school-record audit.
const LIMITS = { maxAttempts: 3, artifactLifetimeMs: 24 * 60 * 60_000 };

function platformKey(keyset: string, legacy: string): string {
  const keys = Deno.env.get(keyset);
  return (keys ? JSON.parse(keys)?.default : null) || requireSecret(legacy);
}

function response(body: object, status = 200): Response {
  return json({ v: 1, ...body }, status, { "cache-control": "private, no-store" });
}

function uuid(value: unknown): value is string {
  return typeof value === "string" && UUID.test(value);
}

async function readBody(req: Request): Promise<Record<string, unknown>> {
  if (!req.body) throw new ClassExportError("invalid_request");
  const reader = req.body.getReader();
  const decoder = new TextDecoder();
  let size = 0;
  let text = "";
  try {
    while (true) {
      const chunk = await reader.read();
      if (chunk.done) break;
      size += chunk.value.byteLength;
      if (size > MAX_BODY) {
        await reader.cancel();
        throw new ClassExportError("invalid_request");
      }
      text += decoder.decode(chunk.value, { stream: true });
    }
    const body = JSON.parse(text + decoder.decode());
    if (!body || typeof body !== "object" || Array.isArray(body) || body.v !== 1) throw new ClassExportError("invalid_request");
    return body;
  } catch {
    throw new ClassExportError("invalid_request");
  } finally {
    reader.releaseLock();
  }
}

function freshTotpUntil(header: string, actorId: string, at: number): number {
  // Extract assurance only from the same bearer already verified by Supabase Auth.
  try {
    const payload = header.split(".")[1].replaceAll("-", "+").replaceAll("_", "/");
    const claims = JSON.parse(atob(payload.padEnd(Math.ceil(payload.length / 4) * 4, "=")));
    if (claims.sub !== actorId || claims.aal !== "aal2" || !Array.isArray(claims.amr)) return 0;
    return Math.max(
      0,
      ...claims.amr
        .filter((step: { method?: unknown; timestamp?: unknown }) =>
          step?.method === "totp" && typeof step.timestamp === "number" &&
          Number.isFinite(step.timestamp) && step.timestamp * 1_000 <= at
        )
        .map((step: { timestamp: number }) => step.timestamp * 1_000 + MFA_WINDOW_MS),
    );
  } catch {
    return 0;
  }
}

function schedulerAuthorized(req: Request): boolean {
  const configured = Deno.env.get("CLASS_EXPORT_WORKER_SECRET");
  const supplied = req.headers.get("x-okiri-export-worker-secret");
  if (!configured || !supplied) return false;
  const left = new TextEncoder().encode(configured);
  const right = new TextEncoder().encode(supplied);
  let difference = left.byteLength ^ right.byteLength;
  for (let index = 0; index < left.byteLength; index++) difference |= left[index] ^ (right[index] ?? 0);
  return difference === 0;
}

export function createClassExportEndpoint(
  options: {
    mediaSchool?: Pick<ClassMediaSchoolProcessor, "check">;
    delegatedProgress?: DelegatedProgress;
    artifacts?: ClassExportPorts["artifacts"];
    reportError?: (error: unknown) => void;
  } = {},
) {
  let connection: postgres.Sql | undefined;
  let locks: postgres.Sql | undefined;
  const now = () => new Date();
  const db = () =>
    connection ??= postgres(requireSecret("SUPABASE_DB_URL"), {
      max: 4,
      prepare: false,
      connect_timeout: 5,
      idle_timeout: 20,
    });

  const handler = async (req: Request): Promise<Response> => {
    const cors = preflight(req);
    if (cors) return cors;
    if (req.method !== "POST") return response({ error: "method_not_allowed" }, 405);
    try {
      const body = await readBody(req);
      const authorization = req.headers.get("authorization") ?? "";
      const sweep = body.action === "sweep";
      const work = body.action === "work";
      const internal = sweep || work;
      if (internal && !schedulerAuthorized(req)) return response({ error: "forbidden" }, 403);
      if (sweep && body.jobId !== undefined && !uuid(body.jobId)) throw new ClassExportError("invalid_request");
      if (work && !uuid(body.jobId)) throw new ClassExportError("invalid_request");
      if (work && !options.delegatedProgress) return response({ error: "export_unavailable" }, 503);
      if (!internal && !/^Bearer\s+\S+$/i.test(authorization)) return response({ error: "sign_in_required" }, 401);

      const service = adminClient();
      const user = internal ? null : await callerUserId(req, service);
      if (!internal && !user) return response({ error: "sign_in_required" }, 401);
      if (!internal && !uuid(body.classId)) return response({ error: "forbidden" }, 403);

      const baseUrl = requireSecret("SUPABASE_URL");
      const serviceKey = platformKey("SUPABASE_SECRET_KEYS", "SUPABASE_SERVICE_ROLE_KEY");
      const actor = user
        ? createClient(baseUrl, platformKey("SUPABASE_PUBLISHABLE_KEYS", "SUPABASE_ANON_KEY"), {
          auth: { persistSession: false, autoRefreshToken: false },
          global: { headers: { Authorization: authorization } },
        })
        : null;
      const until = user ? freshTotpUntil(authorization, user, now().getTime()) : 0;
      const sql = db();
      // Keep long-running advisory lock transactions separate from data queries.
      const lockPool = locks ??= postgres(requireSecret("SUPABASE_DB_URL"), {
        max: 4,
        prepare: false,
        connect_timeout: 5,
        idle_timeout: 20,
      });
      const artifacts = options.artifacts ?? createExportStorage(baseUrl, serviceKey, now);
      const jobs = exportJobs(sql, lockPool);
      const exports = new ClassExportService({
        now,
        limits: LIMITS,
        newJobId: () => crypto.randomUUID(),
        reauthenticate: (session) => Promise.resolve(session.accountId === user && now().getTime() < until),
        authorize: (query) =>
          (work
              ? query.mode === "teacher" && query.format === "progress_csv" && !query.includeMedia
              : now().getTime() < until && (!query.includeMedia || !!options.mediaSchool))
            ? authorizeExport(sql, query)
            : Promise.resolve(null),
        audit: (event) => appendExportAudit(sql, event),
        jobs,
        dataset: exportDataset(
          sql,
          service,
          actor,
          now,
          options.mediaSchool
            ? {
              school: options.mediaSchool,
              storage: classMediaStorage(new URL("/storage/v1", baseUrl).href, "class-media-private", serviceKey),
            }
            : undefined,
          work ? options.delegatedProgress : undefined,
        ),
        artifacts,
      });

      if (work) {
        const job = await jobs.get(body.jobId as string);
        if (job?.binding.format !== "progress_csv") return response({ error: "forbidden" }, 403);
        return response({ state: await exports.run(job.id) });
      }

      if (sweep) {
        const selected = typeof body.jobId === "string" ? body.jobId : null;
        const due = await sql<{ id: string }[]>`
          select id from school.class_export_jobs
          where expires_at <= clock_timestamp() and state not in ('expired', 'deleted')
            and (${selected}::uuid is null or id = ${selected}::uuid)
          order by expires_at, id limit 25
        `;
        let cleaned = 0;
        for (const { id } of due) {
          try {
            const state = await exports.expire(id);
            if (state === "expired" || state === "deleted") cleaned++;
          } catch {
            // A failed object deletion stays pending for the next bounded pass.
          }
        }
        await sql`
          delete from school.class_export_jobs where id in (
            select j.id from school.class_export_jobs j
            where j.state in ('expired', 'deleted')
              and (${selected}::uuid is null or j.id = ${selected}::uuid)
              and not exists (select 1 from auth.users a where a.id = j.account_id)
            order by j.expires_at, j.id limit 25
          )
        `;
        if (selected === null) await sql`select school.purge_class_export_audit()`;
        return response({ cleaned });
      }

      const session: ClassExportSession = { accountId: user!, classId: body.classId as string, reauthentication: null };
      if (body.action === "request") {
        const scope = body.scope as ClassExportRequest["scope"] | undefined;
        if ((scope?.kind === "student" && !uuid(scope.studentId)) || (scope?.kind === "incident" && !uuid(scope.incidentId))) {
          throw new ClassExportError("invalid_request");
        }
        return response(await exports.request(session, body as unknown as ClassExportRequest), 202);
      }
      if (!uuid(body.jobId)) throw new ClassExportError("invalid_request");
      if (body.action === "generate") return response({ state: await exports.runFor(session, body.jobId) });
      if (body.action === "status") return response(await exports.status(session, body.jobId));
      if (body.action === "download") {
        const result = await exports.download(session, body.jobId);
        result.headers.set("access-control-allow-origin", "*");
        result.headers.set("access-control-expose-headers", "content-disposition");
        return result;
      }
      if (body.action === "delete") return response({ state: await exports.delete(session, body.jobId) });
      throw new ClassExportError("invalid_request");
    } catch (error) {
      if (!(error instanceof ClassExportError)) {
        options.reportError?.(error);
        return response({ error: "export_unavailable" }, 503);
      }
      const status = { invalid_request: 400, forbidden: 403, request_conflict: 409, expired: 410, unavailable: 409 }[error.code];
      return response({ error: error.code }, status);
    }
  };
  return Object.assign(handler, { close: () => Promise.all([connection?.end(), locks?.end()]) });
}
