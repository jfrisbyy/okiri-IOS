import type { ClassroomAssignmentRemover, ClassroomAssignmentWriter, ClassroomFocusEdit, ClassroomFocusWriter } from "./classroom_assignment_store.ts";
import { type ClassroomActivityDependencies, recordClassroomActivity } from "./classroom_activity.ts";
import {
  type ClassroomAssignment,
  type ClassroomAssignmentWritePorts,
  type ClassroomSteeringPorts,
  type ClassroomTarget,
  compileClassSteering,
  saveClassAssignment,
} from "./classroom_assignments.ts";
import { type ClassroomInput, type ClassroomOperations, ClassroomRequestError, createClassroomHandler } from "./classroom_http.ts";
import { type ClassroomLifecycleReader, readActiveClassroom } from "./classroom_lifecycle.ts";
import {
  archiveClassroom,
  ClassroomLifecycleConflict,
  type ClassroomManagementStore,
  createClassroom,
  type NewClassroom,
} from "./classroom_management.ts";
import {
  type ClassProgressDependencies,
  type ClassProgressFilter,
  readClassDashboard,
  readClassProgressDataset,
} from "./classroom_progress.ts";

export interface ClassroomSession {
  readonly actorId: string;
  /** Resolve a current grant including the class policy revision observed by the resolver. */
  readGrant(classId: string): Promise<{ organizationId: string; policyRevision: number } | null>;
  lifecycle: ClassroomLifecycleReader;
  management: ClassroomManagementStore;
  assignments: ClassroomAssignmentWritePorts | ClassroomAssignmentWriter;
  focus?: ClassroomFocusWriter;
  removeAssignment?: ClassroomAssignmentRemover;
  steering: ClassroomSteeringPorts;
  activity: ClassroomActivityDependencies;
  progress: ClassProgressDependencies;
  now(): Date;
}

function stringField(input: ClassroomInput, key: string): string {
  const value = input[key];
  if (typeof value !== "string" || !value.length) throw new ClassroomRequestError("invalid_input");
  return value;
}

