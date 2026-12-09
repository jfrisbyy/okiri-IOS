import assert from "node:assert/strict";
import { persistClassroomActivity, recordClassroomActivity } from "../_shared/classroom_activity.ts";
import type {
  ClassroomActivityDependencies,
  ClassroomActivityEvidence,
  ClassroomActivityInput,
  CreditedClassroomActivity,
} from "../_shared/classroom_activity.ts";

const now = new Date("2026-12-08T12:00:00Z");
const studentId = "10000000-0000-4000-8000-000000000001";
const classA = "10000000-0000-4000-8000-0000000000a1";
const classB = "10000000-0000-4000-8000-0000000000b1";
const origin: ClassroomActivityInput = {
  classId: classA,
  assignmentId: "10000000-0000-4000-8000-0000000000aa",
  targetLanguage: "fr",
  grantId: "10000000-0000-4000-8000-0000000000a7",
  operationId: "10000000-0000-4000-8000-000000000002",
  evidenceId: "10000000-0000-4000-8000-000000000003",
  itemId: "micro:synthetic-agreement",
};
const evidence: ClassroomActivityEvidence = {
  ...origin,
  studentId,
  policyRevision: 7,
  ageBand: "18_plus",
  occurredAt: "2026-12-08T11:55:00.000Z",
  mode: "interpretive",
  attempted: true,
  completed: true,
  accuracy: 0,
  mastered: false,
  foregroundSeconds: 135,
  capSeconds: 90,
};

Deno.test("class credit uses current origin and independently verified result fields", async () => {
  let saved: CreditedClassroomActivity | undefined;
  const dependencies: ClassroomActivityDependencies = {
    resolveEvidence: (actor, input, at) => {
      assert.equal(actor, studentId);
      assert.deepEqual(input, origin);
      assert.equal(at, now);
      return Promise.resolve(evidence);
    },
    persistActivity: (activity, revision, ageBand) => {
      assert.equal(ageBand, "18_plus");
      assert.equal(revision, 7);
      saved = activity;
      return Promise.resolve({ status: "credited", activity });
    },
  };
  const result = await recordClassroomActivity(dependencies, studentId, {
    ...origin,
    attempted: false,
    accuracy: 1,
    mastered: true,
    activeSeconds: 1500,
  }, now);
  assert.equal(result.status, "credited");
  assert.deepEqual(saved, {
    ...origin,
    studentId,
    accuracy: 0,
    attempted: true,
    completed: true,
    mastered: false,
    activeSeconds: 90,
    mode: "interpretive",
    occurredAt: evidence.occurredAt,
  });
});

Deno.test("a queued origin always reauthorizes and cannot be rewritten to the selected class", async () => {
  let enrolled = true;
  let attempts = 0;
  const dependencies: ClassroomActivityDependencies = {
    resolveEvidence: () => Promise.resolve(enrolled ? evidence : null),
    persistActivity: (activity) => {
      attempts++;
      return Promise.resolve({ status: "credited", activity });
    },
  };
  assert.equal((await recordClassroomActivity(dependencies, studentId, origin, now)).status, "credited");
  assert.equal((await recordClassroomActivity(dependencies, studentId, { ...origin, classId: classB }, now)).status, "denied");
  assert.equal((await recordClassroomActivity(dependencies, studentId, { ...origin, targetLanguage: "xx" }, now)).status, "denied");
  assert.equal((await recordClassroomActivity(dependencies, studentId, { ...origin, classId: "personal" }, now)).status, "invalid");
  enrolled = false;
  assert.equal((await recordClassroomActivity(dependencies, studentId, JSON.parse(JSON.stringify(origin)), now)).status, "denied");
  assert.equal(attempts, 1);
});

Deno.test("a duplicate reports the original stored attempt even when current evidence has changed", async () => {
  const result = await recordClassroomActivity(
    {
      resolveEvidence: () => Promise.resolve({ ...evidence, accuracy: 1, mastered: true }),
      persistActivity: (activity, revision, ageBand) =>
        persistClassroomActivity(
          {
            rpc: (method, params) => {
              assert.equal(method, "persist_classroom_activity");
              assert.equal(params.p_class_id, classA);
              assert.equal(params.p_grant_id, origin.grantId);
              assert.equal(params.p_policy_revision, 7);
              return Promise.resolve({
                data: {
                  status: "duplicate",
                  activity: {
                    occurred_at: evidence.occurredAt,
                    activity_mode: "interpretive",
                    attempted: true,
                    completed: true,
                    accuracy: 0,
                    mastered: false,
                    active_seconds: 90,
                  },
                },
                error: null,
              });
            },
          },
          activity,
          revision,
          ageBand,
        ),
    },
    studentId,
    origin,
    now,
  );
  assert.equal(result.status, "duplicate");
  if (result.status !== "duplicate") return;
  assert.equal(result.activity.accuracy, 0);
  assert.equal(result.activity.mastered, false);
});
