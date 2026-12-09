/** Server-only family operations. The Main store holds adult relationships and opaque child references. */

import { type KidsParentProgressSummary, normalizeKidsSummary } from "../_shared/kids_parent_controls.ts";

export interface FamilyActor {
  userId: string;
  role: "parent" | "adult" | "teacher";
}

export interface ChildScope {
  familyId: string;
  childRef: string;
  parentUserId: string;
  role: "parent";
}

export interface ChildProfile {
  nickname: string;
  avatar: string;
  band: "4-6" | "7-9" | "10-12" | "13-17";
  languages: readonly string[];
}

/** One parent-summary contract: s09's KidsParentProgressSummary (counts only). */
export type ChildSummary = KidsParentProgressSummary;

type ChildSeat = {
  childRef: string;
  parentUserId: string;
  state: "pending" | "active" | "unlinked" | "removing" | "removed";
};

type AdultInvite = { code: string; expiresAt: number; acceptedBy?: string };

export interface Family {
  id: string;
  revision: number;
  ownerUserId: string;
  adultSeatLimit: number;
  childSeatLimit: number;
  adultUserIds: readonly string[];
  invites: readonly AdultInvite[];
  children: readonly ChildSeat[];
}

export interface MainFamilyStore {
  /** Trusted account policy for seat counts. This does not confer parental or school authority. */
  seatLimits(ownerUserId: string): Promise<{ adultSeatLimit: number; childSeatLimit: number } | null>;
  /** Strongly consistent reads and atomic writes scoped to this family ID. */
  read(familyId: string): Promise<Family | null>;
  create(family: Family): Promise<boolean>;
  /** Atomically replace the record only if its current revision is expectedRevision. */
  compareAndSet(family: Family, expectedRevision: number): Promise<boolean>;
}

export interface KidsFamilyStore {
  /** Verify a current, child-specific grant scoped to the authenticated parent and family. */
  hasConsent(scope: ChildScope): Promise<boolean>;
  /**
   * Atomically verify consent and insert only if (familyId, childRef) has no profile.
   * Existing profiles keep their initial settings. Return false for missing consent or a retired ref.
   */
  ensureProfile(scope: ChildScope, profile: ChildProfile): Promise<boolean>;
  /** Recheck current consent and read this child's aggregate in Kids. Return null if unavailable to this parent. */
  summary(scope: ChildScope): Promise<ChildSummary | null>;
}

export interface FamilyDeps {
  main: MainFamilyStore;
  kids: KidsFamilyStore;
  now(): number;
}

type FamilyErrorCode = "forbidden" | "seat_limit" | "invite_unavailable" | "child_ref_retired" | "retry";

export class FamilyError extends Error {
  readonly code: FamilyErrorCode;

  constructor(code: FamilyErrorCode) {
    super(code);
    this.code = code;
  }
}

function requireFamilyRole(actor: FamilyActor, role: "parent" | "adult") {
  if (actor.role !== role) throw new FamilyError("forbidden");
}

function requireOwner(family: Family, actor: FamilyActor) {
  requireFamilyRole(actor, "parent");
  if (family.ownerUserId !== actor.userId) throw new FamilyError("forbidden");
}

async function readFamily(main: MainFamilyStore, familyId: string) {
  const family = await main.read(familyId);
  if (!family) throw new FamilyError("forbidden");
  return family;
}

async function updateFamily<T>(
  main: MainFamilyStore,
  familyId: string,
  change: (family: Family) => { patch?: Partial<Family>; result: T },
): Promise<T> {
  for (let attempt = 0; attempt < 8; attempt++) {
    const family = await readFamily(main, familyId);
    const { patch, result } = change(family);
    if (!patch || await main.compareAndSet({ ...family, ...patch, revision: family.revision + 1 }, family.revision)) return result;
  }
  throw new FamilyError("retry");
}

export async function createFamily(actor: FamilyActor, familyId: string, deps: FamilyDeps) {
  requireFamilyRole(actor, "parent");
  const existing = await deps.main.read(familyId);
  if (existing) {
    requireOwner(existing, actor);
    return { familyId };
  }
  const limits = await deps.main.seatLimits(actor.userId);
  if (!limits) throw new FamilyError("forbidden");
  const created = await deps.main.create({
    id: familyId,
    revision: 0,
    ownerUserId: actor.userId,
    ...limits,
    adultUserIds: [actor.userId],
    invites: [],
    children: [],
  });
  if (!created) requireOwner(await readFamily(deps.main, familyId), actor);
  return { familyId };
}

