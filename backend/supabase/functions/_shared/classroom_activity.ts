// This channel records school activity independently of the personal events
// collector. Offline queues carry this origin plus the same operation ID.
export interface ClassroomActivityInput {
  classId: string;
  targetLanguage: string;
  assignmentId: string | null;
  grantId: string;
  operationId: string;
  itemId: string;
  evidenceId: string;
}

export type ClassroomActivityMode = "interpretive" | "interpersonal" | "presentational" | "review";
export type ClassroomActivityAgeBand = "13_17" | "18_plus";
export type ClassroomActivityEvidence =
  & Pick<
    ClassroomActivityInput,
    "classId" | "targetLanguage" | "assignmentId" | "itemId" | "evidenceId" | "grantId"
  >
  & {
    studentId: string;
    ageBand: ClassroomActivityAgeBand;
    policyRevision: number;
    occurredAt: string;
    mode: ClassroomActivityMode;
    attempted: boolean;
    completed: boolean;
    accuracy: number | null;
    mastered: boolean;
    foregroundSeconds: number;
    capSeconds: number;
  };

export type CreditedClassroomActivity = ClassroomActivityInput & {
  studentId: string;
  occurredAt: string;
  mode: ClassroomActivityMode;
  attempted: boolean;
  completed: boolean;
  accuracy: number | null;
  mastered: boolean;
  activeSeconds: number;
};

export type ClassroomActivityResult =
  | { status: "credited" | "duplicate"; activity: CreditedClassroomActivity }
  | { status: "invalid" | "denied" | "conflict" };

export interface ClassroomActivityDependencies {
  // Resolve this actor's current enrollment, assignment target, eligibility
  // and authoritative item evidence in the origin class at every submission.
  // Accuracy, completion, capped foreground time and mastery come from the
  // activity/evaluation service. The client supplies only evidence references.
  resolveEvidence(
    studentId: string,
    input: ClassroomActivityInput,
    now: Date,
  ): Promise<ClassroomActivityEvidence | null>;

  // Atomically check the original enrollment and class policy revision, and insert or fetch
  // the original credit. Resolve a conflicting operation or reused evidence
  // as conflict, and an inactive or changed origin as denied.
  persistActivity(
    activity: CreditedClassroomActivity,
    policyRevision: number,
    ageBand: ClassroomActivityAgeBand,
  ): Promise<ClassroomActivityResult>;
}

const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/;
const language = /^[a-z]{2,3}(?:-[A-Za-z0-9]{2,8})*$/;
const modes: readonly ClassroomActivityMode[] = ["interpretive", "interpersonal", "presentational", "review"];
const minActivitySeconds = 20;

export function parseClassroomActivity(value: unknown): ClassroomActivityInput | null {
  if (!value || typeof value !== "object") return null;
  const { classId, targetLanguage, assignmentId = null, grantId, operationId, itemId, evidenceId } = value as Record<string, unknown>;
  if (
    typeof classId !== "string" || !uuid.test(classId) ||
    typeof targetLanguage !== "string" || targetLanguage.length > 32 || !language.test(targetLanguage) ||
    (assignmentId !== null && (typeof assignmentId !== "string" || !uuid.test(assignmentId))) ||
    typeof grantId !== "string" || !uuid.test(grantId) ||
    typeof operationId !== "string" || !uuid.test(operationId) ||
    typeof evidenceId !== "string" || !uuid.test(evidenceId) ||
    typeof itemId !== "string" || itemId.length < 1 || itemId.length > 256 || itemId.trim() !== itemId
  ) return null;

  return { classId, targetLanguage, assignmentId, grantId, operationId, itemId, evidenceId };
}

