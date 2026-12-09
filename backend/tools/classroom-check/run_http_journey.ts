// Fixture bindings for the classroom HTTP/service journey. Run on loopback.
import { type ClassroomSession, createClassroomService } from "../../supabase/functions/_shared/classroom_service.ts";
import { ClassroomRequestError } from "../../supabase/functions/_shared/classroom_http.ts";
import type { ClassroomLifecycle } from "../../supabase/functions/_shared/classroom_lifecycle.ts";
import { bindRosterClassroomAssignments } from "../../supabase/functions/_shared/classroom_assignment_store.ts";
import type { ClassroomAssignmentPreview } from "../../supabase/functions/_shared/classroom_assignment_store.ts";
import type { Db } from "../../supabase/functions/_shared/runtime.ts";
import type { ClassroomAssignment, ClassroomLearnerScope, ClassroomTarget } from "../../supabase/functions/_shared/classroom_assignments.ts";
import type { CreditedClassroomActivity } from "../../supabase/functions/_shared/classroom_activity.ts";
import type { ClassroomManagementTransaction } from "../../supabase/functions/_shared/classroom_management.ts";

const id = (suffix: string) => `10000000-0000-4000-8000-${suffix.padStart(12, "0")}`;
const classA = id("a1"), classB = id("b1"), classC = id("c1"), org = id("10");
const groupA = id("21"), grantA = id("31"), grantB = id("32"), assignmentId = id("41");
const evidenceId = id("51"), operationId = id("61");
const decisionTime = "2026-12-08T12:00:00.000Z";
const evaluatedAt = "2026-12-08T11:00:00.000Z";
const termStart = "2026-09-01T00:00:00.000Z", termEnd = "2027-01-31T00:00:00.000Z";
const invalid = () => {
  throw new ClassroomRequestError("forbidden");
};
const actors = [
  { name: "TEACHER", id: id("101"), role: "teacher", scope: [classA, classB], mfa: true },
  { name: "CO_TEACHER", id: id("102"), role: "co_teacher", scope: [classA], mfa: true },
  { name: "CO_TEACHER_LOW", id: id("102"), role: "co_teacher", scope: [classA], mfa: false },
  { name: "STUDENT", id: id("103"), role: "student", scope: [classA, classB], mfa: false },
  { name: "B_STUDENT", id: id("104"), role: "student", scope: [classB], mfa: false },
  { name: "PARENT", id: id("105"), role: "parent", scope: [], mfa: false },
  { name: "EXPIRED_SUBSTITUTE", id: id("106"), role: "substitute", scope: [], mfa: true },
  { name: "TEEN", id: id("107"), role: "student", scope: [classA], mfa: false },
] as const;
type Actor = typeof actors[number];
const student = actors[3];
const credentialToActor = new Map<string, Actor>(actors.map((actor) => [crypto.randomUUID(), actor]));
const classrooms = new Map<string, ClassroomLifecycle>([classA, classB].map((id) => [id, {
  id,
  organization_id: org,
  target_language: "fr",
  term_starts_at: termStart,
  term_ends_at: termEnd,
  lifecycle_state: "active",
  lifecycle_effective_at: termStart,
  news_enabled: id === classB,
  policy_revision: 1,
}]));
const assignments = new Map<string, ClassroomAssignment>();
const activity = new Map<string, CreditedClassroomActivity>();
const auditableReads = new Map<string, number>();
const writeStatuses: string[] = [];

function currentClass(actor: Actor, classId: string) {
  const classroom = classrooms.get(classId);
  if (classroom?.lifecycle_state !== "active") return null;
  if (classId === classC && actor.name === "TEACHER") return classroom;
  if ((actor.role === "co_teacher" || actor.role === "teacher") && !actor.mfa) return null;
  return (actor.scope as readonly string[]).includes(classId) ? classroom : null;
}

function learnerScope(actor: Actor, classId: string): ClassroomLearnerScope | null {
  const classroom = currentClass(actor, classId);
  if (!classroom || actor.role !== "student") return null;
  return {
    classId,
    learnerId: actor.id,
    language: classroom.target_language,
    groupIds: classId === classA && actor.id === student.id ? [groupA] : [],
    policyRevision: String(classroom.policy_revision),
    grantRevision: classId === classA ? grantA : grantB,
    steeringRevision: String(assignments.size),
    newsEnabled: classroom.news_enabled,
  };
}

