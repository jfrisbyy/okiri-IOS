import assert from "node:assert/strict";
import {
  CLASS_PROGRESS_COLUMNS,
  type ClassProgressDependencies,
  type ClassProgressGrant,
  type ClassProgressSnapshot,
  readClassDashboard,
  readClassProgressDataset,
  rosterClassProgressDependencies,
} from "../_shared/classroom_progress.ts";

const CLASS_A = "10000000-0000-4000-8000-0000000000a1";
const CLASS_B = "10000000-0000-4000-8000-0000000000b1";
const TEACHER = "20000000-0000-4000-8000-000000000001";
const LEARNER = "20000000-0000-4000-8000-000000000002";
const B_LEARNER = "20000000-0000-4000-8000-000000000003";
const FILTER = { classId: CLASS_A, from: "2026-12-02T00:00:00Z", until: "2026-12-07T00:00:00Z" };
const NOW = new Date("2026-12-09T00:00:00Z");

function synthetic() {
  const grant: ClassProgressGrant = {
    classId: CLASS_A,
    targetLanguage: "fr",
    termStartsAt: "2026-12-01T00:00:00Z",
    termEndsAt: "2026-12-12T00:00:00Z",
    active: true,
    role: "teacher",
    revision: "synthetic-1",
    staffMfa: true,
    exportReauthenticated: true,
    schoolAuthorizedParent: false,
    studentIds: [LEARNER],
  };
  const assignment = {
    studentId: LEARNER,
    assignmentId: "30000000-0000-4000-8000-000000000001",
    startsAt: "2026-12-01T00:00:00Z",
    dueAt: "2026-12-04T00:00:00Z",
    expiresAt: "2026-12-08T00:00:00Z",
    removedAt: null,
    attempted: true,
    attempts: 2,
    completedAt: "2026-12-05T00:00:00Z",
    firstAttemptAccuracy: 0,
    mastered: false,
    activeSeconds: 120,
  };
  const snapshot: ClassProgressSnapshot = {
    classId: CLASS_A,
    targetLanguage: "fr",
    assignments: [
      { ...assignment, assignmentId: "30000000-0000-4000-8000-000000000002", firstAttemptAccuracy: null },
      assignment,
    ],
    activity: [{ studentId: LEARNER, attempts: 5, completions: 2, activeSeconds: 305 }],
  };
  const audits: { purpose: string; students: readonly string[] }[] = [];
  const deps: ClassProgressDependencies = {
    now: () => NOW,
    authorize: (read) => Promise.resolve(read.filter.classId === grant.classId ? grant : null),
    readSnapshot: (scope) => {
      assert.equal(scope.classId, CLASS_A);
      assert.deepEqual(scope.studentIds, [LEARNER]);
      assert.equal(scope.targetLanguage, "fr");
      return Promise.resolve(snapshot);
    },
    confirmAndAudit: (read, revision, scope, students) => {
      if (revision !== grant.revision) return Promise.resolve(false);
      assert.equal(scope.classId, grant.classId);
      audits.push({ purpose: read.purpose, students });
      return Promise.resolve(true);
    },
  };
  return { deps, grant, snapshot, audits };
}

Deno.test("class progress dashboard and dataset share ordered rows, including zero and ungraded accuracy", async () => {
  const { deps, audits } = synthetic();
  const dashboard = await readClassDashboard(TEACHER, FILTER, deps);
  const csv = await readClassProgressDataset(TEACHER, FILTER, deps);
  assert(dashboard.ok && dashboard.value.visibility === "detail");
  assert(csv.ok);
  assert.deepEqual(csv.value.columns, CLASS_PROGRESS_COLUMNS);
  assert.deepEqual(csv.value.rows, [...dashboard.value.rows, ...dashboard.value.activity]);
  assert.deepEqual(csv.value.rows.map((row) => row.row_kind), ["assignment", "assignment", "class_activity"]);
  assert(csv.value.rows.every((row) => row.class_id === CLASS_A && row.target_language === "fr"));
  assert(csv.value.rows.every((row) => CLASS_PROGRESS_COLUMNS.every((column) => Object.hasOwn(row, column))));
  assert.equal(csv.value.rows[0].first_attempt_accuracy, 0);
  assert.equal(csv.value.rows[1].first_attempt_accuracy, null);
  assert.equal(csv.value.rows[0].status, "completed");
  assert.equal(csv.value.rows[0].late, true);
  assert.equal(csv.value.rows[2].active_seconds, 305);
  assert.deepEqual(audits, [
    { purpose: "dashboard", students: [LEARNER] },
    { purpose: "progress_dataset", students: [LEARNER] },
  ]);
});

