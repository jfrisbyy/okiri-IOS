import { deepStrictEqual, equal, notEqual, ok } from "node:assert/strict";
import { saveRosterClassAssignment } from "../_shared/classroom_assignment_store.ts";
import type { Db } from "../_shared/runtime.ts";
import {
  classContentEligible,
  type ClassroomAssignment,
  type ClassroomAssignmentWritePorts,
  type ClassroomLearnerScope,
  type ClassroomSteeringInputs,
  compileClassSteering,
  saveClassAssignment,
  selectAssignedCard,
} from "../_shared/classroom_assignments.ts";

const A = "10000000-0000-4000-8000-0000000000a1";
const B = "10000000-0000-4000-8000-0000000000b1";
const START = "2026-12-07T12:00:00Z";
const DUE = "2026-12-10T12:00:00Z";
const EXPIRY = "2026-12-12T12:00:00Z";
const NOW = Date.parse("2026-12-08T12:00:00Z");
const scopeA: ClassroomLearnerScope = {
  classId: A,
  learnerId: "synthetic-student",
  language: "fr",
  groupIds: ["group-1"],
  grantRevision: "1",
  policyRevision: "1",
  steeringRevision: "1",
  newsEnabled: false,
};
const scopeB = { ...scopeA, classId: B, newsEnabled: true };
const news = { id: "synthetic-news", language: "fr", kind: "news", eligible: true };

function assignment(id: string, subject: string, extras: Partial<ClassroomAssignment> = {}): ClassroomAssignment {
  return {
    id,
    class_id: A,
    target_kind: "group",
    target_id: "group-1",
    subject_kind: "concept",
    subject_id: subject,
    starts_at: START,
    due_at: DUE,
    expires_at: EXPIRY,
    pacing: "spread",
    allow_late: true,
    removed_at: null,
    ...extras,
  } as ClassroomAssignment;
}

const inputs: ClassroomSteeringInputs = {
  assignments: [],
  items: [news],
  completedIds: [],
  concepts: [
    { id: "articles", language: "fr", state: "reachable", prerequisites: [] },
    { id: "present", language: "fr", state: "reachable", prerequisites: [] },
    { id: "past", language: "fr", state: "blocked", prerequisites: ["fallback", "present", "regular"] },
    { id: "fallback", language: "fr", state: "blocked", prerequisites: ["past"] },
    { id: "regular", language: "fr", state: "proven", prerequisites: [] },
    { id: "question", language: "fr", state: "reachable", prerequisites: [] },
    { id: "register", language: "fr", state: "reachable", prerequisites: [] },
    { id: "pronunciation", language: "fr", state: "reachable", prerequisites: [] },
  ],
  focus: [],
};

function compile(scope: ClassroomLearnerScope, input: ClassroomSteeringInputs, now = NOW) {
  return compileClassSteering(scope.learnerId, scope.classId, {
    learnerScope: () => Promise.resolve(scope),
    inputs: () => Promise.resolve(input),
  }, now);
}

Deno.test("group assignment follows prerequisites and never steers a proven concept", async () => {
  const record = assignment("past-assignment", "past");
  let saved: ClassroomAssignment | undefined;
  const writer: ClassroomAssignmentWritePorts = {
    assignmentRecipients: (actorId) => Promise.resolve(actorId === "synthetic-teacher" ? [scopeA] : null),
    inputs: () => Promise.resolve(inputs),
    insertAssignment: (_actorId, record) => {
      saved = record;
      return Promise.resolve(true);
    },
  };
  equal(await saveClassAssignment("synthetic-visitor", record, writer), "denied");
  equal(await saveClassAssignment("synthetic-teacher", record, writer), "created");
  deepStrictEqual(saved, record);

  const blockedInputs = { ...inputs, assignments: [record, assignment("proven-assignment", "regular")] };
  const blocked = await compile(scopeA, blockedInputs);
  deepStrictEqual(blocked?.prerequisites, [{ assignmentId: "past-assignment", conceptId: "present" }]);
  deepStrictEqual(blocked?.assignments, []);

  const readyInputs: ClassroomSteeringInputs = {
    ...blockedInputs,
    concepts: inputs.concepts.map((concept) => concept.id === "past" ? { ...concept, state: "reachable" } : concept),
  };
  const ready = await compile(scopeA, readyInputs);
  deepStrictEqual(ready?.assignments.map((entry) => entry.origin), [
    { source: "assigned", assignmentId: "past-assignment", dueAt: DUE },
  ]);
  notEqual(ready?.version, blocked?.version);
  deepStrictEqual((await compile({ ...scopeA, groupIds: [] }, readyInputs))?.assignments, []);
});

