// Kids consent policy. The Kids runtime supplies authenticated actors, verified proofs and an atomic store.
export const FAMILY_CONSENT_NOTICE = {
  teen_acceptance: 1,
  parental_consent: 1,
  school_authorization: 1,
} as const;

const DEVICE_LINK_MS = 15 * 60 * 1000;
const DEVICE_LINK_ATTEMPTS = 5;
export const KIDS_FAMILY_DEVICE_ACTION = "link_kids_family_device";

const TEEN_VISIBILITY = [
  "The name you choose, avatar, age band and learning languages",
  "Your minutes and days active, level, skill progress, concepts proven and books finished",
  "Completion of lessons assigned by your family",
  "The same weekly summary you receive, if your family enables it",
] as const;

export type FamilyAgeTier = "child" | "teen" | "adult";
export type FamilyKidsAgeBand = "4-6" | "7-9" | "10-12" | "13-17";
type ConsentPurpose = keyof typeof FAMILY_CONSENT_NOTICE;
type ParentConfirmation = {
  method: "text_plus" | "email_plus";
  delivery: "verified" | "synthetic";
};

export interface FamilyConsentReceipt {
  id: string;
  purpose: ConsentPurpose;
  workspaceId: string;
  actorUserId: string;
  noticeVersion: number;
  method: ParentConfirmation["method"] | "teen_explicit_acceptance" | "school_official";
  delivery: ParentConfirmation["delivery"] | null;
  grantedAt: string;
  withdrawnAt: string | null;
}

interface DeviceLink {
  workspaceId: string;
  action: typeof KIDS_FAMILY_DEVICE_ACTION;
  codeDigest: string;
  qrDigest: string;
  expiresAt: number;
  remainingAttempts: number;
  consumed: boolean;
}

export interface FamilyConsentState {
  profileId: string;
  learnerUserId: string;
  product: "kids" | "college";
  ageTier: FamilyAgeTier;
  kidsAgeBand?: FamilyKidsAgeBand;
  family: { workspaceId: string; parentUserId: string; requiresParentalConsent: boolean; retired?: boolean } | null;
  schools: { workspaceId: string; authorizerUserIds: readonly string[] }[];
  receipts: FamilyConsentReceipt[];
  deviceLink: DeviceLink | null;
  recentDeviceCodes: { digest: string; expiresAt: number }[];
  devices: { workspaceId: string; deviceId: string; bindingId: string; linkedAt: string }[];
}

interface ParentConfirmationScope {
  profileId: string;
  workspaceId: string;
  parentUserId: string;
  noticeVersion: number;
}

interface DeviceGateScope {
  profileId: string;
  workspaceId: string;
  deviceId: string;
  action: typeof KIDS_FAMILY_DEVICE_ACTION;
}

export interface FamilyConsentTransaction {
  state: FamilyConsentState;
  // Redeem only unexpired, unused proof issued for this exact scope. Proof consumption is part of the transaction.
  consumeParentConfirmation(proofId: string, scope: ParentConfirmationScope, now: number): ParentConfirmation | null;
  consumeDeviceGate(proofId: string, scope: DeviceGateScope, now: number): boolean;
}

export interface FamilyConsentStore {
  // Serialize transactions for a profile, including proof consumption, device mutation and consent withdrawal.
  // Commit the callback's writes together, roll back on throw, and return null for an unknown profile.
  transact<T>(profileId: string, update: (tx: FamilyConsentTransaction) => T | Promise<T>): Promise<T | null>;
}

interface FamilyConsentDeps {
  store: FamilyConsentStore;
  now(): Date;
  // Server-only HMAC key protects short manual codes in storage.
  deviceLinkKey: CryptoKey;
  allowSyntheticConfirmation?: boolean;
}

export interface FamilyConsentGrants {
  profileId: string;
  ageTier: FamilyAgeTier;
  family: { workspaceId: string; parentUserId: string; deviceIds: string[] } | null;
  school: { workspaceId: string }[];
}

type FamilyDenial =
  | "scope_not_found"
  | "notice_required"
  | "confirmation_required"
  | "teen_acceptance_required"
  | "parental_consent_required"
  | "parental_gate_required"
  | "invalid_device_link";

type Decision<T = null> = { ok: true; value: T } | { ok: false; reason: FamilyDenial };
const allow = <T>(value: T): Decision<T> => ({ ok: true, value });
const deny = (reason: FamilyDenial): Decision<never> => ({ ok: false, reason });

function kidsFamily(state: FamilyConsentState, workspaceId: string) {
  return state.product === "kids" && state.ageTier !== "adult" && state.family?.workspaceId === workspaceId ? state.family : null;
}

