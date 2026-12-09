import { classExportDiscussion, classExportProgress } from "./class_export_render.ts";
import {
  CLASS_EXPORT_SCHEMA_VERSION,
  type ClassExportAccess,
  type ClassExportAuthority,
  type ClassExportBinding,
  type ClassExportJob,
  type ClassExportPorts,
  type ClassExportRequest,
  type ClassExportScope,
  type ClassExportSession,
  type ClassExportSnapshot,
} from "./class_export_types.ts";

export * from "./class_export_types.ts";

const ID = /^[a-zA-Z0-9_-]{1,128}$/;
const TIME = /^\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d(?:\.\d{1,3})?(?:Z|[+-]\d\d:\d\d)$/;

type ClassExportErrorCode = "invalid_request" | "forbidden" | "unavailable" | "request_conflict" | "expired";

export class ClassExportError extends Error {
  readonly code: ClassExportErrorCode;

  constructor(code: ClassExportErrorCode) {
    super(code);
    this.name = "ClassExportError";
    this.code = code;
  }
}

function dateTime(value: string): string {
  const time = TIME.test(value) ? Date.parse(value) : NaN;
  if (!Number.isFinite(time)) throw new ClassExportError("invalid_request");
  return new Date(time).toISOString();
}

function parseRequest(input: ClassExportRequest): ClassExportRequest {
  if (
    !input || typeof input.requestId !== "string" || !ID.test(input.requestId) ||
    typeof input.classId !== "string" || !ID.test(input.classId) || typeof input.includeMedia !== "boolean" ||
    !["teacher", "school_admin", "incident"].includes(input.mode) || !["progress_csv", "discussion_zip"].includes(input.format)
  ) throw new ClassExportError("invalid_request");

  let scope: ClassExportScope;
  if (input.scope?.kind === "class") scope = { kind: "class" };
  else if (input.scope?.kind === "student" && typeof input.scope.studentId === "string" && ID.test(input.scope.studentId)) {
    scope = { kind: "student", studentId: input.scope.studentId };
  } else if (input.scope?.kind === "incident" && typeof input.scope.incidentId === "string" && ID.test(input.scope.incidentId)) {
    scope = { kind: "incident", incidentId: input.scope.incidentId };
  } else throw new ClassExportError("invalid_request");

  if (
    (input.mode === "incident") !== (scope.kind === "incident") ||
    (input.mode === "incident" && input.format !== "discussion_zip") ||
    (input.mode === "teacher" && input.format !== "progress_csv") ||
    (input.includeMedia && (input.mode !== "school_admin" || input.format !== "discussion_zip")) ||
    typeof input.window?.start !== "string" || typeof input.window?.end !== "string"
  ) throw new ClassExportError("invalid_request");
  const window = { start: dateTime(input.window.start), end: dateTime(input.window.end) };
  if (window.start >= window.end) throw new ClassExportError("invalid_request");
  return {
    requestId: input.requestId,
    classId: input.classId,
    format: input.format,
    mode: input.mode,
    scope,
    window,
    includeMedia: input.includeMedia,
  };
}

function sameScope(left: ClassExportScope, right: ClassExportScope): boolean {
  if (left.kind === "student") return right.kind === "student" && left.studentId === right.studentId;
  if (left.kind === "incident") return right.kind === "incident" && left.incidentId === right.incidentId;
  return left.kind === "class" && right.kind === "class";
}

function sameAuthority(left: ClassExportAuthority, right: ClassExportAuthority): boolean {
  return left.accountId === right.accountId && left.schoolId === right.schoolId && left.classId === right.classId &&
    left.targetLanguage === right.targetLanguage && left.mode === right.mode && sameScope(left.scope, right.scope) &&
    left.grantId === right.grantId && left.mediaGrantId === right.mediaGrantId && left.scopeRevision === right.scopeRevision;
}

export function sameClassExportBinding(left: ClassExportBinding, right: ClassExportBinding): boolean {
  return sameAuthority(left, right) && left.format === right.format && left.schemaVersion === right.schemaVersion &&
    left.window.start === right.window.start && left.window.end === right.window.end;
}

function boundSnapshot(job: ClassExportJob, snapshot: ClassExportSnapshot | null): ClassExportSnapshot {
  if (!snapshot?.id || snapshot.jobId !== job.id || !sameClassExportBinding(snapshot.binding, job.binding)) {
    throw new ClassExportError("forbidden");
  }
  return snapshot;
}

