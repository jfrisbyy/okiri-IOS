import assert from "node:assert/strict";
import { handleFamily } from "../family/handler.ts";
import type { FamilyHandlerDeps } from "../family/handler.ts";
import { resumeKidsRevocations } from "../family/revocation.ts";
import { authorizeFamilyChild, readPendingChildSeatRemovals } from "../family/service.ts";
import type { ChildProfile, ChildScope, Family } from "../family/service.ts";

const familyId = "b3a67542-617a-4e69-a958-fae0164b3636";
const otherFamilyId = "e31ba124-4774-4412-80ea-00ef6008f969";
const firstChild = "1f9ba4e2-c664-4dc2-9aef-38f4e54e1af0";
const secondChild = "6af94a7e-9cfb-4222-9e45-12d4723d8c1a";
const thirdChild = "e54a0cda-34de-4522-acad-835d5d00a4c3";
const profile = { nickname: "Maple", avatar: "fox", band: "7-9", languages: ["fr"] };
const parent = { userId: "parent-1", role: "parent" } as const;

function fixture(childSeatLimit = 2) {
  let now = Date.UTC(2026, 11, 9);
  const families = new Map<string, Family>();
  const profiles = new Map<string, ChildProfile>();
  const consents = new Set<string>();
  const retired = new Set<string>();
  const identity = new Map([["parent-token", "parent-1"], ["adult-token", "adult-2"], ["other-token", "other-3"]]);
  const familyKey = (targetFamilyId: string, childRef: string) => JSON.stringify([targetFamilyId, childRef]);
  const consentKey = (scope: ChildScope) => JSON.stringify([scope.familyId, scope.childRef, scope.parentUserId]);
  const route = (scope: ChildScope) => familyKey(scope.familyId, scope.childRef);
  let crashRef: string | null = null;
  let kidsUnavailable = false;
  const routes: string[] = [];
  const deps: FamilyHandlerDeps = {
    now: () => now,
    authenticateAdult: (req) => Promise.resolve(identity.get(req.headers.get("authorization")?.replace(/^Bearer /, "") ?? "") ?? null),
    main: {
      seatLimits: () => Promise.resolve({ adultSeatLimit: 2, childSeatLimit }),
      read: (id) => Promise.resolve(families.has(id) ? structuredClone(families.get(id)!) : null),
      create(family) {
        if (families.has(family.id)) return Promise.resolve(false);
        families.set(family.id, structuredClone(family));
        return Promise.resolve(true);
      },
      compareAndSet(family, expectedRevision) {
        if (families.get(family.id)?.revision !== expectedRevision) return Promise.resolve(false);
        if (crashRef && family.children.some((seat) => seat.childRef === crashRef && seat.state === "active")) {
          crashRef = null;
          throw new Error("interrupted before writing the active Main pointer");
        }
        families.set(family.id, structuredClone(family));
        return Promise.resolve(true);
      },
    },
    kids: {
      hasConsent: (scope) => Promise.resolve(consents.has(consentKey(scope)) && !retired.has(route(scope))),
      ensureProfile(scope, value) {
        if (!consents.has(consentKey(scope)) || retired.has(route(scope))) return Promise.resolve(false);
        if (!profiles.has(route(scope))) profiles.set(route(scope), structuredClone(value));
        return Promise.resolve(true);
      },
      summary(scope) {
        if (!consents.has(consentKey(scope)) || retired.has(route(scope)) || !profiles.has(route(scope))) return Promise.resolve(null);
        routes.push(route(scope));
        return Promise.resolve({
          minutesToday: scope.childRef === firstChild ? 11 : 23,
          daysActiveThisWeek: 1,
          wordsProven: scope.childRef === firstChild ? 2 : 7,
          songsLearned: 0,
          storiesFinished: 0,
          minutesByDay: [],
          nickname: profiles.get(route(scope))!.nickname,
        });
      },
      purgeRevokedChild({ familyId, childRef }) {
        if (kidsUnavailable) return Promise.reject(new Error("Kids unavailable after Main unlink"));
        const key = familyKey(familyId, childRef);
        retired.add(key);
        profiles.delete(key);
        return Promise.resolve();
      },
    },
  };

  return {
    deps,
    profiles,
    families,
    routes,
    advance: (ms: number) => now += ms,
    crashActivation: (childRef: string) => crashRef = childRef,
    setKidsUnavailable: (value: boolean) => kidsUnavailable = value,
    setConsent: (childRef: string, enabled = true, targetFamilyId = familyId, parentUserId = parent.userId) => {
      const key = consentKey({ childRef, familyId: targetFamilyId, parentUserId, role: "parent" });
      if (enabled) consents.add(key);
      else consents.delete(key);
    },
    async post(body: Record<string, unknown>, token = "parent-token") {
      const response = await handleFamily(
        new Request("https://example.invalid/functions/v1/family", {
          method: "POST",
          headers: { authorization: `Bearer ${token}`, "content-type": "application/json", "x-device": "synthetic-device" },
          body: JSON.stringify({ v: 1, role: "parent", familyId, ...body }),
        }),
        deps,
      );
      return { status: response.status, body: await response.json() };
    },
  };
}

