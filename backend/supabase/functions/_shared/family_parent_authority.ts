import type { FamilyConsent } from "./family_consent.ts";

interface ParentScope {
  workspaceId: string;
  profileId: string;
}

interface ParentAuthorityDeps {
  consent: Pick<FamilyConsent, "parentGrant">;
  verifySession(credentials: string): Promise<{ userId: string; expiresAt: string } | null>;
  // Check the Main family pointer. A pending removal must already deny access here.
  hasActiveChildSeat(actorId: string, scope: ParentScope): Promise<boolean>;
}

/** Adapter for the Kids parent controls service's authority port. */
export function familyParentAuthority(deps: ParentAuthorityDeps) {
  return {
    async resolve(credentials: string, scope: ParentScope) {
      const session = await deps.verifySession(credentials);
      if (!session || !await deps.hasActiveChildSeat(session.userId, scope)) return null;
      const grant = await deps.consent.parentGrant(scope.profileId, scope.workspaceId, session.userId);
      if (!grant || !await deps.hasActiveChildSeat(session.userId, scope)) return null;
      return {
        workspaceId: grant.workspaceId,
        profileId: grant.profileId,
        ageBand: grant.ageBand,
        version: grant.version,
        effectiveAt: grant.effectiveAt,
        actorId: session.userId,
        role: "parent" as const,
        channel: "kids-home" as const,
        status: "active" as const,
        consent: "granted" as const,
        expiresAt: session.expiresAt,
      };
    },
  };
}