const INVITE_TTL_MS = 7 * 24 * 60 * 60 * 1000;

export function inviteAdult(actor: FamilyActor, familyId: string, deps: FamilyDeps) {
  const code = crypto.randomUUID();
  return updateFamily(deps.main, familyId, (family) => {
    requireOwner(family, actor);
    const now = deps.now();
    const pending = family.invites.filter((invite) => !invite.acceptedBy && invite.expiresAt > now);
    if (family.adultUserIds.length + pending.length >= family.adultSeatLimit) throw new FamilyError("seat_limit");
    const result = { code, expiresAt: now + INVITE_TTL_MS };
    return { patch: { invites: [...family.invites.filter((invite) => invite.expiresAt > now), result] }, result };
  });
}

export function acceptAdultInvite(actor: FamilyActor, familyId: string, code: string, deps: FamilyDeps) {
  requireFamilyRole(actor, "adult");
  return updateFamily(deps.main, familyId, (family) => {
    const invite = family.invites.find((value) => value.code === code);
    if (!invite) throw new FamilyError("invite_unavailable");
    const isMember = family.adultUserIds.includes(actor.userId);
    if (invite.acceptedBy === actor.userId && isMember) return { result: { familyId } };
    if (invite.acceptedBy || invite.expiresAt <= deps.now()) throw new FamilyError("invite_unavailable");
    if (!isMember && family.adultUserIds.length >= family.adultSeatLimit) throw new FamilyError("seat_limit");
    return {
      patch: {
        adultUserIds: isMember ? family.adultUserIds : [...family.adultUserIds, actor.userId],
        invites: family.invites.map((value) => value === invite ? { ...value, acceptedBy: actor.userId } : value),
      },
      result: { familyId },
    };
  });
}

export function revokeAdultInvite(actor: FamilyActor, familyId: string, code: string, deps: FamilyDeps) {
  return updateFamily(deps.main, familyId, (family) => {
    requireOwner(family, actor);
    return { patch: { invites: family.invites.filter((invite) => invite.code !== code || invite.acceptedBy) }, result: { familyId } };
  });
}

export function changeAdultSeat(actor: FamilyActor, familyId: string, userId: string, action: "remove" | "transfer", deps: FamilyDeps) {
  return updateFamily(deps.main, familyId, (family) => {
    requireOwner(family, actor);
    if (action === "transfer") {
      if (!family.adultUserIds.includes(userId)) throw new FamilyError("forbidden");
      // Existing child relationships belong to their individual parents.
      return { patch: { ownerUserId: userId, invites: family.invites.filter((invite) => invite.acceptedBy) }, result: { familyId } };
    }
    if (userId === family.ownerUserId) throw new FamilyError("forbidden");
    return {
      patch: {
        adultUserIds: family.adultUserIds.filter((member) => member !== userId),
        children: family.children.map((child) =>
          child.parentUserId === userId && (child.state === "active" || child.state === "pending")
            ? { ...child, state: "unlinked" as const }
            : child
        ),
      },
      result: { familyId },
    };
  });
}

function childScope(actor: FamilyActor, familyId: string, childRef: string): ChildScope {
  requireFamilyRole(actor, "parent");
  return { familyId, childRef, parentUserId: actor.userId, role: "parent" };
}

async function requireActiveChild(scope: ChildScope, main: MainFamilyStore) {
  const family = await readFamily(main, scope.familyId);
  const seat = family.children.find((child) => child.childRef === scope.childRef);
  if (seat?.state !== "active" || seat.parentUserId !== scope.parentUserId || !family.adultUserIds.includes(scope.parentUserId)) {
    throw new FamilyError("forbidden");
  }
}

/** S9 entry point. A Kids operation should check consent again atomically when accessing Kids data. */
export async function authorizeFamilyChild(actor: FamilyActor, familyId: string, childRef: string, deps: FamilyDeps): Promise<ChildScope> {
  const scope = childScope(actor, familyId, childRef);
  await requireActiveChild(scope, deps.main);
  if (!await deps.kids.hasConsent(scope)) throw new FamilyError("forbidden");
  await requireActiveChild(scope, deps.main);
  return scope;
}

