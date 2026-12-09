import assert from "node:assert/strict";
import { Buffer } from "node:buffer";
import postgres from "npm:postgres@3.4.7";
import { type FamilyHandlerDeps, handleFamily } from "../../supabase/functions/family/handler.ts";
import { authorizeFamilyChild, type ChildScope, type Family, FamilyError } from "../../supabase/functions/family/service.ts";
import {
  FAMILY_CONSENT_NOTICE,
  FamilyConsent,
  type FamilyConsentState,
  type FamilyConsentStore,
  type FamilyConsentTransaction,
  KIDS_FAMILY_DEVICE_ACTION,
} from "../../supabase/functions/_shared/family_consent.ts";
import { handleFamilyConsent } from "../../supabase/functions/_shared/family_consent_http.ts";
import { familyParentAuthority } from "../../supabase/functions/_shared/family_parent_authority.ts";

function setting(key: string) {
  const value = Deno.env.get(key);
  if (!value) throw new Error(`Missing disposable test setting ${key}`);
  return value;
}

const authOrigin = setting("LOCAL_FAMILY_AUTH");
const mainUrl = new URL(setting("LOCAL_FAMILY_MAIN"));
const kidsUrl = new URL(setting("LOCAL_FAMILY_KIDS"));
const mainAdmin = postgres(mainUrl.href);
const kidsAdmin = postgres(kidsUrl.href);

await mainAdmin`
  create role family_main_check login password 'disposable_main_worker'
`;
await mainAdmin`
  create table public.family_local_check (
    id uuid primary key,
    revision integer not null,
    state jsonb not null
  )
`;
await mainAdmin`grant select, insert, update on public.family_local_check to family_main_check`;
await kidsAdmin`create role family_kids_check login password 'disposable_kids_worker'`;
await kidsAdmin`
  create table public.consent_local_check (
    family_id uuid,
    child_ref uuid,
    parent_user_id uuid not null,
    child_state jsonb not null,
    confirmation_proof uuid,
    device_gate_proof uuid,
    expires_at timestamptz not null default now() + interval '1 hour',
    primary key (family_id, child_ref),
    unique (child_ref)
  )
`;
await kidsAdmin`
  create table public.profile_local_check (
    family_id uuid,
    child_ref uuid,
    settings jsonb not null,
    daily_minutes integer not null default 15,
    minutes integer not null default 0,
    primary key (family_id, child_ref),
    foreign key (family_id, child_ref) references public.consent_local_check (family_id, child_ref)
  )
`;
await kidsAdmin`grant select, update on public.consent_local_check to family_kids_check`;
await kidsAdmin`grant select, insert, delete, update (daily_minutes) on public.profile_local_check to family_kids_check`;

mainUrl.username = "family_main_check";
mainUrl.password = "disposable_main_worker";
kidsUrl.username = "family_kids_check";
kidsUrl.password = "disposable_kids_worker";

const main = postgres(mainUrl.href);
const kids = postgres(kidsUrl.href);
const familyId = crypto.randomUUID();
const [first, second, third] = [crypto.randomUUID(), crypto.randomUUID(), crypto.randomUUID()];
const parentRole = "parent";
const deviceId = "one-disposable-family-device";
const deviceToken = crypto.randomUUID();
const deviceLinkKey = await crypto.subtle.generateKey({ name: "HMAC", hash: "SHA-256" }, false, ["sign"]);
const adultEmail = "synthetic-family-parent@example.com";
const adultPassword = "disposable-password-2627";

function authRequest(path: string, body: unknown) {
  return fetch(`${authOrigin}${path}`, {
    method: "POST",
    headers: { "content-type": "application/json" },
    body: JSON.stringify(body),
  });
}

async function authenticatedAdult(req: Request): Promise<string | null> {
  const authorization = req.headers.get("authorization");
  if (!authorization) return null;
  const response = await fetch(`${authOrigin}/user`, { headers: { authorization } });
  if (response.status === 401 || response.status === 403) return null;
  if (!response.ok) throw new Error(`GoTrue user lookup failed with ${response.status}`);
  return (await response.json()).id;
}

