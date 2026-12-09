import {
  type ClassroomAssignment,
  type ClassroomLearnerScope,
  type ClassroomSteeringInputs,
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
    const { data, error } = await callerDb.rpc("school_workspace_grants");
    if (error) throw new Error(`Classroom assignment grant lookup failed: ${error.code}`);
    if (!Array.isArray(data)) return "denied";
    const grant = data.find((entry) =>
      entry.class_id === assignment.class_id && (entry.role === "teacher" || entry.role === "co_teacher") &&
      typeof entry.grant_id === "string"
    );
    if (!grant) return "denied";
    return saveRosterClassAssignment(serviceDb, { actorId, rosterGrantId: grant.grant_id, mfa: true }, assignment, eligibility);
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
  const actorParams = {
    p_actor_id: staff.actorId,
    p_staff_grant_id: staff.rosterGrantId,
    p_mfa: staff.mfa,
  };
  let preview: ClassroomAssignmentPreview | undefined;
  return saveClassAssignment(staff.actorId, assignment, {
    async assignmentRecipients(_actorId, record) {
      const { data, error } = await db.rpc("classroom_assignment_preview", {
        ...actorParams,
        p_class_id: record.class_id,
        p_target_kind: record.target_kind,
        p_target_id: record.target_id,
      });
      if (error) throw new Error(`Classroom assignment preview failed: ${error.code}`);
      if (!data || data.classId !== record.class_id || !Array.isArray(data.recipients)) return null;
      const current: ClassroomAssignmentPreview = data;
      const scopes = await Promise.all(current.recipients.map(async (recipient) => {
        const scope = await eligibility.scope(recipient, current);
        if (
          !scope || scope.classId !== current.classId || scope.learnerId !== recipient.learnerId ||
          scope.grantRevision !== recipient.grantId || scope.policyRevision !== String(current.policyRevision) ||
          scope.language !== current.language || scope.newsEnabled !== current.newsEnabled
        ) return null;
        return scope;
      }));
      if (scopes.some((scope) => scope === null)) return null;
      preview = current;
      return scopes.filter((scope) => scope !== null);
    },
    inputs: (scope) => eligibility.inputs(scope),
    async insertAssignment(_actorId, record) {
      if (!preview) return false;
      const { data, error } = await db.rpc("create_classroom_assignment", {
        ...actorParams,
        p_assignment: record,
        p_preview: preview,
      });
      if (error) throw new Error(`Classroom assignment insert failed: ${error.code}`);
      return data === true;
    },
  });
}
