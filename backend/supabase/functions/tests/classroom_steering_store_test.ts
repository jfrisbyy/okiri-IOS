import { deepStrictEqual, equal } from "node:assert/strict";
import { type ClassroomAssignment, compileClassSteering, selectAssignedCard } from "../_shared/classroom_assignments.ts";
import { bindRosterClassroomSteering, type ClassroomSteeringProfiles } from "../_shared/classroom_steering_store.ts";
import type { Db } from "../_shared/runtime.ts";

const learner = "synthetic-learner";
const classA = "class-a", classB = "class-b", grant = "grant-a";
const time = (day: number) => new Date(Date.UTC(2026, 11, day)).toISOString();
const now = Date.parse(time(8));
const assignment: ClassroomAssignment = {
  id: "assignment-a",
  class_id: classA,
  target_kind: "class",
  target_id: null,
  subject_kind: "item",
  subject_id: "synthetic-story",
  starts_at: time(7),
  due_at: time(12),
  expires_at: time(13),
  pacing: "all_at_once",
  allow_late: true,
  removed_at: null,
};
const current = {
  scope: {
    classId: classA,
    learnerId: learner,
    language: "fr",
    groupIds: [],
    grantRevision: grant,
    policyRevision: "1",
    steeringRevision: "database-rev",
    newsEnabled: false,
    accessEndsAt: time(10),
  },
  policy: { ageBand: "13_17", grade: "higher_ed", targetLevel: "A2", maturityCeiling: 16, blockedFlags: [] },
  assignments: [assignment],
  focus: [{
    id: "persisted-focus",
    classId: classA,
    source: "teacher",
    concepts: ["class-concept"],
    target_kind: "class",
    target_id: null,
    strength: 3,
    startsAt: time(7),
    endsAt: time(11),
  }],
  completedIds: [],
};
const profile = {
  revision: "profile-rev",
  validUntil: time(9),
  focus: [{
    id: "parent-focus",
    classId: classA,
    source: "parent" as const,
    concepts: ["parent-concept"],
    target_kind: "class" as const,
    target_id: null,
    strength: 2 as const,
    startsAt: time(7),
    endsAt: time(11),
  }],
  concepts: ["class-concept", "parent-concept"].map((id) => ({ id, language: "fr", state: "reachable" as const, prerequisites: [] })),
  items: [{ id: "synthetic-story", kind: "story", eligible: true, language: "fr" }],
};

function mock(
  call: (name: string, params: Record<string, unknown>) => unknown,
): Pick<Db, "rpc"> {
  return {
    rpc: (name: string, params: Record<string, unknown>) => Promise.resolve({ data: call(name, params), error: null }),
  } as unknown as Pick<Db, "rpc">;
}

const caller = mock((name) => {
  equal(name, "school_workspace_grants");
  return [
    { class_id: classB, grant_id: "grant-b", role: "teacher" },
    { class_id: classA, grant_id: grant, role: "student" },
  ];
});

Deno.test("steering adapter binds the actual learner grant and bounds the plan by policy expiry", async () => {
  const snapshots: Record<string, unknown>[] = [];
  const service = mock((name, params) => {
    equal(name, "classroom_steering_snapshot");
    snapshots.push(params);
    return current;
  });
  const profiles: ClassroomSteeringProfiles = {
    read: (_scope, policy) => {
      equal(policy.ageBand, "13_17");
      return Promise.resolve(profile);
    },
    isCurrent: (_scope, _policy, revision) => Promise.resolve(revision === profile.revision),
  };
  const ports = bindRosterClassroomSteering(caller, service, learner, profiles, () => now);
  equal(await compileClassSteering("different-learner", classA, ports, now), null);
  equal(await compileClassSteering(learner, classB, ports, now), null);
  deepStrictEqual(snapshots, []);
  const plan = await compileClassSteering(learner, classA, ports, now);
  deepStrictEqual(
    snapshots,
    [0, 1].map(() => ({
      p_actor_id: learner,
      p_class_id: classA,
      p_roster_grant_id: grant,
    })),
  );
  equal(plan?.assignments[0]?.origin.assignmentId, assignment.id);
  deepStrictEqual(plan?.focus, [{ conceptId: "class-concept", strength: 3 }, { conceptId: "parent-concept", strength: 2 }]);
  equal(plan?.validUntil, profile.validUntil);
  if (!plan) throw new Error("Expected steering plan");
  equal(
    selectAssignedCard(plan, {
      now: Date.parse(profile.validUntil),
      index: 3,
      assignedPositions: [],
      shownToday: new Set(),
      shownThisSession: new Set(),
      schoolDaysRemaining: () => 2,
    }),
    undefined,
  );
});

Deno.test("steering adapter discards an in-flight plan after revocation, target changes, or policy withdrawal", async () => {
  for (
    const [next, policyCurrent] of [
      [null, true],
      [{ ...current, scope: { ...current.scope, steeringRevision: "after-target-change" } }, true],
      [current, false],
    ] as const
  ) {
    let reads = 0;
    const service = mock(() => reads++ === 0 ? current : next);
    const ports = bindRosterClassroomSteering(caller, service, learner, {
      read: () => Promise.resolve(profile),
      isCurrent: () => Promise.resolve(policyCurrent),
    }, () => now);
    equal(await compileClassSteering(learner, classA, ports, now), null);
  }
});
