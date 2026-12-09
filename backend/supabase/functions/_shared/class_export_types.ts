import type { ClassroomGradebookBinding } from "./classroom_gradebook.ts";

export const CLASS_EXPORT_SCHEMA_VERSION = 1;

export type ClassExportScope =
  | { kind: "class" }
  | { kind: "student"; studentId: string }
  | { kind: "incident"; incidentId: string };

export type ClassExportMode = "teacher" | "school_admin" | "incident";
export type ClassExportFormat = "progress_csv" | "discussion_zip";

export interface ClassExportRequest {
  requestId: string;
  classId: string;
  mode: ClassExportMode;
  format: ClassExportFormat;
  scope: ClassExportScope;
  window: { start: string; end: string };
  includeMedia: boolean;
}

// Constructed from the authenticated server session and its selected class context.
export interface ClassExportSession {
  accountId: string;
  classId: string | null;
  reauthentication: unknown;
}

export interface ClassExportAuthority {
  accountId: string;
  schoolId: string;
  classId: string;
  targetLanguage: string;
  mode: ClassExportMode;
  scope: ClassExportScope;
  // Stable for the life of a grant. A revoked and reissued grant gets a new ID.
  grantId: string;
  mediaGrantId: string | null;
  scopeRevision?: string;
}

export interface ClassExportBinding extends ClassExportAuthority {
  format: ClassExportFormat;
  window: ClassExportRequest["window"];
  schemaVersion: typeof CLASS_EXPORT_SCHEMA_VERSION;
}

export type ClassExportState = "queued" | "running" | "ready" | "revoked" | "failed" | "expiring" | "expired" | "deleting" | "deleted";

export interface ClassExportSnapshot {
  id: string;
  jobId: string;
  binding: ClassExportBinding;
}

export interface ClassExportJob {
  id: string;
  requestId: string;
  binding: ClassExportBinding;
  // Null while a signed-in request is reserving the durable job. Older jobs have no delegation.
  gradebook?: ClassroomGradebookBinding | null;
  createdAt: string;
  expiresAt: string;
  revision: number;
  attempts: number;
  // Older ready jobs use the original job-only object key.
  artifactAttempt?: number;
  state: ClassExportState;
  snapshot: ClassExportSnapshot | null;
}

interface ClassExportClassRecord {
  schoolId: string;
  classId: string;
  targetLanguage: string;
}

/** Structural projection of S10's authorized class progress dataset. */
export interface ClassProgressDatasetRow {
  row_kind: "assignment" | "class_activity";
  class_id: string;
  target_language: string;
  student_id: string;
  assignment_id: string | null;
  due_at: string | null;
  status: "assigned" | "attempted" | "overdue" | "expired" | "removed" | "completed" | null;
  late: boolean | null;
  completed_at: string | null;
  attempted: boolean | null;
  attempts: number;
  completions: number | null;
  first_attempt_accuracy: number | null;
  mastered: boolean | null;
  active_seconds: number;
}

export interface ClassExportProgressRow {
  schoolId: string;
  window: ClassExportBinding["window"];
  row: ClassProgressDatasetRow;
}

export interface ClassExportAttachment {
  id: string;
  mediaType: string;
  status: "available" | "revoked";
  caption?: string;
  description?: string;
  // Private snapshot marker for revalidating the checked derivative.
  sourceRevision?: string;
}

export interface ClassExportIncidentModeration {
  onHold: boolean;
  reports: { reason: "bullying" | "unsafe" | "privacy" | "other"; total: number; reviewed: number }[];
  actions: { action: "approve" | "remove" | "report" | "delete"; at: string }[];
}

export interface ClassExportDiscussionRow extends ClassExportClassRecord {
  id: string;
  authorId: string;
  createdAt: string;
  kind: "post" | "reply";
  parentId: string | null;
  status: "live" | "held" | "removed";
  incidentId?: string;
  moderation?: ClassExportIncidentModeration;
  body: string | null;
  attachments: readonly ClassExportAttachment[];
}

export type ClassExportAccess = "request" | "enqueue" | "status" | "snapshot" | "generate" | "publish" | "download" | "expire" | "delete";

export interface ClassExportAudit {
  action: ClassExportAccess;
  actorId: string;
  at: string;
  jobId: string | null;
  classId: string;
  mode: ClassExportMode;
  scope: ClassExportScope;
  outcome: "allowed" | "denied";
}

export interface ClassExportPorts {
  now(): Date;
  newJobId(): string;
  reportError?(error: unknown): void;
  limits: { maxAttempts: number; artifactLifetimeMs: number };
  reauthenticate(session: ClassExportSession): Promise<boolean>;
  // Resolve the requested scope from authoritative grants and membership on every call.
  // In a worker, accountId/classId come from the stored job. expected is the original authority.
  authorize(input: {
    accountId: string;
    classId: string;
    mode: ClassExportMode;
    scope: ClassExportScope;
    format: ClassExportFormat;
    window: ClassExportBinding["window"];
    includeMedia: boolean;
    expected: ClassExportAuthority | null;
    action: ClassExportAccess;
  }): Promise<ClassExportAuthority | null>;
  audit(event: ClassExportAudit): Promise<void>;
  jobs: {
    // Atomic uniqueness for (binding.accountId, requestId) and id. Keep tombstones for repeat requests.
    create(job: ClassExportJob): Promise<ClassExportJob>;
    get(jobId: string): Promise<ClassExportJob | null>;
    // Atomically replace the row only at expectedRevision. The adapter keeps its binding immutable.
    update(job: ClassExportJob, expectedRevision: number): Promise<boolean>;
    // An exclusive database lock that survives API process restarts by releasing on disconnect.
    lock?<T>(id: string, run: () => Promise<T>): Promise<T>;
  };
  dataset: {
    // The delegated caller must reconfirm even when a previous attempt wrote a snapshot.
    prepare?(job: ClassExportJob): Promise<ClassExportSnapshot>;
    // A snapshot is private and idempotent by job ID, including after failed writes or retries.
    // A write that finishes after job expiry must abort or remove its temporary data.
    snapshot(job: ClassExportJob): Promise<ClassExportSnapshot>;
    progress(snapshot: ClassExportSnapshot): AsyncIterable<ClassExportProgressRow>;
    // Use a stable projection and enforce moderation of both replies and their parent threads.
    discussion(snapshot: ClassExportSnapshot): AsyncIterable<ClassExportDiscussionRow>;
    // The source rechecks current moderation, upload revocation and the snapshot attachment binding.
    media(snapshot: ClassExportSnapshot, recordId: string, attachmentId: string): Promise<AsyncIterable<Uint8Array> | null>;
    // Rechecks whether policy/data revocation invalidates an already-generated artifact.
    current(snapshot: ClassExportSnapshot, job: ClassExportJob): Promise<boolean>;
    // Idempotent by job ID, including if a snapshot was opened without saving its reference.
    remove(job: ClassExportJob): Promise<void>;
  };
  artifacts: {
    // Atomically publish one private object bound to the job ID and original binding, or leave none.
    // Honor expiresAt on writes, including when cleanup races a slow or crashed worker.
    put(job: ClassExportJob, chunks: AsyncIterable<Uint8Array>): Promise<void>;
    open(job: ClassExportJob): Promise<ReadableStream<Uint8Array> | null>;
    remove(job: ClassExportJob): Promise<void>;
    // Remove only a single attempt's key. Never delete a successor's artifact.
    discard?(job: ClassExportJob): Promise<void>;
  };
}