export async function provisionChild(actor: FamilyActor, familyId: string, childRef: string, profile: ChildProfile, deps: FamilyDeps) {
  const scope = childScope(actor, familyId, childRef);
  const family = await readFamily(deps.main, familyId);
  requireOwner(family, actor);
  const existing = family.children.find((child) => child.childRef === childRef);
  if (existing?.parentUserId === actor.userId && existing.state !== "pending" && existing.state !== "active") {
    throw new FamilyError("child_ref_retired");
  }
  if (!await deps.kids.hasConsent(scope)) throw new FamilyError("forbidden");

  const pending = await updateFamily(deps.main, familyId, (family) => {
    requireOwner(family, actor);
    const seat = family.children.find((child) => child.childRef === childRef);
    if (seat) {
      if (seat.parentUserId !== actor.userId) throw new FamilyError("forbidden");
      if (seat.state !== "pending" && seat.state !== "active") throw new FamilyError("child_ref_retired");
      return { result: seat.state === "pending" };
    }
    const occupied = family.children.filter((child) => child.state !== "removed" && child.state !== "unlinked").length;
    if (occupied >= family.childSeatLimit) throw new FamilyError("seat_limit");
    const created: ChildSeat = { childRef, parentUserId: actor.userId, state: "pending" };
    return { patch: { children: [...family.children, created] }, result: true };
  });
  if (pending) {
    if (!await deps.kids.ensureProfile(scope, profile)) throw new FamilyError("forbidden");
    await updateFamily(deps.main, familyId, (family) => {
      requireOwner(family, actor);
      const seat = family.children.find((child) => child.childRef === childRef);
      if (seat?.state !== "active" && seat?.state !== "pending") throw new FamilyError("child_ref_retired");
      if (seat.state === "active") return { result: undefined };
      const children = family.children.map((child) => child === seat ? { ...child, state: "active" as const } : child);
      return { patch: { children }, result: undefined };
    });
  }
  return authorizeFamilyChild(actor, familyId, childRef, deps);
}

export async function readChildSummary(actor: FamilyActor, familyId: string, childRef: string, deps: FamilyDeps): Promise<ChildSummary> {
  const scope = childScope(actor, familyId, childRef);
  await requireActiveChild(scope, deps.main);
  const summary = await deps.kids.summary(scope);
  if (!summary) throw new FamilyError("forbidden");
  await requireActiveChild(scope, deps.main);
  // Only the contract's counts leave, whatever else the store returned.
  const counts = normalizeKidsSummary(summary);
  if (!counts) throw new FamilyError("retry");
  return counts;
}

/** Deny the child scope and journal the opaque cleanup pointer in one Main write. */
export function beginChildSeatRemoval(
  actor: FamilyActor,
  familyId: string,
  childRef: string,
  deps: FamilyDeps,
): Promise<{ scope: ChildScope; state: "removing" | "removed" }> {
  requireFamilyRole(actor, "parent");
  return updateFamily(deps.main, familyId, (family) => {
    const seat = family.children.find((child) => child.childRef === childRef);
    if (!seat || seat.state === "unlinked" || seat.parentUserId !== actor.userId || !family.adultUserIds.includes(actor.userId)) {
      throw new FamilyError("forbidden");
    }
    const scope: ChildScope = { familyId, childRef, parentUserId: seat.parentUserId, role: "parent" };
    if (seat.state === "removing" || seat.state === "removed") return { result: { scope, state: seat.state } };
    const children = family.children.map((child) => child === seat ? { ...child, state: "removing" as const } : child);
    return { patch: { children }, result: { scope, state: "removing" } };
  });
}

/** Trusted worker lookup. It does not depend on a valid user session or live consent. */
export async function readPendingChildSeatRemovals(main: MainFamilyStore, familyId: string): Promise<ChildScope[]> {
  const family = await readFamily(main, familyId);
  return family.children.filter((seat) => seat.state === "removing").map((seat) => ({
    familyId,
    childRef: seat.childRef,
    parentUserId: seat.parentUserId,
    role: "parent",
  }));
}

/** Trusted worker only, after the Kids store confirms a durable purge with a replay tombstone. */
export function completeChildSeatRemoval(main: MainFamilyStore, scope: ChildScope) {
  return updateFamily(main, scope.familyId, (family) => {
    const seat = family.children.find((child) => child.childRef === scope.childRef && child.parentUserId === scope.parentUserId);
    if (seat?.state !== "removing" && seat?.state !== "removed") throw new FamilyError("forbidden");
    if (seat.state === "removed") return { result: undefined };
    const children = family.children.map((child) => child === seat ? { ...child, state: "removed" as const } : child);
    return { patch: { children }, result: undefined };
  });
}