Deno.test("family retries an interrupted Kids/Main write at capacity and routes siblings independently", async () => {
  const f = fixture();
  assert.equal((await f.post({ action: "create" })).status, 200);
  f.setConsent(firstChild);
  f.setConsent(secondChild);
  f.setConsent(thirdChild);
  assert.equal((await f.post({ action: "provision_child", childRef: firstChild, profile })).status, 200);

  const second = { action: "provision_child", childRef: secondChild, profile: { ...profile, nickname: "Clover" } };
  f.crashActivation(secondChild);
  assert.deepEqual(await f.post(second), { status: 503, body: { v: 1, error: "retry", retryable: true } });
  assert.equal(f.profiles.size, 2);
  assert.deepEqual(f.families.get(familyId)?.children.map(({ state }) => state), ["active", "pending"]);
  assert.equal((await f.post({ action: "child_summary", childRef: secondChild })).status, 403);
  assert.equal((await f.post({ action: "provision_child", childRef: thirdChild, profile })).body.error, "seat_limit");

  assert.deepEqual(await f.post(second), { status: 200, body: { v: 1, familyId, childRef: secondChild, role: "parent" } });
  assert.equal((await f.post(second)).status, 200);
  assert.equal(f.profiles.size, 2);
  const seats = f.families.get(familyId)?.children;
  assert.deepEqual(seats, [
    { childRef: firstChild, parentUserId: parent.userId, state: "active" },
    { childRef: secondChild, parentUserId: parent.userId, state: "active" },
  ]);

  for (const [childRef, minutesToday, wordsProven] of [[firstChild, 11, 2], [secondChild, 23, 7], [firstChild, 11, 2]] as const) {
    assert.deepEqual(await f.post({ action: "child_summary", childRef }), {
      status: 200,
      body: { v: 1, familyId, childRef, role: "parent", summary: {
        minutesToday,
        daysActiveThisWeek: 1,
        wordsProven,
        songsLearned: 0,
        storiesFinished: 0,
        minutesByDay: [],
      } },
    });
  }
  assert.equal(f.routes[0], f.routes[2]);
  assert.notEqual(f.routes[0], f.routes[1]);
  assert.deepEqual(await authorizeFamilyChild(parent, familyId, secondChild, f.deps), {
    role: "parent",
    parentUserId: parent.userId,
    familyId,
    childRef: secondChild,
  });
});

Deno.test("family requires a signed-in adult's current parent scope and current consent", async () => {
  const f = fixture();
  assert.equal((await f.post({ action: "create" }, "invalid-token")).status, 401);
  assert.equal((await f.post({ action: "create", role: "teacher" })).status, 403);
  await f.post({ action: "create" });
  assert.equal((await f.post({ action: "provision_child", childRef: firstChild, profile, consent: true })).status, 403);
  assert.equal(f.families.get(familyId)?.children.length, 0);
  f.setConsent(firstChild);
  assert.equal((await f.post({ action: "provision_child", childRef: firstChild, profile, role: "teacher" })).status, 403);
  assert.equal((await f.post({ action: "provision_child", childRef: firstChild, profile })).status, 200);
  assert.equal((await f.post({ action: "child_summary", childRef: firstChild, role: "teacher" })).status, 403);
  assert.equal((await f.post({ action: "child_summary", childRef: firstChild }, "adult-token")).status, 403);
  await f.post({ action: "create", familyId: otherFamilyId });
  assert.equal((await f.post({ action: "child_summary", childRef: firstChild, familyId: otherFamilyId })).status, 403);
  f.setConsent(firstChild, false);
  assert.equal((await f.post({ action: "child_summary", childRef: firstChild })).status, 403);
  assert.equal(f.routes.length, 0);
});

