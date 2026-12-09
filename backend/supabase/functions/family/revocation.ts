import {
  beginChildSeatRemoval,
  type ChildScope,
  completeChildSeatRemoval,
  type FamilyActor,
  type FamilyDeps,
  readPendingChildSeatRemovals,
} from "./service.ts";

export interface KidsRevocationDeps extends FamilyDeps {
  kids: FamilyDeps["kids"] & {
    /**
     * Revoke this generation's Kids grants and device credentials, erase its Kids family records,
     * and durably retire the reference against delayed writes. Repeated calls for a retired reference
     * succeed. Resolve only after all server-side Kids cleanup has committed.
     */
    purgeRevokedChild(scope: Pick<ChildScope, "familyId" | "childRef">): Promise<void>;
  };
}

export type KidsRevocationStatus = "deleted" | "finishing";

async function finishKidsRevocation(scope: ChildScope, deps: KidsRevocationDeps): Promise<KidsRevocationStatus> {
  try {
    await deps.kids.purgeRevokedChild({ familyId: scope.familyId, childRef: scope.childRef });
    await completeChildSeatRemoval(deps.main, scope);
    return "deleted";
  } catch {
    // Main still carries the denied generation, so a trusted worker can repeat both steps.
    return "finishing";
  }
}

/** The parent action first denies Main access and records the pending purge in the same write. */
export async function withdrawKidsConsent(
  actor: FamilyActor,
  familyId: string,
  childRef: string,
  deps: KidsRevocationDeps,
): Promise<KidsRevocationStatus> {
  const { scope, state } = await beginChildSeatRemoval(actor, familyId, childRef, deps);
  if (state === "removed") return "deleted";
  return await finishKidsRevocation(scope, deps);
}

/** Trusted repair worker. Main selects the stored pending targets for the family on every pass. */
export async function resumeKidsRevocations(
  familyId: string,
  deps: KidsRevocationDeps,
): Promise<Record<KidsRevocationStatus, number>> {
  const counts = { deleted: 0, finishing: 0 };
  for (const scope of await readPendingChildSeatRemovals(deps.main, familyId)) {
    counts[await finishKidsRevocation(scope, deps)]++;
  }
  return counts;
}