type AuthorizationInput = Parameters<ClassExportPorts["authorize"]>[0];

export class ClassExportService {
  private readonly limits: Readonly<ClassExportPorts["limits"]>;

  private readonly ports: ClassExportPorts;

  constructor(ports: ClassExportPorts) {
    this.ports = ports;
    const { maxAttempts, artifactLifetimeMs } = ports.limits;
    if (![maxAttempts, artifactLifetimeMs].every((value) => Number.isSafeInteger(value) && value > 0)) {
      throw new Error("invalid class export limits");
    }
    this.limits = { maxAttempts, artifactLifetimeMs };
  }

  private audit(
    input: Pick<AuthorizationInput, "classId" | "mode" | "scope">,
    action: ClassExportAccess,
    actorId: string,
    jobId: string | null,
    allowed: boolean,
  ): Promise<void> {
    return this.ports.audit({
      action,
      actorId,
      at: this.ports.now().toISOString(),
      jobId,
      classId: input.classId,
      mode: input.mode,
      scope: input.scope,
      outcome: allowed ? "allowed" : "denied",
    });
  }

  private async authorize(input: AuthorizationInput, jobId: string | null, session?: ClassExportSession): Promise<ClassExportAuthority> {
    try {
      if (session && (session.classId !== input.classId || !session.accountId || !await this.ports.reauthenticate(session))) {
        throw new ClassExportError("forbidden");
      }
      const authority = await this.ports.authorize(input);
      if (
        !authority || authority.accountId !== input.accountId || authority.classId !== input.classId || !authority.schoolId ||
        !authority.targetLanguage || authority.mode !== input.mode || !sameScope(authority.scope, input.scope) || !authority.grantId ||
        (input.includeMedia ? !authority.mediaGrantId || authority.mediaGrantId === authority.grantId : authority.mediaGrantId !== null) ||
        (input.expected && !sameAuthority(authority, input.expected))
      ) throw new ClassExportError("forbidden");

      await this.audit(input, input.action, input.accountId, jobId, true);
      return authority;
    } catch (error) {
      await this.audit(input, input.action, session?.accountId ?? input.accountId, jobId, false);
      throw error;
    }
  }

  private async authorizeJob(job: ClassExportJob, action: ClassExportAccess, session?: ClassExportSession): Promise<void> {
    if (session && session.accountId !== job.binding.accountId) {
      await this.audit(job.binding, action, session.accountId, job.id, false);
      throw new ClassExportError("forbidden");
    }
    await this.authorize(
      {
        ...job.binding,
        includeMedia: job.binding.mediaGrantId !== null,
        expected: job.binding,
        action,
      },
      job.id,
      session,
    );
  }

  async request(
    session: ClassExportSession,
    input: ClassExportRequest,
  ): Promise<{ id: string; state: ClassExportJob["state"]; expiresAt: string }> {
    const request = parseRequest(input);
    const authority = await this.authorize({ ...request, accountId: session.accountId, expected: null, action: "request" }, null, session);
    const now = this.ports.now();
    const job: ClassExportJob = {
      id: this.ports.newJobId(),
      requestId: request.requestId,
      binding: {
        ...authority,
        scope: request.scope,
        format: request.format,
        window: request.window,
        schemaVersion: CLASS_EXPORT_SCHEMA_VERSION,
      },
      createdAt: now.toISOString(),
      expiresAt: new Date(now.getTime() + this.limits.artifactLifetimeMs).toISOString(),
      revision: 0,
      attempts: 0,
      state: "queued",
      snapshot: null,
    };
    await this.authorizeJob(job, "enqueue");
    const stored = await this.ports.jobs.create(job);
    if (stored.requestId !== job.requestId || !sameClassExportBinding(stored.binding, job.binding)) {
      throw new ClassExportError("request_conflict");
    }
    return { id: stored.id, state: stored.state, expiresAt: stored.expiresAt };
  }

  private async transition(
    job: ClassExportJob,
    change: Partial<Pick<ClassExportJob, "state" | "attempts" | "snapshot">>,
  ): Promise<ClassExportJob> {
    const next = { ...job, ...change, revision: job.revision + 1 };
    if (!await this.ports.jobs.update(next, job.revision)) throw new ClassExportError("unavailable");
    return next;
  }

  private isExpired(job: ClassExportJob): boolean {
    return this.ports.now().getTime() >= Date.parse(job.expiresAt);
  }