Deno.test("family atomically reserves one remaining child seat for concurrent requests", async () => {
  const f = fixture(1);
  await f.post({ action: "create" });
  f.setConsent(firstChild);
  f.setConsent(secondChild);
  const request = (childRef: string) => f.post({ action: "provision_child", childRef, profile });
  const replies = await Promise.all([request(firstChild), request(secondChild)]);
  assert.deepEqual(replies.map((reply) => reply.status).sort(), [200, 409]);
  const winner = replies[0].status === 200 ? firstChild : secondChild;
  assert.deepEqual((await Promise.all([request(winner), request(winner)])).map((reply) => reply.status), [200, 200]);
  assert.equal(f.profiles.size, 1);
  assert.equal(f.families.get(familyId)?.children.length, 1);
});

Deno.test("family invitations reserve seats, expire, accept once and transfer only to a member", async () => {
  const f = fixture();
  await f.post({ action: "create" });
  const initial = await f.post({ action: "invite" });
  assert.equal(initial.status, 200);
  assert.equal((await f.post({ action: "invite" })).body.error, "seat_limit");
  f.advance(8 * 24 * 60 * 60 * 1000);
  const accept = { action: "accept", role: "adult" };
  assert.equal((await f.post({ ...accept, code: initial.body.code }, "adult-token")).body.error, "invite_unavailable");
  const revoked = await f.post({ action: "invite" });
  assert.equal((await f.post({ action: "revoke_invite", code: revoked.body.code })).status, 200);
  assert.equal((await f.post({ ...accept, code: revoked.body.code }, "adult-token")).body.error, "invite_unavailable");
  const invite = await f.post({ action: "invite" });
  assert.equal((await f.post({ ...accept, code: invite.body.code }, "adult-token")).status, 200);
  assert.equal((await f.post({ ...accept, code: invite.body.code }, "adult-token")).status, 200);
  assert.equal((await f.post({ ...accept, code: invite.body.code }, "other-token")).body.error, "invite_unavailable");
  assert.equal((await f.post({ action: "transfer", userId: "other-3" })).status, 403);

  f.setConsent(firstChild);
  assert.equal((await f.post({ action: "provision_child", childRef: firstChild, profile })).status, 200);
  assert.equal((await f.post({ action: "transfer", userId: "adult-2" })).status, 200);
  assert.equal((await f.post({ action: "child_summary", childRef: firstChild }, "adult-token")).status, 403);
  assert.equal((await f.post({ action: "remove_child", childRef: firstChild }, "adult-token")).status, 403);
  assert.equal((await f.post({ action: "child_summary", childRef: firstChild })).status, 200);
  assert.equal((await f.post({ action: "remove_adult", userId: "parent-1" }, "adult-token")).status, 200);
  assert.equal((await f.post({ action: "child_summary", childRef: firstChild })).status, 403);
  assert.equal(f.profiles.size, 1);
  assert.deepEqual(await readPendingChildSeatRemovals(f.deps.main, familyId), []);
  const nextInvite = await f.post({ action: "invite" }, "adult-token");
  assert.equal((await f.post({ ...accept, code: nextInvite.body.code })).status, 200);
  assert.equal((await f.post({ action: "child_summary", childRef: firstChild })).status, 403);
});

Deno.test("family cleanup retains a seat until Kids purge and rejects a retired ref on replay", async () => {
  const f = fixture(1);
  await f.post({ action: "create" });
  f.setConsent(firstChild);
  f.setConsent(secondChild);
  const request = { action: "provision_child", childRef: firstChild, profile };
  await f.post(request);
  const removal = { action: "remove_child", childRef: firstChild };
  f.setKidsUnavailable(true);
  assert.deepEqual(await f.post(removal), {
    status: 202,
    body: { v: 1, familyId, childRef: firstChild, status: "finishing" },
  });
  assert.equal((await f.post(removal)).status, 202);
  assert.equal((await f.post({ action: "child_summary", childRef: firstChild })).status, 403);
  assert.equal((await f.post({ action: "provision_child", childRef: secondChild, profile })).body.error, "seat_limit");
  const [scope] = await readPendingChildSeatRemovals(f.deps.main, familyId);
  assert.equal(scope?.childRef, firstChild);
  f.setKidsUnavailable(false);
  assert.deepEqual(await resumeKidsRevocations(familyId, f.deps), { deleted: 1, finishing: 0 });
  f.setKidsUnavailable(true);
  assert.deepEqual(await f.post(removal), {
    status: 200,
    body: { v: 1, familyId, childRef: firstChild, status: "deleted" },
  });
  assert.deepEqual(await readPendingChildSeatRemovals(f.deps.main, familyId), []);
  assert.deepEqual(await f.post(request), { status: 409, body: { v: 1, error: "child_ref_retired", retryable: false } });
  assert.equal((await f.post({ action: "provision_child", childRef: secondChild, profile })).status, 200);
  assert.equal(f.profiles.size, 1);
});
