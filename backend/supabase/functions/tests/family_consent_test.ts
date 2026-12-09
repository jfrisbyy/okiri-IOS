import { deepStrictEqual as assertEquals, match as assertMatch, ok as assert } from "node:assert/strict";
import {
  FAMILY_CONSENT_NOTICE,
  FamilyConsent,
  type FamilyConsentState,
  type FamilyConsentStore,
  type FamilyConsentTransaction,
  KIDS_FAMILY_DEVICE_ACTION,
} from "../_shared/family_consent.ts";
import { type FamilyConsentHttpDeps, handleFamilyConsent } from "../_shared/family_consent_http.ts";
import { familyParentAuthority } from "../_shared/family_parent_authority.ts";

const PROFILE = "kids-teen";
const COLLEGE_PROFILE = "college-teen";
const FAMILY = "family-home";
const PARENT = "family-parent";
const TEEN = "learner-teen";
const SCHOOL = "french-class-a";
const OFFICIAL = "school-official";
const LINK_ACTION = KIDS_FAMILY_DEVICE_ACTION;
const NOTICE = FAMILY_CONSENT_NOTICE;
const START = "2026-12-09T06:00:00.000Z";

type ParentScope = Parameters<FamilyConsentTransaction["consumeParentConfirmation"]>[1];
type GateScope = Parameters<FamilyConsentTransaction["consumeDeviceGate"]>[1];
type Proof = { expiresAt: number; consumed?: boolean } & ({ parent: ParentScope; method: "email_plus" } | { gate: GateScope });

function initialProfile(profileId: string): FamilyConsentState {
  return {
    profileId,
    learnerUserId: TEEN,
    product: profileId === COLLEGE_PROFILE ? "college" : "kids",
    ageTier: "teen",
    ...(profileId === COLLEGE_PROFILE ? {} : { kidsAgeBand: "13-17" }),
    family: { workspaceId: FAMILY, parentUserId: PARENT, requiresParentalConsent: true },
    schools: [{ workspaceId: SCHOOL, authorizerUserIds: [OFFICIAL] }],
    receipts: [],
    deviceLink: null,
    recentDeviceCodes: [],
    devices: [],
  };
}

async function fixture() {
  const profiles = new Map([[PROFILE, initialProfile(PROFILE)], [COLLEGE_PROFILE, initialProfile(COLLEGE_PROFILE)]]);
  let proofs = new Map<string, Proof>();
  let clock = Date.parse(START);
  let pending: Promise<unknown> = Promise.resolve();
  const store: FamilyConsentStore = {
    transact(profileId, update) {
      const work = pending.then(async () => {
        if (!profiles.has(profileId)) return null;
        const state = structuredClone(profiles.get(profileId)!);
        const proofDraft = structuredClone(proofs);
        const result = await update({
          state,
          consumeParentConfirmation(id, scope, now) {
            const proof = proofDraft.get(id);
            if (
              !proof || !("parent" in proof) || proof.consumed || proof.expiresAt <= now ||
              !Object.entries(scope).every(([key, value]) => proof.parent[key as keyof ParentScope] === value)
            ) return null;
            proof.consumed = true;
            return { method: proof.method, delivery: "synthetic" };
          },
          consumeDeviceGate(id, scope, now) {
            const proof = proofDraft.get(id);
            if (
              !proof || !("gate" in proof) || proof.consumed || proof.expiresAt <= now ||
              !Object.entries(scope).every(([key, value]) => proof.gate[key as keyof GateScope] === value)
            ) return false;
            proof.consumed = true;
            return true;
          },
        });
        profiles.set(profileId, state);
        proofs = proofDraft;
        return result;
      });
      pending = work.catch(() => {});
      return work;
    },
  };
  const deviceLinkKey = await crypto.subtle.generateKey({ name: "HMAC", hash: "SHA-256" }, false, ["sign"]);
  const service = (allowSyntheticConfirmation = false) =>
    new FamilyConsent({ store, deviceLinkKey, now: () => new Date(clock), allowSyntheticConfirmation });
  return {
    service,
    state: (profileId = PROFILE) => profiles.get(profileId)!,
    advance: (minutes: number) => clock += minutes * 60 * 1000,
    parentProof(id = "synthetic-email", scope: Partial<ParentScope> = {}) {
      proofs.set(id, {
        parent: { profileId: PROFILE, workspaceId: FAMILY, parentUserId: PARENT, noticeVersion: NOTICE.parental_consent, ...scope },
        method: "email_plus",
        expiresAt: clock + 60_000,
      });
      return id;
    },
    gateProof(deviceId: string, scope: Partial<GateScope> = {}) {
      const id = crypto.randomUUID();
      proofs.set(id, {
        gate: { profileId: PROFILE, workspaceId: FAMILY, deviceId, action: LINK_ACTION, ...scope },
        expiresAt: clock + 60_000,
      });
      return id;
    },
  };
}