Deno.test("focus caps are shared, one Strong wins and proven targets get no boost", async () => {
  const focus = (id: string, concept: string, strength: 1 | 2 | 3, source: "teacher" | "parent") => ({
    id,
    classId: A,
    target_kind: "class" as const,
    target_id: null,
    source,
    concepts: [concept],
    strength,
    startsAt: START,
    endsAt: DUE,
  });
  const plan = await compile(scopeA, {
    ...inputs,
    focus: [
      focus("strong-past", "past", 3, "teacher"),
      focus("strong-register", "register", 3, "teacher"),
      focus("parent-strong", "register", 3, "parent"),
      focus("proven", "regular", 2, "teacher"),
      focus("duplicate", "present", 2, "parent"),
      focus("articles", "articles", 2, "parent"),
      focus("question", "question", 1, "teacher"),
      focus("pronunciation", "pronunciation", 1, "teacher"),
      { ...focus("other-class", "register", 2, "teacher"), classId: B },
    ],
  });
  deepStrictEqual(plan?.focus, [
    { conceptId: "present", strength: 3 },
    { conceptId: "articles", strength: 2 },
    { conceptId: "pronunciation", strength: 1 },
  ]);
});

Deno.test("news is denied in A at save and read, eligible B stays distinct", async () => {
  const a = assignment("news-assignment-a", news.id, { subject_kind: "item" });
  const b = { ...a, id: "news-assignment-b", class_id: B };
  const writer: ClassroomAssignmentWritePorts = {
    assignmentRecipients: (_actorId, record) => Promise.resolve([record.class_id === A ? scopeA : scopeB]),
    inputs: () => Promise.resolve(inputs),
    insertAssignment: () => Promise.resolve(true),
  };
  equal(await saveClassAssignment("synthetic-teacher", a, writer), "ineligible");
  equal(await saveClassAssignment("synthetic-teacher", b, writer), "created");
  const contents = { ...inputs, assignments: [a, b] };
  deepStrictEqual((await compile(scopeA, contents))?.assignments, []);
  equal((await compile(scopeB, contents))?.assignments[0]?.origin.assignmentId, b.id);
  equal(classContentEligible(scopeA, news), false);
  equal(classContentEligible(scopeB, news), true);
  equal(classContentEligible(scopeB, { ...news, eligible: false }), false);
  equal(classContentEligible(scopeB, { ...news, language: "xx" }), false);
});

