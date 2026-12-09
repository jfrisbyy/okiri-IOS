// Class steering operates on a current, server-resolved learner scope.
export type ClassroomTarget =
  | { target_kind: "class"; target_id: null }
  | { target_kind: "group" | "student"; target_id: string };

export type ClassroomAssignment = ClassroomTarget & {
  id: string;
  class_id: string;
  subject_kind: "item" | "concept";
  subject_id: string;
  starts_at: string;
  due_at: string;
  expires_at: string;
  pacing: "all_at_once" | "spread";
  allow_late: boolean;
  removed_at: string | null;
};

export interface ClassroomContent {
  id: string;
  language: string;
  kind: string;
  /** Decision from the current school eligibility resolver for this item and learner. */
  eligible: boolean;
}

export interface ClassroomLearnerScope {
  classId: string;
  learnerId: string;
  language: string;
  groupIds: readonly string[];
  policyRevision: string;
  grantRevision: string;
  steeringRevision: string;
  accessEndsAt?: string;
  newsEnabled: boolean;
}

export interface ClassroomConcept {
  id: string;
  language: string;
  /** Reachability already accounts for the learner's level and current curriculum. */
  state: "proven" | "reachable" | "blocked";
  prerequisites: readonly string[];
}

export type ClassroomFocus = ClassroomTarget & {
  id: string;
  classId: string;
  source: "teacher" | "parent";
  concepts: readonly string[];
  strength: 1 | 2 | 3;
  startsAt: string;
  endsAt: string;
};

export interface ClassroomSteeringInputs {
  assignments: readonly ClassroomAssignment[];
  focus: readonly ClassroomFocus[];
  concepts: readonly ClassroomConcept[];
  items: readonly ClassroomContent[];
  /** Active assignment IDs completed in this class by this learner. */
  completedIds: readonly string[];
}

export interface ClassroomSteeringPorts {
  /** Resolve current enrollment, active lifecycle and eligibility scope in one read. */
  learnerScope(actorId: string, classId: string): Promise<ClassroomLearnerScope | null>;
  inputs(scope: ClassroomLearnerScope): Promise<ClassroomSteeringInputs>;
  /** Recheck the exact authority and input revisions once computation is done. */
  confirm?(scope: ClassroomLearnerScope): Promise<boolean>;
}

export interface ClassroomAssignmentWritePorts {
  /** Resolve current teacher authority, assignment target and affected enrolled learners. */
  assignmentRecipients(
    actorId: string,
    assignment: ClassroomAssignment,
  ): Promise<readonly ClassroomLearnerScope[] | null>;
  inputs(scope: ClassroomLearnerScope): Promise<ClassroomSteeringInputs>;
  /** Insert only if authority, roster and class policy still match the preview. */
  insertAssignment(
    actorId: string,
    assignment: ClassroomAssignment,
    previewScopes: readonly ClassroomLearnerScope[],
  ): Promise<boolean>;
}

export interface AssignedCandidate {
  subjectKind: ClassroomAssignment["subject_kind"];
  subjectId: string;
  origin: { source: "assigned"; assignmentId: string; dueAt: string };
  late: boolean;
  pacing: ClassroomAssignment["pacing"];
}

export interface ClassroomSteeringPlan {
  scope: ClassroomLearnerScope;
  version: string;
  /** First upcoming change caused by time alone. Current revisions also apply. */
  validUntil: string | null;
  focus: { conceptId: string; strength: 1 | 2 | 3 }[];
  /** Ordinary prerequisite practice. It carries no assignment credit. */
  prerequisites: { assignmentId: string; conceptId: string }[];
  assignments: AssignedCandidate[];
}

function time(value: string): number {
  return Date.parse(value);
}

function compareIds(left: string, right: string): number {
  return left < right ? -1 : left > right ? 1 : 0;
}

function matchesTarget(scope: ClassroomLearnerScope, target: ClassroomTarget): boolean {
  if (target.target_kind === "class") return target.target_id === null;
  if (target.target_kind === "student") return target.target_id === scope.learnerId;
  return target.target_kind === "group" && scope.groupIds.includes(target.target_id);
}

/** Feed, discovery and direct opens must use current scoped eligibility, even on a cache hit. */
export function classContentEligible(scope: ClassroomLearnerScope, item: ClassroomContent): boolean {
  return item.eligible && item.language === scope.language && (item.kind !== "news" || scope.newsEnabled);
}