function denied(reason: string) {
  return { ok: false, reason };
}

async function ready() {
  const world = await fixture();
  const service = world.service(true);
  assert((await service.acceptTeenVisibility(PROFILE, FAMILY, TEEN, NOTICE.teen_acceptance, true)).ok);
  assert((await service.confirmParent(PROFILE, FAMILY, PARENT, NOTICE.parental_consent, world.parentProof())).ok);
  return { ...world, consent: service };
}

function redeemRequest(deviceId: string) {
  return { profileId: PROFILE, workspaceId: FAMILY, deviceId, action: LINK_ACTION };
}

Deno.test("family consent: a teen previews and affirmatively accepts, with separate parental confirmation", async () => {
  const world = await fixture();
  const service = world.service(true);
  const preview = await service.previewTeenVisibility(PROFILE, FAMILY, TEEN);
  assert(preview.ok);
  assertEquals(preview.value.accepted, false);
  assert(preview.value.parentCanSee.some((field) => field.includes("minutes")));
  assertEquals(await service.previewTeenVisibility(PROFILE, FAMILY, PARENT), denied("scope_not_found"));
  assertEquals(await service.acceptTeenVisibility(PROFILE, FAMILY, TEEN, NOTICE.teen_acceptance, false), denied("notice_required"));
  assertEquals(await service.acceptTeenVisibility(PROFILE, FAMILY, TEEN, NOTICE.teen_acceptance + 1, true), denied("notice_required"));
  assertEquals(await service.issueDeviceLink(PROFILE, FAMILY, PARENT), denied("teen_acceptance_required"));

  assert((await service.acceptTeenVisibility(PROFILE, FAMILY, TEEN, NOTICE.teen_acceptance, true)).ok);
  assertEquals(await service.issueDeviceLink(PROFILE, FAMILY, PARENT), denied("parental_consent_required"));
  const wrongScope = world.parentProof("wrong-family", { workspaceId: "different-family" });
  assertEquals(await service.confirmParent(PROFILE, FAMILY, PARENT, NOTICE.parental_consent, wrongScope), denied("confirmation_required"));
  const synthetic = world.parentProof();
  assertEquals(
    await world.service().confirmParent(PROFILE, FAMILY, PARENT, NOTICE.parental_consent, synthetic),
    denied("confirmation_required"),
  );
  assert((await service.confirmParent(PROFILE, FAMILY, PARENT, NOTICE.parental_consent, world.parentProof())).ok);
  assertEquals(
    world.state().receipts.map(({ purpose, noticeVersion, method, delivery }) => ({ purpose, noticeVersion, method, delivery })),
    [
      { purpose: "teen_acceptance", noticeVersion: NOTICE.teen_acceptance, method: "teen_explicit_acceptance", delivery: null },
      { purpose: "parental_consent", noticeVersion: NOTICE.parental_consent, method: "email_plus", delivery: "synthetic" },
    ],
  );
  assertEquals((await service.grants(PROFILE))?.family, null);
  assertEquals(await world.service().issueDeviceLink(PROFILE, FAMILY, PARENT), denied("parental_consent_required"));
});