function inputs(scope: ClassroomLearnerScope) {
  return {
    assignments: [...assignments.values()].filter((a) => a.class_id === scope.classId),
    focus: [],
    concepts: [
      { id: "fr-structure", language: "fr", state: "blocked" as const, prerequisites: ["fr-agreement"] },
      { id: "fr-agreement", language: "fr", state: "reachable" as const, prerequisites: [] },
    ],
    items: [
      { id: "synthetic-news", language: "fr", kind: "news", eligible: true },
      { id: "synthetic-practice", language: "fr", kind: "micro", eligible: true },
    ],
    completedIds: [...activity.values()].flatMap((a) =>
      a.classId === scope.classId && a.studentId === scope.learnerId && a.completed && a.assignmentId ? [a.assignmentId] : []
    ),
  };
}

const management: ClassroomManagementTransaction = {
  authorizeCreate: async (actor, candidate) => {
    if (actor !== actors[0].id || candidate.organization_id !== org) invalid();
  },
  lockOrInsertProvisioning: async (candidate) => {
    const classroom = classrooms.get(candidate.id) ?? {
      ...candidate,
      lifecycle_state: "provisioning" as const,
      lifecycle_effective_at: decisionTime,
      policy_revision: 1,
    };
    classrooms.set(classroom.id, classroom);
    return classroom;
  },
  lockForArchive: async (actor, classId) => {
    const classroom = classrooms.get(classId);
    if (actor !== actors[0].id || !classroom) return invalid();
    return classroom;
  },
  ensureOwner: async () => {},
  revokeAccess: async () => {},
  setLifecycle: async (classId, state) => {
    const previous = classrooms.get(classId)!;
    const next = { ...previous, lifecycle_state: state, policy_revision: previous.policy_revision + 1 };
    classrooms.set(classId, next);
    return next;
  },
};

function syntheticStaff(actor: Actor, classId: string) {
  if (
    (actor.role !== "teacher" && actor.role !== "co_teacher") ||
    !currentClass(actor, classId)
  ) return null;
  return {
    actorId: actor.id,
    rosterGrantId: `synthetic-${actor.id}-${classId}`,
    mfa: actor.mfa,
  };
}

function rosterPreview(
  actor: Actor,
  classId: string,
  target: ClassroomTarget,
): ClassroomAssignmentPreview | null {
  const classroom = currentClass(actor, classId);
  if (!classroom || !syntheticStaff(actor, classId)) return null;
  return {
    classId,
    policyRevision: classroom.policy_revision,
    language: classroom.target_language,
    newsEnabled: classroom.news_enabled,
    recipients: actors.flatMap((recipient) => {
      const scope = learnerScope(recipient, classId);
      if (
        !scope ||
        (target.target_kind === "student" &&
          scope.learnerId !== target.target_id) ||
        (target.target_kind === "group" &&
          !scope.groupIds.includes(target.target_id))
      ) return [];
      return [{
        grantId: scope.grantRevision,
        learnerId: recipient.id,
        ageBand: recipient.name === "TEEN" ? "13_17" as const : "18_plus" as const,
        validFrom: termStart,
        validUntil: termEnd,
      }];
    }),
  };
}

function syntheticAssignmentDb(actor: Actor): Pick<Db, "rpc"> {
  return {
    rpc: async (name: string, params: Record<string, unknown>) => {
      if (name === "school_workspace_grants") {
        const data = [...classrooms.keys()].flatMap((classId) => {
          const staff = syntheticStaff(actor, classId);
          return staff ? [{ class_id: classId, role: actor.role, grant_id: staff.rosterGrantId }] : [];
        });
        return { data, error: null };
      }
      const record = (params.p_assignment ??
        {
          class_id: params.p_class_id,
          target_kind: params.p_target_kind,
          target_id: params.p_target_id,
        }) as ClassroomAssignment;
      const staff = syntheticStaff(actor, record.class_id);
      const preview = staff && params.p_staff_grant_id === staff.rosterGrantId &&
          params.p_actor_id === actor.id && params.p_mfa === true
        ? rosterPreview(actor, record.class_id, record)
        : null;
      if (name === "classroom_assignment_preview") {
        return { data: preview, error: null };
      }
      if (
        name === "create_classroom_assignment" && preview &&
        !assignments.has(record.id) &&
        JSON.stringify(preview) === JSON.stringify(params.p_preview)
      ) {
        assignments.set(record.id, record);
        return { data: true, error: null };
      }
      return { data: false, error: null };
    },
  } as unknown as Pick<Db, "rpc">;
}

