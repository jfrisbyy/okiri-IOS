import assert from "node:assert/strict";
import { type KidsRevocationDeps, resumeKidsRevocations, withdrawKidsConsent } from "../family/revocation.ts";
import {
  authorizeFamilyChild,
  beginChildSeatRemoval,
  type Family,
  type FamilyActor,
  type FamilyDeps,
  provisionChild,
} from "../family/service.ts";

const familyId = "00000000-0000-4000-8000-000000000001";
const childRef = "00000000-0000-4000-8000-000000000002";
const siblingRef = "00000000-0000-4000-8000-000000000003";
const parent: FamilyActor = { userId: "linked-parent", role: "parent" };
const owner: FamilyActor = { userId: "family-owner", role: "parent" };

function fixture() {
  let family: Family = {
    id: familyId,
    revision: 0,
    ownerUserId: owner.userId,
    adultSeatLimit: 2,
    childSeatLimit: 2,
    adultUserIds: [owner.userId, parent.userId],
    invites: [],
    children: [
      { childRef, parentUserId: parent.userId, state: "active" },
      { childRef: siblingRef, parentUserId: parent.userId, state: "active" },
    ],
  };
  let kidsUnavailable = false;
  let failFinalize = false;
  const kidsRecords = new Map([[childRef, ["family-lesson"]], [siblingRef, ["sibling-lesson"]]]);
  const devices = new Map([[childRef, ["device-1", "device-2"]], [siblingRef, ["device-3"]]]);
  const retired = new Set<string>();
  const purges: string[] = [];
  // Deliberately use the same opaque learner key to catch an unscoped delete in this fixture.
  const schoolRecords = new Map([[childRef, ["fr-class-b-assignment"]]]);
  const personalRecords = new Map([[parent.userId, ["fr-personal-lesson"]]]);
  const deps: KidsRevocationDeps = {
    main: {
      seatLimits: () => Promise.resolve(null),
      create: () => Promise.resolve(false),
      read: (id) => Promise.resolve(id === familyId ? structuredClone(family) : null),
      compareAndSet: (next, expected) => {
        if (failFinalize && next.children.some((child) => child.childRef === childRef && child.state === "removed")) {
          return Promise.reject(new Error("Main unavailable after Kids committed"));
        }
        if (family.revision !== expected) return Promise.resolve(false);
        family = structuredClone(next);
        return Promise.resolve(true);
      },
    },
    kids: {
      hasConsent: (scope) => Promise.resolve(kidsRecords.has(scope.childRef) && !retired.has(scope.childRef)),
      ensureProfile: (scope) => Promise.resolve(!retired.has(scope.childRef)),
      summary: () => Promise.resolve(null),
      purgeRevokedChild: ({ familyId: scopedFamily, childRef: ref }) => {
        assert.equal(scopedFamily, familyId);
        assert.ok(family.children.some((child) => child.childRef === ref && ["removing", "removed"].includes(child.state)));
        purges.push(ref);
        if (kidsUnavailable && ref === childRef) return Promise.reject(new Error("Kids unavailable after unlink"));
        retired.add(ref);
        devices.delete(ref);
        kidsRecords.delete(ref);
        return Promise.resolve();
      },
    },
    now: () => 0,
  };
  return {
    deps,
    kidsRecords,
    devices,
    personalRecords,
    schoolRecords,
    purges,
    retired,
    state: () => family.children.find((child) => child.childRef === childRef)?.state,
    failKids: (value: boolean) => kidsUnavailable = value,
    failFinalize: (value: boolean) => failFinalize = value,
  };
}

function checkSchoolAndPersonal({ schoolRecords, personalRecords }: ReturnType<typeof fixture>) {
  assert.deepEqual(schoolRecords.get(childRef), ["fr-class-b-assignment"]);
  assert.deepEqual(personalRecords.get(parent.userId), ["fr-personal-lesson"]);
}

function assertOldFamilyGrantDenied(deps: FamilyDeps) {
  return assert.rejects(authorizeFamilyChild(parent, familyId, childRef, deps), { message: "forbidden" });
}

Deno.test("Kids revocation resumes after unlink and reconciles devices, Kids records and the Main seat", async () => {
  const f = fixture();
  await authorizeFamilyChild(parent, familyId, childRef, f.deps);
  await beginChildSeatRemoval(parent, familyId, childRef, f.deps);
  assert.equal(f.state(), "removing");
  await assertOldFamilyGrantDenied(f.deps);
  assert.ok(f.kidsRecords.has(childRef));
  assert.deepEqual(f.devices.get(childRef), ["device-1", "device-2"]);
  checkSchoolAndPersonal(f);

  assert.deepEqual(await resumeKidsRevocations(familyId, f.deps), { deleted: 1, finishing: 0 });
  assert.equal(f.state(), "removed");
  assert.equal(f.kidsRecords.has(childRef), false);
  assert.equal(f.devices.has(childRef), false);
  assert.deepEqual(f.devices.get(siblingRef), ["device-3"]);
  await authorizeFamilyChild(parent, familyId, siblingRef, f.deps);
  await assertOldFamilyGrantDenied(f.deps);
  assert.equal(f.retired.has(childRef), true);
  assert.equal(
    await f.deps.kids.ensureProfile({ familyId, childRef, parentUserId: parent.userId, role: "parent" }, {
      nickname: "Synthetic",
      avatar: "fox",
      band: "10-12",
      languages: ["fr"],
    }),
    false,
  );
  await assert.rejects(provisionChild(owner, familyId, childRef, {
    nickname: "Synthetic",
    avatar: "fox",
    band: "10-12",
    languages: ["fr"],
  }, f.deps));
  assert.deepEqual(await resumeKidsRevocations(familyId, f.deps), { deleted: 0, finishing: 0 });
  checkSchoolAndPersonal(f);
});

Deno.test("Kids revocation retries an unavailable Kids store without reactivating the removed scope", async () => {
  const f = fixture();
  f.failKids(true);
  assert.equal(await withdrawKidsConsent(parent, familyId, childRef, f.deps), "finishing");
  await assertOldFamilyGrantDenied(f.deps);
  assert.equal(f.state(), "removing");
  checkSchoolAndPersonal(f);

  f.failKids(false);
  assert.equal(await withdrawKidsConsent(parent, familyId, childRef, f.deps), "deleted");
  assert.deepEqual(f.purges, [childRef, childRef]);
  await assertOldFamilyGrantDenied(f.deps);
  checkSchoolAndPersonal(f);
});

Deno.test("Kids revocation retries a lost Main finalize after Kids already purged the generation", async () => {
  const f = fixture();
  f.failFinalize(true);
  assert.equal(await withdrawKidsConsent(parent, familyId, childRef, f.deps), "finishing");
  assert.equal(f.state(), "removing");
  assert.equal(f.kidsRecords.has(childRef), false);
  assert.equal(f.devices.has(childRef), false);
  await assertOldFamilyGrantDenied(f.deps);

  f.failFinalize(false);
  assert.deepEqual(await resumeKidsRevocations(familyId, f.deps), { deleted: 1, finishing: 0 });
  assert.equal(f.state(), "removed");
  assert.deepEqual(f.purges, [childRef, childRef]);
  checkSchoolAndPersonal(f);
});

Deno.test("Kids revocation requires the linked parent even when another adult owns the family", async () => {
  const f = fixture();
  await assert.rejects(withdrawKidsConsent(owner, familyId, childRef, f.deps), { message: "forbidden" });
  assert.deepEqual(f.purges, []);
  await authorizeFamilyChild(parent, familyId, childRef, f.deps);
});