Deno.test("family consent: parental consent alone cannot substitute for teen acceptance", async () => {
  const world = await fixture();
  const service = world.service(true);
  assert((await service.confirmParent(PROFILE, FAMILY, PARENT, NOTICE.parental_consent, world.parentProof())).ok);
  assertEquals(await service.issueDeviceLink(PROFILE, FAMILY, PARENT), denied("teen_acceptance_required"));
  assertEquals((await service.grants(PROFILE))?.family, null);
});

Deno.test("family consent: a code expires at 15 minutes and a reissue invalidates both old forms", async () => {
  const world = await ready();
  const { consent } = world;
  const expired = await consent.issueDeviceLink(PROFILE, FAMILY, PARENT);
  assert(expired.ok);
  assertMatch(expired.value.code, /^\d{6}$/);
  assertEquals(expired.value.expiresAt, "2026-12-09T06:15:00.000Z");
  world.advance(15);
  const device = redeemRequest("device-a");
  assertEquals(
    await consent.redeemDeviceLink(device, { kind: "code", value: expired.value.code }, world.gateProof(device.deviceId)),
    denied("invalid_device_link"),
  );

  const old = await consent.issueDeviceLink(PROFILE, FAMILY, PARENT);
  const current = await consent.issueDeviceLink(PROFILE, FAMILY, PARENT);
  assert(old.ok && current.ok);
  assertEquals(
    await consent.redeemDeviceLink(device, { kind: "code", value: old.value.code }, world.gateProof(device.deviceId)),
    denied("invalid_device_link"),
  );
  assertEquals(
    await consent.redeemDeviceLink(device, { kind: "qr", value: old.value.qr }, world.gateProof(device.deviceId)),
    denied("invalid_device_link"),
  );
  assertEquals(await consent.redeemDeviceLink(device, { kind: "code", value: current.value.code }, world.gateProof(device.deviceId)), {
    ok: true,
    value: device,
  });
  assertEquals(
    await consent.redeemDeviceLink(device, { kind: "qr", value: current.value.qr }, world.gateProof(device.deviceId)),
    denied("invalid_device_link"),
  );
});

Deno.test("family consent: the exact Kids action and a separate device gate are required; concurrent redemption wins once", async () => {
  const world = await ready();
  const { consent } = world;
  const issued = await consent.issueDeviceLink(PROFILE, FAMILY, PARENT);
  assert(issued.ok);
  const credential = { kind: "qr", value: issued.value.qr } as const;
  const deviceA = redeemRequest("device-a");
  const deviceB = redeemRequest("device-b");

  assertEquals(
    await consent.redeemDeviceLink({ ...deviceA, profileId: COLLEGE_PROFILE }, credential, world.gateProof(deviceA.deviceId)),
    denied("scope_not_found"),
  );
  assertEquals(
    await consent.redeemDeviceLink({ ...deviceA, action: "enable_adult_personal" }, credential, world.gateProof(deviceA.deviceId)),
    denied("invalid_device_link"),
  );
  assertEquals(await consent.redeemDeviceLink(deviceA, credential, world.gateProof(deviceB.deviceId)), denied("parental_gate_required"));
  assertEquals(await consent.redeemDeviceLink(deviceA, credential, "missing-gate"), denied("parental_gate_required"));

  const sameCode = { kind: "code", value: issued.value.code } as const;
  const decisions = await Promise.all([
    consent.redeemDeviceLink(deviceA, sameCode, world.gateProof(deviceA.deviceId)),
    consent.redeemDeviceLink(deviceB, credential, world.gateProof(deviceB.deviceId)),
  ]);
  assertEquals(decisions.filter((decision) => decision.ok).length, 1);
  assertEquals(decisions.filter((decision) => !decision.ok), [denied("invalid_device_link")]);
  const [winner] = decisions.flatMap((decision) => decision.ok ? [decision.value.deviceId] : []);
  assertEquals(await consent.grants(PROFILE), {
    profileId: PROFILE,
    ageTier: "teen",
    family: { workspaceId: FAMILY, parentUserId: PARENT, deviceIds: [winner] },
    school: [],
  });
});