Deno.test("class progress roles require exact class, subject, MFA, export reauth and parent authorization", async () => {
  const { deps, grant } = synthetic();
  const forbidden = { ok: false, reason: "forbidden" };
  assert.deepEqual(await readClassDashboard(TEACHER, { ...FILTER, classId: CLASS_B }, deps), forbidden);
  grant.role = "co_teacher";
  assert((await readClassDashboard(TEACHER, FILTER, deps)).ok);
  grant.staffMfa = false;
  assert.deepEqual(await readClassDashboard(TEACHER, FILTER, deps), forbidden);
  grant.staffMfa = true;
  grant.exportReauthenticated = false;
  assert.deepEqual(await readClassProgressDataset(TEACHER, FILTER, deps), forbidden);

  grant.role = "student";
  assert((await readClassDashboard(LEARNER, FILTER, deps)).ok);
  assert.deepEqual(await readClassDashboard(B_LEARNER, FILTER, deps), forbidden);
  assert.deepEqual(await readClassDashboard(LEARNER, { ...FILTER, studentId: B_LEARNER }, deps), forbidden);
  assert.deepEqual(await readClassProgressDataset(LEARNER, FILTER, deps), forbidden);

  grant.role = "substitute";
  assert.deepEqual(await readClassDashboard(TEACHER, FILTER, deps), forbidden);
  assert.deepEqual(await readClassProgressDataset(TEACHER, FILTER, deps), forbidden);

  const childFilter = { ...FILTER, studentId: LEARNER };
  grant.role = "parent";
  assert.deepEqual(await readClassDashboard(TEACHER, childFilter, deps), forbidden);
  grant.schoolAuthorizedParent = true;
  const parent = await readClassDashboard(TEACHER, childFilter, deps);
  assert.deepEqual(parent, {
    ok: true,
    value: {
      visibility: "aggregate",
      totals: { assignments: 2, completedAssignments: 2, masteredAssignments: 0, attempts: 5, completions: 2, activeSeconds: 305 },
    },
  });
  assert.deepEqual(await readClassProgressDataset(TEACHER, childFilter, deps), forbidden);
});

Deno.test("a changed grant during snapshot lookup prevents disclosure and an export rerun reauthorizes", async () => {
  const { deps, grant, snapshot, audits } = synthetic();
  assert((await readClassProgressDataset(TEACHER, FILTER, deps)).ok);
  deps.readSnapshot = () => {
    grant.revision = "synthetic-2";
    grant.active = false;
    return Promise.resolve(snapshot);
  };
  const forbidden = { ok: false, reason: "forbidden" };
  assert.deepEqual(await readClassProgressDataset(TEACHER, FILTER, deps), forbidden);
  assert.deepEqual(await readClassProgressDataset(TEACHER, FILTER, deps), forbidden);
  assert.equal(audits.length, 1);
});