function currentReceipt(
  state: FamilyConsentState,
  purpose: ConsentPurpose,
  workspaceId: string,
  actorUserId?: string,
  allowSynthetic = false,
) {
  return state.receipts.find((receipt) =>
    receipt.purpose === purpose && receipt.workspaceId === workspaceId &&
    (actorUserId === undefined || receipt.actorUserId === actorUserId) &&
    (receipt.delivery !== "synthetic" || allowSynthetic) &&
    receipt.noticeVersion === FAMILY_CONSENT_NOTICE[purpose] && receipt.withdrawnAt === null
  );
}

function familyDenial(state: FamilyConsentState, workspaceId: string, allowSynthetic?: boolean): FamilyDenial | null {
  const family = kidsFamily(state, workspaceId);
  if (!family || family.retired) return "scope_not_found";
  if (state.ageTier === "teen" && !currentReceipt(state, "teen_acceptance", workspaceId, state.learnerUserId)) {
    return "teen_acceptance_required";
  }
  if (
    (state.ageTier === "child" || family.requiresParentalConsent) &&
    !currentReceipt(state, "parental_consent", workspaceId, family.parentUserId, allowSynthetic)
  ) {
    return "parental_consent_required";
  }
  return null;
}

function revokeReceipts(state: FamilyConsentState, purpose: ConsentPurpose, workspaceId: string, withdrawnAt: string) {
  for (const receipt of state.receipts) {
    if (receipt.purpose === purpose && receipt.workspaceId === workspaceId && receipt.withdrawnAt === null) {
      receipt.withdrawnAt = withdrawnAt;
    }
  }
}

function grantReceipt(
  state: FamilyConsentState,
  purpose: ConsentPurpose,
  workspaceId: string,
  actorUserId: string,
  method: FamilyConsentReceipt["method"],
  delivery: FamilyConsentReceipt["delivery"],
  grantedAt: string,
) {
  if (currentReceipt(state, purpose, workspaceId, actorUserId, delivery === "synthetic")) return;
  revokeReceipts(state, purpose, workspaceId, grantedAt);
  state.receipts.push({
    id: crypto.randomUUID(),
    purpose,
    workspaceId,
    actorUserId,
    noticeVersion: FAMILY_CONSENT_NOTICE[purpose],
    method,
    delivery,
    grantedAt,
    withdrawnAt: null,
  });
}

/** Actor user IDs and device IDs come from authenticated server context. Grants are read by the resolver. */
export class FamilyConsent {
  private readonly deps: FamilyConsentDeps;

  constructor(deps: FamilyConsentDeps) {
    this.deps = deps;
  }

  private async decide<T>(profileId: string, update: (tx: FamilyConsentTransaction) => Decision<T> | Promise<Decision<T>>) {
    return await this.deps.store.transact(profileId, update) ?? deny("scope_not_found");
  }

  private async linkDigest(scope: Pick<DeviceGateScope, "profileId" | "workspaceId" | "action">, kind: "code" | "qr", value: string) {
    const payload = JSON.stringify([scope.profileId, scope.workspaceId, scope.action, kind, value]);
    const digest = await crypto.subtle.sign("HMAC", this.deps.deviceLinkKey, new TextEncoder().encode(payload));
    return Array.from(new Uint8Array(digest), (byte) => byte.toString(16).padStart(2, "0")).join("");
  }

  previewTeenVisibility(profileId: string, workspaceId: string, teenUserId: string) {
    return this.decide(profileId, ({ state }) => {
      const family = kidsFamily(state, workspaceId);
      if (!family || family.retired || state.ageTier !== "teen" || state.learnerUserId !== teenUserId) {
        return deny("scope_not_found");
      }
      return allow({
        profileId,
        workspaceId,
        noticeVersion: FAMILY_CONSENT_NOTICE.teen_acceptance,
        parentCanSee: TEEN_VISIBILITY,
        accepted: Boolean(currentReceipt(state, "teen_acceptance", workspaceId, teenUserId)),
      });
    });
  }

  acceptTeenVisibility(profileId: string, workspaceId: string, teenUserId: string, noticeVersion: number, accepted: boolean) {
    return this.decide(profileId, ({ state }) => {
      const family = kidsFamily(state, workspaceId);
      if (!family || family.retired || state.ageTier !== "teen" || state.learnerUserId !== teenUserId) {
        return deny("scope_not_found");
      }
      if (noticeVersion !== FAMILY_CONSENT_NOTICE.teen_acceptance || accepted !== true) return deny("notice_required");
      grantReceipt(state, "teen_acceptance", workspaceId, teenUserId, "teen_explicit_acceptance", null, this.deps.now().toISOString());
      return allow(null);
    });
  }