Deno.test("family consent: parental withdrawal revokes existing links and pending codes while school authority stays independent", async () => {
  const world = await ready();
  const { consent } = world;
  assertEquals(await consent.authorizeSchool(PROFILE, SCHOOL, PARENT, NOTICE.school_authorization), denied("scope_not_found"));
  assert((await consent.authorizeSchool(PROFILE, SCHOOL, OFFICIAL, NOTICE.school_authorization)).ok);
  const deviceA = redeemRequest("device-a");
  const issued = await consent.issueDeviceLink(PROFILE, FAMILY, PARENT);
  assert(issued.ok);
  assert((await consent.redeemDeviceLink(deviceA, { kind: "code", value: issued.value.code }, world.gateProof(deviceA.deviceId))).ok);
  const pending = await consent.issueDeviceLink(PROFILE, FAMILY, PARENT);
  assert(pending.ok);

  world.advance(1);
  assert((await consent.withdrawFamily(PROFILE, FAMILY, PARENT)).ok);
  assertEquals(
    await consent.redeemDeviceLink(deviceA, { kind: "qr", value: pending.value.qr }, world.gateProof(deviceA.deviceId)),
    denied("scope_not_found"),
  );
  assertEquals(await consent.grants(PROFILE), { profileId: PROFILE, ageTier: "teen", family: null, school: [{ workspaceId: SCHOOL }] });
  assertEquals(world.state().devices, []);
  assertEquals(world.state().receipts.map(({ purpose, withdrawnAt }) => [purpose, withdrawnAt]), [
    ["teen_acceptance", "2026-12-09T06:01:00.000Z"],
    ["parental_consent", "2026-12-09T06:01:00.000Z"],
    ["school_authorization", null],
  ]);

  assertEquals(
    await consent.confirmParent(PROFILE, FAMILY, PARENT, NOTICE.parental_consent, world.parentProof("new-proof")),
    denied("scope_not_found"),
  );
  assertEquals(
    await consent.redeemDeviceLink(deviceA, { kind: "qr", value: pending.value.qr }, world.gateProof(deviceA.deviceId)),
    denied("scope_not_found"),
  );
  assert((await consent.withdrawSchool(PROFILE, SCHOOL, OFFICIAL)).ok);
  assertEquals((await consent.grants(PROFILE))?.school, []);
});

Deno.test("family consent: an under-18 college grant retains teen age and school scope across service relaunch", async () => {
  const world = await fixture();
  assert((await world.service().authorizeSchool(COLLEGE_PROFILE, SCHOOL, OFFICIAL, NOTICE.school_authorization)).ok);
  assertEquals(await world.service().issueDeviceLink(COLLEGE_PROFILE, FAMILY, PARENT), denied("scope_not_found"));
  assertEquals(await world.service().grants(COLLEGE_PROFILE), {
    profileId: COLLEGE_PROFILE,
    ageTier: "teen",
    family: null,
    school: [{ workspaceId: SCHOOL }],
  });
});

Deno.test("family consent: parent withdrawal retires an optional-consent teen link", async () => {
  const world = await fixture();
  world.state().family!.requiresParentalConsent = false;
  const consent = world.service(true);
  assert((await consent.acceptTeenVisibility(PROFILE, FAMILY, TEEN, NOTICE.teen_acceptance, true)).ok);
  assert((await consent.issueDeviceLink(PROFILE, FAMILY, PARENT)).ok);
  assert((await consent.authorizeSchool(PROFILE, SCHOOL, OFFICIAL, NOTICE.school_authorization)).ok);
  assert((await consent.withdrawFamily(PROFILE, FAMILY, PARENT)).ok);
  assert((await consent.withdrawFamily(PROFILE, FAMILY, PARENT)).ok);
  assertEquals(await consent.issueDeviceLink(PROFILE, FAMILY, PARENT), denied("scope_not_found"));
  assertEquals(
    await consent.confirmParent(PROFILE, FAMILY, PARENT, NOTICE.parental_consent, world.parentProof()),
    denied("scope_not_found"),
  );
  assertEquals(await consent.grants(PROFILE), { profileId: PROFILE, ageTier: "teen", family: null, school: [{ workspaceId: SCHOOL }] });
});

