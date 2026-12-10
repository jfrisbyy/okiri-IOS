import {
  type ClassroomAssignment,
  type ClassroomLearnerScope,
  type ClassroomSteeringInputs,
  type ClassroomTarget,
  saveClassAssignment,
} from "./classroom_assignments.ts";
import type { Db } from "./runtime.ts";

export interface ClassroomStaffAuthority {
  actorId: string;
  rosterGrantId: string;
  /** Server-verified MFA for the authenticated actor. */
  mfa: boolean;
}

export interface ClassroomAssignmentRecipient {
  grantId: string;
  learnerId: string;
  ageBand: "13_17" | "18_plus";
  validFrom: string;
  validUntil: string;
}

export interface ClassroomAssignmentPreview {
  classId: string;
  policyRevision: number;
  language: string;
  newsEnabled: boolean;
  recipients: ClassroomAssignmentRecipient[];
}

export interface ClassroomAssignmentEligibility {
  /** Resolve school eligibility using the exact S08 roster grant and preview. */
  scope(
    recipient: ClassroomAssignmentRecipient,
    preview: ClassroomAssignmentPreview,
  ): Promise<ClassroomLearnerScope | null>;
  inputs(scope: ClassroomLearnerScope): Promise<ClassroomSteeringInputs>;
}

export type ClassroomAssignmentWriter = (assignment: ClassroomAssignment) => ReturnType<typeof saveClassAssignment>;

async function staffGrant(
  callerDb: Pick<Db, "rpc">,
  classId: string,
): Promise<string | null> {
  const { data, error } = await callerDb.rpc("school_workspace_grants");
  if (error) throw new Error(`Classroom staff grant lookup failed: ${error.code}`);
  if (!Array.isArray(data)) return null;
  const grant = data.find((entry) =>
    entry?.class_id === classId && (entry.role === "teacher" || entry.role === "co_teacher") &&
    typeof entry.grant_id === "string"
  );
  return grant?.grant_id ?? null;
}

function staffParams(staff: ClassroomStaffAuthority) {
  return { p_actor_id: staff.actorId, p_staff_grant_id: staff.rosterGrantId, p_mfa: staff.mfa };
}

async function previewTarget(
  db: Pick<Db, "rpc">,
  staff: ClassroomStaffAuthority,
  classId: string,
  target: ClassroomTarget,
  eligibility: ClassroomAssignmentEligibility,
): Promise<{ preview: ClassroomAssignmentPreview; scopes: ClassroomLearnerScope[] } | null> {
  const { data, error } = await db.rpc("classroom_assignment_preview", {
    ...staffParams(staff),
    p_class_id: classId,
    p_target_kind: target.target_kind,
    p_target_id: target.target_id,
  });
  if (error) throw new Error(`Classroom steering preview failed: ${error.code}`);
  if (!data || data.classId !== classId || !Array.isArray(data.recipients)) return null;
  const preview: ClassroomAssignmentPreview = data;
  const scopes = await Promise.all(preview.recipients.map(async (recipient) => {
    const scope = await eligibility.scope(recipient, preview);
    if (
      !scope || scope.classId !== preview.classId || scope.learnerId !== recipient.learnerId ||
      scope.grantRevision !== recipient.grantId || scope.policyRevision !== String(preview.policyRevision) ||
      scope.language !== preview.language || scope.newsEnabled !== preview.newsEnabled
    ) return null;
    return scope;
  }));
  if (!scopes.length || scopes.some((scope) => scope === null)) return null;
  return { preview, scopes: scopes.filter((scope) => scope !== null) };
}

/**
 * Bind a verified identity and its JWT-authenticated database client to the writer.
 * S08 returns current staff grants from this client only when it has verified MFA.
 */
export function bindRosterClassroomAssignments(
  callerDb: Pick<Db, "rpc">,
  serviceDb: Pick<Db, "rpc">,
  actorId: string,
  eligibility: ClassroomAssignmentEligibility,
): ClassroomAssignmentWriter {
  return async (assignment) => {
    const rosterGrantId = await staffGrant(callerDb, assignment.class_id);
    if (!rosterGrantId) return "denied";
    return saveRosterClassAssignment(serviceDb, { actorId, rosterGrantId, mfa: true }, assignment, eligibility);
  };
}

export type ClassroomAssignmentRemover = (classId: string, assignmentId: string) => Promise<boolean>;