const authenticate = async (request: Request): Promise<ClassroomSession | null> => {
  const token = request.headers.get("Authorization")?.match(/^Bearer (.+)$/)?.[1];
  const actor = token && credentialToActor.get(token);
  if (!actor) return null;

  return {
    actorId: actor.id,
    now: () => new Date(decisionTime),
    lifecycle: { readClassroom: async (classId) => classrooms.get(classId) ?? null },
    readGrant: async (classId) => {
      const classroom = currentClass(actor, classId);
      return classroom && { organizationId: classroom.organization_id, policyRevision: classroom.policy_revision };
    },
    management: { transaction: (run) => run(management) },
    assignments: bindRosterClassroomAssignments(
      syntheticAssignmentDb(actor),
      syntheticAssignmentDb(actor),
      actor.id,
      {
        scope: async (recipient, preview) => {
          const learner = actors.find((candidate) => candidate.id === recipient.learnerId);
          return learner ? learnerScope(learner, preview.classId) : null;
        },
        inputs: (scope) => Promise.resolve(inputs(scope)),
      },
    ),
    steering: {
      learnerScope: async (_, classId) => learnerScope(actor, classId),
      inputs: async (scope) => inputs(scope),
    },
    activity: {
      resolveEvidence: async (actorId, input) => {
        const scope = learnerScope(actor, input.classId);
        if (
          actorId !== student.id || !scope || input.grantId !== scope.grantRevision || input.classId !== classA ||
          input.assignmentId !== assignmentId || input.itemId !== "synthetic-practice" || input.evidenceId !== evidenceId ||
          input.targetLanguage !== "fr" || !assignments.has(assignmentId)
        ) return null;
        return {
          ...input,
          studentId: actor.id,
          policyRevision: Number(scope.policyRevision),
          ageBand: "18_plus",
          occurredAt: evaluatedAt,
          mode: "interpretive",
          attempted: true,
          completed: true,
          accuracy: 0,
          mastered: false,
          foregroundSeconds: 40,
          capSeconds: 30,
        };
      },
      persistActivity: async (entry) => {
        const existing = activity.get(entry.operationId);
        if (existing) {
          writeStatuses.push("duplicate");
          return { status: "duplicate", activity: existing };
        }
        writeStatuses.push("credited");
        activity.set(entry.operationId, entry);
        return { status: "credited", activity: entry };
      },
    },
    progress: {
      now: () => new Date(decisionTime),
      authorize: async ({ filter, purpose }) => {
        const classroom = currentClass(actor, filter.classId);
        if (!classroom) return null;
        return {
          classId: filter.classId,
          targetLanguage: classroom.target_language,
          termStartsAt: classroom.term_starts_at,
          termEndsAt: classroom.term_ends_at,
          active: true,
          role: actor.role,
          revision: String(classroom.policy_revision),
          staffMfa: actor.mfa,
          exportReauthenticated: actor.role === "teacher" && purpose === "progress_dataset",
          schoolAuthorizedParent: false,
          studentIds: actor.role === "student" ? [actor.id] : [student.id],
        };
      },
      readSnapshot: async (scope) => {
        const entries = [...activity.values()].filter((a) => a.classId === scope.classId && scope.studentIds.includes(a.studentId));
        return {
          classId: scope.classId,
          targetLanguage: scope.targetLanguage,
          assignments: entries.flatMap((entry) => {
            const a = entry.assignmentId && assignments.get(entry.assignmentId);
            if (!a) return [];
            return [{
              studentId: entry.studentId,
              assignmentId: a.id,
              startsAt: a.starts_at,
              dueAt: a.due_at,
              expiresAt: a.expires_at,
              removedAt: a.removed_at,
              attempted: entry.attempted,
              attempts: 1,
              completedAt: entry.occurredAt,
              firstAttemptAccuracy: entry.accuracy,
              mastered: entry.mastered,
              activeSeconds: entry.activeSeconds,
            }];
          }),
          activity: entries.map((entry) => ({
            studentId: entry.studentId,
            attempts: 1,
            completions: 1,
            activeSeconds: entry.activeSeconds,
          })),
        };
      },
      confirmAndAudit: async ({ filter, purpose }, revision) => {
        if (String(currentClass(actor, filter.classId)?.policy_revision) !== revision) return false;
        auditableReads.set(purpose, (auditableReads.get(purpose) ?? 0) + 1);
        return true;
      },
    },
  };
};