export async function recordClassroomActivity(
  dependencies: ClassroomActivityDependencies,
  authenticatedActorId: string,
  value: unknown,
  now = new Date(),
): Promise<ClassroomActivityResult> {
  if (!uuid.test(authenticatedActorId)) return { status: "denied" };
  const input = parseClassroomActivity(value);
  if (!input) return { status: "invalid" };
  const evidence = await dependencies.resolveEvidence(authenticatedActorId, input, now);
  if (
    !evidence || evidence.studentId !== authenticatedActorId || evidence.classId !== input.classId ||
    evidence.targetLanguage !== input.targetLanguage || evidence.assignmentId !== input.assignmentId ||
    evidence.itemId !== input.itemId || evidence.evidenceId !== input.evidenceId || evidence.grantId !== input.grantId
  ) return { status: "denied" };

  const occurredAt = Date.parse(evidence.occurredAt);
  const { accuracy, attempted, completed, mastered, foregroundSeconds, capSeconds, mode, policyRevision, ageBand } = evidence;
  if (
    !Number.isFinite(occurredAt) || occurredAt > now.getTime() ||
    !Number.isSafeInteger(policyRevision) || policyRevision < 1 ||
    (ageBand !== "13_17" && ageBand !== "18_plus") || !modes.includes(mode) ||
    typeof attempted !== "boolean" || typeof completed !== "boolean" || typeof mastered !== "boolean" ||
    (accuracy !== null && (!attempted || !Number.isFinite(accuracy) || accuracy < 0 || accuracy > 1)) ||
    !Number.isFinite(foregroundSeconds) || foregroundSeconds < 0 ||
    !Number.isSafeInteger(capSeconds) || capSeconds < 0 || capSeconds > 2147483647
  ) return { status: "denied" };
  const activeSeconds = foregroundSeconds >= minActivitySeconds ? Math.floor(Math.min(foregroundSeconds, capSeconds)) : 0;
  if (!attempted && !completed && !mastered && activeSeconds === 0) return { status: "denied" };

  return dependencies.persistActivity(
    {
      ...input,
      studentId: authenticatedActorId,
      occurredAt: new Date(occurredAt).toISOString(),
      mode,
      attempted,
      completed,
      accuracy,
      mastered,
      activeSeconds,
    },
    policyRevision,
    ageBand,
  );
}

interface ClassroomActivityDatabase {
  rpc(
    method: "persist_classroom_activity",
    params: Record<string, string | number | boolean | null>,
  ): PromiseLike<{ data: unknown; error: { message: string } | null }>;
}

export async function persistClassroomActivity(
  database: ClassroomActivityDatabase,
  activity: CreditedClassroomActivity,
  policyRevision: number,
  ageBand: ClassroomActivityAgeBand,
): Promise<ClassroomActivityResult> {
  const { data, error } = await database.rpc("persist_classroom_activity", {
    p_class_id: activity.classId,
    p_student_id: activity.studentId,
    p_grant_id: activity.grantId,
    p_age_band: ageBand,
    p_operation_id: activity.operationId,
    p_evidence_id: activity.evidenceId,
    p_assignment_id: activity.assignmentId,
    p_target_language: activity.targetLanguage,
    p_item_id: activity.itemId,
    p_activity_mode: activity.mode,
    p_attempted: activity.attempted,
    p_completed: activity.completed,
    p_accuracy: activity.accuracy,
    p_mastered: activity.mastered,
    p_active_seconds: activity.activeSeconds,
    p_occurred_at: activity.occurredAt,
    p_policy_revision: policyRevision,
  });
  if (error) throw new Error("Could not persist classroom activity");
  // The SQL contract returns the stored row, including a duplicate's original
  // result. Copy only the declared service result fields.
  const result = data as {
    status: "credited" | "duplicate" | "denied" | "conflict";
    activity?: {
      occurred_at: string;
      activity_mode: ClassroomActivityMode;
      attempted: boolean;
      completed: boolean;
      accuracy: number | null;
      mastered: boolean;
      active_seconds: number;
    };
  } | null;
  if (result?.status === "denied" || result?.status === "conflict") return { status: result.status };
  if ((result?.status !== "credited" && result?.status !== "duplicate") || !result.activity) {
    throw new Error("Unexpected classroom activity persistence result");
  }
  const saved = result.activity;
  return {
    status: result.status,
    activity: {
      ...activity,
      occurredAt: saved.occurred_at,
      mode: saved.activity_mode,
      attempted: saved.attempted,
      completed: saved.completed,
      accuracy: saved.accuracy,
      mastered: saved.mastered,
      activeSeconds: saved.active_seconds,
    },
  };
}