function validAssignment(assignment: ClassroomAssignment): boolean {
  const start = time(assignment.starts_at);
  const due = time(assignment.due_at);
  const expiry = time(assignment.expires_at);
  return Boolean(assignment.id && assignment.class_id && assignment.subject_id) &&
    (assignment.target_kind === "class"
      ? assignment.target_id === null
      : ["group", "student"].includes(assignment.target_kind) && Boolean(assignment.target_id)) &&
    ["item", "concept"].includes(assignment.subject_kind) &&
    ["all_at_once", "spread"].includes(assignment.pacing) && typeof assignment.allow_late === "boolean" &&
    start < due && due <= expiry && (assignment.allow_late || due === expiry);
}

export async function saveClassAssignment(
  actorId: string,
  assignment: ClassroomAssignment,
  ports: ClassroomAssignmentWritePorts,
): Promise<"created" | "invalid_assignment" | "denied" | "ineligible"> {
  if (!validAssignment(assignment) || assignment.removed_at !== null) return "invalid_assignment";
  const scopes = await ports.assignmentRecipients(actorId, assignment);
  if (!scopes?.length || scopes.some((scope) => scope.classId !== assignment.class_id || !matchesTarget(scope, assignment))) {
    return "denied";
  }
  for (const scope of scopes) {
    const inputs = await ports.inputs(scope);
    if (assignment.subject_kind === "item") {
      const item = inputs.items.find((item) => item.id === assignment.subject_id);
      if (!item || !classContentEligible(scope, item)) return "ineligible";
    } else if (!inputs.concepts.some((concept) => concept.id === assignment.subject_id && concept.language === scope.language)) {
      return "ineligible";
    }
  }
  return await ports.insertAssignment(actorId, assignment, scopes) ? "created" : "denied";
}

function reachableConcepts(
  id: string,
  concepts: ReadonlyMap<string, ClassroomConcept>,
  visited: Set<string>,
): string[] {
  const result: string[] = [];
  const pending = [id];
  while (pending.length) {
    const nextId = pending.pop()!;
    if (visited.has(nextId)) continue;
    visited.add(nextId);
    const next = concepts.get(nextId);
    if (next?.state === "reachable") result.push(nextId);
    if (next?.state === "blocked") pending.push(...next.prerequisites.slice().reverse());
  }
  return result;
}

function compileFocus(
  scope: ClassroomLearnerScope,
  inputs: ClassroomSteeringInputs,
  concepts: ReadonlyMap<string, ClassroomConcept>,
  now: number,
): ClassroomSteeringPlan["focus"] {
  const candidates = inputs.focus.filter((focus) =>
    focus.classId === scope.classId && matchesTarget(scope, focus) &&
    (focus.strength === 1 || focus.strength === 2 || (focus.strength === 3 && focus.source === "teacher")) &&
    time(focus.startsAt) <= now && now < time(focus.endsAt)
  ).sort((left, right) => right.strength - left.strength || compareIds(left.id, right.id));
  let used = 0;
  let hasStrong = false;
  const selected = new Map<string, 1 | 2 | 3>();
  for (const focus of candidates) {
    if (used === 3) break;
    if (focus.strength === 3 && hasStrong) continue;
    const visited = new Set<string>();
    const targetIds = focus.concepts.flatMap((id) => reachableConcepts(id, concepts, visited));
    const newIds = targetIds.filter((id) => !selected.has(id));
    if (!newIds.length) continue;
    for (const id of newIds) selected.set(id, focus.strength);
    used += 1;
    if (focus.strength === 3) hasStrong = true;
  }
  return [...selected].map(([conceptId, strength]) => ({ conceptId, strength }));
}