const caseFor = (name: string, actor: string | undefined, action: string, input: object, status: number, expect: object) => ({
  name,
  actor,
  action,
  input,
  status,
  expect,
});
const cmdA = { classId: classA }, cmdB = { classId: classB };
const dates = { from: "2026-12-08T00:00:00.000Z", until: decisionTime };
const reportA = { ...cmdA, ...dates }, reportB = { ...cmdB, ...dates };
const submit = {
  classId: classA,
  targetLanguage: "fr",
  assignmentId,
  grantId: grantA,
  operationId,
  evidenceId,
  itemId: "synthetic-practice",
};
const assignment = {
  ...cmdA,
  id: assignmentId,
  targetKind: "group",
  targetId: groupA,
  subjectKind: "concept",
  subjectId: "fr-structure",
  startsAt: "2026-12-08T01:00:00.000Z",
  dueAt: "2026-12-14T01:00:00.000Z",
  expiresAt: "2026-12-14T01:00:00.000Z",
  pacing: "spread",
  allowLate: false,
};
const newsAssignment = {
  ...assignment,
  targetKind: "class",
  targetId: null,
  subjectKind: "item",
  subjectId: "synthetic-news",
};
const credited = { accuracy: 0, attempted: true, completed: true, mastered: false, activeSeconds: 30 };
const completed = {
  class_id: classA,
  status: "completed",
  attempted: true,
  mastered: false,
  first_attempt_accuracy: 0,
  active_seconds: 30,
};
const activityRow = { class_id: classA, completions: 1, first_attempt_accuracy: null, active_seconds: 30 };
const cases = [
  caseFor("signed-out read", undefined, "readClass", cmdA, 401, { error: "unauthenticated" }),
  caseFor("student opens class A", "STUDENT", "readClass", cmdA, 200, {
    result: { id: classA, target_language: "fr", news_enabled: false },
  }),
  caseFor("same student opens class B", "STUDENT", "readClass", cmdB, 200, {
    result: { id: classB, target_language: "fr", news_enabled: true },
  }),
  caseFor("B-only student's direct A link", "B_STUDENT", "readClass", cmdA, 404, { error: "unavailable" }),
  caseFor("teen reads class A", "TEEN", "readClass", cmdA, 200, { result: { id: classA } }),
  caseFor(
    "teacher creates class",
    "TEACHER",
    "createClass",
    {
      id: classC,
      organizationId: org,
      name: "Synthetic French C",
      targetLanguage: "fr",
      targetLevel: "A2",
      grade: "higher_ed",
      termStartsAt: termStart,
      termEndsAt: termEnd,
    },
    200,
    { result: { id: classC, lifecycle_state: "active" } },
  ),
  caseFor("learner cannot assign to group A", "STUDENT", "saveAssignment", assignment, 403, { error: "forbidden" }),
  caseFor("co-teacher without MFA cannot assign to group A", "CO_TEACHER_LOW", "saveAssignment", assignment, 403, {
    error: "forbidden",
  }),
  caseFor("teacher assigns to group A", "TEACHER", "saveAssignment", assignment, 200, { result: { status: "created" } }),
  caseFor("A group sees prerequisite", "STUDENT", "compileSteering", cmdA, 200, {
    result: { scope: { classId: classA, newsEnabled: false }, prerequisites: [{ assignmentId, conceptId: "fr-agreement" }] },
  }),
  caseFor("B has no A prerequisite", "STUDENT", "compileSteering", cmdB, 200, {
    result: { scope: { classId: classB, newsEnabled: true }, prerequisites: [] },
  }),
  caseFor("teacher cannot assign news in A", "TEACHER", "saveAssignment", { ...newsAssignment, id: id("42") }, 400, {
    error: "invalid_input",
  }),
  caseFor("teacher can assign the same news in B", "TEACHER", "saveAssignment", { ...newsAssignment, classId: classB, id: id("43") }, 200, {
    result: { status: "created" },
  }),
  caseFor("student sees assigned news in B", "STUDENT", "compileSteering", cmdB, 200, {
    result: { assignments: [{ subjectId: "synthetic-news" }] },
  }),
  caseFor("student returns to A without B news", "STUDENT", "compileSteering", cmdA, 200, {
    result: { assignments: [] },
  }),
  [
    caseFor("concurrent submission one", "STUDENT", "recordActivity", submit, 200, { result: { activity: credited } }),
    caseFor("concurrent submission two", "STUDENT", "recordActivity", submit, 200, { result: { activity: credited } }),
  ],
  caseFor("later retry returns the same credit", "STUDENT", "recordActivity", submit, 200, {
    result: { status: "duplicate", activity: credited },
  }),
  caseFor("invalid replay of A evidence into B", "STUDENT", "recordActivity", { ...submit, classId: classB }, 403, { error: "forbidden" }),
  caseFor("student self A dashboard", "STUDENT", "readDashboard", reportA, 200, {
    result: { visibility: "detail", rows: [completed], activity: [activityRow] },
  }),
  caseFor("student self B dashboard", "STUDENT", "readDashboard", reportB, 200, {
    result: { visibility: "detail", rows: [], activity: [] },
  }),
  caseFor("co-teacher A dashboard", "CO_TEACHER", "readDashboard", reportA, 200, { result: { visibility: "detail", rows: [completed] } }),
  caseFor("co-teacher low assurance A dashboard", "CO_TEACHER_LOW", "readDashboard", reportA, 403, { error: "forbidden" }),
  caseFor("co-teacher B dashboard", "CO_TEACHER", "readDashboard", reportB, 403, { error: "forbidden" }),
  caseFor("parent with no school grant", "PARENT", "readDashboard", { ...reportA, studentId: student.id }, 403, { error: "forbidden" }),
  caseFor("expired substitute A dashboard", "EXPIRED_SUBSTITUTE", "readDashboard", reportA, 403, { error: "forbidden" }),
  caseFor("expired substitute A export", "EXPIRED_SUBSTITUTE", "readProgressDataset", reportA, 403, { error: "forbidden" }),
  caseFor("co-teacher export without reauthentication", "CO_TEACHER", "readProgressDataset", reportA, 403, { error: "forbidden" }),
  caseFor("teacher A dataset matches dashboard", "TEACHER", "readProgressDataset", reportA, 200, {
    result: {
      rows: [
        { from: ["student self A dashboard", "result", "rows", 0] },
        { from: ["student self A dashboard", "result", "activity", 0] },
      ],
    },
  }),
  caseFor("teacher archives A", "TEACHER", "archiveClass", cmdA, 200, { result: { lifecycle_state: "archived" } }),
  caseFor("saved A link after archive", "STUDENT", "readClass", cmdA, 404, { error: "unavailable" }),
  caseFor("offline replay after A archive", "STUDENT", "recordActivity", submit, 403, { error: "forbidden" }),
  caseFor("B route still available", "STUDENT", "readClass", cmdB, 200, { result: { id: classB } }),
];

