// The dashboard and S11's CSV job consume the same authorized snapshot. The
// authority adapter must resolve the current classroom, grant and roster.
export interface ClassProgressFilter {
  classId: string;
  studentId?: string;
  from: string;
  until: string;
}

export type ClassProgressPurpose = "dashboard" | "progress_dataset";

export interface ClassProgressGrant {
  classId: string;
  targetLanguage: string;
  termStartsAt: string;
  termEndsAt: string;
  active: boolean;
  role: "student" | "teacher" | "co_teacher" | "parent" | "substitute";
  // Changes whenever the class policy, actor grant, or scope of this read changes.
  revision: string;
  staffMfa: boolean;
  exportReauthenticated: boolean;
  schoolAuthorizedParent: boolean;
  studentIds: readonly string[];
  groupsByStudent?: Readonly<Record<string, readonly string[]>>;
}

export interface ClassAssignmentRollup {
  studentId: string;
  assignmentId: string;
  startsAt: string;
  dueAt: string;
  expiresAt: string;
  removedAt: string | null;
  attempted: boolean;
  attempts: number;
  completedAt: string | null;
  firstAttemptAccuracy: number | null;
  mastered: boolean;
  activeSeconds: number;
}

export interface ClassStudentRollup {
  studentId: string;
  attempts: number;
  completions: number;
  activeSeconds: number;
}

export interface ClassProgressSnapshot {
  classId: string;
  targetLanguage: string;
  assignments: readonly ClassAssignmentRollup[];
  activity: readonly ClassStudentRollup[];
}

export interface ClassProgressScope {
  classId: string;
  targetLanguage: string;
  studentIds: readonly string[];
  groupsByStudent: Readonly<Record<string, readonly string[]>>;
  from: string;
  until: string;
  viewedAt: string;
}

export interface ClassProgressRead {
  actorId: string;
  purpose: ClassProgressPurpose;
  filter: ClassProgressFilter;
}

export interface ClassProgressDependencies {
  now(): Date;
  authorize(read: ClassProgressRead): Promise<ClassProgressGrant | null>;
  // Read assignment status/mastery/first grade as of until, and activity in
  // [from, until), from one storage snapshot. Return only matching target pairs.
  readSnapshot(scope: ClassProgressScope): Promise<ClassProgressSnapshot | null>;
  // Atomically reauthorize the exact read, compare its scope revision and audit
  // the view and each returned subject. False discards the snapshot.
  confirmAndAudit(
    read: ClassProgressRead,
    revision: string,
    scope: ClassProgressScope,
    subjects: readonly string[],
  ): Promise<boolean>;
}

export const CLASS_PROGRESS_COLUMNS = [
  "row_kind",
  "class_id",
  "target_language",
  "student_id",
  "assignment_id",
  "due_at",
  "status",
  "late",
  "completed_at",
  "attempted",
  "attempts",
  "completions",
  "first_attempt_accuracy",
  "mastered",
  "active_seconds",
] as const;

export interface ClassProgressAssignmentRow {
  row_kind: "assignment";
  class_id: string;
  target_language: string;
  student_id: string;
  assignment_id: string;
  due_at: string;
  status: "assigned" | "attempted" | "overdue" | "expired" | "removed" | "completed";
  late: boolean;
  completed_at: string | null;
  attempted: boolean;
  attempts: number;
  completions: null;
  first_attempt_accuracy: number | null;
  mastered: boolean;
  active_seconds: number;
}

export interface ClassProgressActivityRow {
  row_kind: "class_activity";
  class_id: string;
  target_language: string;
  student_id: string;
  assignment_id: null;
  due_at: null;
  status: null;
  late: null;
  completed_at: null;
  attempted: null;
  attempts: number;
  completions: number;
  first_attempt_accuracy: null;
  mastered: null;
  active_seconds: number;
}

export type ClassProgressRow = ClassProgressAssignmentRow | ClassProgressActivityRow;

export interface ClassProgressAggregate {
  assignments: number;
  completedAssignments: number;
  masteredAssignments: number;
  attempts: number;
  completions: number;
  activeSeconds: number;
}

export type ClassDashboard =
  | { visibility: "detail"; rows: ClassProgressAssignmentRow[]; activity: ClassProgressActivityRow[] }
  | { visibility: "aggregate"; totals: ClassProgressAggregate };