  private async checkSnapshot(
    job: ClassExportJob,
    snapshot: ClassExportSnapshot,
    action: "generate" | "publish" | "download",
  ): Promise<void> {
    if (this.isExpired(job)) throw new ClassExportError("expired");
    if (!await this.ports.dataset.current(snapshot, job)) {
      await this.audit(job.binding, action, job.binding.accountId, job.id, false);
      throw new ClassExportError("forbidden");
    }
  }

  private locked<T>(jobId: string, run: () => Promise<T>): Promise<T> {
    return this.ports.jobs.lock ? this.ports.jobs.lock(jobId, run) : run();
  }

  async run(jobId: string): Promise<ClassExportJob["state"] | null> {
    return await this.locked(jobId, () => this.runClaim(jobId));
  }

  private async runClaim(jobId: string): Promise<ClassExportJob["state"] | null> {
    let job = await this.ports.jobs.get(jobId);
    if (!job || job.state === "expired" || job.state === "deleted") return job?.state ?? null;
    if (this.isExpired(job)) return await this.expireClaim(jobId);
    if (job.state !== "queued" && !(job.state === "running" && this.ports.jobs.lock)) return job.state;
    // A request can be retried between reserving its ID and attaching its signed authorization.
    if (job.gradebook === null) throw new ClassExportError("unavailable");
    const previous = job;
    if (job.attempts >= this.limits.maxAttempts) {
      if (job.state === "running") await this.ports.artifacts.remove(job);
      return (await this.transition(job, { state: "failed" })).state;
    }
    const attempts = job.attempts + 1;
    const claim = {
      ...job,
      state: "running" as const,
      attempts,
      revision: job.revision + 1,
      ...(this.ports.jobs.lock ? { artifactAttempt: attempts } : {}),
    };
    if (!await this.ports.jobs.update(claim, job.revision)) return (await this.ports.jobs.get(jobId))?.state ?? null;
    job = claim;
    let published = false;
    try {
      if (this.ports.jobs.lock && previous.attempts > 0) await this.ports.artifacts.remove(previous);
      await this.authorizeJob(job, "snapshot");
      const snapshot = boundSnapshot(
        job,
        this.ports.dataset.prepare ? await this.ports.dataset.prepare(job) : job.snapshot ?? await this.ports.dataset.snapshot(job),
      );
      if (job.snapshot && job.snapshot.id !== snapshot.id) throw new ClassExportError("forbidden");
      if (!job.snapshot) job = await this.transition(job, { snapshot });

      await this.authorizeJob(job, "generate");
      await this.checkSnapshot(job, snapshot, "generate");
      const chunks = job.binding.format === "progress_csv"
        ? classExportProgress(snapshot, this.ports.dataset)
        : classExportDiscussion(job, snapshot, this.ports.dataset);
      await this.ports.artifacts.put(job, chunks);
      published = true;

      await this.authorizeJob(job, "publish");
      await this.checkSnapshot(job, snapshot, "publish");
    } catch (error) {
      if (!(error instanceof ClassExportError)) this.ports.reportError?.(error);
      if (this.isExpired(job)) return await this.expireClaim(jobId);
      // Leave the job claimed if cleanup fails. It cannot serve bytes or start another write.
      if (published) await (this.ports.artifacts.discard?.(job) ?? this.ports.artifacts.remove(job));
      const revoked = error instanceof ClassExportError && error.code === "forbidden";
      const state = revoked ? "revoked" : job.attempts >= this.limits.maxAttempts ? "failed" : "queued";
      return (await this.transition(job, { state })).state;
    }
    if (this.isExpired(job)) return await this.expireClaim(jobId);
    try {
      return (await this.transition(job, { state: "ready" })).state;
    } catch (error) {
      // A lost response may mean the ready commit succeeded. A fenced-out attempt owns only its key.
      const stored = await this.ports.jobs.get(job.id);
      if (stored?.state === "ready" && stored.artifactAttempt === job.artifactAttempt) return "ready";
      if (!stored || stored.artifactAttempt !== job.artifactAttempt || stored.state !== "running") {
        await this.ports.artifacts.discard?.(job);
      }
      throw error;
    }
  }