export async function compileClassSteering(
  actorId: string,
  classId: string,
  ports: ClassroomSteeringPorts,
  now: number,
): Promise<ClassroomSteeringPlan | null> {
  if (!Number.isFinite(now)) return null;
  const scope = await ports.learnerScope(actorId, classId);
  if (
    !scope || scope.classId !== classId || scope.learnerId !== actorId ||
    (scope.accessEndsAt !== undefined && !(now < time(scope.accessEndsAt)))
  ) return null;
  const inputs = await ports.inputs(scope);
  const concepts = new Map<string, ClassroomConcept>(
    inputs.concepts.filter((concept) => concept.language === scope.language).map((concept) => [concept.id, concept]),
  );
  const items = new Map(inputs.items.map((item) => [item.id, item]));
  const completed = new Set(inputs.completedIds);
  const focus = compileFocus(scope, inputs, concepts, now);
  const assignments: AssignedCandidate[] = [];
  const prerequisites: ClassroomSteeringPlan["prerequisites"] = [];
  const boundaries: number[] = inputs.focus
    .filter((entry) => entry.classId === classId && matchesTarget(scope, entry))
    .flatMap((entry) => [time(entry.startsAt), time(entry.endsAt)]);
  if (scope.accessEndsAt !== undefined) boundaries.push(time(scope.accessEndsAt));
  for (const item of inputs.assignments) {
    if (
      !validAssignment(item) || item.class_id !== classId || item.removed_at !== null ||
      !matchesTarget(scope, item) || completed.has(item.id)
    ) continue;

    boundaries.push(time(item.starts_at), time(item.due_at), time(item.expires_at));
    if (!(time(item.starts_at) <= now && now < time(item.expires_at))) continue;

    if (item.subject_kind === "item") {
      const content = items.get(item.subject_id);
      if (!content || !classContentEligible(scope, content)) continue;
    } else if (concepts.get(item.subject_id)?.state !== "reachable") {
      const reachable = reachableConcepts(item.subject_id, concepts, new Set());
      for (const conceptId of reachable) prerequisites.push({ assignmentId: item.id, conceptId });
      continue;
    }
    assignments.push({
      subjectKind: item.subject_kind,
      subjectId: item.subject_id,
      origin: { source: "assigned", assignmentId: item.id, dueAt: item.due_at },
      late: now >= time(item.due_at),
      pacing: item.pacing,
    });
  }
  assignments.sort((left, right) =>
    time(left.origin.dueAt) - time(right.origin.dueAt) || compareIds(left.origin.assignmentId, right.origin.assignmentId)
  );
  prerequisites.sort((left, right) => compareIds(left.assignmentId, right.assignmentId) || compareIds(left.conceptId, right.conceptId));
  const nextChange = boundaries.reduce((first, boundary) => boundary > now ? Math.min(first, boundary) : first, Infinity);
  const validUntil = Number.isFinite(nextChange) ? new Date(nextChange).toISOString() : null;
  const fingerprint = JSON.stringify([
    1,
    scope.classId,
    scope.learnerId,
    scope.language,
    scope.grantRevision,
    scope.policyRevision,
    scope.steeringRevision,
    validUntil,
    focus,
    prerequisites,
    assignments,
  ]);
  const digest = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(fingerprint));
  const version = Array.from(new Uint8Array(digest), (byte) => byte.toString(16).padStart(2, "0")).join("");
  // Recheck after loading content/profile inputs. The resolver returns authoritative revisions.
  if (ports.confirm) {
    if (!await ports.confirm(scope)) return null;
  } else {
    const current = await ports.learnerScope(actorId, classId);
    if (
      !current || current.classId !== scope.classId || current.learnerId !== scope.learnerId ||
      current.language !== scope.language || current.policyRevision !== scope.policyRevision ||
      current.grantRevision !== scope.grantRevision || current.steeringRevision !== scope.steeringRevision ||
      current.newsEnabled !== scope.newsEnabled || current.accessEndsAt !== scope.accessEndsAt
    ) return null;
  }
  return { scope, version, validUntil, focus, prerequisites, assignments };
}

export interface AssignmentPlacement {
  now: number;
  /** Zero-based position and earlier assigned positions in this feed session. */
  index: number;
  assignedPositions: readonly number[];
  shownToday: ReadonlySet<string>;
  shownThisSession: ReadonlySet<string>;
  /** School days remaining under the class calendar, including today if applicable. */
  schoolDaysRemaining(dueAt: string): number;
}

export function selectAssignedCard(plan: ClassroomSteeringPlan, placement: AssignmentPlacement): AssignedCandidate | undefined {
  if (
    !Number.isFinite(placement.now) || (plan.validUntil !== null && placement.now >= time(plan.validUntil)) ||
    placement.index < 2 ||
    placement.assignedPositions.some((index) => placement.index - index < 4) ||
    placement.assignedPositions.filter((index) => placement.index - index < 12).length >= 2
  ) return undefined;

  const spreadByDue = new Map<number, AssignedCandidate[]>();
  for (const candidate of plan.assignments) {
    if (candidate.pacing !== "spread" || candidate.late) continue;
    const due = time(candidate.origin.dueAt);
    const dueGroup = spreadByDue.get(due) ?? [];
    dueGroup.push(candidate);
    spreadByDue.set(due, dueGroup);
  }
  const eligible = (candidate: AssignedCandidate) => {
    const id = candidate.origin.assignmentId;
    if (placement.shownThisSession.has(id)) return false;
    if (candidate.pacing === "all_at_once" || candidate.late) return true;
    const dueGroup = spreadByDue.get(time(candidate.origin.dueAt))!;
    const dailyTarget = Math.ceil(dueGroup.length / Math.max(1, placement.schoolDaysRemaining(candidate.origin.dueAt)));
    return !placement.shownToday.has(id) &&
      dueGroup.filter((entry) => placement.shownToday.has(entry.origin.assignmentId)).length < dailyTarget;
  };
  return plan.assignments.find((candidate) => !candidate.late && eligible(candidate)) ??
    plan.assignments.find((candidate) => candidate.late && eligible(candidate));
}