export interface ClassProgressDataset {
  columns: typeof CLASS_PROGRESS_COLUMNS;
  rows: ClassProgressRow[];
}

export type ClassProgressResult<T> = { ok: true; value: T } | { ok: false; reason: "invalid_window" | "forbidden" };

function parseInstant(value: string): number {
  // Semantics are independent of server timezone. Calendar-only values and
  // local wall time have ambiguous boundaries and are rejected.
  const parts = /^(\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2})(?:\.(\d{1,3}))?(?:Z|[+-]\d{2}:\d{2})$/.exec(value);
  if (!parts) return NaN;
  const [, dateTime, fraction = ""] = parts;
  const civilTime = dateTime + "." + fraction.padEnd(3, "0") + "Z";
  const civilMillis = Date.parse(civilTime);
  if (!Number.isFinite(civilMillis) || new Date(civilMillis).toISOString() !== civilTime) return NaN;
  return Date.parse(value);
}

function allowedSubjects(
  grant: ClassProgressGrant | null,
  read: ClassProgressRead,
  now: number,
): string[] | null {
  if (!grant || !grant.active || grant.classId !== read.filter.classId || !grant.targetLanguage || !grant.revision) return null;
  const termStart = parseInstant(grant.termStartsAt);
  const termEnd = parseInstant(grant.termEndsAt);
  const staff = grant.role === "teacher" || grant.role === "co_teacher";
  const readUntil = staff ? termEnd + 30 * 24 * 60 * 60 * 1000 : termEnd;
  if (!(termStart <= now && now < readUntil)) return null;
  const { studentId } = read.filter;
  const inGrant = new Set(grant.studentIds);
  if (studentId !== undefined && !inGrant.has(studentId)) return null;
  switch (grant.role) {
    case "teacher":
    case "co_teacher":
      if (!grant.staffMfa || (read.purpose === "progress_dataset" && !grant.exportReauthenticated)) return null;
      return studentId === undefined ? [...inGrant].sort() : [studentId];
    case "student":
      if (read.purpose !== "dashboard" || !inGrant.has(read.actorId) || (studentId !== undefined && studentId !== read.actorId)) {
        return null;
      }
      return [read.actorId];
    case "parent":
      if (read.purpose !== "dashboard" || !grant.schoolAuthorizedParent || studentId === undefined) return null;
      return [studentId];
    case "substitute":
      return null;
  }
}

type ClassProgressProjectionScope = Pick<ClassProgressScope, "classId" | "targetLanguage" | "studentIds" | "until">;

function assignmentRow(scope: ClassProgressProjectionScope, rollup: ClassAssignmentRollup): ClassProgressAssignmentRow {
  const due = parseInstant(rollup.dueAt);
  const until = parseInstant(scope.until);
  const completed = rollup.completedAt === null ? null : parseInstant(rollup.completedAt);
  const removed = rollup.removedAt === null ? null : parseInstant(rollup.removedAt);
  const status = completed !== null
    ? "completed"
    : removed !== null && removed < until
    ? "removed"
    : parseInstant(rollup.expiresAt) < until
    ? "expired"
    : due < until
    ? "overdue"
    : rollup.attempted
    ? "attempted"
    : "assigned";
  return {
    row_kind: "assignment",
    class_id: scope.classId,
    target_language: scope.targetLanguage,
    student_id: rollup.studentId,
    assignment_id: rollup.assignmentId,
    due_at: rollup.dueAt,
    status,
    late: completed === null ? due < until : completed > due,
    completed_at: rollup.completedAt,
    attempted: rollup.attempted,
    attempts: rollup.attempts,
    completions: null,
    first_attempt_accuracy: rollup.firstAttemptAccuracy,
    mastered: rollup.mastered,
    active_seconds: rollup.activeSeconds,
  };
}

function activityRow(scope: ClassProgressProjectionScope, rollup: ClassStudentRollup): ClassProgressActivityRow {
  return {
    row_kind: "class_activity",
    class_id: scope.classId,
    target_language: scope.targetLanguage,
    student_id: rollup.studentId,
    assignment_id: null,
    due_at: null,
    status: null,
    late: null,
    completed_at: null,
    attempted: null,
    attempts: rollup.attempts,
    completions: rollup.completions,
    first_attempt_accuracy: null,
    mastered: null,
    active_seconds: rollup.activeSeconds,
  };
}

