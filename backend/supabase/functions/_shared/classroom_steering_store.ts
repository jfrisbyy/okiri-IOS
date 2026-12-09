import type {
  ClassroomAssignment,
  ClassroomFocus,
  ClassroomLearnerScope,
  ClassroomSteeringInputs,
  ClassroomSteeringPorts,
} from "./classroom_assignments.ts";
import type { Db } from "./runtime.ts";

export interface ClassroomSteeringPolicy {
  ageBand: "13_17" | "18_plus";
  grade: string;
  targetLevel: string;
  maturityCeiling: 0 | 7 | 10 | 13 | 16;
  blockedFlags: string[];
}

interface ClassroomSteeringSnapshot {
  scope: ClassroomLearnerScope & { accessEndsAt: string };
  policy: ClassroomSteeringPolicy;
  assignments: ClassroomAssignment[];
  focus: ClassroomFocus[];
  completedIds: string[];
}

interface ClassroomSteeringProfile extends Omit<ClassroomSteeringInputs, "assignments" | "completedIds"> {
  /** Changes with the learner snapshot, district rules, focus, or catalogue eligibility. */
  revision: string;
  /** Earliest expiry of any authoritative policy or catalogue snapshot used. */
  validUntil: string;
}

export interface ClassroomSteeringProfiles {
  /**
   * Load the current profile and S09 content decisions for this scope. Return
   * null when a required authority or policy is absent. Profile data stays on
   * the server and only compiled candidate references leave this service.
   */
  read(scope: ClassroomLearnerScope, policy: ClassroomSteeringPolicy): Promise<ClassroomSteeringProfile | null>;
  isCurrent(scope: ClassroomLearnerScope, policy: ClassroomSteeringPolicy, revision: string): Promise<boolean>;
}

/** Bind the learner to the JWT-authenticated S08 roster and persisted S10 stores. */
export function bindRosterClassroomSteering(
  callerDb: Pick<Db, "rpc">,
  serviceDb: Pick<Db, "rpc">,
  actorId: string,
  profiles: ClassroomSteeringProfiles,
  clock = Date.now,
): ClassroomSteeringPorts {
  const inputsByScope = new WeakMap<ClassroomLearnerScope, {
    snapshot: ClassroomSteeringSnapshot;
    profile: ClassroomSteeringProfile;
    accessEndsAt: number;
  }>();

  async function readSnapshot(classId: string, grantId: string): Promise<ClassroomSteeringSnapshot | null> {
    const { data, error } = await serviceDb.rpc("classroom_steering_snapshot", {
      p_actor_id: actorId,
      p_class_id: classId,
      p_roster_grant_id: grantId,
    });
    if (error) throw new Error(`Classroom steering lookup failed: ${error.code}`);
    const snapshot: ClassroomSteeringSnapshot | null = data;
    return snapshot?.scope.classId === classId && snapshot.scope.learnerId === actorId &&
        snapshot.scope.grantRevision === grantId
      ? snapshot
      : null;
  }

  return {
    async learnerScope(requestedActorId, classId) {
      if (requestedActorId !== actorId) return null;
      const { data, error } = await callerDb.rpc("school_workspace_grants");
      if (error) throw new Error(`Classroom steering grant lookup failed: ${error.code}`);
      if (!Array.isArray(data)) return null;
      const grantIds = data
        .filter((entry) => entry?.class_id === classId && entry.role === "student" && typeof entry.grant_id === "string")
        .map((entry) => entry.grant_id as string)
        .sort();
      if (!grantIds.length) return null;
      const snapshot = await readSnapshot(classId, grantIds[0]);
      if (!snapshot) return null;

      const profile = await profiles.read(snapshot.scope, snapshot.policy);
      if (!profile?.revision) return null;
      const accessEndsAt = Math.min(Date.parse(snapshot.scope.accessEndsAt), Date.parse(profile.validUntil));
      if (!Number.isFinite(accessEndsAt) || !(clock() < accessEndsAt)) return null;
      const scope: ClassroomLearnerScope = {
        ...snapshot.scope,
        accessEndsAt: new Date(accessEndsAt).toISOString(),
        steeringRevision: JSON.stringify([snapshot.scope.steeringRevision, profile.revision]),
      };
      inputsByScope.set(scope, { snapshot, profile, accessEndsAt });
      return scope;
    },
    inputs(scope) {
      const resolved = inputsByScope.get(scope);
      if (!resolved) throw new Error("Classroom steering inputs require the resolved scope");
      const { snapshot, profile } = resolved;
      return Promise.resolve({
        focus: [...snapshot.focus, ...profile.focus.filter((entry) => entry.source === "parent")],
        concepts: profile.concepts,
        items: profile.items,
        assignments: snapshot.assignments,
        completedIds: snapshot.completedIds,
      });
    },
    async confirm(scope) {
      const resolved = inputsByScope.get(scope);
      if (!resolved) return false;
      const { snapshot, profile, accessEndsAt } = resolved;
      if (!await profiles.isCurrent(snapshot.scope, snapshot.policy, profile.revision)) return false;
      const current = await readSnapshot(scope.classId, scope.grantRevision);
      return current?.scope.steeringRevision === snapshot.scope.steeringRevision && clock() < accessEndsAt;
    },
  };
}