function consentFor(transaction?: postgres.TransactionSql): FamilyConsent {
  const store: FamilyConsentStore = {
    async transact<T>(profileId: string, update: (tx: FamilyConsentTransaction) => T | Promise<T>): Promise<T | null> {
      async function run(tx: postgres.TransactionSql) {
        const [row] = await tx`
          select child_state, confirmation_proof, device_gate_proof
          from public.consent_local_check where child_ref = ${profileId} and expires_at > now() for update
        `;
        if (!row) return null;
        const state: FamilyConsentState = row.child_state;
        let confirmation = row.confirmation_proof;
        let gate = row.device_gate_proof;
        const initialState = JSON.stringify(state);
        const result = await update({
          state,
          consumeParentConfirmation(proofId, scope) {
            if (
              !confirmation || proofId !== confirmation || scope.profileId !== state.profileId ||
              scope.workspaceId !== state.family?.workspaceId || scope.parentUserId !== state.family?.parentUserId ||
              scope.noticeVersion !== FAMILY_CONSENT_NOTICE.parental_consent
            ) return null;
            confirmation = null;
            return { method: "email_plus", delivery: "synthetic" };
          },
          consumeDeviceGate(proofId, scope) {
            if (
              !gate || proofId !== gate || scope.profileId !== state.profileId || scope.workspaceId !== state.family?.workspaceId ||
              scope.deviceId !== deviceId || scope.action !== KIDS_FAMILY_DEVICE_ACTION
            ) return false;
            gate = null;
            return true;
          },
        });
        const updatedState = JSON.stringify(state);
        if (updatedState !== initialState || confirmation !== row.confirmation_proof || gate !== row.device_gate_proof) {
          await tx`
            update public.consent_local_check set child_state = ${updatedState}::text::jsonb,
              confirmation_proof = ${confirmation}, device_gate_proof = ${gate}
            where child_ref = ${profileId}
          `;
        }
        return result;
      }
      return transaction ? await run(transaction) : await kids.begin(run) as T | null;
    },
  };
  return new FamilyConsent({ store, now: () => new Date(), deviceLinkKey, allowSyntheticConfirmation: true });
}

function readMinutes(scope: ChildScope) {
  return kids.begin(async (tx) => {
    if (!await consentFor(tx).hasFamilyConsent(scope.childRef, scope.familyId, scope.parentUserId)) return null;
    const [row] = await tx`
      select minutes from public.profile_local_check where family_id = ${scope.familyId} and child_ref = ${scope.childRef}
    `;
    return row?.minutes as number | undefined ?? null;
  });
}

let stoppedBeforePointer = false;
let stoppedBeforePurge = false;
function dependencies(failActivation = false, failPurge = false): FamilyHandlerDeps {
  return {
    now: Date.now,
    authenticateAdult: authenticatedAdult,
    main: {
      seatLimits: () => Promise.resolve({ adultSeatLimit: 3, childSeatLimit: 2 }),
      async create(family) {
        const result = await main`
          insert into public.family_local_check (id, revision, state)
          values (${family.id}, ${family.revision}, ${JSON.stringify(family)}::text::jsonb)
          on conflict (id) do nothing returning revision
        `;
        return result.length === 1;
      },
      async read(familyId) {
        const [row] = await main`select state from public.family_local_check where id = ${familyId}`;
        return row?.state ?? null;
      },
      async compareAndSet(family, expected) {
        if (
          failActivation && !stoppedBeforePointer && family.children.some((seat) => seat.childRef === second && seat.state === "active")
        ) {
          stoppedBeforePointer = true;
          throw new Error("Injected interruption after Kids commit and before Main activation");
        }
        const result = await main`
          update public.family_local_check
          set revision = ${family.revision}, state = ${JSON.stringify(family)}::text::jsonb
          where id = ${family.id} and revision = ${expected} returning revision
        `;
        return result.length === 1;
      },
    },
    kids: {
      hasConsent: (scope) => consentFor().hasFamilyConsent(scope.childRef, scope.familyId, scope.parentUserId),
      ensureProfile(scope, profile) {
        return kids.begin(async (tx) => {
          if (!await consentFor(tx).hasFamilyConsent(scope.childRef, scope.familyId, scope.parentUserId)) return false;
          const [subject] = await tx`
            select child_ref from public.consent_local_check
            where family_id = ${scope.familyId} and child_ref = ${scope.childRef} and child_state->>'kidsAgeBand' = ${profile.band}
          `;
          if (!subject) return false;
          await tx`
            insert into public.profile_local_check (family_id, child_ref, settings)
            values (${scope.familyId}, ${scope.childRef}, ${JSON.stringify(profile)}::text::jsonb)
            on conflict (family_id, child_ref) do nothing
          `;
          return true;
        });
      },
      async summary(scope) {
        const minutes = await readMinutes(scope);
        return minutes === null ? null : { minutes, sessions: 1, itemsProven: 1 };
      },
      async purgeRevokedChild(scope) {
        if (failPurge && !stoppedBeforePurge) {
          stoppedBeforePurge = true;
          throw new Error("Injected interruption after Main removal and before Kids purge");
        }
        await kids.begin(async (tx) => {
          const [subject] = await tx`
            select parent_user_id from public.consent_local_check
            where family_id = ${scope.familyId} and child_ref = ${scope.childRef} for update
          `;
          if (subject) {
            const result = await consentFor(tx).withdrawFamily(scope.childRef, scope.familyId, subject.parent_user_id);
            assert(result.ok, "Kids must first commit revocation before profile deletion");
          }
          await tx`
            delete from public.profile_local_check where family_id = ${scope.familyId} and child_ref = ${scope.childRef}
          `;
        });
      },
    },
  };
}