function compareIds(a: string, b: string): number {
  return a < b ? -1 : a > b ? 1 : 0;
}

/** Projects the exact same scoped snapshot for a dashboard or an audited export. */
export function projectClassProgressSnapshot(
  snapshot: ClassProgressSnapshot | null,
  scope: ClassProgressProjectionScope,
): { rows: ClassProgressAssignmentRow[]; activity: ClassProgressActivityRow[] } | null {
  const subjects = new Set(scope.studentIds);
  if (
    !snapshot || snapshot.classId !== scope.classId || snapshot.targetLanguage !== scope.targetLanguage ||
    snapshot.assignments.some((row) => !subjects.has(row.studentId)) ||
    snapshot.activity.some((row) => !subjects.has(row.studentId))
  ) return null;

  const rows = snapshot.assignments.map((row) => assignmentRow(scope, row)).sort((a, b) =>
    compareIds(a.student_id, b.student_id) || compareIds(a.assignment_id, b.assignment_id)
  );
  const activity = snapshot.activity.map((row) => activityRow(scope, row)).sort((a, b) => compareIds(a.student_id, b.student_id));
  return { rows, activity };
}

function aggregate(
  rows: readonly ClassProgressAssignmentRow[],
  activity: readonly ClassProgressActivityRow[],
): ClassProgressAggregate {
  return {
    assignments: rows.length,
    completedAssignments: rows.filter((row) => row.status === "completed").length,
    masteredAssignments: rows.filter((row) => row.mastered).length,
    attempts: activity.reduce((sum, row) => sum + row.attempts, 0),
    completions: activity.reduce((sum, row) => sum + row.completions, 0),
    activeSeconds: activity.reduce((sum, row) => sum + row.active_seconds, 0),
  };
}

async function readProgress(
  read: ClassProgressRead,
  deps: ClassProgressDependencies,
): Promise<ClassProgressResult<ClassDashboard>> {
  const { filter } = read;
  const from = parseInstant(filter.from);
  const until = parseInstant(filter.until);
  const now = deps.now().getTime();
  if (!(from < until && until <= now)) return { ok: false, reason: "invalid_window" };
  const grant = await deps.authorize(read);
  const studentIds = allowedSubjects(grant, read, now);
  if (!grant || !studentIds) return { ok: false, reason: "forbidden" };
  const { revision, role } = grant;

  const termFrom = parseInstant(grant.termStartsAt);
  const termUntil = parseInstant(grant.termEndsAt);
  if (from < termFrom || until > termUntil) return { ok: false, reason: "invalid_window" };
  const groupsByStudent = Object.fromEntries(studentIds.map((id) => [id, [...(grant.groupsByStudent?.[id] ?? [])]]));
  const scope = {
    classId: grant.classId,
    targetLanguage: grant.targetLanguage,
    studentIds,
    groupsByStudent,
    from: filter.from,
    until: filter.until,
    viewedAt: new Date(now).toISOString(),
  };
  const projection = projectClassProgressSnapshot(await deps.readSnapshot(scope), scope);
  if (!projection) return { ok: false, reason: "forbidden" };
  const { rows, activity } = projection;
  if (!await deps.confirmAndAudit(read, revision, scope, studentIds)) return { ok: false, reason: "forbidden" };

  const value: ClassDashboard = role === "parent"
    ? { visibility: "aggregate", totals: aggregate(rows, activity) }
    : { visibility: "detail", rows, activity };
  return { ok: true, value };
}

export function readClassDashboard(
  actorId: string,
  filter: ClassProgressFilter,
  deps: ClassProgressDependencies,
): Promise<ClassProgressResult<ClassDashboard>> {
  return readProgress({ actorId, filter, purpose: "dashboard" }, deps);
}

// Each run fetches a whole snapshot and rechecks authorization. The export job
// owns serialization and artifact access, including a fresh download grant.
export async function readClassProgressDataset(
  actorId: string,
  filter: ClassProgressFilter,
  deps: ClassProgressDependencies,
): Promise<ClassProgressResult<ClassProgressDataset>> {
  const result = await readProgress({ actorId, filter, purpose: "progress_dataset" }, deps);
  if (!result.ok) return result;
  if (result.value.visibility !== "detail") return { ok: false, reason: "forbidden" };
  return { ok: true, value: { columns: CLASS_PROGRESS_COLUMNS, rows: [...result.value.rows, ...result.value.activity] } };
}

