// Combined classroom check. Import the evaluator from the pinned S09 candidate
// into a disposable worktree before running this test.
import { deepStrictEqual, equal } from "node:assert/strict";
import {
  classContentEligible,
  type ClassroomAssignment,
  type ClassroomLearnerScope,
  type ClassroomSteeringInputs,
  compileClassSteering,
  saveClassAssignment,
} from "../../supabase/functions/_shared/classroom_assignments.ts";
import {
  evaluateKidsEligibility,
  type KidsCatalogueRow,
  type KidsEligibilityRequest,
} from "../../supabase/functions/_shared/kids_eligibility.ts";

const learnerId = "10000000-0000-4000-8000-000000000002";
const classA = "10000000-0000-4000-8000-0000000000a1";
const classB = "10000000-0000-4000-8000-0000000000b1";
const item: KidsCatalogueRow = {
  id: "synthetic-reviewed-news",
  revision: "fixture-v1",
  language: "fr",
  kind: "news",
  level: "A2",
  maturity: "13+",
  flags: { politics: "mild" },
  appeal: { teens: 0.5, adults: 0.5 },
  source: { kind: "first_party", channelId: "synthetic-education" },
  rights: { status: "granted", expiresAt: null, revision: "fixture-v1" },
  review: {
    status: "approved",
    version: "fixture-review-v1",
    revision: "fixture-v1",
    language: "passed",
    suitability: "passed",
    human: "passed",
  },
  withdrawn: false,
};
const now = Date.parse("2026-12-08T12:00:00Z");
const scopeA: ClassroomLearnerScope = {
  classId: classA,
  learnerId,
  language: "fr",
  groupIds: [],
  grantRevision: "1",
  policyRevision: "1",
  steeringRevision: "1",
  newsEnabled: false,
};
const scopeB = { ...scopeA, classId: classB, newsEnabled: true };
type ClassPolicy = Extract<
  KidsEligibilityRequest["policy"],
  { channel: "kids_class" | "college_class" }
>;

function decision(
  scope: ClassroomLearnerScope,
  operation: KidsEligibilityRequest["operation"],
  ageBand: KidsEligibilityRequest["ageBand"] = "13-17",
  restrictions: Partial<ClassPolicy> = {},
  content: KidsCatalogueRow = item,
) {
  return evaluateKidsEligibility(content, {
    now,
    scope: {
      actorId: learnerId,
      profileId: learnerId,
      workspaceId: scope.classId,
      language: scope.language,
      channel: "college_class",
    },
    ageBand,
    operation,
    policy: {
      channel: "college_class",
      gradeCeiling: "16+",
      mediaEnabled: true,
      newsEnabled: scope.newsEnabled,
      discoveryEnabled: true,
      classRestrictions: {},
      districtRestrictions: {},
      ...restrictions,
    },
  });
}

Deno.test("S09 classroom gates agree for assignment, feed, discovery, open, and cached replay in French A and B", () => {
  for (
    const operation of [
      "assignment",
      "feed",
      "discovery",
      "open",
      "cached_replay",
    ] as const
  ) {
    const a = decision(scopeA, operation);
    const b = decision(scopeB, operation);
    deepStrictEqual(a, { allowed: false, reason: "news_disabled" });
    deepStrictEqual(b, { allowed: true });
    equal(
      classContentEligible(scopeA, { ...item, eligible: a.allowed }),
      false,
    );
    equal(classContentEligible(scopeB, { ...item, eligible: b.allowed }), true);
  }
});

Deno.test("S09 age, grade, district and withdrawal restrictions can remove an existing assignment", async () => {
  const assignment: ClassroomAssignment = {
    id: "10000000-0000-4000-8000-000000000041",
    class_id: classB,
    target_kind: "class",
    target_id: null,
    subject_kind: "item",
    subject_id: item.id,
    starts_at: "2026-12-07T12:00:00Z",
    due_at: "2026-12-12T12:00:00Z",
    expires_at: "2026-12-12T12:00:00Z",
    allow_late: false,
    pacing: "all_at_once",
    removed_at: null,
  };
  function inputs(eligible: boolean): ClassroomSteeringInputs {
    return {
      assignments: [assignment],
      completedIds: [],
      concepts: [],
      focus: [],
      items: [{ ...item, eligible }],
    };
  }

  let allowed = decision(scopeB, "assignment").allowed;
  const save = () =>
    saveClassAssignment("synthetic-teacher", assignment, {
      assignmentRecipients: () => Promise.resolve([scopeB]),
      inputs: () => Promise.resolve(inputs(allowed)),
      insertAssignment: () => Promise.resolve(true),
    });
  const compile = () =>
    compileClassSteering(learnerId, classB, {
      learnerScope: () => Promise.resolve(scopeB),
      inputs: () => Promise.resolve(inputs(allowed)),
    }, now);
  equal(await save(), "created");
  const before = await compile();
  equal(before?.assignments[0]?.origin.assignmentId, assignment.id);

  const districtBlocked = decision(scopeB, "assignment", "13-17", {
    districtRestrictions: { blockedFlags: ["politics"] },
  });
  const gradeBlocked = decision(scopeB, "assignment", "18+", {
    gradeCeiling: "10+",
  });
  const withdrawn = decision(scopeB, "open", "13-17", {}, {
    ...item,
    withdrawn: true,
  });
  const olderNews = { ...item, maturity: "16+" as const };
  const teenBlocked = decision(scopeB, "cached_replay", "13-17", {}, olderNews);
  const adultAllowed = decision(scopeB, "cached_replay", "18+", {}, olderNews);
  deepStrictEqual(districtBlocked, { allowed: false, reason: "flag_blocked" });
  deepStrictEqual(gradeBlocked, { allowed: false, reason: "maturity_ceiling" });
  deepStrictEqual(withdrawn, { allowed: false, reason: "withdrawn" });
  deepStrictEqual(teenBlocked, { allowed: false, reason: "maturity_ceiling" });
  deepStrictEqual(adultAllowed, { allowed: true });

  for (const result of [districtBlocked, gradeBlocked]) {
    allowed = result.allowed;
    equal(await save(), "ineligible");
    const after = await compile();
    deepStrictEqual(after?.assignments, []);
    equal(after?.version === before?.version, false);
  }
});