const server = Deno.serve({ hostname: "127.0.0.1", port: 0, onListen: () => {} }, createClassroomService(authenticate));
try {
  const runner = new Deno.Command("python3", {
    args: [
      decodeURIComponent(new URL("./run_journey.py", import.meta.url).pathname),
      `http://127.0.0.1:${server.addr.port}/classroom`,
      "-",
    ],
    env: Object.fromEntries([...credentialToActor].map(([credential, actor]) => [`OKIRI_CLASSROOM_JWT_${actor.name}`, credential])),
    stdin: "piped",
    stdout: "inherit",
    stderr: "inherit",
  }).spawn();
  const input = runner.stdin.getWriter();
  await input.write(new TextEncoder().encode(JSON.stringify(cases)));
  await input.close();
  const status = await runner.status;
  if (!status.success) Deno.exitCode = status.code;
  if (
    status.success && (
      auditableReads.get("dashboard") !== 3 || auditableReads.get("progress_dataset") !== 1 || activity.size !== 1 ||
      writeStatuses.filter((status) => status === "credited").length !== 1 || writeStatuses.filter((status) =>
          status === "duplicate"
        ).length !== 2
    )
  ) {
    throw new Error("Unexpected audit or ledger count");
  }
} finally {
  await server.shutdown();
}