const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/;
const grades = ["K", "1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "higher_ed", "adult_programme"] as const;
const targetLevels = ["A1", "A2", "B1", "B2", "C1", "C2"] as const;
const maturityCeilings = [0, 7, 10, 13, 16] as const;
const gradeCeilings: Record<NewClassroom["grade"], NewClassroom["maturity_ceiling"]> = {
  K: 0,
  "1": 0,
  "2": 7,
  "3": 7,
  "4": 10,
  "5": 10,
  "6": 10,
  "7": 10,
  "8": 10,
  "9": 13,
  "10": 13,
  "11": 13,
  "12": 13,
  higher_ed: 16,
  adult_programme: 16,
};

function allowed<T>(values: readonly T[], candidate: unknown): candidate is T {
  return values.some((value) => value === candidate);
}

function idField(input: ClassroomInput, key: string): string {
  const id = stringField(input, key).toLowerCase();
  if (!uuid.test(id)) throw new ClassroomRequestError("invalid_input");
  return id;
}

function newClassroom(input: ClassroomInput): NewClassroom {
  const {
    grade,
    targetLevel,
    newsEnabled = false,
    maturityCeiling = 0,
    blockedFlags = [],
  } = input;
  const name = stringField(input, "name").trim();
  const targetLanguage = stringField(input, "targetLanguage");
  const termStart = Date.parse(stringField(input, "termStartsAt"));
  const termEnd = Date.parse(stringField(input, "termEndsAt"));
  if (
    !allowed(grades, grade) || !allowed(targetLevels, targetLevel) ||
    !allowed(maturityCeilings, maturityCeiling) || maturityCeiling > gradeCeilings[grade] ||
    typeof newsEnabled !== "boolean" || !Array.isArray(blockedFlags) ||
    blockedFlags.length > 48 || blockedFlags.some((flag) => typeof flag !== "string" || !/^[a-z][a-z0-9_]{0,39}$/.test(flag)) ||
    !name || name.length > 160 || !/^[a-z]{2,3}$/.test(targetLanguage) || !(termStart < termEnd)
  ) throw new ClassroomRequestError("invalid_input");

  return {
    id: idField(input, "id"),
    organization_id: idField(input, "organizationId"),
    name,
    target_language: targetLanguage,
    target_level: targetLevel,
    grade,
    term_starts_at: new Date(termStart).toISOString(),
    term_ends_at: new Date(termEnd).toISOString(),
    news_enabled: newsEnabled,
    maturity_ceiling: maturityCeiling,
    blocked_flags: [...new Set(blockedFlags as string[])].sort(),
  };
}

async function manage<T>(operation: () => Promise<T>): Promise<T> {
  try {
    return await operation();
  } catch (error) {
    if (error instanceof ClassroomLifecycleConflict) throw new ClassroomRequestError("conflict");
    throw error;
  }
}

function progressFilter(input: ClassroomInput): ClassProgressFilter {
  return {
    classId: idField(input, "classId"),
    ...(input.studentId === undefined ? {} : { studentId: idField(input, "studentId") }),
    from: stringField(input, "from"),
    until: stringField(input, "until"),
  };
}

function assignmentInput(input: ClassroomInput): ClassroomAssignment {
  const { targetKind, subjectKind, pacing, allowLate } = input;
  if (
    (targetKind !== "class" && targetKind !== "group" && targetKind !== "student") ||
    (targetKind === "class" && input.targetId != null) ||
    (subjectKind !== "concept" && subjectKind !== "item") ||
    (pacing !== "all_at_once" && pacing !== "spread") ||
    typeof allowLate !== "boolean"
  ) throw new ClassroomRequestError("invalid_input");
  const target: ClassroomTarget = targetKind === "class"
    ? { target_kind: targetKind, target_id: null }
    : { target_kind: targetKind, target_id: idField(input, "targetId") };

  const subjectId = stringField(input, "subjectId");
  if (subjectId.length > 256 || subjectId.trim() !== subjectId) throw new ClassroomRequestError("invalid_input");

  return {
    ...target,
    id: idField(input, "id"),
    class_id: idField(input, "classId"),
    subject_kind: subjectKind,
    subject_id: subjectId,
    starts_at: stringField(input, "startsAt"),
    due_at: stringField(input, "dueAt"),
    expires_at: stringField(input, "expiresAt"),
    pacing,
    allow_late: allowLate,
    removed_at: null,
  };
}

function focusInput(input: ClassroomInput): ClassroomFocusEdit {
  const id = idField(input, "id");
  const classId = idField(input, "classId");
  if (input.mode === "remove") return { mode: "remove", id, classId };
  const { targetKind, concepts, strength } = input;
  if (
    input.mode !== "set" || (targetKind !== "class" && targetKind !== "group" && targetKind !== "student") ||
    (targetKind === "class" && input.targetId != null) ||
    !Array.isArray(concepts) || !concepts.length ||
    concepts.some((concept) => typeof concept !== "string" || !concept.length || concept.length > 256 || concept.trim() !== concept) ||
    (strength !== 1 && strength !== 2 && strength !== 3)
  ) throw new ClassroomRequestError("invalid_input");
  const target: ClassroomTarget = targetKind === "class"
    ? { target_kind: targetKind, target_id: null }
    : { target_kind: targetKind, target_id: idField(input, "targetId") };
  return {
    ...target,
    id,
    classId,
    mode: "set",
    concepts: [...new Set(concepts as string[])],
    strength,
    startsAt: stringField(input, "startsAt"),
    endsAt: stringField(input, "endsAt"),
  };
}

/** The session factory must verify identity and bind each port to that session's authorization context. */
export function createClassroomService(
  authenticate: (request: Request) => Promise<ClassroomSession | null>,
): (request: Request) => Promise<Response> {
  return createClassroomHandler(async (request): Promise<ClassroomOperations | null> => {
    const session = await authenticate(request);
    if (!session) return null;
    const { actorId } = session;
    return {
      readClass: async (input) => {
        const classId = idField(input, "classId");
        const grant = await session.readGrant(classId);
        if (!grant) throw new ClassroomRequestError("unavailable");
        const classroom = await readActiveClassroom(session.lifecycle, classId, grant.organizationId, session.now());
        const currentGrant = classroom && await session.readGrant(classId);
        if (
          !classroom || !currentGrant || currentGrant.organizationId !== classroom.organization_id ||
          currentGrant.policyRevision !== classroom.policy_revision
        ) throw new ClassroomRequestError("unavailable");
        return classroom;
      },
      createClass: (input) => manage(() => createClassroom(session.management, actorId, newClassroom(input))),
      archiveClass: (input) => manage(() => archiveClassroom(session.management, actorId, idField(input, "classId"))),
      saveAssignment: async (input) => {
        const assignment = assignmentInput(input);
        const status = typeof session.assignments === "function"
          ? await session.assignments(assignment)
          : await saveClassAssignment(actorId, assignment, session.assignments);
        if (status !== "created") throw new ClassroomRequestError(status === "denied" ? "forbidden" : "invalid_input");
        return { status };
      },
      removeAssignment: async (input) => {
        if (!session.removeAssignment) throw new ClassroomRequestError("unavailable");
        const removed = await session.removeAssignment(idField(input, "classId"), idField(input, "assignmentId"));
        if (!removed) throw new ClassroomRequestError("forbidden");
        return { status: "removed" };
      },
      saveFocus: async (input) => {
        if (!session.focus) throw new ClassroomRequestError("unavailable");
        const status = await session.focus(focusInput(input));
        if (status === "denied") throw new ClassroomRequestError("forbidden");
        if (status === "invalid_focus" || status === "ineligible") throw new ClassroomRequestError("invalid_input");
        return { status };
      },
      compileSteering: async (input) => {
        const plan = await compileClassSteering(actorId, idField(input, "classId"), session.steering, session.now().getTime());
        if (!plan) throw new ClassroomRequestError("unavailable");
        return plan;
      },
      recordActivity: async (input) => {
        const result = await recordClassroomActivity(session.activity, actorId, input, session.now());
        switch (result.status) {
          case "invalid":
            throw new ClassroomRequestError("invalid_input");
          case "denied":
            throw new ClassroomRequestError("forbidden");
          case "conflict":
            throw new ClassroomRequestError("conflict");
          default:
            return result;
        }
      },
      readDashboard: async (input) => {
        const result = await readClassDashboard(actorId, progressFilter(input), session.progress);
        if (!result.ok) throw new ClassroomRequestError(result.reason === "forbidden" ? "forbidden" : "invalid_input");
        return result.value;
      },
      readProgressDataset: async (input) => {
        const result = await readClassProgressDataset(actorId, progressFilter(input), session.progress);
        if (!result.ok) throw new ClassroomRequestError(result.reason === "forbidden" ? "forbidden" : "invalid_input");
        return result.value;
      },
    };
  });
}