  private async ownedJob(session: ClassExportSession, jobId: string, action: ClassExportAccess): Promise<ClassExportJob> {
    const job = await this.ports.jobs.get(jobId);
    if (!job) throw new ClassExportError("forbidden");
    if (job.binding.accountId !== session.accountId || job.binding.classId !== session.classId) {
      await this.audit(job.binding, action, session.accountId, job.id, false);
      throw new ClassExportError("forbidden");
    }
    return job;
  }

  async status(session: ClassExportSession, jobId: string): Promise<{ id: string; state: ClassExportJob["state"]; expiresAt: string }> {
    const job = await this.ownedJob(session, jobId, "status");
    await this.authorizeJob(job, "status", session);
    return { id: job.id, state: this.isExpired(job) && job.state === "ready" ? "expired" : job.state, expiresAt: job.expiresAt };
  }

  // The signed-in route checks job ownership and MFA before using the same worker path.
  async runFor(session: ClassExportSession, jobId: string): Promise<ClassExportJob["state"] | null> {
    const job = await this.ownedJob(session, jobId, "generate");
    if (!await this.ports.reauthenticate(session)) {
      await this.audit(job.binding, "generate", session.accountId, job.id, false);
      throw new ClassExportError("forbidden");
    }
    if (job.state !== "queued") await this.authorizeJob(job, "generate", session);
    return await this.run(job.id);
  }

  async download(session: ClassExportSession, jobId: string): Promise<Response> {
    const job = await this.ownedJob(session, jobId, "download");
    await this.authorizeJob(job, "download", session);
    if (this.isExpired(job)) throw new ClassExportError("expired");
    if (job.state !== "ready") throw new ClassExportError("unavailable");
    const snapshot = boundSnapshot(job, job.snapshot);
    await this.checkSnapshot(job, snapshot, "download");
    const bytes = await this.ports.artifacts.open(job);
    if (!bytes) throw new ClassExportError("unavailable");
    try {
      // Storage open may take time. Recheck the original grant and current snapshot before returning the stream.
      await this.authorizeJob(job, "download");
      await this.checkSnapshot(job, snapshot, "download");
      const current = await this.ports.jobs.get(jobId);
      if (!current || current.revision !== job.revision || current.state !== "ready") throw new ClassExportError("unavailable");
    } catch (error) {
      await bytes.cancel();
      throw error;
    }
    const csv = job.binding.format === "progress_csv";
    return new Response(bytes, {
      headers: {
        "cache-control": "private, no-store",
        "content-disposition": csv ? 'attachment; filename="class-progress.csv"' : 'attachment; filename="class-discussion.zip"',
        "content-type": csv ? "text/csv; charset=utf-8" : "application/zip",
        "x-content-type-options": "nosniff",
      },
    });
  }

  async delete(session: ClassExportSession, jobId: string): Promise<ClassExportJob["state"]> {
    return await this.locked(jobId, async () => {
      const job = await this.ownedJob(session, jobId, "delete");
      await this.authorizeJob(job, "delete", session);
      return await this.clean(job, "deleting", "deleted");
    });
  }

  // Only a trusted cleanup worker calls expire. Keep the tombstone so request IDs cannot recreate data.
  async expire(jobId: string): Promise<ClassExportJob["state"] | null> {
    return await this.locked(jobId, () => this.expireClaim(jobId));
  }

  private async expireClaim(jobId: string): Promise<ClassExportJob["state"] | null> {
    const job = await this.ports.jobs.get(jobId);
    if (!job || !this.isExpired(job)) return job?.state ?? null;
    await this.audit(job.binding, "expire", job.binding.accountId, job.id, true);
    return await this.clean(job, "expiring", "expired");
  }

  private async clean(
    job: ClassExportJob,
    pending: "deleting" | "expiring",
    done: "deleted" | "expired",
  ): Promise<ClassExportJob["state"]> {
    if (
      job.state === "deleted" || job.state === "expired" || (job.state === "running" && pending === "deleting" && !this.ports.jobs.lock)
    ) {
      return job.state;
    }
    if (job.state === "deleting") {
      pending = "deleting";
      done = "deleted";
    }
    if (job.state === "expiring") {
      pending = "expiring";
      done = "expired";
    }
    const claimed = job.state === pending ? job : await this.transition(job, { state: pending });
    await this.ports.artifacts.remove(claimed);
    await this.ports.dataset.remove(claimed);
    const tombstone = claimed.gradebook ? { ...claimed, gradebook: null } : claimed;
    return (await this.transition(tombstone, { state: done, snapshot: null })).state;
  }
}
