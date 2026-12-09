import type { Db } from "../_shared/runtime.ts";
import { type ClassExportBinding, ClassExportError, type ClassProgressDatasetRow } from "../_shared/class_export.ts";

interface ProgressGrant {
  role: "teacher" | "co_teacher";
  classId: string;
  targetLanguage: string;
  revision: string;
  termStartsAt: string;
  termEndsAt: string;
  studentIds: string[];
  groupsByStudent: Record<string, string[]>;
}

interface Rollup {
  studentId: string;
  attempts: number;
  activeSeconds: number;
}

interface Assignment extends Rollup {
  assignmentId: string;
  dueAt: string;
  expiresAt: string;
  removedAt: string | null;
  attempted: boolean;
  completedAt: string | null;
  firstAttemptAccuracy: number | null;
  mastered: boolean;
}

interface ProgressSnapshot {
  classId: string;
  targetLanguage: string;
  assignments: Assignment[];
  activity: (Rollup & { completions: number })[];
}

function status(item: Assignment, until: number): ClassProgressDatasetRow["status"] {
  if (item.completedAt !== null) return "completed";
  if (item.removedAt !== null && Date.parse(item.removedAt) < until) return "removed";
  if (Date.parse(item.expiresAt) < until) return "expired";
  if (Date.parse(item.dueAt) < until) return "overdue";
  return item.attempted ? "attempted" : "assigned";
}

function common(binding: ClassExportBinding, rollup: Rollup) {
  return {
    class_id: binding.classId,
    target_language: binding.targetLanguage,
    student_id: rollup.studentId,
    attempts: rollup.attempts,
    active_seconds: rollup.activeSeconds,
  };
}

// Resolve the expected current scope. The signed-in or delegated audit still
// has to authorize release for that scope.
export async function resolveProgressGrant(
  service: Db,
  binding: ClassExportBinding,
  now: Date,
): Promise<ProgressGrant> {
  const student = binding.scope.kind === "student" ? binding.scope.studentId : null;
  const { data: rawGrant, error: grantError } = await service.rpc("resolve_classroom_progress_grant", {
    p_actor_id: binding.accountId,
    p_class_id: binding.classId,
    p_student_id: student,
    p_staff_mfa: true,
    p_export_reauthenticated: true,
    p_for_export: true,
    p_now: now.toISOString(),
  });
  if (grantError) throw grantError;
  const grant: ProgressGrant | null = rawGrant;
  if (
    !grant || grant.classId !== binding.classId || grant.revision !== binding.scopeRevision ||
    grant.targetLanguage !== binding.targetLanguage || (grant.role !== "teacher" && grant.role !== "co_teacher") ||
    !Array.isArray(grant.studentIds) || new Set(grant.studentIds).size !== grant.studentIds.length ||
    Date.parse(binding.window.start) < Date.parse(grant.termStartsAt) ||
    Date.parse(binding.window.end) > Math.min(now.getTime(), Date.parse(grant.termEndsAt)) ||
    (student !== null && (grant.studentIds.length !== 1 || grant.studentIds[0] !== student))
  ) throw new ClassExportError("forbidden");
  return grant;
}

// The signed-in path releases rows only after the actor client commits the audit.
export async function readAuditedProgress(
  service: Db,
  actor: Db,
  binding: ClassExportBinding,
  now: Date,
): Promise<ClassProgressDatasetRow[]> {
  const grant = await resolveProgressGrant(service, binding, now);
  const student = binding.scope.kind === "student" ? binding.scope.studentId : null;

  const { data: rawSnapshot, error: snapshotError } = await service.rpc("read_classroom_progress_snapshot", {
    p_class_id: binding.classId,
    p_target_language: binding.targetLanguage,
    p_student_ids: grant.studentIds,
    p_groups_by_student: grant.groupsByStudent,
    p_from: binding.window.start,
    p_until: binding.window.end,
    p_viewed_at: now.toISOString(),
  });
  if (snapshotError) throw snapshotError;
  const snapshot: ProgressSnapshot | null = rawSnapshot;
  const authorized = new Set(grant.studentIds);
  if (
    !snapshot || snapshot.classId !== binding.classId || snapshot.targetLanguage !== binding.targetLanguage ||
    snapshot.assignments.some((item) => !authorized.has(item.studentId)) ||
    snapshot.activity.some((item) => !authorized.has(item.studentId))
  ) throw new ClassExportError("forbidden");

  const { data: confirmed, error: auditError } = await actor.rpc("confirm_classroom_progress_read", {
    p_class_id: binding.classId,
    p_student_id: student,
    p_target_language: binding.targetLanguage,
    p_from: binding.window.start,
    p_until: binding.window.end,
    p_for_export: true,
    p_revision: grant.revision,
  });
  if (auditError && !["OK401", "OK403", "OK428"].includes(auditError.code)) throw auditError;
  if (confirmed !== true) throw new ClassExportError("forbidden");

  const until = Date.parse(binding.window.end);
  return [
    ...snapshot.assignments.map((item): ClassProgressDatasetRow => ({
      ...common(binding, item),
      row_kind: "assignment",
      assignment_id: item.assignmentId,
      due_at: item.dueAt,
      status: status(item, until),
      late: item.completedAt === null ? Date.parse(item.dueAt) < until : Date.parse(item.completedAt) > Date.parse(item.dueAt),
      completed_at: item.completedAt,
      attempted: item.attempted,
      completions: null,
      first_attempt_accuracy: item.firstAttemptAccuracy,
      mastered: item.mastered,
    })),
    ...snapshot.activity.map((item): ClassProgressDatasetRow => ({
      ...common(binding, item),
      row_kind: "class_activity",
      assignment_id: null,
      due_at: null,
      status: null,
      late: null,
      completed_at: null,
      attempted: null,
      completions: item.completions,
      first_attempt_accuracy: null,
      mastered: null,
    })),
  ];
}