Deno.test("family parent authority requires a current seat, the redeemed link and the verified scoped parent", async () => {
  const world = await ready();
  const { consent } = world;
  const scope = { profileId: PROFILE, workspaceId: FAMILY };
  const expiresAt = "2026-12-09T07:00:00.000Z";
  let activeSeat = true;
  let checks = 0;
  const authority = familyParentAuthority({
    consent,
    verifySession: (credentials) => Promise.resolve(credentials === "signed-parent" ? { userId: PARENT, expiresAt } : null),
    hasActiveChildSeat: (userId, requested) => {
      checks++;
      return Promise.resolve(activeSeat && userId === PARENT && requested.profileId === PROFILE && requested.workspaceId === FAMILY);
    },
  });
  assertEquals(await authority.resolve("expired-session", scope), null);
  assertEquals(checks, 0);
  assertEquals(await authority.resolve("signed-parent", scope), null);
  const issued = await consent.issueDeviceLink(PROFILE, FAMILY, PARENT);
  assert(issued.ok);
  const device = redeemRequest("device-a");
  assert((await consent.redeemDeviceLink(device, { kind: "qr", value: issued.value.qr }, world.gateProof(device.deviceId))).ok);

  const grant = await authority.resolve("signed-parent", scope);
  assert(grant);
  const { version, ...rest } = grant;
  assert(version.length > 0);
  assertEquals(rest, {
    ...scope,
    actorId: PARENT,
    ageBand: "13-17",
    role: "parent",
    channel: "kids-home",
    consent: "granted",
    status: "active",
    effectiveAt: START,
    expiresAt,
  });
  assertEquals(await authority.resolve("signed-parent", { ...scope, profileId: COLLEGE_PROFILE }), null);
  assertEquals(await authority.resolve("signed-parent", { ...scope, workspaceId: SCHOOL }), null);

  activeSeat = false;
  assertEquals(await authority.resolve("signed-parent", scope), null);
  activeSeat = true;
  const resumed = await authority.resolve("signed-parent", scope);
  assertEquals(resumed?.version, version);

  assert((await consent.withdrawFamily(PROFILE, FAMILY, TEEN)).ok);
  assertEquals(await authority.resolve("signed-parent", scope), null);
  assert((await consent.acceptTeenVisibility(PROFILE, FAMILY, TEEN, NOTICE.teen_acceptance, true)).ok);
  const reissued = await consent.issueDeviceLink(PROFILE, FAMILY, PARENT);
  assert(reissued.ok);
  assert((await consent.redeemDeviceLink(device, { kind: "qr", value: reissued.value.qr }, world.gateProof(device.deviceId))).ok);
  const regranted = await authority.resolve("signed-parent", scope);
  assert(regranted);
  assert(regranted.version !== version, "An edit queued under the withdrawn generation must never match after regrant.");
});