export interface ClassProgressDatabase {
  rpc(
    name: "read_classroom_progress_snapshot",
    args: {
      p_class_id: string;
      p_target_language: string;
      p_student_ids: readonly string[];
      p_groups_by_student: Readonly<Record<string, readonly string[]>>;
      p_from: string;
      p_until: string;
      p_viewed_at: string;
    },
  ): PromiseLike<{ data: unknown; error: unknown }>;
}

/** Service-only Supabase adapter. */
export async function readClassroomProgressSnapshot(
  db: ClassProgressDatabase,
  scope: ClassProgressScope,
): Promise<ClassProgressSnapshot | null> {
  const { data, error } = await db.rpc("read_classroom_progress_snapshot", {
    p_class_id: scope.classId,
    p_target_language: scope.targetLanguage,
    p_student_ids: scope.studentIds,
    p_groups_by_student: scope.groupsByStudent,
    p_from: scope.from,
    p_until: scope.until,
    p_viewed_at: scope.viewedAt,
  });
  if (error) throw new Error("Classroom progress snapshot lookup failed", { cause: error });
  return data as ClassProgressSnapshot | null;
}

export interface ClassProgressAssurance {
  // Derived from the verified session and the consumer's reauthentication.
  staffMfa: boolean;
  exportReauthenticated: boolean;
}

export interface ClassProgressAuthorityDatabase {
  rpc(
    name: "resolve_classroom_progress_grant",
    args: {
      p_actor_id: string;
      p_class_id: string;
      p_student_id: string | null;
      p_staff_mfa: boolean;
      p_export_reauthenticated: boolean;
      p_for_export: boolean;
      p_now: string;
    },
  ): PromiseLike<{ data: unknown; error: unknown }>;
}

/** S08 roster-backed authority for enrolled students and staff. */
export async function resolveRosterProgressGrant(
  db: ClassProgressAuthorityDatabase,
  read: ClassProgressRead,
  assurance: ClassProgressAssurance,
  now: Date,
): Promise<ClassProgressGrant | null> {
  const { data, error } = await db.rpc("resolve_classroom_progress_grant", {
    p_actor_id: read.actorId,
    p_class_id: read.filter.classId,
    p_student_id: read.filter.studentId ?? null,
    p_staff_mfa: assurance.staffMfa,
    p_export_reauthenticated: assurance.exportReauthenticated,
    p_for_export: read.purpose === "progress_dataset",
    p_now: now.toISOString(),
  });
  if (error) throw new Error("Classroom progress grant lookup failed", { cause: error });
  return data as ClassProgressGrant | null;
}

export interface ClassProgressAuditDatabase {
  // This client carries the same signed-in actor's access token as the request.
  rpc(
    name: "confirm_classroom_progress_read",
    args: {
      p_class_id: string;
      p_student_id: string | null;
      p_target_language: string;
      p_from: string;
      p_until: string;
      p_for_export: boolean;
      p_revision: string;
    },
  ): PromiseLike<{ data: unknown; error: unknown }>;
}

/** Connect the service-only roster/snapshot reads and the signed-in S08 audit. */
export function rosterClassProgressDependencies(
  db: ClassProgressAuthorityDatabase & ClassProgressDatabase,
  actorDb: ClassProgressAuditDatabase,
  assurance: ClassProgressAssurance,
  now: () => Date,
): ClassProgressDependencies {
  return {
    now,
    authorize: (read) => resolveRosterProgressGrant(db, read, assurance, now()),
    readSnapshot: (scope) => readClassroomProgressSnapshot(db, scope),
    async confirmAndAudit(read, revision, scope) {
      const { data, error } = await actorDb.rpc("confirm_classroom_progress_read", {
        p_class_id: scope.classId,
        p_student_id: read.filter.studentId ?? null,
        p_target_language: scope.targetLanguage,
        p_from: scope.from,
        p_until: scope.until,
        p_for_export: read.purpose === "progress_dataset",
        p_revision: revision,
      });
      if (error) {
        const code = typeof error === "object" && error !== null && "code" in error ? error.code : null;
        if (code === "OK401" || code === "OK403" || code === "OK428") return false;
        throw new Error("Classroom progress audit failed", { cause: error });
      }
      return data === true;
    },
  };
}