function start(failActivation = false, failPurge = false) {
  const deps = dependencies(failActivation, failPurge);
  return Deno.serve({ hostname: "127.0.0.1", port: 0, onListen() {} }, async (req) => {
    const path = new URL(req.url).pathname;
    if (path === "/family") return handleFamily(req, deps);
    if (path === "/kids-consent") {
      return handleFamilyConsent(req, {
        consent: consentFor(),
        async activeChildSeat({ workspaceId, profileId }) {
          const family = await deps.main.read(workspaceId);
          const seat = family?.children.find(({ childRef, state }) => childRef === profileId && state === "active");
          if (!seat || !family?.adultUserIds.includes(seat.parentUserId)) return null;
          return { parentUserId: seat.parentUserId };
        },
        async authenticate(request) {
          if (request.headers.get("authorization") === `Bearer ${deviceToken}`) return { kind: "device", deviceId };
          const userId = await authenticatedAdult(request);
          return userId ? { kind: "user", userId } : null;
        },
      });
    }

    const requestedRole = req.headers.get("x-okiri-role");
    const authority = familyParentAuthority({
      consent: consentFor(),
      async verifySession(token) {
        if (requestedRole !== "parent") return null;
        const userId = await authenticatedAdult(new Request(req.url, { headers: { authorization: `Bearer ${token}` } }));
        if (!userId) return null;
        const claims = JSON.parse(Buffer.from(token.split(".")[1], "base64url").toString("utf8"));
        return { userId, expiresAt: new Date(claims.exp * 1000).toISOString() };
      },
      async hasActiveChildSeat(actorId, scope) {
        try {
          await authorizeFamilyChild({ userId: actorId, role: "parent" }, scope.workspaceId, scope.profileId, deps);
          return true;
        } catch (cause) {
          if (cause instanceof FamilyError && cause.code === "forbidden") return false;
          throw cause;
        }
      },
    });
    if (path !== "/kids") return Response.json({ error: "unknown_route" }, { status: 404 });
    // This test-only boundary consumes S08 authority and persists scoped settings and records in Kids.
    if (req.method !== "POST") return Response.json({ error: "method_not_allowed" }, { status: 405 });
    const token = req.headers.get("authorization")?.match(/^Bearer (\S+)$/i)?.[1];
    if (!token) return Response.json({ error: "sign_in_required" }, { status: 401 });
    const body = await req.json().catch(() => null);
    const scope = body?.scope;
    const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/;
    if (
      !scope || typeof scope.workspaceId !== "string" || typeof scope.profileId !== "string" ||
      !uuid.test(scope.workspaceId) || !uuid.test(scope.profileId)
    ) {
      return Response.json({ error: "invalid_scope" }, { status: 400 });
    }
    const action = body.action;
    if (action !== "parent_summary" && action !== "parent_settings" && action !== "parent_update") {
      return Response.json({ error: "invalid_action" }, { status: 400 });
    }
    const dailyMinutes = body.dailyMinutes;
    if (action === "parent_update" && (!Number.isInteger(dailyMinutes) || dailyMinutes < 0 || dailyMinutes > 120)) {
      return Response.json({ error: "invalid_settings" }, { status: 400 });
    }
    const forbidden = () => Response.json({ error: "forbidden" }, { status: 403 });
    const grant = await authority.resolve(token, scope);
    if (!grant) return forbidden();
    const record = await kids.begin(async (tx) => {
      if (!await consentFor(tx).hasFamilyConsent(grant.profileId, grant.workspaceId, grant.actorId)) return null;
      if (action === "parent_update") {
        const [updated] = await tx`
          update public.profile_local_check set daily_minutes = ${dailyMinutes}
          where family_id = ${grant.workspaceId} and child_ref = ${grant.profileId}
          returning daily_minutes
        `;
        return updated ? { settings: { dailyMinutes: updated.daily_minutes } } : null;
      }
      const [stored] = await tx`
        select minutes, daily_minutes from public.profile_local_check
        where family_id = ${grant.workspaceId} and child_ref = ${grant.profileId}
      `;
      if (!stored) return null;
      return action === "parent_summary"
        ? { summary: { minutesToday: stored.minutes } }
        : { settings: { dailyMinutes: stored.daily_minutes } };
    });
    return record && await authority.resolve(token, scope) ? Response.json(record) : forbidden();
  });
}