Deno.test("family consent HTTP journey verifies the teen, parent and device separately", async () => {
  const world = await fixture();
  const consent = world.service(true);
  const users = new Map([["parent-session", PARENT], ["teen-session", TEEN], ["school-session", OFFICIAL]]);
  const deviceId = "verified-device";
  let mainParentId: string | null = null;
  const activeChildSeat: FamilyConsentHttpDeps["activeChildSeat"] = ({ profileId, workspaceId }) =>
    Promise.resolve(profileId === PROFILE && workspaceId === FAMILY && mainParentId ? { parentUserId: mainParentId } : null);
  const authenticate: FamilyConsentHttpDeps["authenticate"] = (req) => {
    const credential = req.headers.get("authorization") ?? "";
    const userId = users.get(credential);
    if (userId) return Promise.resolve({ kind: "user", userId });
    if (credential === "device-session") return Promise.resolve({ kind: "device", deviceId });
    return Promise.resolve(null);
  };
  async function request(authorization: string, action: string, payload: Record<string, unknown> = {}, workspaceId = FAMILY) {
    const result = await handleFamilyConsent(
      new Request("https://kids.test/family-consent", {
        method: "POST",
        headers: { authorization },
        body: JSON.stringify({ v: 1, action, profileId: PROFILE, workspaceId, ...payload }),
      }),
      { authenticate, consent, activeChildSeat },
    );
    assertEquals(result.headers.get("cache-control"), "no-store");
    return { status: result.status, body: await result.json() };
  }

  assertEquals((await request("", "preview_teen_visibility")).status, 401);
  assertEquals(
    (await request("parent-session", "accept_teen_visibility", {
      userId: TEEN,
      noticeVersion: NOTICE.teen_acceptance,
      accepted: true,
    })).body.error,
    "scope_not_found",
  );
  const preview = await request("teen-session", "preview_teen_visibility");
  assertEquals(preview.status, 200);
  assertEquals(preview.body.result.accepted, false);
  assert(preview.body.result.parentCanSee[0].length);
  assertEquals(
    (await request("teen-session", "accept_teen_visibility", {
      noticeVersion: preview.body.result.noticeVersion,
      accepted: true,
    })).status,
    200,
  );
  assertEquals(await consent.hasFamilyConsent(PROFILE, FAMILY, PARENT), false);
  assertEquals((await request("parent-session", "issue_device_link")).body.error, "scope_not_found");
  assertEquals(
    (await request("parent-session", "confirm_parent", {
      noticeVersion: NOTICE.parental_consent,
      proofId: world.parentProof(),
    })).status,
    200,
  );
  assertEquals(await consent.hasFamilyConsent(PROFILE, FAMILY, PARENT), true);
  assertEquals(await consent.hasFamilyConsent(PROFILE, SCHOOL, PARENT), false);
  assertEquals(await consent.hasFamilyConsent(PROFILE, FAMILY, OFFICIAL), false);

  assertEquals((await request("parent-session", "issue_device_link")).body.error, "scope_not_found");
  mainParentId = PARENT;
  const issued = await request("parent-session", "issue_device_link");
  assertEquals(issued.status, 200);
  const payload = {
    deviceAction: issued.body.result.action,
    credentialKind: "code",
    credentialValue: issued.body.result.code,
    proofId: world.gateProof("body-only-device"),
    deviceId: "body-only-device",
  };
  assertEquals((await request("parent-session", "redeem_device_link", payload)).body.error, "device_required");
  assertEquals((await request("device-session", "redeem_device_link", payload)).body.error, "parental_gate_required");
  assertEquals(await consent.deviceGrant(PROFILE, FAMILY, deviceId), null);
  mainParentId = OFFICIAL;
  assertEquals(
    (await request("device-session", "redeem_device_link", { ...payload, proofId: world.gateProof(deviceId) })).body.error,
    "scope_not_found",
  );
  mainParentId = null;
  assertEquals(
    (await request("device-session", "redeem_device_link", { ...payload, proofId: world.gateProof(deviceId) })).body.error,
    "scope_not_found",
  );
  assertEquals((await request("parent-session", "issue_device_link")).body.error, "scope_not_found");
  assertEquals(await consent.hasFamilyConsent(PROFILE, FAMILY, PARENT), true);
  mainParentId = PARENT;
  const linked = await request("device-session", "redeem_device_link", { ...payload, proofId: world.gateProof(deviceId) });
  assertEquals(linked.status, 200);
  assertEquals(linked.body.result.deviceId, deviceId);
  assertEquals((await consent.deviceGrant(PROFILE, FAMILY, deviceId))?.learnerUserId, TEEN);
  assertEquals(await consent.deviceGrant(PROFILE, FAMILY, "body-only-device"), null);
  assertEquals(await consent.deviceGrant(PROFILE, SCHOOL, deviceId), null);
  assertEquals((await request("school-session", "authorize_school", { noticeVersion: NOTICE.school_authorization }, SCHOOL)).status, 200);
  assertEquals((await request("parent-session", "withdraw_teen_visibility")).status, 403);
  assertEquals((await request("teen-session", "withdraw_teen_visibility")).status, 200);
  assertEquals(await consent.deviceGrant(PROFILE, FAMILY, deviceId), null);
  assertEquals(await consent.hasFamilyConsent(PROFILE, FAMILY, PARENT), false);
  assertEquals(await consent.grants(PROFILE), { profileId: PROFILE, ageTier: "teen", family: null, school: [{ workspaceId: SCHOOL }] });
});