export function bindRosterClassroomAssignmentRemoval(
  callerDb: Pick<Db, "rpc">,
  serviceDb: Pick<Db, "rpc">,
  actorId: string,
): ClassroomAssignmentRemover {
  return async (classId, assignmentId) => {
    const rosterGrantId = await staffGrant(callerDb, classId);
    if (!rosterGrantId) return false;
    const { data, error } = await serviceDb.rpc("remove_classroom_assignment", {
      ...staffParams({ actorId, rosterGrantId, mfa: true }),
      p_class_id: classId,
      p_assignment_id: assignmentId,
    });
    if (error) throw new Error(`Classroom assignment removal failed: ${error.code}`);
    return data === true;
  };
}

/**
 * Service-role adapter. The caller supplies authenticated staff identity and
 * authoritative content eligibility. The RPC compares the exact preview
 * against current roster and class policy before persisting the assignment.
 */
export function saveRosterClassAssignment(
  db: Pick<Db, "rpc">,
  staff: ClassroomStaffAuthority,
  assignment: ClassroomAssignment,
  eligibility: ClassroomAssignmentEligibility,
): ReturnType<typeof saveClassAssignment> {
  let preview: ClassroomAssignmentPreview | undefined;
  return saveClassAssignment(staff.actorId, assignment, {
    async assignmentRecipients(_actorId, record) {
      const target = await previewTarget(db, staff, record.class_id, record, eligibility);
      if (!target) return null;
      preview = target.preview;
      return target.scopes;
    },
    inputs: (scope) => eligibility.inputs(scope),
    async insertAssignment(_actorId, record) {
      if (!preview) return false;
      const { data, error } = await db.rpc("create_classroom_assignment", {
        ...staffParams(staff),
        p_assignment: record,
        p_preview: preview,
      });
      if (error) throw new Error(`Classroom assignment insert failed: ${error.code}`);
      return data === true;
    },
  });
}

export type ClassroomFocusEdit =
  | { mode: "remove"; id: string; classId: string }
  | (ClassroomTarget & {
    mode: "set";
    id: string;
    classId: string;
    concepts: string[];
    strength: 1 | 2 | 3;
    startsAt: string;
    endsAt: string;
  });

export type ClassroomFocusWriter = (edit: ClassroomFocusEdit) => Promise<"created" | "removed" | "denied" | "invalid_focus" | "ineligible">;

export function bindRosterClassroomFocus(
  callerDb: Pick<Db, "rpc">,
  serviceDb: Pick<Db, "rpc">,
  actorId: string,
  eligibility: ClassroomAssignmentEligibility,
): ClassroomFocusWriter {
  return async (edit) => {
    const rosterGrantId = await staffGrant(callerDb, edit.classId);
    if (!rosterGrantId) return "denied";
    const staff = { actorId, rosterGrantId, mfa: true };
    if (edit.mode === "remove") {
      const { data, error } = await serviceDb.rpc("remove_classroom_focus", {
        ...staffParams(staff),
        p_class_id: edit.classId,
        p_focus_id: edit.id,
      });
      if (error) throw new Error(`Classroom focus removal failed: ${error.code}`);
      return data === true ? "removed" : "denied";
    }

    const start = Date.parse(edit.startsAt);
    const end = Date.parse(edit.endsAt);
    const maxFocusDurationMs = 42 * 86_400_000;
    if (!edit.concepts.length || !(start < end && end - start <= maxFocusDurationMs)) return "invalid_focus";
    const target = await previewTarget(serviceDb, staff, edit.classId, edit, eligibility);
    if (!target) return "denied";
    for (const scope of target.scopes) {
      const inputs = await eligibility.inputs(scope);
      if (!edit.concepts.every((id) => inputs.concepts.some((entry) => entry.id === id && entry.language === scope.language))) {
        return "ineligible";
      }
    }
    const { data, error } = await serviceDb.rpc("create_classroom_focus", {
      ...staffParams(staff),
      p_focus: {
        id: edit.id,
        class_id: edit.classId,
        target_kind: edit.target_kind,
        target_id: edit.target_id,
        concept_ids: edit.concepts,
        strength: edit.strength,
        starts_at: edit.startsAt,
        ends_at: edit.endsAt,
      },
      p_preview: target.preview,
    });
    if (error) throw new Error(`Classroom focus creation failed: ${error.code}`);
    return data === true ? "created" : "denied";
  };
}