let server: ReturnType<typeof start> | undefined;
try {
  const signup = await authRequest("/signup", { email: adultEmail, password: adultPassword });
  if (!signup.ok) throw new Error(`GoTrue signup ${signup.status}: ${await signup.text()}`);
  await signup.body?.cancel();
  const login = await authRequest("/token?grant_type=password", { email: adultEmail, password: adultPassword });
  if (!login.ok) throw new Error(`GoTrue login ${login.status}: ${await login.text()}`);
  const { access_token: bearer, user } = await login.json();
  assert.equal(await authenticatedAdult(new Request(authOrigin, { headers: { authorization: `Bearer ${bearer}` } })), user.id);
  server = start(true);
  async function post(path: string, data: unknown, token = bearer, role = "parent") {
    assert(server);
    assert("port" in server.addr);
    const res = await fetch(`http://127.0.0.1:${server.addr.port}${path}`, {
      method: "POST",
      headers: {
        authorization: `Bearer ${token}`,
        "content-type": "application/json",
        "x-okiri-role": role,
        "x-device-id": deviceId,
      },
      body: JSON.stringify(data),
    });
    return { status: res.status, body: await res.json() };
  }

  const family = (action: string, input = {}) => ({ v: 1, action, role: parentRole, familyId, ...input });
  const profile = (nickname: string) => ({ nickname, avatar: "fox", band: "7-9", languages: ["fr"] });
  const provision = (childRef: string, nickname: string) => family("provision_child", { childRef, profile: profile(nickname) });
  const kidsRequest = (action: string, profileId: string, input = {}, workspaceId = familyId) => ({
    action,
    scope: { workspaceId, profileId },
    ...input,
  });
  const aggregate = (profileId: string, workspaceId = familyId) => kidsRequest("parent_summary", profileId, {}, workspaceId);
  const settings = (profileId: string) => kidsRequest("parent_settings", profileId);
  const setDailyMinutes = (profileId: string, dailyMinutes: number) => kidsRequest("parent_update", profileId, { dailyMinutes });

  assert.equal((await post("/family", family("create"), "invalid-token")).status, 401);
  assert.equal((await post("/family", family("create"))).status, 200);
  const consentRequest = (action: string, profileId: string, input = {}) => ({ v: 1, action, workspaceId: familyId, profileId, ...input });
  const deviceProofs = new Map<string, string>();
  // Stage only the Kids consent subject and expiring synthetic proofs. Profile preferences arrive after confirmation.
  for (const childRef of [first, second, third]) {
    const confirmation = crypto.randomUUID();
    const gate = crypto.randomUUID();
    deviceProofs.set(childRef, gate);
    const state: FamilyConsentState = {
      profileId: childRef,
      learnerUserId: crypto.randomUUID(),
      product: "kids",
      ageTier: "child",
      kidsAgeBand: "7-9",
      family: { workspaceId: familyId, parentUserId: user.id, requiresParentalConsent: true },
      schools: [],
      receipts: [],
      deviceLink: null,
      recentDeviceCodes: [],
      devices: [],
    };
    await kidsAdmin`
      insert into public.consent_local_check (family_id, child_ref, parent_user_id, child_state, confirmation_proof, device_gate_proof)
      values (${familyId}, ${childRef}, ${user.id}, ${JSON.stringify(state)}::text::jsonb, ${
      childRef === first ? null : confirmation
    }, ${gate})
    `;
    const consent = consentFor();
    assert.equal(await consent.hasFamilyConsent(childRef, familyId, user.id), false);
    if (childRef === first) {
      const confirm = { proofId: confirmation, noticeVersion: FAMILY_CONSENT_NOTICE.parental_consent };
      assert.deepEqual(await post("/kids-consent", consentRequest("confirm_parent", first, confirm)), {
        status: 403,
        body: { v: 1, error: "confirmation_required" },
      });
      assert.equal((await post("/family", provision(first, "Maple"))).status, 403);
      const [familyRow] = await main`select state from public.family_local_check where id = ${familyId}`;
      assert.deepEqual((familyRow.state as Family).children, []);
      assert.equal((await kids`select child_ref from public.profile_local_check`).length, 0);
      await kidsAdmin`update public.consent_local_check set confirmation_proof = ${confirmation} where child_ref = ${first}`;
    }
    const confirmed = await post(
      "/kids-consent",
      consentRequest("confirm_parent", childRef, {
        proofId: confirmation,
        noticeVersion: FAMILY_CONSENT_NOTICE.parental_consent,
      }),
    );
    assert.equal(confirmed.status, 200, `Kids scoped confirmation: ${JSON.stringify(confirmed.body)}`);
    assert.equal(await consent.hasFamilyConsent(childRef, familyId, user.id), true);
    assert.equal(await consent.parentGrant(childRef, familyId, user.id), null);
  }

  assert.equal((await post("/family", provision(first, "Maple"))).status, 200);
  const secondRequest = provision(second, "Clover");
  assert.deepEqual(await post("/family", secondRequest), { status: 503, body: { v: 1, error: "retry", retryable: true } });
  assert(stoppedBeforePointer);
  const [pending] = await main`select state from public.family_local_check where id = ${familyId}`;
  assert.deepEqual((pending.state as Family).children.map(({ state }) => state), ["active", "pending"]);
  assert.equal((await kids`select child_ref from public.profile_local_check`).length, 2);
  assert.equal((await post("/kids", aggregate(second))).status, 403);
  assert.equal((await post("/kids", settings(second))).status, 403);
  assert.equal((await post("/kids", setDailyMinutes(second, 25))).status, 403);
  const deniedPairing = { status: 403, body: { v: 1, error: "scope_not_found" } };
  assert.deepEqual(await post("/kids-consent", consentRequest("issue_device_link", second)), deniedPairing);
  assert.deepEqual(
    await post(
      "/kids-consent",
      consentRequest("redeem_device_link", second, {
        deviceAction: KIDS_FAMILY_DEVICE_ACTION,
        credentialKind: "qr",
        credentialValue: crypto.randomUUID(),
        proofId: deviceProofs.get(second)!,
      }),
      deviceToken,
    ),
    deniedPairing,
  );

  await server.shutdown();
  server = start(false, true);
  assert.equal((await post("/family", provision(third, "Willow"))).body.error, "seat_limit");
  const concurrent = await Promise.all([post("/family", secondRequest), post("/family", secondRequest)]);
  for (const response of concurrent) {
    assert.deepEqual(response, { status: 200, body: { v: 1, familyId, childRef: second, role: "parent" } });
  }
  const [active] = await main`select state from public.family_local_check where id = ${familyId}`;
  assert.deepEqual((active.state as Family).children.map(({ state }) => state), ["active", "active"]);
  assert.equal((await kids`select child_ref from public.profile_local_check`).length, 2);
  assert(!JSON.stringify(active.state).includes("Clover"));
  await kidsAdmin`update public.profile_local_check set minutes = 11 where child_ref = ${first}`;
  await kidsAdmin`update public.profile_local_check set minutes = 23 where child_ref = ${second}`;

  assert.equal((await post("/kids", aggregate(first))).status, 403);
  for (const childRef of [first, second]) {
    const link = await post("/kids-consent", consentRequest("issue_device_link", childRef));
    assert.equal(link.status, 200);
    const bound = await post(
      "/kids-consent",
      consentRequest("redeem_device_link", childRef, {
        deviceAction: KIDS_FAMILY_DEVICE_ACTION,
        credentialKind: "qr",
        credentialValue: link.body.result.qr,
        proofId: deviceProofs.get(childRef)!,
      }),
      deviceToken,
    );
    assert.equal(bound.status, 200, "The same device received distinct scoped profile bindings");
  }

  const seen = [];
  for (const ref of [first, second, first]) {
    const response = await post("/kids", aggregate(ref));
    assert.equal(response.status, 200);
    seen.push(response.body.summary.minutesToday);
  }
  assert.deepEqual(seen, [11, 23, 11]);
  assert.deepEqual(await post("/kids", setDailyMinutes(first, 12)), { status: 200, body: { settings: { dailyMinutes: 12 } } });
  assert.deepEqual(await post("/kids", settings(second)), { status: 200, body: { settings: { dailyMinutes: 15 } } });
  assert.deepEqual(await post("/kids", setDailyMinutes(second, 24)), { status: 200, body: { settings: { dailyMinutes: 24 } } });
  assert.deepEqual(await post("/kids", settings(first)), { status: 200, body: { settings: { dailyMinutes: 12 } } });
  assert.equal((await post("/family", family("child_summary", { childRef: first, role: "teacher" }))).status, 403);
  assert.equal((await post("/kids", aggregate(first), bearer, "teacher")).status, 403);
  assert.equal((await post("/kids", setDailyMinutes(first, 99), bearer, "teacher")).status, 403);
  assert.equal((await post("/kids", aggregate(first, crypto.randomUUID()))).status, 403);
  // Mint valid pairing credentials while the seat is still active.
  const freshGate = crypto.randomUUID();
  await kidsAdmin`update public.consent_local_check set device_gate_proof = ${freshGate} where child_ref = ${first}`;
  const unusedLink = await post("/kids-consent", consentRequest("issue_device_link", first));
  assert.equal(unusedLink.status, 200);
  const pairing = consentRequest("redeem_device_link", first, {
    deviceAction: KIDS_FAMILY_DEVICE_ACTION,
    credentialKind: "qr",
    credentialValue: unusedLink.body.result.qr,
    proofId: freshGate,
  });
  const removal = family("remove_child", { childRef: first });
  const finishing = await post("/family", removal);
  assert.equal(finishing.status, 202);
  assert.equal(finishing.body.status, "finishing");
  assert(stoppedBeforePurge);
  const [removing] = await main`select state from public.family_local_check where id = ${familyId}`;
  assert.deepEqual((removing.state as Family).children.map(({ state }) => state), ["removing", "active"]);
  assert.equal(await consentFor().hasFamilyConsent(first, familyId, user.id), true);
  assert.deepEqual(await post("/kids-consent", consentRequest("issue_device_link", first)), deniedPairing);
  assert.deepEqual(await post("/kids-consent", pairing, deviceToken), deniedPairing);
  assert.equal((await post("/kids", aggregate(first))).status, 403);
  assert.equal((await post("/kids", settings(first))).status, 403);
  assert.equal((await post("/kids", setDailyMinutes(first, 99))).status, 403);
  assert.equal((await post("/kids", aggregate(second))).body.summary.minutesToday, 23);
  assert.equal((await post("/kids", settings(second))).body.settings.dailyMinutes, 24);

  await server.shutdown();
  server = start();
  assert.equal((await post("/kids", aggregate(first))).status, 403);
  assert.equal((await post("/kids", settings(first))).status, 403);
  const removed = await post("/family", removal);
  assert.equal(removed.status, 200);
  assert.equal(removed.body.status, "deleted");
  assert.equal(await consentFor().hasFamilyConsent(first, familyId, user.id), false);
  const remaining = await kids`select child_ref, daily_minutes, minutes from public.profile_local_check`;
  assert.deepEqual([...remaining], [
    { child_ref: second, daily_minutes: 24, minutes: 23 },
  ]);
  assert.equal((await post("/kids", aggregate(first))).status, 403);
  assert.equal((await post("/kids", settings(first))).status, 403);
  assert.equal((await post("/kids", setDailyMinutes(first, 99))).status, 403);
  assert.deepEqual(await post("/kids-consent", pairing, deviceToken), deniedPairing);
  assert.equal((await post("/kids", aggregate(second))).body.summary.minutesToday, 23);
  assert.equal((await post("/kids", settings(second))).body.settings.dailyMinutes, 24);
  assert.equal((await post("/family", provision(first, "Maple"))).body.error, "child_ref_retired");
  console.log(
    "PASS GoTrue and separate authenticated Postgres stores, absent-proof denial without writes, interrupted provisioning and retry at capacity, same-device sibling records 11/23/11 and settings 12/24, teacher and wrong-workspace denial, pairing/settings/records denial during removal and after restart/retry",
  );
} finally {
  await server?.shutdown();
  await Promise.all([main.end(), kids.end(), mainAdmin.end(), kidsAdmin.end()]);
}