Deno.test("placement preserves early slots, spacing, window and due-date pacing", async () => {
  const plan = await compile(scopeA, {
    ...inputs,
    assignments: [
      assignment("a-articles", "articles"),
      assignment("b-present", "present"),
      assignment("c-question", "question"),
    ],
  });
  ok(plan);
  const placement = {
    now: NOW,
    index: 2,
    assignedPositions: [],
    shownToday: new Set<string>(),
    shownThisSession: new Set<string>(),
    schoolDaysRemaining: () => 3,
  };
  equal(selectAssignedCard(plan, { ...placement, index: 1 }), undefined);
  equal(selectAssignedCard(plan, placement)?.origin.assignmentId, "a-articles");
  equal(selectAssignedCard(plan, { ...placement, index: 5, assignedPositions: [2] }), undefined);
  equal(selectAssignedCard(plan, { ...placement, index: 10, assignedPositions: [2, 6] }), undefined);
  const shownToday = new Set(["a-articles"]);
  equal(selectAssignedCard(plan, { ...placement, index: 6, assignedPositions: [2], shownToday }), undefined);
  equal(
    selectAssignedCard(plan, {
      ...placement,
      index: 6,
      assignedPositions: [2],
      shownToday,
      shownThisSession: shownToday,
      schoolDaysRemaining: () => 1,
    })?.origin.assignmentId,
    "b-present",
  );
  equal(selectAssignedCard(plan, { ...placement, now: Date.parse(DUE) }), undefined);
});

Deno.test("late work becomes marked, completed and removed work leaves the plan, expiry is exclusive", async () => {
  const a = assignment("a", "articles");
  const activeInputs = { ...inputs, assignments: [a] };
  const active = await compile(scopeA, activeInputs);
  const late = await compile(scopeA, activeInputs, Date.parse(DUE));
  equal(active?.assignments[0]?.late, false);
  equal(late?.assignments[0]?.late, true);
  notEqual(active?.version, late?.version);
  deepStrictEqual((await compile(scopeA, activeInputs, Date.parse(EXPIRY)))?.assignments, []);
  deepStrictEqual((await compile(scopeA, { ...activeInputs, completedIds: [a.id] }))?.assignments, []);
  deepStrictEqual((await compile(scopeA, { ...activeInputs, assignments: [{ ...a, removed_at: START }] }))?.assignments, []);
});

Deno.test("revoked grant or policy and steering revision change discards an in-flight plan", async () => {
  for (const current of [null, { ...scopeA, policyRevision: "2" }, { ...scopeA, steeringRevision: "2" }]) {
    let calls = 0;
    const plan = await compileClassSteering(scopeA.learnerId, A, {
      learnerScope: () => Promise.resolve(calls++ === 0 ? scopeA : current),
      inputs: () => Promise.resolve(inputs),
    }, NOW);
    equal(plan, null);
    equal(calls, 2);
  }
});

Deno.test("roster adapter submits the exact preview only after bound eligibility passes", async () => {
  const recipient = {
    grantId: scopeA.grantRevision,
    learnerId: scopeA.learnerId,
    ageBand: "13_17",
    validFrom: START,
    validUntil: EXPIRY,
  };
  const preview = {
    classId: A,
    policyRevision: 1,
    language: "fr",
    newsEnabled: false,
    recipients: [recipient],
  };
  const staff = { actorId: "synthetic-teacher", rosterGrantId: "staff-grant", mfa: true };
  const record = assignment("group-assignment-id", "present");
  const calls: { name: string; params: Record<string, unknown> }[] = [];
  const db = {
    rpc(name: string, params: Record<string, unknown>) {
      calls.push({ name, params });
      return Promise.resolve({ data: name === "classroom_assignment_preview" ? preview : true, error: null });
    },
  } as unknown as Pick<Db, "rpc">;

  equal(
    await saveRosterClassAssignment(db, staff, record, {
      scope: () => Promise.resolve({ ...scopeA, grantRevision: "replacement" }),
      inputs: () => Promise.resolve(inputs),
    }),
    "denied",
  );
  deepStrictEqual(calls.map((call) => call.name), ["classroom_assignment_preview"]);

  calls.length = 0;
  equal(
    await saveRosterClassAssignment(db, staff, record, {
      scope: () => Promise.resolve(scopeA),
      inputs: () => Promise.resolve(inputs),
    }),
    "created",
  );
  deepStrictEqual(calls.map((call) => call.name), ["classroom_assignment_preview", "create_classroom_assignment"]);
  equal(calls[1].params.p_preview, preview);
  equal(calls[1].params.p_assignment, record);
});