  confirmParent(profileId: string, workspaceId: string, parentUserId: string, noticeVersion: number, proofId: string) {
    return this.decide(profileId, (tx) => {
      const family = kidsFamily(tx.state, workspaceId);
      if (!family || family.retired || family.parentUserId !== parentUserId) return deny("scope_not_found");
      if (noticeVersion !== FAMILY_CONSENT_NOTICE.parental_consent) return deny("notice_required");
      const now = this.deps.now();
      const proof = tx.consumeParentConfirmation(proofId, { profileId, workspaceId, parentUserId, noticeVersion }, now.getTime());
      if (!proof || (proof.delivery === "synthetic" && !this.deps.allowSyntheticConfirmation)) return deny("confirmation_required");
      grantReceipt(tx.state, "parental_consent", workspaceId, parentUserId, proof.method, proof.delivery, now.toISOString());
      return allow(null);
    });
  }

  authorizeSchool(profileId: string, workspaceId: string, schoolUserId: string, noticeVersion: number) {
    return this.decide(profileId, ({ state }) => {
      if (!state.schools.some((school) => school.workspaceId === workspaceId && school.authorizerUserIds.includes(schoolUserId))) {
        return deny("scope_not_found");
      }
      if (noticeVersion !== FAMILY_CONSENT_NOTICE.school_authorization) return deny("notice_required");
      grantReceipt(state, "school_authorization", workspaceId, schoolUserId, "school_official", null, this.deps.now().toISOString());
      return allow(null);
    });
  }

  withdrawSchool(profileId: string, workspaceId: string, schoolUserId: string) {
    return this.decide(profileId, ({ state }) => {
      if (!state.schools.some((school) => school.workspaceId === workspaceId && school.authorizerUserIds.includes(schoolUserId))) {
        return deny("scope_not_found");
      }
      revokeReceipts(state, "school_authorization", workspaceId, this.deps.now().toISOString());
      return allow(null);
    });
  }

  withdrawFamily(profileId: string, workspaceId: string, userId: string) {
    return this.withdraw(profileId, workspaceId, userId, "family");
  }

  withdrawTeenVisibility(profileId: string, workspaceId: string, userId: string) {
    return this.withdraw(profileId, workspaceId, userId, "teen");
  }

  private withdraw(profileId: string, workspaceId: string, userId: string, scope: "family" | "teen") {
    return this.decide(profileId, ({ state }) => {
      const family = kidsFamily(state, workspaceId);
      if (!family) return deny("scope_not_found");
      const now = this.deps.now().toISOString();
      if (scope === "family" && family.parentUserId === userId) {
        family.retired = true;
        revokeReceipts(state, "parental_consent", workspaceId, now);
        revokeReceipts(state, "teen_acceptance", workspaceId, now);
      } else if (state.ageTier === "teen" && state.learnerUserId === userId) {
        revokeReceipts(state, "teen_acceptance", workspaceId, now);
      } else {
        return deny("scope_not_found");
      }
      if (state.deviceLink?.workspaceId === workspaceId) state.deviceLink = null;
      state.devices = state.devices.filter((device) => device.workspaceId !== workspaceId);
      return allow(null);
    });
  }

  issueDeviceLink(profileId: string, workspaceId: string, parentUserId: string) {
    return this.decide(profileId, async ({ state }) => {
      if (kidsFamily(state, workspaceId)?.parentUserId !== parentUserId) return deny("scope_not_found");
      const missing = familyDenial(state, workspaceId, this.deps.allowSyntheticConfirmation);
      if (missing) return deny(missing);
      const now = this.deps.now().getTime();
      state.recentDeviceCodes = state.recentDeviceCodes.filter((code) => code.expiresAt > now);
      const action = KIDS_FAMILY_DEVICE_ACTION;
      const scope = { profileId, workspaceId, action } as const;
      const random = new Uint32Array(1);
      let code: string;
      let codeDigest: string;
      do {
        // Reject the part of the uint32 range that would bias the six-digit distribution.
        do crypto.getRandomValues(random); while (random[0] >= 4_294_000_000);
        code = String(random[0] % 1_000_000).padStart(6, "0");
        codeDigest = await this.linkDigest(scope, "code", code);
      } while (state.recentDeviceCodes.some((recent) => recent.digest === codeDigest));
      const qr = crypto.randomUUID();
      const qrDigest = await this.linkDigest(scope, "qr", qr);
      const expiresAt = now + DEVICE_LINK_MS;
      state.recentDeviceCodes.push({ digest: codeDigest, expiresAt });
      state.deviceLink = { workspaceId, action, codeDigest, qrDigest, expiresAt, remainingAttempts: DEVICE_LINK_ATTEMPTS, consumed: false };
      return allow({ ...scope, code, qr, expiresAt: new Date(expiresAt).toISOString() });
    });
  }