Deno.test("a cross-scope snapshot and invalid time filters fail closed", async () => {
  const { deps, snapshot, audits } = synthetic();
  deps.readSnapshot = () => Promise.resolve({ ...snapshot, classId: CLASS_B });
  assert.deepEqual(await readClassDashboard(TEACHER, FILTER, deps), { ok: false, reason: "forbidden" });
  deps.readSnapshot = () =>
    Promise.resolve({ ...snapshot, activity: [{ studentId: B_LEARNER, attempts: 1, completions: 1, activeSeconds: 10 }] });
  assert.deepEqual(await readClassDashboard(TEACHER, FILTER, deps), { ok: false, reason: "forbidden" });
  for (const from of ["2026-12-02", "2026-12-02T00:00:00", "2026-11-31T00:00:00Z", FILTER.until]) {
    assert.deepEqual(await readClassDashboard(TEACHER, { ...FILTER, from }, deps), { ok: false, reason: "invalid_window" });
  }
  assert.equal(audits.length, 0);
});

Deno.test("S08 historical staff decision may read in-term records after term but student may only read during term", async () => {
  const { deps, grant } = synthetic();
  deps.now = () => new Date("2026-12-22T00:00:00Z");
  assert((await readClassDashboard(TEACHER, FILTER, deps)).ok);
  grant.role = "student";
  assert.deepEqual(await readClassDashboard(LEARNER, FILTER, deps), { ok: false, reason: "forbidden" });
  grant.role = "co_teacher";
  deps.now = () => new Date("2027-01-11T00:00:00Z");
  assert.deepEqual(await readClassDashboard(TEACHER, FILTER, deps), { ok: false, reason: "forbidden" });
});

Deno.test("explicit-offset export windows match their UTC instants", async () => {
  const { deps } = synthetic();
  const utc = await readClassProgressDataset(TEACHER, FILTER, deps);
  assert(utc.ok);
  const offset = await readClassProgressDataset(TEACHER, {
    ...FILTER,
    from: "2026-12-01T20:00:00-04:00",
    until: "2026-12-07T05:30:00+05:30",
  }, deps);
  assert.deepEqual(offset, utc);
  for (const from of ["2026-11-31T20:00:00-04:00", "2026-12-01T20:00:00+24:00"]) {
    assert.deepEqual(await readClassProgressDataset(TEACHER, { ...FILTER, from }, deps), { ok: false, reason: "invalid_window" });
  }
});

Deno.test("roster progress adapter withholds rows until signed-in audit confirms the exact query", async () => {
  const { grant, snapshot } = synthetic();
  const calls: { procedure: string; args: unknown }[] = [];
  const serviceDb = {
    rpc(procedure: string, args: unknown) {
      calls.push({ procedure, args });
      if (procedure === "resolve_classroom_progress_grant") return Promise.resolve({ data: grant, error: null });
      assert.equal(procedure, "read_classroom_progress_snapshot");
      return Promise.resolve({ data: snapshot, error: null });
    },
  };
  const auditError = { code: "OK550" };
  let auditResponse: { data: unknown; error: unknown } = { data: true, error: null };
  const deps = rosterClassProgressDependencies(
    serviceDb,
    {
      rpc(procedure, args) {
        calls.push({ procedure, args });
        return Promise.resolve(auditResponse);
      },
    },
    { staffMfa: true, exportReauthenticated: true },
    () => NOW,
  );
  const filter = { ...FILTER, studentId: LEARNER };
  assert((await readClassProgressDataset(TEACHER, filter, deps)).ok);
  assert.deepEqual(calls.map((call) => call.procedure), [
    "resolve_classroom_progress_grant",
    "read_classroom_progress_snapshot",
    "confirm_classroom_progress_read",
  ]);
  assert.deepEqual(calls[2].args, {
    p_class_id: CLASS_A,
    p_student_id: LEARNER,
    p_target_language: "fr",
    p_from: FILTER.from,
    p_until: FILTER.until,
    p_for_export: true,
    p_revision: grant.revision,
  });
  auditResponse = { data: null, error: { code: "OK403" } };
  assert.deepEqual(await readClassProgressDataset(TEACHER, filter, deps), { ok: false, reason: "forbidden" });
  auditResponse = { data: null, error: auditError };
  await assert.rejects(readClassDashboard(TEACHER, filter, deps), { message: "Classroom progress audit failed", cause: auditError });
});