  redeemDeviceLink(
    request: Omit<DeviceGateScope, "action"> & { action: string },
    credential: { kind: "code" | "qr"; value: string },
    gateProofId: string,
    expectedParentUserId?: string,
  ) {
    const { profileId, workspaceId, deviceId, action } = request;
    return this.decide(profileId, async (tx) => {
      if (action !== KIDS_FAMILY_DEVICE_ACTION || !deviceId) return deny("invalid_device_link");
      if (expectedParentUserId !== undefined && kidsFamily(tx.state, workspaceId)?.parentUserId !== expectedParentUserId) {
        return deny("scope_not_found");
      }
      const missing = familyDenial(tx.state, workspaceId, this.deps.allowSyntheticConfirmation);
      if (missing) return deny(missing);
      const now = this.deps.now().getTime();
      const link = tx.state.deviceLink;
      if (
        !link || link.workspaceId !== workspaceId || link.action !== action || link.consumed || link.expiresAt <= now ||
        link.remainingAttempts <= 0
      ) {
        return deny("invalid_device_link");
      }
      const scope: DeviceGateScope = { profileId, workspaceId, deviceId, action };
      if (!tx.consumeDeviceGate(gateProofId, scope, now)) return deny("parental_gate_required");
      const digest = await this.linkDigest(scope, credential.kind, credential.value);
      if (digest !== (credential.kind === "code" ? link.codeDigest : link.qrDigest)) {
        link.remainingAttempts--;
        return deny("invalid_device_link");
      }
      link.consumed = true;
      if (!tx.state.devices.some((binding) => binding.workspaceId === workspaceId && binding.deviceId === deviceId)) {
        tx.state.devices.push({
          workspaceId,
          deviceId,
          bindingId: crypto.randomUUID(),
          linkedAt: new Date(now).toISOString(),
        });
      }
      return allow(scope);
    });
  }

  /** Checks consent for the exact Kids invitation before Main reserves a child seat. */
  async hasFamilyConsent(profileId: string, workspaceId: string, parentUserId: string): Promise<boolean> {
    return await this.deps.store.transact(profileId, ({ state }) =>
      kidsFamily(state, workspaceId)?.parentUserId === parentUserId &&
      !familyDenial(state, workspaceId, this.deps.allowSyntheticConfirmation)) ?? false;
  }

  /** Returns the current Kids-home authorization generation for a verified parent and exact profile. */
  parentGrant(profileId: string, workspaceId: string, parentUserId: string) {
    return this.homeGrant(profileId, workspaceId, { parentUserId });
  }

  /** A verified device gets Kids-home authority only for the linked profile. */
  deviceGrant(profileId: string, workspaceId: string, deviceId: string) {
    return this.homeGrant(profileId, workspaceId, { deviceId });
  }

  private homeGrant(profileId: string, workspaceId: string, actor: { parentUserId: string } | { deviceId: string }) {
    return this.deps.store.transact(profileId, ({ state }) => {
      const family = kidsFamily(state, workspaceId);
      if (!family || ("parentUserId" in actor && family.parentUserId !== actor.parentUserId)) return null;
      const { kidsAgeBand } = state;
      if (!kidsAgeBand || (kidsAgeBand === "13-17") !== (state.ageTier === "teen")) return null;
      const allowSynthetic = this.deps.allowSyntheticConfirmation;
      if (familyDenial(state, workspaceId, allowSynthetic)) return null;
      const device = state.devices.find((binding) =>
        binding.workspaceId === workspaceId && (!("deviceId" in actor) || binding.deviceId === actor.deviceId)
      );
      if (!device) return null;
      const teen = currentReceipt(state, "teen_acceptance", workspaceId, state.learnerUserId);
      const parent = currentReceipt(state, "parental_consent", workspaceId, family.parentUserId, allowSynthetic);
      const effectiveAt = [device.linkedAt, teen?.grantedAt ?? "", parent?.grantedAt ?? ""].sort().at(-1)!;
      return {
        profileId,
        workspaceId,
        learnerUserId: state.learnerUserId,
        parentUserId: family.parentUserId,
        ageBand: kidsAgeBand,
        version: JSON.stringify([device.bindingId, teen?.id, parent?.id, kidsAgeBand]),
        effectiveAt,
      };
    });
  }

  grants(profileId: string): Promise<FamilyConsentGrants | null> {
    return this.deps.store.transact(profileId, ({ state }) => {
      const workspaceId = state.family?.workspaceId;
      const deviceIds = state.devices.filter((device) => device.workspaceId === workspaceId).map((device) => device.deviceId);
      return {
        profileId,
        ageTier: state.ageTier,
        family: state.family && deviceIds.length > 0 && !familyDenial(state, state.family.workspaceId, this.deps.allowSyntheticConfirmation)
          ? { workspaceId: state.family.workspaceId, parentUserId: state.family.parentUserId, deviceIds }
          : null,
        school: state.schools.filter((school) => currentReceipt(state, "school_authorization", school.workspaceId))
          .map((school) => ({ workspaceId: school.workspaceId })),
      };
    });
  }
}
